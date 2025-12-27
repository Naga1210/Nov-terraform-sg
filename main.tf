data "aws_vpc" myvpc {
    default = true
}

resource "aws_security_group" "mysg" {
    name = myfirstsg
    description = myfirstsg
    vpc_id = data.aws_vpc.myvpc.id

}
resource "aws_vpc_security_group_ingress_rule" "mysgingress" {
    security_group_id = aws_security_group.mysg.id
    from_port = 22
    ip_protocol = 22
    to_port = 22
    cidr_ipv4 = [ "0.0.0.0/0" ]