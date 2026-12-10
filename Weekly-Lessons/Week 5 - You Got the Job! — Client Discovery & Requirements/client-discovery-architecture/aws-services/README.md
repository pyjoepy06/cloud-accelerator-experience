# Ten Key AWS Services to Know for Any Client

[Back to Week 5](../../README.md)

| Service | Customer problem | Design considerations |
|---|---|---|
| VPC | Isolated network | CIDR overlap, subnets, routes, security groups, AZs |
| EC2 | Existing server workloads | Right-sizing, EBS, instance roles, patching, Auto Scaling |
| IAM | Secure access | Federation, trust policies, least privilege, temporary credentials |
| Elastic Load Balancing | Distribute traffic | ALB HTTP/S, NLB TCP/UDP/TLS, GWLB appliance integration; health checks |
| S3 | Object storage | Encryption, public access block, versioning, lifecycle, remote state |
| Lambda | Event-driven automation | Execution roles, triggers, duration limits, retries |
| Route 53 | Name resolution | Public/private zones, Resolver, hybrid DNS; DNS is not a traffic proxy |
| RDS | Relational databases | Engine compatibility, backups, Multi-AZ, read scaling |
| DynamoDB | Key-value/document workloads | Access patterns, partition keys, capacity, recovery |
| Bedrock and AI agents | AI-assisted workflows | Model access, scoped tools, evidence, guardrails, human review |

## Decision exercises

- Existing SQL reporting application: evaluate RDS versus DynamoDB; do not assume a schema rewrite is acceptable.
- Long-running legacy application versus short event-driven task: compare EC2 and Lambda.
- HTTP application versus transparent security inspection: compare ALB and GWLB.

## Instructor AI agent showcase

Live walkthrough of the instructor's AI security assessment code: Python, Boto3, authorized AWS APIs, deterministic checks, Bedrock-assisted interpretation and findings. Discuss scoped IAM, evidence validation and human review. No credentials or proprietary code are required in student submissions.

For every service ask: what problem does it solve, when should we use it, how does it integrate, and what are the cost/security/operational tradeoffs?
