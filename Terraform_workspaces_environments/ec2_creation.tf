# 2. Create the Resource (EC2 Instance) and attach the Security Group
resource "aws_instance" "web_server" {
  ami           = "ami-0055977a6e828a4f4" # Example Ubuntu AMI in ap-south-1
  instance_type = lookup(var.envvariables,terraform.workspace)

  # Referencing the SG creates an implicit dependency; Terraform creates the SG first
  vpc_security_group_ids = [aws_security_group.terraform_workspace.id]

  tags = {
    Name = "Terraform-workspaces-${terraform.workspace}"
  }
}

# 1. Security Group allowing SSH access
resource "aws_security_group" "terraform_workspace" {
  name        = "Terraform-workspaces-${terraform.workspace}"
  description = "Allow SSH inbound traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict to your IP in production
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
    tags = {
    Name = "Terraform-workspaces-${terraform.workspace}"
  }
}
