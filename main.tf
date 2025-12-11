
locals {
  workspace_name = terraform.workspace
}

resource "aws_instance" "app_server" {
  count         = contains(["dev", "staging", "prod"], local.workspace_name) ? 1 : 0
  ami           = data.aws_ami.amazon_linux.id
  instance_type = (local.workspace_name == "prod" ? "t2.nano" : var.instance_type)

    subnet_id = aws_subnet.main[0].id

  tags = {
    Name        = "app-server-${local.workspace_name}"
    Environment = local.workspace_name
  }
}

resource "aws_vpc" "main" {
  count = contains(["dev", "staging", "prod"], local.workspace_name) ? 1 : 0
  cidr_block = local.workspace_name == "prod" ? "10.0.0.0/16" : "10.10.0.0/16"
  tags = {
    Name        = "vpc-${local.workspace_name}-${var.environment_tag}"
    Environment = local.workspace_name
  }
}

resource "aws_subnet" "main" {
  count = contains(["dev", "staging", "prod"], local.workspace_name) ? 1 : 0

  # Link to the VPC created in the same configuration
  vpc_id                  = aws_vpc.main[0].id
  cidr_block              = local.workspace_name == "prod" ? "10.0.1.0/24" : "10.10.1.0/24" 
  map_public_ip_on_launch = true # So the server gets a public IP

  tags = {
    Name        = "subnet-${local.workspace_name}"
    Environment = local.workspace_name
  }
}


