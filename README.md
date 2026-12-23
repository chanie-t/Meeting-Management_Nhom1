# Meeting Management - Nhóm 1

Website quản lý cuộc họp, viết bằng Java Spring Boot theo mô hình MVC.

## Công cụ cần cài

- JDK 21
- Git
- VS Code (kèm Extension Pack for Java) hoặc IntelliJ IDEA

Không cần cài Maven, dự án có sẵn Maven Wrapper.

## Cài đặt

```bash
git clone https://github.com/chanie-t/Meeting-Management_Nhom1.git
cd Meeting-Management_Nhom1
```

Sao chép `.env.example` thành `.env` và điền giá trị Technical Leader đã gửi. Không đưa file `.env` lên GitHub.

## Cách chạy

Windows:

```bash
.\mvnw.cmd spring-boot:run
```

macOS hoặc Linux:

```bash
sh mvnw spring-boot:run
```

Mở trình duyệt tại http://localhost:8080. Nhấn `Ctrl + C` để dừng.

## Cấu trúc thư mục

```
src/main/java/com/nhom1/meeting/
├── controller/    Controller: nhận yêu cầu, chọn trang trả về
├── service/       Xử lý nghiệp vụ
├── repository/    Truy cập database
└── model/         Model: các lớp dữ liệu
src/main/resources/
├── templates/     View: trang HTML (Thymeleaf)
└── static/        CSS, JavaScript, hình ảnh
```

## Quy ước làm việc

Không push thẳng lên `main` và `develop`. Mọi thay đổi đi qua Pull Request.

| Nhánh | Tách từ | Merge vào | Tên mẫu |
|---|---|---|---|
| main | – | – | `main` |
| develop | main | main | `develop` |
| Chức năng mới | develop | develop | `feature/12-dang-nhap` |
| Sửa lỗi thường | develop | develop | `bugfix/20-loi-tinh-tong` |
| Sửa lỗi gấp | main | main, rồi đồng bộ về develop | `hotfix/31-khong-dang-nhap-duoc` |

Tên nhánh viết thường, không dấu, nối bằng dấu gạch ngang. Con số là mã Issue trên GitHub. Mỗi nhánh chỉ làm một Issue.

Commit viết theo mẫu `loại: mô tả ngắn`, ví dụ `feat: thêm form đăng nhập`. Các loại: `feat`, `fix`, `refactor`, `style`, `docs`, `chore`.
