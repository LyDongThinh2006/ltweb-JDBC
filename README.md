# The SQL Gateway

Bài tập Murach 12-1 dùng Jakarta Servlet, JSP, JSTL và PostgreSQL qua JDBC Connection Pool. Mã Java, JSP, `web.xml` và SQL khởi tạo giữ nguyên theo [wbt-web-jdbc](https://github.com/thinguyen135/wbt-web-jdbc/tree/7574f2f).

## Chạy với Docker Compose

```bash
docker compose up --build -d
```

Mở `http://127.0.0.1:8080/` và chọn **Execute** để chạy câu `SELECT * FROM users` có sẵn.

| Kết nối | Host | Cổng | Tên đăng nhập | Mật khẩu | Database |
| --- | --- | --- | --- | --- | --- |
| PostgreSQL từ máy local | `127.0.0.1` | `5434` | `jdbc_user` | `jdbc-local` | `murach` |
| PostgreSQL từ Tomcat trong Compose | `db` | `5432` | `jdbc_user` | `jdbc-local` | `murach` |

Có thể đặt `APP_PORT`, `DB_PORT`, `DB_NAME`, `DB_USER` và `DB_PASSWORD` trong file `.env` ở thư mục dự án. PostgreSQL nạp `sql/murach.sql` khi tạo volume `pgdata` lần đầu. Nếu volume đã có dữ liệu, hãy cập nhật tài khoản trực tiếp trong PostgreSQL khi đổi thông tin đăng nhập.

## Chạy Tomcat ngoài Docker

Chạy PostgreSQL bằng `docker compose up -d db`. Dùng JDK 21 và Tomcat 10.1, đặt `postgresql-42.7.8.jar` vào thư mục `lib/` của Tomcat để JNDI tải được driver. Sau đó chạy `mvn package` và deploy `target/JDBC.war`. Với tên WAR mặc định, trang nằm ở `/JDBC/`.

Tomcat mặc định dùng database `murach` tại `127.0.0.1:5434` với `jdbc_user` / `jdbc-local`. Nếu dùng cấu hình khác, có thể đặt `-DDB_URL=...`, `-DDB_USER=...` và `-DDB_PASSWORD=...` trong VM options của Tomcat.

## Deploy lên Render

1. Push thư mục dự án lên repo GitHub đã kết nối với Render.
2. Trong Render, chọn **New → Blueprint** và chọn repo chứa `render.yaml`.
3. Điền `GATEWAY_PASSWORD` bằng mật khẩu riêng cho web, sau đó tạo Blueprint. Tên đăng nhập là `gateway`.
4. Khi deploy xong, mở URL `.onrender.com`, đăng nhập và chọn **Execute**.

Blueprint tạo Docker Web Service và Render Postgres cùng vùng Singapore, dùng thông tin kết nối nội bộ và cổng PostgreSQL `5432`. Tomcat lắng nghe trên `0.0.0.0` theo `PORT` của Render. Docker áp dụng cấu hình đăng nhập riêng cho bản Render và nạp dữ liệu mẫu khi database chưa có bảng `users`.

Blueprint dùng gói miễn phí. [Render Postgres Free hết hạn sau 30 ngày](https://render.com/docs/free#free-postgres).
