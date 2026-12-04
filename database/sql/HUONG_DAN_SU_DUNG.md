# Hướng dẫn SQL bàn giao BaoUT

## Phạm vi và dữ liệu

File `database/sql/apptintuc_mysql.sql` đã được thay bằng SQL demo sạch, sinh từ schema của các migration hiện tại trong database tách biệt. Tên file cũ được giữ để tương thích; tên database local mẫu là **aptintuc** (một chữ “p”).

SQL dùng InnoDB, `utf8mb4_unicode_ci`, gồm **15 bảng, 113 cột, 13 khóa ngoại** và bản ghi của **14 migration**:

| Bảng | Số bản ghi demo |
| :--- | ---: |
| roles | 3 |
| users | 3 |
| categories | 15 |
| posts | 15 |
| migrations | 14 |
| author_applications | 0 |
| cache | 0 |
| cache_locks | 0 |
| comments | 0 |
| failed_jobs | 0 |
| job_batches | 0 |
| jobs | 0 |
| password_reset_tokens | 0 |
| post_requests | 0 |
| sessions | 0 |

15 bài giữ nguyên tiêu đề, tóm tắt, nội dung công khai, ngày đăng, chuyên mục và đường dẫn ảnh của 15 bài demo gốc. Quyền sở hữu được ánh xạ tới tài khoản tác giả tổng hợp. Không có người dùng local thật, bài/ảnh thử ID 16, phiên đăng nhập, reset token, hồ sơ/CV riêng tư hay thông tin Gmail.

## Chuẩn bị cài mới

Làm các bước cài dependency, build, tạo `.env` và APP_KEY trong [README](../../README.md#cài-đặt). Yêu cầu PHP >=8.4.1, Composer 2, Node.js ^20.19.0 hoặc >=22.12.0, MySQL/MariaDB tương thích. Local đã kiểm tra PHP 8.4.27, Laravel 13.40.0 và MariaDB 10.4.32 qua driver MySQL. Danh sách extension nằm trong README.

Tạo **một database mới, trống**, collation `utf8mb4_unicode_ci`. Nếu `aptintuc` đã có dữ liệu, chọn tên khác; không import vào database đang dùng. File SQL không chứa CREATE/DROP DATABASE, USE hoặc lệnh xóa dữ liệu. Nó tạo bảng trực tiếp trong database do người nhập chọn; database có sẵn bảng sẽ báo lỗi thay vì ghi đè.

Cấu hình `.env` riêng trên máy:

```env
APP_ENV=local
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=aptintuc
DB_USERNAME=root
DB_PASSWORD=
MAIL_MAILER=log
```

Thay tên database/tài khoản/mật khẩu cho đúng máy. Đây là mặc định phát triển, không dùng cho production. Không đưa `.env` thật vào Git; không ghi đè cấu hình của bản đang hoạt động. Nếu cấu hình đã cache, chạy `php artisan config:clear --no-interaction`.

## Chọn một cách khởi tạo

**Cách A — Import SQL qua phpMyAdmin**

1. Mở phpMyAdmin của máy.
2. Tạo database trống, sau đó **chọn đúng database đó** ở thanh bên.
3. Chọn Import/Nhập và file `database/sql/apptintuc_mysql.sql`, encoding UTF-8.
4. Thực hiện import và kiểm tra đủ các bảng/số bản ghi ở trên.

**Cách A — MySQL CLI thay cho giao diện**

Từ thư mục gốc project, mở MySQL client; `-p` hỏi mật khẩu tương tác, không ghi mật khẩu trên dòng lệnh:

```text
mysql --default-character-set=utf8mb4 -h 127.0.0.1 -P 3306 -u root -p aptintuc
```

Đổi `aptintuc` thành tên database trống đã chọn. Trong MySQL client:

```sql
SOURCE database/sql/apptintuc_mysql.sql;
```

Cách này dùng được từ PowerShell, không phụ thuộc toán tử chuyển hướng `<`. Kiểm tra báo lỗi nếu có; không tiếp tục dùng database import dở.

**Cách B — Migration và seeder thay cho SQL**

Với database trống và `APP_ENV=local`:

```bash
php artisan migrate --seed --no-interaction
```

Chỉ chọn **A hoặc B**. Không chạy migrate--seed sau khi import SQL để khởi tạo lại. Hai cách cung cấp cùng nội dung, vai trò, quan hệ chuyên mục và ảnh demo; thời điểm tạo/xác minh và salt của hash có thể khác nhau.

## Tài khoản tổng hợp

| Vai trò | Email |
| :--- | :--- |
| Quản trị viên | `admin@example.com` |
| Tác giả | `author@example.com` |
| Độc giả | `reader@example.com` |

Mật khẩu chung **`password`**, chỉ để trình diễn local. SQL dùng hash mới do Laravel tạo, không tái sử dụng hash của người dùng thật. Ba tài khoản tổng hợp được xác minh sẵn trong seed để thử offline; việc này không cập nhật trạng thái tài khoản thật. Không đưa tài khoản demo lên production.

## Ảnh, mail và khởi chạy

15 ảnh WebP demo gốc đi kèm tại `storage/app/public/posts/thumbnails`. Git chỉ allowlist đúng các tên này; upload mới, CV riêng tư, log/session và junction không thuộc gói. Sau khởi tạo:

```bash
php artisan storage:link --no-interaction
php artisan serve --host=127.0.0.1 --port=8000 --no-interaction
```

Mở <http://127.0.0.1:8000>. Giữ liên kết storage nếu nó đã hợp lệ. Mail mặc định `log` không gửi thư thật; Gmail SMTP tùy chọn theo [EMAIL_SETUP](../../docs/EMAIL_SETUP.md). Liên kết xác minh có chữ ký phải mở trên máy chạy website, đúng địa chỉ local. Không chia sẻ log hoặc token.

## Phạm vi kiểm tra

Người dùng đã kiểm tra thủ công MySQL và Gmail. Regression trước đó đạt 48 test/182 assertion trên SQLite trong bộ nhớ. NEWSHUB-07B đã kiểm tra migrations/seeder ở database tách biệt, đối chiếu schema, nội dung công khai, quan hệ và hash ảnh; không chạy lại regression.

Việc import độc lập SQL từ bản clone sạch, cài dependency/build và kiểm tra cả hai cách khởi tạo thuộc **NEWSHUB-08A**, chưa được coi là hoàn tất ở bước chuẩn bị này.
