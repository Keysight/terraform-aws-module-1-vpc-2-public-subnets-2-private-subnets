resource "aws_vpc" "Vpc" {
	cidr_block = local.VpcCidrBlock
	instance_tenancy = local.VpcInstanceTenancy
	enable_dns_support = local.VpcEnableDnsSupport
	enable_dns_hostnames = local.VpcEnableDnsHostnames
	tags = {
		Name = local.VpcName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_subnet" "Public1Subnet" {
	availability_zone = local.Public1SubnetAvailabilityZone
	cidr_block = local.Public1SubnetCidrBlock
	map_public_ip_on_launch = local.Public1SubnetMapPublicIpOnLaunch
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public1SubnetName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_subnet" "Public2Subnet" {
	availability_zone = local.Public2SubnetAvailabilityZone
	cidr_block = local.Public2SubnetCidrBlock
	map_public_ip_on_launch = local.Public2SubnetMapPublicIpOnLaunch
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public2SubnetName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_subnet" "Private1Subnet" {
	availability_zone = local.Private1SubnetAvailabilityZone
	cidr_block = local.Private1SubnetCidrBlock
	vpc_id = aws_vpc.Vpc.id
	map_public_ip_on_launch = false
	tags = {
		Name = local.Private1SubnetName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_subnet" "Private2Subnet" {
	availability_zone = local.Private2SubnetAvailabilityZone
	cidr_block = local.Private2SubnetCidrBlock
	vpc_id = aws_vpc.Vpc.id
	map_public_ip_on_launch = false
	tags = {
		Name = local.Private2SubnetName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_security_group" "Public1SecurityGroup" {
	name = local.Public1SecurityGroupName
	description = local.Public1SecurityGroupName
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public1SecurityGroupName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_security_group_rule" "Public1Ingress1" {
	type = "ingress"
	security_group_id = aws_security_group.Public1SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Public1SecurityGroup.id
}

resource "aws_security_group_rule" "Public1Ingress2" {
	type = "ingress"
	security_group_id = aws_security_group.Public1SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Public2SecurityGroup.id
}

resource "aws_security_group_rule" "Public1Ingress443" {
	type = "ingress"
	security_group_id = aws_security_group.Public1SecurityGroup.id
	protocol = "tcp"
	from_port = 443
	to_port = 443
	cidr_blocks = local.InboundIPv4CidrBlocks
}

resource "aws_security_group_rule" "Public1Egress1" {
	type = "egress"
	security_group_id = aws_security_group.Public1SecurityGroup.id
	protocol = "-1"
	to_port = 0
	from_port = 0
	cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_security_group" "Public2SecurityGroup" {
	name = local.Public2SecurityGroupName
	description = local.Public2SecurityGroupName
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public2SecurityGroupName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_security_group_rule" "Public2Ingress1" {
	type = "ingress"
	security_group_id = aws_security_group.Public2SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Public2SecurityGroup.id
}

resource "aws_security_group_rule" "Public2Ingress2" {
	type = "ingress"
	security_group_id = aws_security_group.Public2SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Public1SecurityGroup.id
}

resource "aws_security_group_rule" "Public2Ingress443" {
	type = "ingress"
	security_group_id = aws_security_group.Public2SecurityGroup.id
	protocol = "tcp"
	from_port = 443
	to_port = 443
	cidr_blocks = local.InboundIPv4CidrBlocks
}

resource "aws_security_group_rule" "Public2Egress1" {
	type = "egress"
	security_group_id = aws_security_group.Public2SecurityGroup.id
	protocol = "-1"
	to_port = 0
	from_port = 0
	cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_security_group" "Private1SecurityGroup" {
	name = local.Private1SecurityGroupName
	description = local.Private1SecurityGroupName
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Private1SecurityGroupName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_security_group_rule" "Private1Ingress1" {
	type = "ingress"
	security_group_id = aws_security_group.Private1SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Private1SecurityGroup.id
}

resource "aws_security_group_rule" "Private1Egress1" {
	type = "egress"
	security_group_id = aws_security_group.Private1SecurityGroup.id
	protocol = "-1"
	to_port = 0
	from_port = 0
	cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_security_group" "Private2SecurityGroup" {
	name = local.Private2SecurityGroupName
	description = local.Private2SecurityGroupName
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Private2SecurityGroupName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_security_group_rule" "Private2Ingress1" {
	type = "ingress"
	security_group_id = aws_security_group.Private2SecurityGroup.id
	protocol = "-1"
	from_port = 0
	to_port = 0
	source_security_group_id = aws_security_group.Private2SecurityGroup.id
}

resource "aws_security_group_rule" "Private2Egress1" {
	type = "egress"
	security_group_id = aws_security_group.Private2SecurityGroup.id
	protocol = "-1"
	to_port = 0
	from_port = 0
	cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_default_security_group" "DefaultEgress1" {
	vpc_id = aws_vpc.Vpc.id

	egress {
		protocol = -1
		self = true
		from_port = 0
		to_port = 0
	}
}

resource "aws_internet_gateway" "InternetGw" {
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.InternetGwName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_route" "Public1Route" {
	destination_cidr_block = "0.0.0.0/0"
	route_table_id = aws_route_table.Public1RouteTable.id
	gateway_id = aws_internet_gateway.InternetGw.id
	depends_on = [
		aws_internet_gateway.InternetGw
	]
}

resource "aws_route_table" "Public1RouteTable" {
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public1RouteTableName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_route" "Public2Route" {
	destination_cidr_block = "0.0.0.0/0"
	route_table_id = aws_route_table.Public2RouteTable.id
	gateway_id = aws_internet_gateway.InternetGw.id
	depends_on = [
		aws_internet_gateway.InternetGw
	]
}

resource "aws_route_table" "Public2RouteTable" {
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Public2RouteTableName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_route_table" "Private1RouteTable" {
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Private1RouteTableName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_route_table" "Private2RouteTable" {
	vpc_id = aws_vpc.Vpc.id
	tags = {
		Name = local.Private2RouteTableName
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
	}
}

resource "aws_route_table_association" "Public1SubnetRouteTableAssociation" {
	route_table_id = aws_route_table.Public1RouteTable.id
	subnet_id = aws_subnet.Public1Subnet.id
}

resource "aws_route_table_association" "Public2SubnetRouteTableAssociation" {
	route_table_id = aws_route_table.Public2RouteTable.id
	subnet_id = aws_subnet.Public2Subnet.id
}

resource "aws_route_table_association" "Private1SubnetRouteTableAssociation" {
	route_table_id = aws_route_table.Private1RouteTable.id
	subnet_id = aws_subnet.Private1Subnet.id
}

resource "aws_route_table_association" "Private2SubnetRouteTableAssociation" {
	route_table_id = aws_route_table.Private2RouteTable.id
	subnet_id = aws_subnet.Private2Subnet.id
}
