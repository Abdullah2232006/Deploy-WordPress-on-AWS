# Deploy WordPress on AWS

## Requirements

### Scalable Web Application with ALB and Auto Scaling

- Architecture: EC2-Based 

- Description: Deploy a production-grade web application on AWS using EC2 instances inside a properly architected VPC with public and private subnets across two Availability Zones. Achieve high availability and scalability with ALB, ASG, and a CloudFront distribution for caching static assets. A Multi-AZ RDS instance serves as the database backend, with all compute in private subnets.

- Key AWS Services:
    - VPC: Public & private subnets, NAT Gateway, Security Groups, NACLs
    - EC2 + ASG: Launch Template, scaling policies (target tracking)
    - ALB + WAF: Layer 7 routing, WAF rules for OWASP Top 10
    - CloudFront: Cache static assets, reduce latency
    - RDS Multi-AZ: MySQL/PostgreSQL with automated failover
    - Route 53: Alias record pointing to ALB, health checks
    - Systems Manager: Session Manager for secure instance access
    - CloudWatch + SNS: Dashboards, alarms, and notifications
    - Learning Outcomes:
    - Design VPCs with correct subnet, route table, and NAT Gateway configurations
    - Build highly available architectures across multiple Availability Zones
    - Configure ALB listener rules and target group health checks
    - Implement Auto Scaling with target tracking and step scaling policies
    - Secure applications with WAF, Security Groups, and private subnets
    - Use Systems Manager Session Manager as a bastion-free access alternative

# Cloud Architecture

![Architecture Diagram](./documentation/Cloud%20Architecture.png)