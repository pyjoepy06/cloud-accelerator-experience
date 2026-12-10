# Northstar Financial Services — Terraform Lab

A single-account, single-region teaching implementation of selected Week 5 services. No modules, count or for_each. The enterprise architecture workshop is broader than this lab.

## Architecture

```mermaid
flowchart TD
  U[Internet users] --> ALB[Public ALB in web subnets A and B]
  subgraph VPC[VPC]
    ALB --> A[Private EC2 app A]
    ALB --> B[Private EC2 app B]
    A --> NAT[NAT gateway in web A]
    B --> NAT
    D1[Isolated DB subnet A - empty]
    D2[Isolated DB subnet B - empty]
  end
  NAT --> IGW[Internet gateway]
  L[Lambda - manual invocation] --> CW[CloudWatch Logs]
  S[S3 private bucket - standalone]
```

Six subnets across two AZs: web, app and reserved database tiers. The ALB uses HTTP for demonstration only. EC2 uses SSM rather than SSH. One NAT gateway reduces cost but is a single-AZ dependency. S3 and Lambda are standalone demonstrations, not application dependencies.

Not deployed: Route 53 (instructor handles DNS), RDS, DynamoDB, AI agent, TGW, multi-account governance, VPN, centralized inspection or regional DR.

## Deploy

Prerequisites: Terraform 1.5+, AWS CLI, authorized sandbox credentials with permissions to create these resources and pass the lab IAM roles. Use an account/region with two available AZs. Default CIDR is /16; keep sufficient space for six /24 subnets if changing it.

```bash
aws sts get-caller-identity
cp terraform.tfvars.example terraform.tfvars
# Edit bucket_name to a globally unique value.
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=lab.tfplan
terraform apply lab.tfplan
```

On Windows PowerShell use Copy-Item instead of cp if needed. Review the plan before applying. Do not commit credentials, state or tfvars.

## Validate

```bash
terraform output
curl "$(terraform output -raw application_url)"
aws ssm start-session --target "$(terraform output -raw app_a_instance_id)" --region us-east-1
aws s3 ls "s3://$(terraform output -raw bucket_name)"
aws lambda invoke --function-name "$(terraform output -raw lambda_function_name)" --region us-east-1 response.json
cat response.json
```

Use the configured region instead of us-east-1 if changed. Session Manager CLI requires its plugin. Wait for EC2 bootstrap, SSM registration and both ALB targets to become healthy. Refresh the application to observe server hostnames (distribution is not guaranteed to alternate). Check Lambda logs in CloudWatch. For Route 53, use the ALB DNS name and hosted zone ID outputs to create an alias manually; no DNS resources are managed here.

## Clean up

EC2, ALB, NAT gateway, public IPv4, storage and logs can incur charges. Destroy after class. Empty the lab bucket if you uploaded objects, remove any manually created DNS records, then run:

```bash
terraform destroy
```

Review the destroy plan. This is not a production financial services design: no TLS, database, WAF, redundant NAT or full operational/security controls. Do not upload sensitive data.
