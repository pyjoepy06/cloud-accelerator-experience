data "archive_file" "hello" {
  type = "zip"
  source_file = "${path.module}/lambda/handler.py"
  output_path = "${path.module}/lambda.zip"
}
resource "aws_cloudwatch_log_group" "lambda" {
  name = "/aws/lambda/${var.project_name}-hello"
  retention_in_days = 7
}
resource "aws_lambda_function" "hello" {
  function_name = "${var.project_name}-hello"
  role = aws_iam_role.lambda.arn
  runtime = "python3.12"
  handler = "handler.lambda_handler"
  filename = data.archive_file.hello.output_path
  source_code_hash = data.archive_file.hello.output_base64sha256
  timeout = 10
  depends_on = [aws_iam_role_policy_attachment.lambda_logs, aws_cloudwatch_log_group.lambda]
}
