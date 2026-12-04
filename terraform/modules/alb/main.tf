resource "aws_lb_target_group" "app" {
  name        = "${var.project_name}-tg-8080"
  port        = 8080
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "ip"

  health_check {
    enabled  = true
    path     = "/health"
    protocol = "HTTP"
    port     = "traffic-port"
    matcher  = "200"
    interval = 30
    timeout  = 5
  }

  tags = {
    Name = "${var.project_name}-tg-8080"
  }
}
# Public-facing ALB required for the demo API.
# trivy:ignore:AWS-0053
resource "aws_lb" "app" {
  name                       = "${var.project_name}-alb"
  internal                   = false
  load_balancer_type         = "application"
  drop_invalid_header_fields = true

  security_groups = [var.alb_security_group_id]

  subnets = var.public_subnet_ids

  tags = {
    Name = "${var.project_name}-alb"
  }
}
# Temporary HTTP-only demo. HTTPS will be configured later.
# trivy:ignore:AWS-0054
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}