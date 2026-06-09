# 9router ChatGPT/Codex Importer

Tool import file token ChatGPT/Codex `.json` hoặc `.zip` vào database của 9router.

## Yêu cầu

- Máy đã cài 9router.
- Có Node.js 18 trở lên. Nếu dùng 9router thì thường đã có sẵn Node đi kèm.
- File đầu vào là `.json`, `.zip`, hoặc thư mục chứa các file đó.

## Chạy bằng GUI

Cách dễ nhất: clone source về máy, sau đó chạy GUI.

```powershell
git clone https://github.com/howto5y/import-codex
cd import-codex
```

Chạy GUI:

```powershell
.\gui.cmd
```

Sau khi chạy, trình duyệt sẽ mở giao diện import.

Các bước dùng:

1. Kéo thả file `.json`, `.zip`, hoặc cả thư mục vào giao diện.
2. Bấm **Kiểm tra token** nếu muốn xem trước.
3. Tắt 9router nếu đang chạy.
4. Bấm **Import vào 9router** để ghi vào database.

Lưu ý: bước tự động xoá account lỗi khi import hiện đang được tạm tắt. Nếu cần xoá thủ công, dùng nút **Xóa acc lỗi** trong GUI.

## Chạy bằng CLI

Import thư mục `tokens` mặc định:

```powershell
.\import.cmd --force-stop
```

Hoặc chạy trực tiếp bằng Node:

```powershell
node .\import.js .\tokens --force-stop
```

Import một file cụ thể:

```powershell
node .\import.js D:\codex\acc1.json --force-stop
```

Import một file ZIP:

```powershell
node .\import.js "C:\Users\Admin\Downloads\accounts.zip" --force-stop
```

Chỉ kiểm tra, không ghi database:

```powershell
node .\import.js .\tokens --list
```

## Các tuỳ chọn hay dùng

```text
--force-stop            Dừng 9router trước khi ghi DB, sau đó khởi động lại
--list, --dry           Chỉ kiểm tra file, không ghi DB
--no-restart            Ghi DB nhưng không khởi động lại 9router
--no-configure-codex    Không tự ghi cấu hình Codex CLI
--db <path>             Chỉ định file data.sqlite hoặc db.json khác
--url <baseUrl>         Chỉ định URL 9router, mặc định http://127.0.0.1:20128
--cleanup-failed        Xoá account Codex lỗi thủ công
```

Ví dụ xoá account lỗi thủ công:

```powershell
node .\import.js --cleanup-failed --force-stop
```

## Sau khi import

Mở dashboard 9router, vào mục **Providers** để kiểm tra account Codex/ChatGPT mới.

Tool cũng tự cấu hình Codex CLI qua `~/.codex/config.toml` và `~/.codex/auth.json`, trừ khi chạy với `--no-configure-codex`.


## Nguồn

- GitHub: [hungiui999/import-codex](https://github.com/hungiui999/import-codex)
