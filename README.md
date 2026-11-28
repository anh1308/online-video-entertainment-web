# 🎬 Online Video Entertainment Website (Website Giải trí Trực tuyến)

Hệ thống website giải trí xem video trực tuyến được xây dựng theo mô hình kiến trúc **MVC** sử dụng nền tảng **Java Web (JSP/Servlet)**, **JPA/Hibernate**, **SQL Server** và **Bootstrap 5**. Dự án cung cấp trải nghiệm xem video mượt mà cho người dùng cùng hệ thống quản trị nội dung toàn diện dành cho quản trị viên.

---

## 🚀 Tính năng chính

### 👤 Dành cho Người dùng (User)
* **Tài khoản & Bảo mật:** Đăng ký, đăng nhập, cập nhật thông tin cá nhân và đổi mật khẩu.
* **Khám phá Video:** Xem danh sách video nổi bật, xem chi tiết video, lưu lịch sử video đã xem.
* **Tương tác xã hội:** Nhấn thích (Like), bỏ thích (Unlike) và chia sẻ video (Share) qua email cho bạn bè.

### 🛡️ Dành cho Quản trị viên (Admin)
* **Phân quyền truy cập:** Kiểm soát quyền truy cập trang quản trị nghiêm ngặt thông qua **Servlet Filter**.
* **Quản lý Video:** Thêm mới, chỉnh sửa thông tin, ẩn/hiện hoặc xóa video (hỗ trợ upload hình ảnh poster và đường dẫn video).
* **Quản lý Người dùng:** Theo dõi danh sách tài khoản, phân quyền Admin/User và cập nhật thông tin người dùng.
* **Thống kê & Báo cáo:** Thống kê lượt yêu thích theo từng video, danh sách người dùng đã thích và danh sách chia sẻ video.

---

## 🛠️ Công nghệ sử dụng

* **Backend:** Java Core, JSP / Servlet, JSTL
* **ORM & Database:** JPA / Hibernate, Microsoft SQL Server
* **Frontend:** HTML5, CSS3, JavaScript, Bootstrap 5
* **Server & Build Tool:** Apache Tomcat 10+, Maven

---

## 📂 Cấu trúc thư mục dự án

```text
online-video-entertainment-web/
├── resources/META-INF/
│   └── persistence.xml        # Cấu hình kết nối JPA/Hibernate với SQL Server
├── src/main/
│   ├── java/com/...           # Source code Java (Controller, DAO, Entity, Filter, Utils)
│   └── webapp/                # Giao diện người dùng (JSP, CSS, JS, Images, Videos)
├── migration.sql              # Script khởi tạo cơ sở dữ liệu mẫu
└── pom.xml                    # Quản lý thư viện phụ thuộc Maven
