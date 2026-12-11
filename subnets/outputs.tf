output "public_subnet_ids" {
  value = [
    aws_subnet.eks_pub_subnet_1.id,
    aws_subnet.eks_pub_subnet_2.id,
    aws_subnet.eks_pub_subnet_3.id
  ]
}