resource "aws_instance" "withterrdev" {
    ami = "ami-01edba92f9036f76e"
    instance_type = "t3.micro"
    provider = aws.region-east
}
