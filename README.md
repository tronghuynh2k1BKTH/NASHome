# NASHome — Kho Ảnh Gia Đình

Giải pháp lưu trữ ảnh/video cho gia đình, chạy trên ổ cứng rời (HDD) cắm vào máy Windows hoặc Mac sẵn có — **không cần mua thêm phần cứng NAS hay Raspberry Pi**.

## Cách hoạt động

- Cắm HDD vào máy, chạy 1 file để khởi động server: `Bat_Dau.bat` (Windows) hoặc `Bat_Dau.command` (Mac).
- Mọi thiết bị trong cùng mạng Wi-Fi ở nhà (điện thoại, máy tính, iPad) mở trình duyệt, vào 1 địa chỉ IP nội bộ để tải lên / xem / xoá ảnh.
- Máy tính chỉ cần bật khi dùng, không phải chạy 24/7 như server thật.
- Không cần tài khoản riêng cho từng người — dùng chung 1 mật khẩu.
- Không truy cập được từ bên ngoài Internet (chỉ trong mạng nhà — an toàn hơn, đơn giản hơn).

## Công nghệ dùng

[FileBrowser Quantum](https://filebrowserquantum.com) — phần mềm mã nguồn mở, miễn phí, chỉ gồm 1 file chạy duy nhất.

> Lưu ý: bản gốc "FileBrowser" (filebrowser/filebrowser) đã ngừng phát triển (archived) từ 09/2026 nên dự án này dùng bản kế thừa đang được phát triển tích cực là **FileBrowser Quantum**.

## Cài đặt nhanh

1. Tải bản đóng gói cho máy của bạn. FileBrowser Quantum đã có sẵn trong file zip.

   | Máy | File | Hướng dẫn chi tiết |
   |---|---|---|
   | Windows | [KhoAnhGiaDinh_v2.zip](KhoAnhGiaDinh_v2.zip) | [HUONG_DAN.txt](windows/HUONG_DAN.txt) |
   | Mac chip Apple (M1 trở lên) | [KhoAnhGiaDinh_macOS_AppleSilicon.zip](KhoAnhGiaDinh_macOS_AppleSilicon.zip) | [HUONG_DAN_macOS.txt](macos/HUONG_DAN_macOS.txt) |

2. Giải nén và chép nguyên thư mục `_App` vào ổ chứa ảnh, ví dụ `D:\_App`. Không đổi tên thư mục này.
3. Mở `config.template.yaml`, đổi `CHANGE_ME` ở dòng `adminPassword` thành mật khẩu riêng. **Đừng bỏ qua bước này**, vì mật khẩu mặc định ai cũng đọc được trong repo.
4. Chạy `Bat_Dau.bat` (Windows) hoặc `Bat_Dau.command` (Mac). Khi thấy dòng "Running at" là đã xong.
5. Trên máy đang chạy server: mở `http://localhost:8080`. Trên thiết bị khác cùng Wi-Fi: mở `http://<IP-của-máy>:8080`.

Ứng dụng tự nhận diện ổ đĩa mỗi lần chạy và tạo lại `config.yaml`. Vì vậy, hãy sửa `config.template.yaml`, không sửa `config.yaml`.

## Cấu trúc repo

| Đường dẫn | Mục đích |
|---|---|
| `KhoAnhGiaDinh_v2.zip`, `KhoAnhGiaDinh_macOS_AppleSilicon.zip` | Bản đóng gói đầy đủ, tải về là chạy được |
| `windows/`, `macos/` | Mã nguồn script, cấu hình mẫu và hướng dẫn có trong hai file zip |

## Ghi chú bảo mật

- Server chỉ nên mở trong mạng Wi-Fi nội bộ, không mở ra Internet.
- Đổi mật khẩu mặc định trong `config.yaml` trước khi dùng thật; không commit mật khẩu thật lên repo public.
- Windows Firewall cần ở chế độ mạng **Private** (không phải Public) để các thiết bị khác trong nhà truy cập được.

## Giới hạn đã biết

- Trên một số trình duyệt di động (đặc biệt trình duyệt trong app như Zalo/Messenger), không chọn được nhiều ảnh cùng lúc khi tải lên — dùng trình duyệt gốc (Safari/Chrome) hoặc tải từng ảnh.
- Địa chỉ IP máy Windows có thể đổi sau khi khởi động lại router — nên đặt DHCP reservation trên router để cố định IP.
