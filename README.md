# NASHome — Kho Ảnh Gia Đình

Giải pháp lưu trữ ảnh/video cho gia đình, chạy trên ổ cứng rời (HDD) cắm vào máy tính Windows sẵn có — **không cần mua thêm phần cứng NAS hay Raspberry Pi**.

## Cách hoạt động

- Cắm HDD vào máy Windows, chạy 1 file `.bat` để khởi động server.
- Mọi thiết bị trong cùng mạng Wi-Fi ở nhà (điện thoại, máy tính, iPad) mở trình duyệt, vào 1 địa chỉ IP nội bộ để tải lên / xem / xoá ảnh.
- Máy Windows chỉ cần bật khi dùng, không phải chạy 24/7 như server thật.
- Không cần tài khoản riêng cho từng người — dùng chung 1 mật khẩu.
- Không truy cập được từ bên ngoài Internet (chỉ trong mạng nhà — an toàn hơn, đơn giản hơn).

## Công nghệ dùng

[FileBrowser Quantum](https://filebrowserquantum.com) — phần mềm mã nguồn mở, miễn phí, 1 file `.exe` duy nhất.

> Lưu ý: bản gốc "FileBrowser" (filebrowser/filebrowser) đã ngừng phát triển (archived) từ 09/2026 nên dự án này dùng bản kế thừa đang được phát triển tích cực là **FileBrowser Quantum**.

## Cài đặt nhanh

1. Tải `filebrowser.exe` (Windows) từ [trang release chính thức](https://github.com/gtsteffaniak/filebrowser/releases) — bản `v1.5.2-stable`.
2. Đặt file này cùng thư mục với `config.yaml` và `Bat_Dau.bat` trong repo này.
3. Copy cả thư mục vào ổ chứa ảnh (ví dụ `D:\_App`), sửa `config.yaml`:
   - `adminPassword`: đặt mật khẩu riêng của bạn.
   - `path`: đường dẫn ổ/thư mục thật chứa ảnh.
4. Chạy `Bat_Dau.bat`. Khi thấy dòng "Running at" là đã xong.
5. Trên máy Windows: `http://localhost:8080`. Trên thiết bị khác cùng Wi-Fi: `http://<IP-máy-Windows>:8080`.

Chi tiết đầy đủ (kể cả cách đặt IP tĩnh, mở Windows Firewall đúng cách): xem `HUONG_DAN.txt`.

## Cấu trúc repo

| File | Mục đích |
|---|---|
| `config.yaml` | Cấu hình server (cổng, đường dẫn ổ đĩa, mật khẩu, thư mục ẩn) |
| `Bat_Dau.bat` | Script khởi động server trên Windows |
| `HUONG_DAN.txt` | Hướng dẫn chi tiết bằng tiếng Việt (cài đặt, IP tĩnh, firewall, xử lý sự cố) |
| `.gitignore` | Loại trừ file thực thi và dữ liệu (không commit `filebrowser.exe`, database) |

`filebrowser.exe` **không** có trong repo — tự tải theo hướng dẫn ở trên.

## Ghi chú bảo mật

- Server chỉ nên mở trong mạng Wi-Fi nội bộ, không mở ra Internet.
- Đổi mật khẩu mặc định trong `config.yaml` trước khi dùng thật; không commit mật khẩu thật lên repo public.
- Windows Firewall cần ở chế độ mạng **Private** (không phải Public) để các thiết bị khác trong nhà truy cập được.

## Giới hạn đã biết

- Trên một số trình duyệt di động (đặc biệt trình duyệt trong app như Zalo/Messenger), không chọn được nhiều ảnh cùng lúc khi tải lên — dùng trình duyệt gốc (Safari/Chrome) hoặc tải từng ảnh.
- Địa chỉ IP máy Windows có thể đổi sau khi khởi động lại router — nên đặt DHCP reservation trên router để cố định IP.
