
resource "aws_eip" "my_eip" {
  
}
output "eip" {
  value = aws_eip.my_eip.public_ip
}
