resource "aws_lb" "web" {
  name = "${var.project_name}-alb"
  internal = false
  load_balancer_type = "application"
  security_groups = [aws_security_group.alb.id]
  subnets = [aws_subnet.web_a.id, aws_subnet.web_b.id]
  depends_on = [aws_route_table_association.web_a, aws_route_table_association.web_b]
}
resource "aws_lb_target_group" "app" {
  name = "${var.project_name}-app"
  port = 80
  protocol = "HTTP"
  vpc_id = aws_vpc.main.id
  health_check {
    path = "/"
    matcher = "200"
  }
}
resource "aws_lb_target_group_attachment" "app_a" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id = aws_instance.app_a.id
  port = 80
}
resource "aws_lb_target_group_attachment" "app_b" {
  target_group_arn = aws_lb_target_group.app.arn
  target_id = aws_instance.app_b.id
  port = 80
}
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.web.arn
  port = 80
  protocol = "HTTP"
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}
