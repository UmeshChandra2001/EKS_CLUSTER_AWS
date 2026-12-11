resource "aws_internet_gateway" "eks_igw" {
  vpc_id = var.vpc_id
  tags = {
    Name = "eks-igw"
  }
}

resource "aws_route_table" "eks_pub_rt" {
  vpc_id = var.vpc_id
  tags = {
    Name = "eks-pub-rt"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eks_igw.id
  }
}

resource "aws_route_table_association" "eks_pub_rt_assoc" {
  count          = length(var.subnet_ids)
  subnet_id      = var.subnet_ids[count.index]
  route_table_id = aws_route_table.eks_pub_rt.id
}