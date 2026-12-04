# 07. Hướng dẫn cài đặt và chạy BaoUT

## Môi trường

- PHP **>=8.4.1**, Composer 2; baseline đã dùng PHP 8.4.27, Composer 2.10.3, Laravel 13.40.0.
- PHP bật PDO/`pdo_mysql`, GD có WebP, fileinfo, mbstring, openssl, ctype, filter, hash, iconv, json, libxml, pcre, phar, session, tokenizer. Bộ dependency phát triển/kiểm thử cần dom, xml, xmlwriter; regression SQLite cần pdo_sqlite/sqlite3. Dùng `composer check-platform-reqs` để xác nhận.
- MySQL hoặc MariaDB tương thích, InnoDB, utf8mb4. Local đã kiểm tra MariaDB 10.4.32 qua driver MySQL.
- Node.js **^20.19.0 hoặc >=22.12.0**, npm, Git. Giao diện dùng Vite 8, Tailwind CSS 4; ảnh dùng Intervention Image 4.3.3/GD.

Các bước dưới đây dành cho **bản cài mới**. Giữ nguyên `.env`, APP_KEY, database và storage của bản đang sử dụng.

## 1. Lấy mã nguồn, dependency và build

```bash
git clone https://github.com/Xu4nNh4n/newshub-laravel.git
cd newshub-laravel
composer install
npm ci
npm run build
```

Dùng lockfile đi kèm; không cần cập nhật dependency khi cài đặt.

## 2. Cấu hình riêng

```bash
php -r "file_exists('.env') || copy('.env.example', '.env');"
php artisan key:generate --no-interaction
```

Chỉ tạo APP_KEY cho bản cài mới. Tạo **database mới, trống** với `utf8mb4_unicode_ci` bằng công cụ quản trị. Tên mẫu là `aptintuc` (một chữ “p”); chọn tên khác nếu tên này đã chứa dữ liệu. Sửa `.env` theo máy:

```env
APP_ENV=local
APP_URL=http://127.0.0.1:8000
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=aptintuc
DB_USERNAME=root
DB_PASSWORD=
MAIL_MAILER=log
```

Template để SMTP username/password null; không cần Gmail cho cài đặt local. Giữ các driver session/cache/queue database tương ứng schema được cung cấp. Nếu đã cache cấu hình, chạy `php artisan config:clear --no-interaction`.

Đây là mặc định phát triển. Production cần cấu hình riêng, mật khẩu an toàn và bảo vệ APP_KEY. Không theo dõi `.env` thật hay các bản sao chứa thông tin riêng tư trong Git.

## 3. Chọn đúng một cách tạo dữ liệu

**A — SQL demo sạch:** chọn database trống trong phpMyAdmin rồi import [apptintuc_mysql.sql](../../database/sql/apptintuc_mysql.sql). Tên file là tên tương thích cũ, không ép tên database. SQL không tạo/chọn/xóa database. Cách import bằng MySQL CLI và số lượng dữ liệu nằm trong [hướng dẫn SQL](../../database/sql/HUONG_DAN_SU_DUNG.md).

**B — Migration và seeder:** với database trống và `APP_ENV=local`:

```bash
php artisan migrate --seed --no-interaction
```

Không chạy cả hai cách trên cùng database đã khởi tạo. Schema có 15 bảng, 113 cột, 13 khóa ngoại, 14 migration; dữ liệu gồm 3 vai trò, 3 người dùng tổng hợp, 15 chuyên mục, 15 bài demo gốc và 15 đường dẫn ảnh đúng. Các bảng runtime/riêng tư trống. Nội dung, quan hệ và ảnh thống nhất giữa hai cách; timestamp tạo/xác minh và hash mật khẩu không cần giống byte.

Không có dữ liệu 6 tài khoản local thật hoặc bài/ảnh thử ID 16 trong SQL.

## 4. Storage và máy chủ

```bash
php artisan storage:link --no-interaction
php artisan serve --host=127.0.0.1 --port=8000 --no-interaction
```

Mở <http://127.0.0.1:8000>. Nếu `public/storage` đã là liên kết hợp lệ tới `storage/app/public`, giữ nguyên; Windows có thể dùng junction.

15 ảnh WebP gốc đi kèm tại `storage/app/public/posts/thumbnails`. Chỉ đúng 15 tên file được allowlist. Upload mới và CV riêng tư không tự được theo dõi trong Git; junction, log, cache và session không đưa vào bàn giao.

## 5. Tài khoản và email

| Vai trò | Email | Chức năng thử |
| :--- | :--- | :--- |
| Quản trị viên | `admin@example.com` | Duyệt bài, quản lý chuyên mục, người dùng, đơn tác giả, thống kê/CSV |
| Tác giả | `author@example.com` | Soạn bài, gửi duyệt, gửi yêu cầu gỡ/đính chính |
| Độc giả | `reader@example.com` | Bình luận, quản lý hồ sơ, nộp đơn tác giả |

Mật khẩu demo chung `password`, băm mới bằng Laravel. Các tài khoản này hoàn toàn tổng hợp và được xác minh sẵn **trong dữ liệu seed** để trình diễn offline. Không cập nhật xác minh của người dùng thật và không dùng tài khoản/mật khẩu demo trên production.

`MAIL_MAILER=log` chỉ ghi thư vào log, không gửi Gmail. SMTP là tùy chọn theo [hướng dẫn email](../EMAIL_SETUP.md). Liên kết xác minh có chữ ký phải mở trên máy chạy website, đúng địa chỉ local đã cấu hình; giữ riêng log và token.

## 6. Kiểm tra và xử lý lỗi cài đặt

- Thiếu Vite manifest: chạy `npm run build`; khi phát triển giao diện có thể dùng `npm run dev` ở cửa sổ riêng.
- Ảnh không hiện: kiểm tra file ảnh demo và đích của `public/storage`; tạo storage link nếu chưa có.
- Lỗi database: kiểm tra dịch vụ, database đích và thông tin riêng trong `.env`. Không khởi tạo vào database đang dùng.
- Lỗi ghi file: cấp quyền ghi cho đúng tài khoản chạy PHP tại `storage` và `bootstrap/cache`.

Kết quả trước bàn giao: người dùng đã thử thủ công MySQL/Gmail; 48 regression test, 182 assertion trên SQLite trong bộ nhớ. NEWSHUB-07B không chạy lại regression, chỉ kiểm tra mục tiêu schema/seeder ở database tách biệt cùng nội dung, ảnh và phạm vi file.

**NEWSHUB-08A** sẽ kiểm tra cài mới độc lập từ clone, composer install, npm ci/build, import SQL và migrate--seed trên hai database trống riêng, storage và chức năng demo. Chưa coi kiểm tra cài mới này là hoàn tất.

Xem [README](../../README.md) cho chức năng, phân quyền và cấu trúc mã nguồn.
