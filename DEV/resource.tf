resource "aws_instance" "withterr-dev-practicedev" {
    ami = "ami-01edba92f9036f76e"
    instance_type = "t3.micro"
    provider = aws.region-east
}

resource "aws_instance" "withterr-dev-anotherregion" {
    ami = "ami-03ad130dfbe94dc2e"
    instance_type = "t3.micro"
    provider = aws.region-west
}
