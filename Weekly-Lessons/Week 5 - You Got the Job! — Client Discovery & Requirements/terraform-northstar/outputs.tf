output "vpc_id" {
  value = aws_vpc.main.id
}
output "alb_dns_name" {
  value = aws_lb.web.dns_name
}
output "alb_zone_id" {
  value = aws_lb.web.zone_id
}
output "application_url" {
  value = "http://${aws_lb.web.dns_name}"
}
output "app_a_instance_id" {
  value = aws_instance.app_a.id
}
output "app_b_instance_id" {
  value = aws_instance.app_b.id
}
output "bucket_name" {
  value = aws_s3_bucket.lab.id
}
output "lambda_function_name" {
  value = aws_lambda_function.hello.function_name
}
