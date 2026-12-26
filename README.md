# Kai Library 📚

Web đọc sách cho những cuốn viết bằng **Kai Notebook**. Giao diện đọc như sách thật: chia thành **từng trang A4 đều nhau**, nền caro, mục lục (chương + heading), chuyển chương, **zoom**, **xuất PDF**, công thức **LaTeX**, sáng/tối. Chạy local, hoặc deploy miễn phí lên **Vercel** để chia sẻ link cho người khác đọc. Đây là **trang tĩnh thuần** — không cần build gì cả.

## Chạy local (xem thử trên máy)

Nháy đúp **`Mở thư viện.bat`** (cần Chrome/Edge + Python). Web mở ở `http://localhost:8788`.

## Thêm sách vào thư viện

1. Mở **Kai Notebook**, viết sách.
2. Bấm **⬆ Thư viện** → chọn folder `D:\Tools\kai-library` (chỉ lần đầu).
   - App sẽ ghi sách vào `books/<tên-sách>/` và cập nhật `books/library.json`.
3. Deploy lên Vercel (xem bên dưới).

## Deploy lên Vercel — Cách 1: nối GitHub (khuyên dùng)

> Mỗi lần push là Vercel **tự deploy lại**. Hợp với việc bạn/bạn bè thêm sách dần.

**Lần đầu (làm 1 lần):**
1. Tạo repo mới trên GitHub (ví dụ `kai-library`), để **Public**, không thêm file gì.
2. Mở terminal tại `D:\Tools\kai-library`, chạy (thay `TEN-GITHUB`):
   ```powershell
   git init
   git add -A
   git commit -m "Khởi tạo thư viện"
   git branch -M main
   git remote add origin https://github.com/TEN-GITHUB/kai-library.git
   git push -u origin main
   ```
3. Vào **vercel.com** → đăng nhập bằng GitHub → **Add New… → Project** → chọn repo `kai-library` → **Import**.
4. Ở màn hình cấu hình, để **mặc định** là được (Framework Preset: **Other**, Build Command / Output Directory: **để trống**) → bấm **Deploy**.
5. Xong! Link đọc sách là `https://kai-library-xxx.vercel.app` (đổi tên được trong Settings → Domains).

**Những lần sau:** đẩy sách từ Kai Notebook → chạy **`push.bat`** → Vercel tự build lại trong ~30 giây.

Bạn bè muốn góp sách: thêm họ làm **collaborator** trên GitHub, họ clone repo, thêm sách vào `books/` rồi push — Vercel tự cập nhật.

## Deploy lên Vercel — Cách 2: dùng CLI (không cần GitHub)

```powershell
npm i -g vercel        # cài 1 lần (cần Node.js)
cd D:\Tools\kai-library
vercel                 # lần đầu: đăng nhập, trả lời mặc định, directory = ./
vercel --prod          # publish bản chính thức, in ra link
```

Những lần sau chỉ cần chạy lại **`vercel --prod`** mỗi khi thêm sách.

## Cấu trúc

```
kai-library/
├─ index.html        # kệ sách
├─ reader.html       # trang đọc 1 cuốn (?book=slug)
├─ css/ js/ lib/
├─ books/
│  ├─ library.json   # danh sách sách
│  └─ <slug>/book.json, c*.md, images/
├─ Mở thư viện.bat   # chạy local
└─ push.bat          # đẩy lên GitHub
```

Mỗi cuốn là một folder trong `books/` với `book.json` (thông tin + thứ tự chương), các file chương `.md`, và `images/`. Định dạng giống hệt folder sách bên Kai Notebook nên đẩy qua là đọc được ngay.
