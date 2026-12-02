# cloudfront-deploy-kit

Terraform modules that host a static website on a private S3 bucket behind CloudFront, plus a GitHub Actions workflow that deploys it with short-lived OIDC credentials instead of stored AWS keys.

[![CI](https://github.com/umair935/cloudfront-deploy-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/umair935/cloudfront-deploy-kit/actions/workflows/ci.yml)
![Terraform](https://img.shields.io/badge/Terraform-1.6%2B-844FBA?style=flat&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-S3%20%7C%20CloudFront%20%7C%20IAM-232F3E?style=flat&logo=amazonwebservices&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-OIDC-2088FF?style=flat&logo=githubactions&logoColor=white)

## Architecture

```mermaid
flowchart LR
  user([Visitor]) -->|HTTPS| cf[CloudFront<br/>security headers, HTTP/3]
  cf -->|Origin Access Control<br/>SigV4| s3[(Private S3 bucket)]
  dns[Route 53<br/>optional] -.-> cf
  acm[ACM certificate<br/>us-east-1, optional] -.-> cf
  gh[GitHub Actions] -->|OIDC token| sts[AWS STS]
  sts -->|1-hour role| gh
  gh -->|s3 sync| s3
  gh -->|invalidate| cf
```

## What you get

**`modules/static-site`**

- S3 bucket with all public access blocked, owner-enforced object ownership and encryption at rest
- CloudFront distribution reading the bucket through Origin Access Control; the bucket policy only allows that one distribution
- HTTPS redirect, HTTP/2 and HTTP/3, compression, the AWS managed `CachingOptimized` cache policy and `SecurityHeadersPolicy` (HSTS, X-Content-Type-Options, frame options)
- Custom 404 page, or `spa_mode` for single-page apps with client-side routing
- Optional custom domain: ACM certificate in us-east-1 with DNS validation and Route 53 A/AAAA alias records

**`modules/github-oidc`**

- GitHub OIDC identity provider (or reuse an existing one)
- IAM role that only workflows from one repository and branch can assume
- Permissions limited to syncing that bucket and invalidating that distribution

**`examples/basic`** wires both modules together, and **`.github/workflows/deploy.yml`** uploads `site/` and invalidates the cache whenever it changes on `main`.

## Deploy

Requirements: Terraform 1.6+, AWS credentials with admin rights for the one-time setup.

```bash
cd examples/basic
cp terraform.tfvars.example terraform.tfvars   # set bucket_name and github_repository
terraform init
terraform apply
```

The first apply takes a few minutes while CloudFront deploys. Then set three repository variables (Settings → Secrets and variables → Actions → Variables) from the outputs:

| Variable | From |
|---|---|
| `AWS_ROLE_ARN` | `terraform output -raw deploy_role_arn` |
| `S3_BUCKET` | `terraform output -raw bucket_name` |
| `CLOUDFRONT_DISTRIBUTION_ID` | `terraform output -raw distribution_id` |

Optionally set `AWS_REGION` if you did not use `ap-south-1`. Push a change under `site/` (or run the workflow by hand) and the site is live at `terraform output site_url`.

These are variables, not secrets: none of them grant access on their own. Access comes from the OIDC trust, which only accepts tokens issued to this repository's `main` branch.

## Cost

For a personal site this is usually free or a few cents a month:

- **CloudFront:** the always-free tier covers 1 TB of transfer and 10 million requests per month.
- **S3:** a small site is a few megabytes; requests are mostly served from the CloudFront cache.
- **ACM certificates** are free. **Route 53** costs $0.50 per hosted zone per month if you use a custom domain.
- **Invalidations:** the first 1,000 paths per month are free; each deploy uses one (`/*`).

## Inputs

| Name | Default | Description |
|---|---|---|
| `bucket_name` | | Globally unique bucket name |
| `domain_name` | `null` | Custom domain; leave null for the `*.cloudfront.net` address |
| `alternate_domain_names` | `[]` | Extra names, such as the apex domain |
| `hosted_zone_id` | `null` | Route 53 zone, required with a custom domain |
| `price_class` | `PriceClass_200` | Includes edge locations in Asia and the Middle East |
| `spa_mode` | `false` | Serve `index.html` for unknown paths |
| `enable_versioning` | `false` | Keep old versions of files |
| `force_destroy` | `false` | Let `terraform destroy` empty the bucket |

## CI

Every push runs `terraform fmt -check`, `terraform validate` on both modules and the example, and `tflint` with the recommended rules. Deploys only run when `site/` changes.

## License

MIT
