data "aws_ami" "kind_ubuntu" {
    filter {
      name = "name"
      values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20251212"]
    }
    filter {
      name = "virtualization-type"
      values = ["hvm"]
    }
    owners = ["099720109477"]
}
