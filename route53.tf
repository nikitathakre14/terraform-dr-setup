resource "aws_route53_health_check" "primary" {
  fqdn              = "nikita-devops.com"
  port              = 80
  type              = "HTTP"
  resource_path     = "/"
  failure_threshold = 3
  request_interval  = 30
}

resource "aws_route53_record" "primary" {
  zone_id = "Z0538333265G2ZTZC6JOW"
  name    = "nikita-devops.com"
  type    = "A"

  set_identifier = "primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  health_check_id = aws_route53_health_check.primary.id

  records = ["13.126.238.147"]
  ttl     = 60
}

resource "aws_route53_record" "secondary" {
  zone_id = "Z0538333265G2ZTZC6JOW"
  name    = "nikita-devops.com"
  type    = "A"

  set_identifier = "secondary"

  failover_routing_policy {
    type = "SECONDARY"
  }

  records = ["13.126.238.147"]
  ttl     = 60
}

