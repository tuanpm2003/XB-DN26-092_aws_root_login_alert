# LAB: Alert on AWS Root Account Login using Terraform

## 1. Mục đích bài lab

Mục tiêu của bài lab là xây dựng hệ thống giám sát và cảnh báo khi AWS Root Account được sử dụng để đăng nhập.

Theo khuyến nghị bảo mật của AWS, Root Account chỉ nên được sử dụng trong các trường hợp đặc biệt. Việc phát hiện và cảnh báo ngay khi Root Account đăng nhập giúp đội ngũ vận hành nhanh chóng phát hiện các hoạt động bất thường và giảm thiểu rủi ro bảo mật.

Hệ thống được triển khai bằng Terraform theo mô hình Infrastructure as Code (IaC).

Luồng hoạt động:

```text
Root Login
    ↓
CloudTrail
    ↓
CloudWatch Logs
    ↓
Metric Filter
    ↓
CloudWatch Alarm
    ↓
SNS Email Notification
```

---

# 2. Các tài nguyên được tạo bằng Terraform

Terraform được sử dụng để tự động tạo toàn bộ hạ tầng phục vụ việc giám sát Root Login.

Các tài nguyên được triển khai:

| Tài nguyên           | Mục đích                                    |
| -------------------- | ------------------------------------------- |
| SNS Topic            | Gửi email cảnh báo                          |
| SNS Subscription     | Đăng ký email nhận cảnh báo                 |
| S3 Bucket            | Lưu trữ CloudTrail Logs                     |
| CloudWatch Log Group | Nhận log từ CloudTrail                      |
| IAM Role & Policy    | Cho phép CloudTrail ghi log vào CloudWatch  |
| CloudTrail           | Thu thập các sự kiện hoạt động trên AWS     |
| Metric Filter        | Phát hiện sự kiện Root Login                |
| CloudWatch Alarm     | Kích hoạt cảnh báo khi phát hiện Root Login |

---

# 3. Triển khai Terraform

## Bước 1: Khởi tạo Terraform

Thực hiện:

```bash
terraform init
```

Kết quả mong muốn:

Terraform tải thành công các provider cần thiết.

### Minh chứng

![Terraform Init](images/terraform-init.png)

---

## Bước 2: Kiểm tra cấu hình

Thực hiện:

```bash
terraform validate
```

Kết quả mong muốn:

```text
Success! The configuration is valid.
```

### Minh chứng

![Terraform Validate](images/terraform-validate.png)

---

## Bước 3: Xem kế hoạch triển khai

Thực hiện:

```bash
terraform plan
```

Kết quả mong muốn:

Terraform hiển thị danh sách các tài nguyên sẽ được tạo.

### Minh chứng

![Terraform Plan](images/terraform-plan.png)

---

## Bước 4: Triển khai hạ tầng

Thực hiện:

```bash
terraform apply
```

Kết quả mong muốn:

```text
Apply complete
```

Các tài nguyên được tạo thành công trên AWS.

### Minh chứng

![Terraform Apply](images/terraform-apply.png)

---

# 4. Kiểm chứng hệ thống hoạt động

## Kiểm tra 1: SNS Subscription

### Thực hiện

Sau khi Terraform hoàn tất, AWS gửi email xác nhận SNS Subscription.

Người dùng mở email và nhấn:

```text
Confirm Subscription
```

### Kết quả mong muốn

Subscription chuyển sang trạng thái Confirmed.

### Minh chứng

![SNS Confirm](images/sns-confirm.png)

---

## Kiểm tra 2: CloudTrail hoạt động

### Thực hiện

Truy cập:

```text
CloudTrail → Trails
```

Kiểm tra trạng thái của Trail vừa tạo.

### Kết quả mong muốn

CloudTrail ở trạng thái:

```text
Logging = ON
```

### Minh chứng

![CloudTrail Running](images/cloudtrail-running.png)

---

## Kiểm tra 3: Thực hiện Root Login

### Thực hiện

- Đăng xuất khỏi IAM User (nếu có).
- Đăng nhập bằng Root User.

Truy cập:

```text
CloudWatch → Log Insights
```

chọn:

```text
/aws/cloudtrail/root-login-monitoring
```

query:

```text
fields @timestamp, eventName, userIdentity.type
| filter eventName = "ConsoleLogin"
| sort @timestamp desc
```

### Minh chứng

![CloudTrail Event](images/logs-root-login.png)

---

## Kiểm tra 4: CloudWatch Alarm được kích hoạt

### Thực hiện

Truy cập:

```text
CloudWatch → Alarms
```

Kiểm tra alarm:

```text
root-account-login
```

### Kết quả mong muốn

Alarm chuyển trạng thái:

```text
ALARM
```

### Minh chứng

![Alarm Triggered](images/alarm-triggered.png)

---

## Kiểm tra 5: Email cảnh báo được gửi

### Thực hiện

Kiểm tra hộp thư đã đăng ký SNS.

### Kết quả mong muốn

Nhận được email cảnh báo từ CloudWatch Alarm.

Ví dụ:

```text
ALARM: root-account-login
Root account login detected
```

### Minh chứng

![Email Alert](images/email-alarm.png)

---

# 5. Kết luận

Đã triển khai thành công hệ thống giám sát AWS Root Account Login bằng Terraform.

Kết quả đạt được:

- Triển khai hạ tầng hoàn toàn bằng Infrastructure as Code.
- CloudTrail thu thập sự kiện đăng nhập Root Account.
- CloudWatch Logs nhận log từ CloudTrail.
- Metric Filter phát hiện Root Login.
- CloudWatch Alarm tự động kích hoạt.
- SNS gửi email cảnh báo thành công.

Hệ thống hoạt động đúng theo yêu cầu bài lab và giúp tăng khả năng giám sát, phát hiện sớm các rủi ro liên quan đến việc sử dụng AWS Root Account.

---

# 6. Dọn dẹp tài nguyên

Sau khi hoàn tất kiểm thử:

```bash
terraform destroy
```

### Minh chứng

![Terraform Destroy](images/14-terraform-destroy.png)
