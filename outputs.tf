output "sns_topic_arn" {
  description = "SNS Topic ARN"
  value       = aws_sns_topic.root_login_alert.arn
}

output "cloudtrail_name" {
  description = "CloudTrail Name"
  value       = aws_cloudtrail.main.name
}

output "cloudtrail_bucket_name" {
  description = "S3 Bucket chứa CloudTrail Logs"
  value       = aws_s3_bucket.cloudtrail_bucket.bucket
}

output "cloudwatch_log_group" {
  description = "CloudWatch Log Group"
  value       = aws_cloudwatch_log_group.cloudtrail.name
}

output "alarm_name" {
  description = "CloudWatch Alarm Name"
  value       = aws_cloudwatch_metric_alarm.root_login.alarm_name
}