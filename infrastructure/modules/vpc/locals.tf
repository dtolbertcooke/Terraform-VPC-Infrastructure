# Network ACL rules for public and private subnets
locals {
  public_network_acls = {
    public_inbound_http = [
      {
        description = "allow inbound HTTP traffic"
        rule_number = 100
        rule_action = "allow"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
    ]
    public_inbound_https = [
      {
        description = "allow inbound HTTPS traffic"
        rule_number = 110
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
    ]
    public_inbound_ssh = [
      {
        description = "allow inbound SSH traffic"
        rule_number = 120
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = var.personal_ip
      },
    ]
    public_inbound_ephemeral = [
      {
        description = "allow return traffic"
        rule_number = 125
        rule_action = "allow"
        from_port   = 1024
        to_port     = 65535
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
    ]
    public_inbound_other = [
      {
        description = "deny all other inbound traffic"
        rule_number = 130
        rule_action = "deny"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
      }
    ]
    public_outbound_all = [
      {
        description = "allow outbound HTTP traffic"
        rule_number = 100
        rule_action = "allow"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
      {
        description = "allow outbound HTTPS traffic"
        rule_number = 110
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
      {
        description = "allow outbound SSH to private subnets"
        rule_number = 120
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      },
      {
        description = "allow outbound ephemeral return traffic"
        rule_number = 130
        rule_action = "allow"
        from_port   = 1024
        to_port     = 65535
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      }
    ]
  }

  private_network_acls = {
    private_inbound_all = [
      {
        description = "allow inbound HTTP from VPC"
        rule_number = 100
        rule_action = "allow"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      },
      {
        description = "allow inbound HTTPS from VPC"
        rule_number = 101
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      },
      {
        description = "allow inbound SSH from VPC"
        rule_number = 102
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      },
      {
        description = "allow inbound MySQL from VPC"
        rule_number = 103
        rule_action = "allow"
        from_port   = 3306
        to_port     = 3306
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      }
    ],
    private_inbound_ephemeral = [
      {
        description = "allow return traffic"
        rule_number = 105
        rule_action = "allow"
        from_port   = 1024
        to_port     = 65535
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
    ]
    private_inbound_other = [
      {
        description = "deny all other inbound traffic"
        rule_number = 110
        rule_action = "deny"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
      }
    ],
    private_outbound_all = [
      {
        description = "allow outbound HTTP traffic"
        rule_number = 100
        rule_action = "allow"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
      {
        description = "allow outbound HTTPS traffic"
        rule_number = 110
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      },
      {
        description = "allow outbound MySQL within VPC"
        rule_number = 120
        rule_action = "allow"
        from_port   = 3306
        to_port     = 3306
        protocol    = "tcp"
        cidr_block  = var.vpc_cidr
      },
      {
        description = "allow outbound ephemeral return traffic"
        rule_number = 130
        rule_action = "allow"
        from_port   = 1024
        to_port     = 65535
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
      }
    ]
  }
}
