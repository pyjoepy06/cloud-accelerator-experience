# Week 5 Homework — Your First Client Engagement

[Back to Week 5](../../README.md)

**Client:** Northstar Financial Services. **Format:** Design and discovery; no paid AWS deployment required. Submit before the next class (exact deadline to be confirmed by instructor).

## Tasks

1. Write at least 10 discovery questions covering business drivers, inventory, dependencies, RTO/RPO, migration strategy, timeline, budget, connectivity, security and operations.
2. Document all seven [Northstar requirements](../client-scenarios/README.md). Separate confirmed facts, assumptions and unknowns; assign an owner and validation step to each unknown.
3. Review the [synthetic 50-VM RVTools workbook](../requirements-gathering/Simulated_RVTools_50VM_Training_Lab.xlsx). Summarize inventory and select five VMs for review, citing workbook tabs/columns. Do not infer utilization or dependencies from allocated capacity.
4. Recommend AWS services for each requirement, explaining why and at least two alternatives or tradeoffs. Compare RDS vs DynamoDB and EC2 vs Lambda. Not every service is mandatory.
5. Create a conceptual architecture diagram showing account boundaries, hybrid connectivity, centralized inspection, two-AZ application design, DNS, identity, deployment pipeline, monitoring and backup/DR. Label assumptions and distinguish data paths from management flows.
6. Propose a migration pilot with test, acceptance and rollback criteria. Identify one automation or optional AI opportunity, including permissions and human review.
7. Prepare a 2–3 minute client-facing explanation.

## Deliverables

- Completed [student template](student-template.md)
- Architecture diagram (PNG, PDF or draw.io)
- Service recommendation matrix and migration pilot plan (may be in template)

## Suggested evaluation rubric

| Criterion | Points |
|---|---:|
| Discovery questions and evidence | 25 |
| Requirements and risks | 20 |
| Service selection and tradeoffs | 20 |
| Architecture and security | 25 |
| Client communication | 10 |
| Total | 100 |

Use synthetic data only; never upload credentials or real client inventories. Optional extension: assess the 150-VM or 500-VM workbook or review AWS Transform output if available.
