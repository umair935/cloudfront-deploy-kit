# Roadmap

- [x] Private S3 bucket with public access blocked and encryption
- [x] CloudFront with Origin Access Control and a bucket policy scoped to the distribution
- [x] Managed cache and security headers policies, HTTP/3, custom 404 and SPA mode
- [x] Optional custom domain with ACM DNS validation and Route 53 aliases
- [x] GitHub OIDC provider and a deploy role scoped to one repository and branch
- [x] Example root module and sample site
- [x] Deploy workflow with cache headers and invalidation
- [x] CI with fmt, validate and tflint
- [x] README with architecture diagram, setup steps and cost notes

Ideas for later

- CloudFront Function for clean URLs (/about to /about/index.html)
- Access logging to a separate bucket
