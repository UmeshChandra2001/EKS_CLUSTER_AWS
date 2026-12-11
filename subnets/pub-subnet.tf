resource "aws_subnet" "eks_pub_subnet_1" {
  vpc_id = var.vpc_id
  cidr_block = "10.0.1.0/26"
  availability_zone = "ap-south-2a"
    tags = {
        Name = "eks-pub-subnet-1"
    }
    map_public_ip_on_launch = true
}

resource "aws_subnet" "eks_pub_subnet_2" {
  vpc_id = var.vpc_id
  cidr_block = "10.0.2.0/26"
  availability_zone = "ap-south-2b"
    tags = {
        Name = "eks-pub-subnet-2"
    }
    map_public_ip_on_launch = true
}

resource "aws_subnet" "eks_pub_subnet_3" {
  vpc_id = var.vpc_id
  cidr_block = "10.0.3.0/26"
  availability_zone = "ap-south-2c"
    tags = {
        Name = "eks-pub-subnet-3"
    }
    map_public_ip_on_launch = true
}