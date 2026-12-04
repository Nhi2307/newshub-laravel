-- BaoUT: sanitized local demonstration dataset, generated from current migrations.
-- Import into ONE user-selected EMPTY MySQL-compatible database. No database is selected or created here.
-- 15 tables; 113 columns; 13 foreign keys; 14 migration records.
-- Synthetic accounts only: admin@example.com, author@example.com, reader@example.com.
-- Demo-only password: password. Fresh Laravel hashes; synthetic accounts are pre-verified for offline demos.
-- No live users, manual article 16, sessions, tokens, queues or private uploads.
SET NAMES utf8mb4;

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  KEY `categories_status_index` (`status`),
  KEY `categories_parent_id_foreign` (`parent_id`),
  CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_status_index` (`status`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `author_applications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `pending_user_id` bigint(20) unsigned DEFAULT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  `bio` text NOT NULL,
  `cv_path` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `rejection_reason` varchar(255) DEFAULT NULL,
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `author_applications_pending_user_id_unique` (`pending_user_id`),
  KEY `author_applications_user_id_foreign` (`user_id`),
  KEY `author_applications_category_id_foreign` (`category_id`),
  KEY `author_applications_reviewed_by_foreign` (`reviewed_by`),
  KEY `author_applications_status_created_at_index` (`status`,`created_at`),
  CONSTRAINT `author_applications_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `author_applications_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `author_applications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `posts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `author_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `summary` text DEFAULT NULL,
  `content` longtext NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `rejection_reason` text DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `view_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `posts_author_id_foreign` (`author_id`),
  KEY `posts_category_id_foreign` (`category_id`),
  KEY `posts_status_published_at_index` (`status`,`published_at`),
  KEY `posts_status_index` (`status`),
  KEY `posts_published_at_index` (`published_at`),
  KEY `posts_view_count_index` (`view_count`),
  CONSTRAINT `posts_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `comments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned DEFAULT NULL,
  `content` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'visible',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comments_user_id_foreign` (`user_id`),
  KEY `comments_parent_id_foreign` (`parent_id`),
  KEY `comments_post_id_parent_id_created_at_index` (`post_id`,`parent_id`,`created_at`),
  KEY `comments_status_index` (`status`),
  CONSTRAINT `comments_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `post_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL,
  `pending_post_id` bigint(20) unsigned DEFAULT NULL,
  `author_id` bigint(20) unsigned NOT NULL,
  `type` varchar(255) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `notes` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `handled_by` bigint(20) unsigned DEFAULT NULL,
  `handled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `post_requests_pending_post_id_unique` (`pending_post_id`),
  KEY `post_requests_post_id_foreign` (`post_id`),
  KEY `post_requests_handled_by_foreign` (`handled_by`),
  KEY `post_requests_status_created_at_index` (`status`,`created_at`),
  KEY `post_requests_author_id_created_at_index` (`author_id`,`created_at`),
  CONSTRAINT `post_requests_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_requests_handled_by_foreign` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `post_requests_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

START TRANSACTION;
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('1', NULL, 'Công nghệ', 'cong-nghe', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('10', NULL, 'Kinh doanh', 'kinh-doanh', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('11', NULL, 'Đời sống', 'doi-song', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('2', '1', 'Trí tuệ nhân tạo', 'tri-tue-nhan-tao', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('3', '1', 'An ninh mạng', 'an-ninh-mang', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('4', '1', 'Phần mềm', 'phan-mem', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('5', '1', 'Phần cứng', 'phan-cung', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('6', '1', 'Điện toán đám mây', 'dien-toan-dam-may', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('7', '1', 'Dữ liệu', 'du-lieu', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('8', '10', 'Khởi nghiệp công nghệ', 'khoi-nghiep-cong-nghe', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('9', '1', 'Chuyển đổi số', 'chuyen-doi-so', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('12', '11', 'Sức khỏe & Y tế', 'suc-khoe', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('13', '11', 'Đời sống số', 'doi-song-so', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('14', '11', 'Du lịch & Trải nghiệm', 'du-lich', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES ('15', '11', 'Ẩm thực & Tiêu dùng', 'am-thuc', 'active', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('1', '0001_01_01_000000_create_users_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('2', '0001_01_01_000001_create_cache_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('3', '0001_01_01_000002_create_jobs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('4', '2026_09_27_000000_create_news_schema', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('5', '2026_09_27_081033_add_seo_fields_to_posts_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('6', '2026_09_27_143147_add_reporting_indexes_to_news_tables', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('7', '2026_10_03_184025_create_author_applications_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('8', '2026_10_04_040548_add_parent_id_to_categories_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('9', '2026_10_04_063300_add_show_thumbnail_in_post_to_posts_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('10', '2026_10_04_095351_create_post_requests_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('11', '2026_10_04_140431_create_notifications_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('12', '2026_10_25_014106_drop_optional_engagement_tables', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('13', '2026_10_25_022532_drop_activity_logs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('14', '2026_10_25_054950_simplify_news_schema_for_course_project', '1');
INSERT INTO `roles` (`id`, `code`, `name`, `created_at`, `updated_at`) VALUES ('1', 'user', 'Độc giả', '2026-11-29 05:05:34', '2026-11-29 05:05:34');
INSERT INTO `roles` (`id`, `code`, `name`, `created_at`, `updated_at`) VALUES ('2', 'author', 'Tác giả', '2026-11-29 05:05:34', '2026-11-29 05:05:34');
INSERT INTO `roles` (`id`, `code`, `name`, `created_at`, `updated_at`) VALUES ('3', 'admin', 'Quản trị viên', '2026-11-29 05:05:34', '2026-11-29 05:05:34');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `remember_token`, `created_at`, `updated_at`, `role_id`) VALUES ('1', 'Quản trị viên Demo', 'admin@example.com', '2026-11-29 05:05:35', '$2y$12$mofcm1E7gSs21w7A9Bu0Pu4LBmM2tXkJ0pYT993aqcs7FFGMQ/cqW', 'active', NULL, '2026-11-29 05:05:35', '2026-11-29 05:05:35', '3');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `remember_token`, `created_at`, `updated_at`, `role_id`) VALUES ('2', 'Tác giả Demo', 'author@example.com', '2026-11-29 05:05:35', '$2y$12$pQlxSLULd/SeruJyKSULXuWnSSQ9gKAVR4O1LnR9rh23Z1iU8LJMC', 'active', NULL, '2026-11-29 05:05:35', '2026-11-29 05:05:35', '2');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `remember_token`, `created_at`, `updated_at`, `role_id`) VALUES ('3', 'Độc giả Demo', 'reader@example.com', '2026-11-29 05:05:35', '$2y$12$Otm1R6FxgjanXI2GoBlrB.afH8MRToygJdEEViwEfxoUYt5CTF/j.', 'active', NULL, '2026-11-29 05:05:35', '2026-11-29 05:05:35', '1');
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('1', '2', '4', 'Laravel hiện đại cho ứng dụng tin tức', 'laravel-hien-dai-cho-ung-dung-tin-tuc', 'Khám phá cách tổ chức ứng dụng tin tức với Laravel, Eloquent và các quy tắc bảo mật phổ biến.', 'Khám phá cách tổ chức ứng dụng tin tức với Laravel, Eloquent và các quy tắc bảo mật phổ biến. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/laravel-hien-dai-cho-ung-dung-tin-tuc.webp', 'published', NULL, '2026-11-28 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('2', '2', '2', 'Mô hình AI nhỏ giúp tối ưu chi phí cho doanh nghiệp', 'mo-hinh-ai-nho-toi-uu-chi-phi', 'Các mô hình gọn nhẹ đang mở ra cách triển khai AI thực tế, tiết kiệm hạ tầng và dễ kiểm soát dữ liệu.', 'Các mô hình gọn nhẹ đang mở ra cách triển khai AI thực tế, tiết kiệm hạ tầng và dễ kiểm soát dữ liệu. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/mo-hinh-ai-nho-toi-uu-chi-phi.webp', 'published', NULL, '2026-11-27 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('3', '2', '3', 'Năm nguyên tắc bảo vệ tài khoản trước tấn công lừa đảo', 'nam-nguyen-tac-bao-ve-tai-khoan', 'Mật khẩu riêng biệt, xác thực đa yếu tố và thói quen kiểm tra liên kết giúp giảm đáng kể rủi ro bị chiếm tài khoản.', 'Mật khẩu riêng biệt, xác thực đa yếu tố và thói quen kiểm tra liên kết giúp giảm đáng kể rủi ro bị chiếm tài khoản. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/nam-nguyen-tac-bao-ve-tai-khoan.webp', 'published', NULL, '2026-11-26 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('4', '2', '6', 'Điện toán đám mây thay đổi cách đội ngũ phát hành phần mềm', 'dien-toan-dam-may-thay-doi-phat-hanh-phan-mem', 'Tự động hóa hạ tầng, quan sát hệ thống và triển khai liên tục giúp đội ngũ phần mềm phát hành ổn định hơn.', 'Tự động hóa hạ tầng, quan sát hệ thống và triển khai liên tục giúp đội ngũ phần mềm phát hành ổn định hơn. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/dien-toan-dam-may-thay-doi-phat-hanh-phan-mem.webp', 'published', NULL, '2026-11-25 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('5', '2', '7', 'Từ dữ liệu thô đến quyết định kinh doanh có giá trị', 'tu-du-lieu-tho-den-quyet-dinh-kinh-doanh', 'Một quy trình dữ liệu tốt cần bắt đầu từ chất lượng dữ liệu, cách đo lường và câu hỏi kinh doanh rõ ràng.', 'Một quy trình dữ liệu tốt cần bắt đầu từ chất lượng dữ liệu, cách đo lường và câu hỏi kinh doanh rõ ràng. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/tu-du-lieu-tho-den-quyet-dinh-kinh-doanh.webp', 'published', NULL, '2026-11-24 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('6', '2', '4', 'Thiết kế API dễ bảo trì cho sản phẩm phát triển nhanh', 'thiet-ke-api-de-bao-tri', 'Phiên bản API, validation, phân quyền và tài liệu nhất quán là nền tảng để sản phẩm mở rộng mà không tạo nợ kỹ thuật.', 'Phiên bản API, validation, phân quyền và tài liệu nhất quán là nền tảng để sản phẩm mở rộng mà không tạo nợ kỹ thuật. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/thiet-ke-api-de-bao-tri.webp', 'published', NULL, '2026-11-23 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('7', '2', '5', 'Những điểm cần kiểm tra khi chọn laptop cho lập trình viên', 'chon-laptop-cho-lap-trinh-vien', 'CPU, bộ nhớ, khả năng nâng cấp và thời lượng pin là các tiêu chí quan trọng hơn thông số quảng cáo đơn lẻ.', 'CPU, bộ nhớ, khả năng nâng cấp và thời lượng pin là các tiêu chí quan trọng hơn thông số quảng cáo đơn lẻ. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/chon-laptop-cho-lap-trinh-vien.webp', 'published', NULL, '2026-11-22 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('8', '2', '3', 'Thiết bị IoT và bài toán bảo mật ngay từ thiết kế', 'thiet-bi-iot-va-bao-mat-ngay-tu-thiet-ke', 'Quản lý danh tính thiết bị, cập nhật firmware và giới hạn quyền truy cập là ba lớp bảo vệ cần có trong hệ thống IoT.', 'Quản lý danh tính thiết bị, cập nhật firmware và giới hạn quyền truy cập là ba lớp bảo vệ cần có trong hệ thống IoT. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/thiet-bi-iot-va-bao-mat-ngay-tu-thiet-ke.webp', 'published', NULL, '2026-11-21 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('9', '2', '8', 'Startup công nghệ nên đo lường điều gì trước khi mở rộng', 'startup-cong-nghe-do-luong-truoc-khi-mo-rong', 'Tăng trưởng bền vững cần gắn với tỷ lệ giữ chân, chi phí thu hút khách hàng và giá trị sản phẩm mang lại.', 'Tăng trưởng bền vững cần gắn với tỷ lệ giữ chân, chi phí thu hút khách hàng và giá trị sản phẩm mang lại. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/startup-cong-nghe-do-luong-truoc-khi-mo-rong.webp', 'published', NULL, '2026-11-20 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('10', '2', '4', 'Mã nguồn mở giúp đội ngũ nhỏ tăng tốc như thế nào', 'ma-nguon-mo-giup-doi-ngu-nho-tang-toc', 'Sử dụng thư viện mở đúng cách giúp tiết kiệm thời gian, nhưng vẫn cần kiểm tra giấy phép, bảo mật và khả năng bảo trì.', 'Sử dụng thư viện mở đúng cách giúp tiết kiệm thời gian, nhưng vẫn cần kiểm tra giấy phép, bảo mật và khả năng bảo trì. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/ma-nguon-mo-giup-doi-ngu-nho-tang-toc.webp', 'published', NULL, '2026-11-19 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('11', '2', '9', 'Chuyển đổi số bắt đầu từ quy trình chứ không chỉ từ phần mềm', 'chuyen-doi-so-bat-dau-tu-quy-trinh', 'Công nghệ chỉ tạo ra giá trị khi giải quyết đúng điểm nghẽn và được người dùng nội bộ chấp nhận.', 'Công nghệ chỉ tạo ra giá trị khi giải quyết đúng điểm nghẽn và được người dùng nội bộ chấp nhận. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/chuyen-doi-so-bat-dau-tu-quy-trinh.webp', 'published', NULL, '2026-11-18 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('12', '2', '2', 'Ứng dụng AI có trách nhiệm trong tòa soạn số', 'ung-dung-ai-co-trach-nhiem-trong-toa-soan', 'AI có thể hỗ trợ phân loại và gợi ý nội dung, nhưng biên tập viên vẫn cần kiểm chứng nguồn và chịu trách nhiệm cuối cùng.', 'AI có thể hỗ trợ phân loại và gợi ý nội dung, nhưng biên tập viên vẫn cần kiểm chứng nguồn và chịu trách nhiệm cuối cùng. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/ung-dung-ai-co-trach-nhiem-trong-toa-soan.webp', 'published', NULL, '2026-11-17 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('13', '2', '6', 'DevOps và văn hóa cải tiến liên tục trong nhóm kỹ thuật', 'devops-va-van-hoa-cai-tien-lien-tuc', 'DevOps không chỉ là công cụ triển khai mà còn là cách phối hợp để phát hiện lỗi sớm và cải thiện liên tục.', 'DevOps không chỉ là công cụ triển khai mà còn là cách phối hợp để phát hiện lỗi sớm và cải thiện liên tục. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/devops-va-van-hoa-cai-tien-lien-tuc.webp', 'published', NULL, '2026-11-16 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('14', '2', '9', 'Tự động hóa báo cáo giúp doanh nghiệp tiết kiệm thời gian', 'tu-dong-hoa-bao-cao-doanh-nghiep', 'Chuẩn hóa dữ liệu đầu vào và thiết lập chỉ số rõ ràng giúp báo cáo tự động đáng tin cậy hơn.', 'Chuẩn hóa dữ liệu đầu vào và thiết lập chỉ số rõ ràng giúp báo cáo tự động đáng tin cậy hơn. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/tu-dong-hoa-bao-cao-doanh-nghiep.webp', 'published', NULL, '2026-11-15 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `status`, `rejection_reason`, `published_at`, `view_count`, `created_at`, `updated_at`, `deleted_at`) VALUES ('15', '2', '1', 'Xu hướng nghề nghiệp lập trình PHP trong sản phẩm web', 'xu-huong-nghe-nghiep-lap-trinh-php', 'Nền tảng PHP hiện đại yêu cầu lập trình viên hiểu cả kiến trúc, kiểm thử, bảo mật và vận hành sản phẩm.', 'Nền tảng PHP hiện đại yêu cầu lập trình viên hiểu cả kiến trúc, kiểm thử, bảo mật và vận hành sản phẩm. Bài viết cung cấp góc nhìn tổng quan và các gợi ý thực hành phù hợp cho độc giả BaoUT.', 'posts/thumbnails/xu-huong-nghe-nghiep-lap-trinh-php.webp', 'published', NULL, '2026-11-14 01:51:23', '0', '2026-11-29 05:05:35', '2026-11-29 05:05:35', NULL);
COMMIT;
