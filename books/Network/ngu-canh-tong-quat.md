# Ngữ cảnh tổng quát cho AI: Module "Introduction to Networking" (HTB Academy)

> **Dành cho AI:** đọc file này trước để hiểu cả khóa học, rồi mở file `ngu-canh-muc-XX-….md` nếu cần chi tiết của một mục.

## 1\. Độ tin cậy của thông tin

| Phần | Nguồn | Mức tin cậy |
| --- | --- | --- |
| Mục 2, 3 và tên các mục học | Trang giới thiệu công khai của HTB (xem ngày 26/12/2026) | Đúng theo nguồn |
| Nội dung mục học số 1 | PDF của người học | Đúng theo nguồn |
| "Kiến thức cần nắm" của mục 2–21 | Kiến thức mạng phổ thông do AI viết | **Không phải nội dung bài HTB** |
| Mối liên hệ với kế hoạch 5G, lộ trình ôn | AI đề xuất | Tham khảo |

Nội dung bên trong các mục 2–21 chưa được đọc vì cần đăng nhập. Đừng nói "bài học viết rằng…" với những mục này, trừ khi người học cung cấp nội dung.

## 2\. Thông tin module

| Mục | Giá trị |
| --- | --- |
| Tên | Introduction to Networking (bản dịch: Giới thiệu về Mạng máy tính) |
| Liên kết của người học | [https://academy.hackthebox.com/app/module/34](https://academy.hackthebox.com/app/module/34) (cần đăng nhập) |
| Trang công khai | [https://academy.hackthebox.com/course/preview/introduction-to-networking](https://academy.hackthebox.com/course/preview/introduction-to-networking) |
| Cấp độ / nhóm | Fundamental / General |
| Tác giả | Cry0l1t3; đồng tác giả ippsec |
| Số mục | 21 |
| Cách học | Không giới hạn thời gian, dừng và học tiếp lúc nào cũng được; phải hoàn thành mọi mục mới được tính là xong module |

Module có mặt trong nhiều lộ trình của HTB, gồm Information Security Foundations, SOC Analyst Prerequisites, Junior Cybersecurity Analyst và các lộ trình luyện thi CREST.

## 3\. Mục tiêu của module

Giúp người học hiểu mạng được tổ chức thế nào và các máy giao tiếp qua giao thức ra sao, làm nền cho bảo mật. Các chủ đề được nêu:

-   Cấu trúc và thiết kế của Internet
-   Các loại topology
-   Vai trò của proxy
-   Các mô hình giao tiếp, khác biệt giữa OSI và TCP/IP
-   Đánh địa chỉ IPv4 và IPv6

## 4\. Bản đồ 21 mục

Cách chia thành 5 nhóm là của file này, không phải của HTB. Cột "Kiến thức cần nắm" là kiến thức phổ thông, xem lưu ý ở phần 1.

### Nhóm A: Bức tranh chung

| # | Mục | Kiến thức cần nắm |
| --- | --- | --- |
| 1 | Networking Overview | Mạng phẳng và mạng phân đoạn, ISP, DNS, DMZ. |
| 2 | Network Types | LAN, WLAN, WAN, VPN: khác nhau về phạm vi và cách kết nối |
| 3 | Networking Topologies | Point-to-point, bus, star, ring, mesh, tree, hybrid. Phân biệt topology vật lý và logic |
| 4 | Proxies | Forward proxy đại diện cho client; reverse proxy đại diện cho server; transparent proxy client không nhận biết. VPN không phải là proxy |

### Nhóm B: Mô hình phân tầng

| # | Mục | Kiến thức cần nắm |
| --- | --- | --- |
| 5 | Networking Models | Vì sao chia tầng; đóng gói (encapsulation) và mở gói |
| 6 | The OSI Model | 7 tầng, vai trò và đơn vị dữ liệu từng tầng |
| 7 | The TCP/IP Model | 4 tầng, tương ứng với OSI |

```
OSI                          TCP/IP            Ví dụ
7 Application  ┐
6 Presentation ├──────────── Application       HTTP, DNS, SSH
5 Session      ┘
4 Transport    ───────────── Transport         TCP, UDP
3 Network      ───────────── Internet          IP, ICMP
2 Data Link    ┐
1 Physical     ┴──────────── Link              Ethernet, Wi-Fi
```

### Nhóm C: Địa chỉ

| # | Mục | Kiến thức cần nắm |
| --- | --- | --- |
| 8 | Network Layer | Định địa chỉ logic và định tuyến qua nhiều mạng |
| 9 | IPv4 Addresses | 32 bit; phần network và host; dải private; network, broadcast, gateway |
| 10 | Subnetting | CIDR; tính dải địa chỉ, số host; chia mạng thành mạng nhỏ hơn |
| 11 | MAC Addresses | 48 bit; 24 bit đầu thường chỉ nhà sản xuất (OUI); ARP nối IPv4 với MAC |
| 12 | IPv6 Addresses | 128 bit; cách viết rút gọn; link-local `fe80::/10`; không có broadcast |

### Nhóm D: Thuật ngữ, giao thức và loại mạng

| # | Mục | Kiến thức cần nắm |
| --- | --- | --- |
| 13 | Networking Key Terminology | Tên và chức năng các giao thức thường gặp |
| 14 | Common Protocols | Cổng phổ biến; giao thức chạy trên TCP hay UDP |
| 15 | Wireless Networks | Access point, SSID; WPA2/WPA3 an toàn hơn WEP |
| 16 | Virtual Private Networks | Tunnel mã hóa qua mạng công cộng; IPsec (AH, ESP), cổng UDP 500/4500 |
| 17 | Vendor Specific Information | Thiết bị và khái niệm riêng của hãng; VLAN chuẩn IEEE 802.1Q |

### Nhóm E: Kết nối và bảo vệ

| # | Mục | Kiến thức cần nắm |
| --- | --- | --- |
| 18 | Key Exchange Mechanisms | Diffie-Hellman, RSA, ECDH: thống nhất khóa qua kênh không an toàn |
| 19 | Authentication Protocols | Kerberos, TLS, SSH, EAP…: chứng minh danh tính |
| 20 | TCP/UDP Connections | Bắt tay 3 bước SYN, SYN-ACK, ACK; UDP không thiết lập kết nối |
| 21 | Cryptography | Mã hóa đối xứng (AES) và bất đối xứng (RSA) |

## 5\. Mạch kiến thức xuyên suốt

Ví dụ một lần mở trang web, nối hầu hết các mục với nhau:

1.  Trình duyệt lấy tên máy từ URL và hỏi **DNS** để có IP (mục 1, 14).
2.  Máy so IP đích với **subnet** của mình: cùng mạng thì gửi thẳng, khác mạng thì gửi tới gateway (mục 9, 10).
3.  Với IPv4, máy dùng **ARP** để tìm **MAC** của chặng kế tiếp (mục 11).
4.  Thiết lập kết nối **TCP** bằng bắt tay 3 bước (mục 20). HTTP/3 là ngoại lệ, vì chạy trên UDP.
5.  **TLS** xác thực server và thống nhất khóa (mục 18, 19), rồi dữ liệu được **mã hóa** (mục 21).
6.  Dữ liệu được **đóng gói** qua từng tầng khi gửi và mở gói khi nhận (mục 5–7).

Khi giải thích một mục, hãy chỉ ra nó nằm ở bước nào trong chuỗi này.

## 6\. Người học

-   Sinh viên Kỹ thuật Điện tử – Viễn thông; đã có lý thuyết mạng cơ bản, đang bắt đầu thực hành Linux.
-   Trao đổi bằng tiếng Việt, giữ thuật ngữ tiếng Anh.
-   Đọc HTB qua bản dịch tự động của trình duyệt nên dễ gặp thuật ngữ dịch sai, ví dụ *pivot* thành "xoay trục", *gateway* thành "cổng" (dễ nhầm với *port*).
-   Tiến độ đã biết: có tài liệu của mục 1. Hãy hỏi lại người học để biết tiến độ hiện tại.

## 7\. Liên hệ với kế hoạch 5G

Người học còn có kế hoạch 14 ngày ở `../../linux-5g-core/plan-linux-mạng-5g-core.md`.

| Mục HTB | Dùng ở kế hoạch 5G |
| --- | --- |
| 9, 10, 11 | Ngày 3–4: IP tĩnh, bảng định tuyến, NAT, bắt gói tin |
| 3, 17 | Ngày 5–7: dựng topology trên Mininet hoặc EVE-NG |
| 5, 6, 7 | Ngày 8–9: hiểu GTP-U, tức gói IP của thuê bao nằm trong gói UDP/IP khác |
| 14, 20 | Ngày 12–14: đọc bản tin trên Wireshark. NGAP chạy trên SCTP, không phải TCP hay UDP |
| 18, 19, 21 | Ngày 14: hiểu phần xác thực thuê bao khi đăng ký mạng |

**Đề xuất:** học kỹ mục 5–12 trước Ngày 3 của kế hoạch 5G. Mục 10 (Subnetting) cần luyện tính nhiều nhất.

## 8\. Hướng dẫn cho AI khi hỗ trợ

-   Bắt đầu bằng ý chính và một ví dụ, sau đó mới tới chi tiết.
-   Bài tính subnet: trình bày từng bước và để người học thử trước.
-   Nếu người học hỏi câu hỏi có tính điểm trên HTB, hãy gợi ý cách tìm thay vì chỉ đưa đáp án.
-   Khi được gửi nội dung mục mới, tạo file `ngu-canh-muc-XX-ten-muc.md` theo cấu trúc: *thông tin nguồn, ý chính, chi tiết, lỗi dịch, chỗ đơn giản hóa, thuật ngữ, câu hỏi tự kiểm tra*. Diễn đạt lại, không chép nguyên văn bài học.
-   Kỹ thuật tấn công chỉ dùng trong lab hoặc trên hệ thống đã được cho phép.

## 9\. Trạng thái tài liệu

| Mục | File ngữ cảnh |
| --- | --- |
| 1–21 | Chưa có |