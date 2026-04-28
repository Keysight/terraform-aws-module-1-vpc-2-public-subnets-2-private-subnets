# module-1-vpc-2-public-subnets-2-private-subnets/aws

## Description
Terraform module for Vpc deployment on Amazon Web Services

## Deployment
This module creates a topology with a single virtual private cloud having two public facing subnets and two private subnets.

## Usage
```tf
module "Vpc" {
	source = "git::https://github.com/Keysight/terraform-aws-module-1-vpc-2-public-subnets-2-private-subnets.git"
	InboundIPv4CidrBlocks = [ "1.1.1.1/32" ]
}
```