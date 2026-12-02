# AWS VPC with Public and Private Subnets

This Terraform project builds a small AWS networking lab in the `eu-north-1`
region. It demonstrates how to place an internet-facing EC2 instance in a
public subnet and an isolated EC2 instance in a private subnet, while allowing
the private instance to make outbound internet connections through a NAT
Gateway.

## What is built

### Network

- One VPC, `20.20.0.0/16`, named `customVPC01`.
- One public subnet, `20.20.20.0/24`, in `eu-north-1a`.
  - Automatically assigns public IPv4 addresses to launched resources.
- One private subnet, `20.20.40.0/24`, in `eu-north-1a`.
  - Does not assign public IPv4 addresses.
- One Internet Gateway attached to the VPC.
- One Elastic IP and one NAT Gateway located in the public subnet.
- Separate route tables:
  - Public subnet: `0.0.0.0/0` routes directly to the Internet Gateway.
  - Private subnet: `0.0.0.0/0` routes to the NAT Gateway, which then uses the
    Internet Gateway.

Both subnets are in the same Availability Zone because this is a compact
learning example rather than a highly available production network.

### Compute

Two `t3.micro` EC2 instances are created from the same configurable AMI:

- `publicEC2` runs in the public subnet, receives a public IP, and uses the
  `publicInstance` security group.
- `privateEC2` runs in the private subnet without a public IP and uses the
  `privateInstance` security group.

The project does not install or configure an application on either instance.
Port 8000 is allowed on the public security group so an application or test
service can be run there separately.

### Security groups

- `publicInstance`
  - Allows SSH (TCP 22) from anywhere.
  - Allows TCP 8000 from anywhere.
  - Allows all outbound traffic.
- `privateInstance`
  - Allows SSH from resources using `publicInstance`.
  - Allows all inbound protocols from resources using `publicInstance`.
  - Allows all outbound traffic, including traffic sent through the NAT
    Gateway.

The public SSH and port 8000 rules are intentionally broad for lab use. They
should be restricted to trusted CIDR ranges before using this configuration in
an exposed or production environment.

## Terraform files

- `provider.tf` - AWS provider version constraint and region.
- `vpc.tf` - VPC definition.
- `subnets.tf` - Public and private subnet definitions.
- `gateways.tf` - Internet Gateway, Elastic IP, and NAT Gateway.
- `routes.tf` - Route tables, default routes, and subnet associations.
- `securityGroups.tf` - EC2 ingress and egress rules.
- `ec2.tf` - EC2 instances, input variables, and output values.

## Inputs

The defaults are defined in `ec2.tf`:

| Variable | Default | Description |
| --- | --- | --- |
| `keyPairName` | `firstKeyPair` | Existing EC2 key pair used by both instances. |
| `ami` | `ami-060423653522ff830` | AMI ID used by both instances. It must exist in `eu-north-1`. |

Override them with a variable file or command-line arguments, for example:

```powershell
terraform apply -var="keyPairName=my-key" -var="ami=my-ami-id"
```

## Outputs

After an apply, Terraform displays:

- `publicInstanceIP` - Public IPv4 address of `publicEC2`.
- `privateInstanceIP` - Private IPv4 address of `privateEC2`.

The private address is reachable from the public instance through the VPC,
subject to the private security group rules.

## Usage

From this directory, with AWS credentials configured:

```powershell
terraform init
terraform validate
terraform plan
terraform apply
```

To remove the lab and release the NAT Gateway and Elastic IP:

```powershell
terraform destroy
```

The AWS account must have permission to create VPC, routing, Elastic IP, NAT
Gateway, security group, and EC2 resources. NAT Gateways and public IPv4
addresses incur AWS charges, so destroy the stack when it is no longer needed.