output "InternetGw" {
	description = "Internet Gateway resource associated with the virtual private cloud"
	value = aws_internet_gateway.InternetGw
}

output "Private1SecurityGroup" {
	description = "Security group resource associated with the private subnet"
	value = {
		"id" : aws_security_group.Private1SecurityGroup.id
		"name" : aws_security_group.Private1SecurityGroup.name
	}
}

output "Private1Subnet" {
	description = "Subnet resource associated with the first private subnet"
	value = {
		"availability_zone" : aws_subnet.Private1Subnet.availability_zone
		"id" : aws_subnet.Private1Subnet.id
	}
}

output "Private2SecurityGroup" {
	description = "Security group resource associated with the second private subnet"
	value = {
		"id" : aws_security_group.Private2SecurityGroup.id
		"name" : aws_security_group.Private2SecurityGroup.name
	}
}

output "Private2Subnet" {
	description = "Subnet resource associated with the second private subnet"
	value = {
		"availability_zone" : aws_subnet.Private2Subnet.availability_zone
		"id" : aws_subnet.Private2Subnet.id
	}
}

output "Public1SecurityGroup" {
	description = "Security group resource associated with the first public subnet"
	value = {
		"id" : aws_security_group.Public1SecurityGroup.id
		"name" : aws_security_group.Public1SecurityGroup.name
	}
}

output "Public1Subnet" {
	description = "Subnet resource associated with the first public subnet"
	value = {
		"availability_zone" : aws_subnet.Public1Subnet.availability_zone
		"id" : aws_subnet.Public1Subnet.id
	}
}

output "Public2SecurityGroup" {
	description = "Security group resource associated with the second public subnet"
	value = {
		"id" : aws_security_group.Public2SecurityGroup.id
		"name" : aws_security_group.Public2SecurityGroup.name
	}
}

output "Public2Subnet" {
	description = "Subnet resource associated with the second public subnet"
	value = {
		"availability_zone" : aws_subnet.Public2Subnet.availability_zone
		"id" : aws_subnet.Public2Subnet.id
	}
}

output "Vpc" {
	description = "Vpc resource associated with the virtual private cloud"
	value = {
		"assign_generated_ipv6_cidr_block" : aws_vpc.Vpc.assign_generated_ipv6_cidr_block
		"cidr_block" : aws_vpc.Vpc.cidr_block
		"enable_dns_hostnames" : aws_vpc.Vpc.enable_dns_hostnames
		"enable_dns_support" : aws_vpc.Vpc.enable_dns_support
		"id" : aws_vpc.Vpc.id
		"instance_tenancy" : aws_vpc.Vpc.instance_tenancy
		"tags" : aws_vpc.Vpc.tags
	}
}
