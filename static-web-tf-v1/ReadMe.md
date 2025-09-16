# Serverless APP
- Frontend:
1. S3 (not public)
2. Cloudfront (using existing ssl certificate)
3. Route 53 (using existing Domain and template should be able to create a records per env [dev, uat, prd])

- Backend: (Note: This will be an additional project - not now!)
1. Lambda (For user view count)
2. DynamoDB (to store user view counts)
3 API Gateway (To integrate Frontend to Backend)

- App:
1. index.html
2. error.html

- Requirement:
0. Specify the TF version
1. Should be able to create a records per env (dev.domain.com, uat.domain.com, and the main domain.com name for prd)
2. CloudFront cache should be validated(cleared) when redeploying. Example can have a true or false clause. 
2. I will send you a structure of my infrastructure to understand how I want my code to be.
3. For tags, I want them to be consistent on all resources. 
- Example: 
```
tags = merge(locals.tags)
```

## Commands:
```
terraform init --backend-config=../config/dev.conf
terraform workspace list
terraform workspace new dev
terraform workspace select dev

terraform plan -var-file=tfvars/dev.tfvars
terraform apply -var-file=tfvars/dev.tfvars
```

## tf structure
serverless-app-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── tfvars/ -> dev.tfvars -> uat.tfvars -> prd.tfvars
│
├── modules/
│   ├── cloudfront/
│   │   └── v1/
│   │       ├── data.tf
│   │       ├── locals.tf
│   │       ├── main.tf
│   │       ├── output.tf
│   │       └── variables.tf
│   ├── s3/
│   │   └── v1/
│   │       ├── data.tf
│   │       ├── locals.tf
│   │       ├── main.tf
│   │       ├── output.tf
│   │       └── variables.tf
│   └── r53/
│       └── v1/
│           ├── data.tf
│           ├── locals.tf
│           ├── main.tf
│           ├── output.tf
│           └── variables.tf
│
└── app/
    ├── index.html
    └── error.html
