#              Route 53 is a non free tier application, so inorder to develop the application, get some money
/*
resource "aws_route53_zone" "primary" {
  name = var.root_domain_name
}
resource "aws_acm_certificate" "hidden_target_group2" {
  domain_name       = var.root_domain_name
  validation_method = "DNS"

  tags = {
    Name = "hidden target_group certificate"
  }
}
resource "aws_route53_record" "cert_validation" {
  for_each = (
    var.certificate_validation_method == "DNS" &&
    length(aws_acm_certificate.hidden_target_group2.domain_validation_options) > 0
  ) ? {
    for dvo in aws_acm_certificate.hidden_target_group2.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      type   = dvo.resource_record_type
      record = dvo.resource_record_value
    }
  } : {}

  zone_id = aws_route53_zone.primary.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 60
  records = [each.value.record]
}


resource "aws_acm_certificate_validation" "star_cert_validation1" {
  count = var.certificate_validation_method == "DNS" ? 1 : 0
  certificate_arn         = aws_acm_certificate.hidden_target_group2.arn
  validation_record_fqdns = [for r in aws_route53_record.cert_validation : r.fqdn]
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.hidden_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}
resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.hidden_alb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = aws_acm_certificate.hidden_target_group2.arn



  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.hidden_target_group.arn
  }
  depends_on = [aws_acm_certificate_validation.star_cert_validation1]
}
*/