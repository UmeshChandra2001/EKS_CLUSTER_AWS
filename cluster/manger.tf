resource "aws_eks_cluster" "eks_cluster" {
  name     = "eks-cluster"
  role_arn = var.eks_role_arn

  vpc_config {
    subnet_ids = var.subnet_ids
  }

  tags = {
    Name = "eks-cluster"
  }
}