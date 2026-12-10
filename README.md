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

Có thể đặt `APP_PORT`, `DB_PORT`, `POSTGRES_DB`, `POSTGRES_USER` và `POSTGRES_PASSWORD` trong file `.env` ở thư mục dự án. Trong Compose, `DB_PORT` là cổng PostgreSQL trên máy local. PostgreSQL nạp `sql/murach.sql` khi tạo volume `pgdata` lần đầu. Nếu volume đã có dữ liệu, hãy cập nhật tài khoản trực tiếp trong PostgreSQL khi đổi thông tin đăng nhập.

## Chạy Tomcat ngoài Docker

Chạy PostgreSQL bằng `docker compose up -d db`. Dùng JDK 21 và Tomcat 10.1, đặt `postgresql-42.7.8.jar` vào thư mục `lib/` của Tomcat để JNDI tải được driver. Sau đó chạy `mvn package` và deploy `target/JDBC.war`. Với tên WAR mặc định, trang nằm ở `/JDBC/`.

Tomcat mặc định dùng database `murach` tại `127.0.0.1:5434` với `jdbc_user` / `jdbc-local`. Nếu dùng cấu hình khác, có thể đặt `-DDB_URL=...`, `-DDB_USER=...` và `-DDB_PASSWORD=...` trong VM options của Tomcat.

## Deploy lên Render

Tạo **Web Service** với runtime **Docker**, trỏ tới repo chứa `Dockerfile` và nhập các biến môi trường sau. Lấy host và thông tin đăng nhập từ PostgreSQL của bạn.

```dotenv
DB_HOST=YOUR_INTERNAL_HOST
DB_PORT=5432
POSTGRES_DB=sql_connection
POSTGRES_USER=university-user
POSTGRES_PASSWORD=YOUR_DATABASE_PASSWORD
PORT=8080
```

Có thể đặt `DB_SSLMODE=require` nếu cần bắt buộc TLS. Khi bỏ biến này, chế độ mặc định là `prefer`. Ứng dụng nạp dữ liệu mẫu nếu database chưa có bảng `users`.

Trang web mở trực tiếp và thực thi SQL với quyền của `POSTGRES_USER`. Nếu URL công khai, bất kỳ ai có URL cũng có thể chạy SQL. Chỉ dùng database thực hành riêng cho bài này.
