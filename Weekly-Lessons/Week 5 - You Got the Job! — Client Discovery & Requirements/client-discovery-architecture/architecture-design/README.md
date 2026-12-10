# Architecture Design from Requirements

[Back to Week 5](../../README.md)

## Goal

Translate confirmed business and technical requirements into a preliminary AWS design.

## Design exercise

Using your [discovery notes](../requirements-gathering/README.md), sketch:

- Account boundaries, identity access, and security ownership.
- VPCs, subnet roles, connectivity, DNS, and application dependencies.
- Application/data placement and the proposed migration strategy.
- Recovery approach aligned to approved RTO/RPO.
- Monitoring, backup, validation, and operational ownership.

Annotate each major choice with its requirement, rationale, and tradeoff. Identify unknowns that prevent final sizing, cost estimation, or architecture approval.

**Deliverable:** One preliminary diagram and a short decision log. No AWS deployment is required. Revisit the design after application discovery and performance measurements.

## Let's build Northstar: progressive architecture workshop

| Stage | Proposed components | Requirement |
|---|---|---|
| 1. Foundation | Organizations, Control Tower, IAM Identity Center, SCPs; management, audit, log archive, network, shared services, prod and nonprod accounts | Governance |
| 2. Network | Site-to-Site VPN, Transit Gateway, inspection VPC, Network Firewall or GWLB appliances | Hybrid connectivity and centralized security |
| 3. Workloads | Two-AZ VPC, ALB, EC2, RDS, Route 53, S3, IAM; evaluate MGN and DMS | Migration and availability |
| 4. Automation | Git, CI/CD, OIDC, scoped IAM roles, Terraform and S3 state; optional Lambda/DynamoDB | Repeatable deployments |
| 5. Operations | CloudWatch, SNS, CloudTrail, Config, GuardDuty, Security Hub, Backup | Monitoring, protection and recovery |
| 6. Integration | Combine all stages; optional Bedrock security agent with scoped API access and human review | Complete conceptual design |

Show symmetric inspection routing and segmentation; distinguish DNS resolution from application traffic. Multi-AZ is not regional DR. Select recovery strategy only after RTO/RPO validation. Label all diagrams proposed, not approved. See [ten services](../aws-services/README.md) and [homework](../assignments/README.md).
