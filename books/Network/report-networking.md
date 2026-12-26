# Intro

Mạng máy tính cho phép hai máy tính giao tiếp với nhau, có nhiều loại topologies (mesh/tree/star), mediums (ethernet/fiber/coax/wireless) , protocols (TCP/UDP/IPX.

## Sơ đồ tổng quát

<img src="images/pasted-20261226161049.png" alt="" style="width:483.4px;">URL vs FQDN \*(Uniform Resource Locator vs Fully Qualified Domain Name)\* 

\-  (vd. [www.hackthebox.eu\\](http://www.hackthebox.eu%5C%60)): chỉ xác định máy chủ nào — như địa chỉ "tòa nhà". - \*\*URL\*\* (vd. \`[https://www.hackthebox.eu/example?floor=2\\\`](https://www.hackthebox.eu/example?floor=2%5C%60)): gồm FQDN, cộng thêm giao thức, đường dẫn và tham số - chỉ đúng trang cần xem trong máy đó. Khác biệt: FQDN dùng để tìm địa chỉ IP của máy chủ; URL cho biết cả máy chủ lẫn nội dung cần lấy. ... - \_Router\_ (bộ địng tuyến) là thiết bị chuyển tiếp gói tin giữa các mạng. - \_default gateway\_ (cổng mặc định) là địa chỉ IP của router đó (vd. `192.168.1.1`) mà máy dùng để gửi gói tin ra ngoài mạng nhà. - \_ISP\_ (nhà mạng) là công ty cung cấp Internet và IP công cộng cho nhà bạn, đồng thời thường cung cấp \_DNS resolver. - \_DNS resolver\_ (máy chủ DNS) tra FQDN ra \_IP address\_ (vd. \`[www.hackthebox.eu\\\`](http://www.hackthebox.eu%5C%60) → \`203.0.113.20\`) - còn IP address là địa chỉ logic của thiết bị trên mạng, không phải vị trí địa lý.

# Network Types

phân loại mạng chủ yếu theo phạm vi địa chỉ và cộng thêm VPN - mạng không theo khainrg cách mà kết nối ảo.

## phân loại

| Loại | Phạm vi | Cách kết nối / Hạ tầng | Ví dụ |
| --- | --- | --- | --- |
| PAN (mạng cá nhân) | Vài mét quanh một người | Nối các thiết bị cá nhân bằng cáp, kiểu tạm thời (*ad hoc*) | Điện thoại nối với laptop để chép dữ liệu |
| WPAN (mạng cá nhân không dây) | Vài mét quanh một người | Không dây qua Bluetooth (gọi là *Piconet*) hoặc Wireless USB; dùng trong IoT tốc độ thấp | Tai nghe Bluetooth; đèn thông minh dùng ZigBee, Z-Wave |
| LAN (mạng nội bộ) | Nhà, văn phòng, một tòa nhà | Thường dùng IP private RFC 1918 (`192.168.0.0/16`, `10.0.0.0/8`, `172.16.0.0/12`) | Mạng nhà bạn `192.168.1.0/24` |
| WLAN (mạng Wi-Fi nội bộ) | Như LAN | LAN nhưng kết nối qua Wi-Fi thay cho cáp | Cùng mạng nhà, truy cập bằng Wi-Fi |
| MAN (mạng đô thị) | Một thành phố, nhiều LAN gần nhau | Đường thuê riêng (*leased lines*), router hiệu năng cao, cáp quang; tốc độ cao tương đương LAN | Các chi nhánh công ty trong cùng thành phố |
| WAN (mạng diện rộng) | Nhiều LAN trên diện rộng | Dùng giao thức định tuyến WAN như BGP; IP không thuộc RFC 1918 | Internet; WAN nội bộ (*intranet*) của công ty lớn |
| GAN (mạng toàn cầu) | Toàn thế giới | Hạ tầng cáp quang của các WAN, nối bằng cáp quang dưới biển hoặc vệ tinh | Internet; mạng riêng của công ty đa quốc gia nối qua nhiều WAN |
| **VPN — Virtual Private Network (mạng riêng ảo)** |  |  |  |
| Hãy hình dung Internet là đường công cộng, còn VPN là đường hầm riêng. Nhờ đường hầm này, ta dùng mạng ở xa mà cảm giác như đang ngồi ngay trong mạng đó. |  |  |  |

-   **Site-to-Site VPN:** nối hai văn phòng của công ty bằng hai router qua Internet.
-   **Remote Access VPN:** nối máy tính cá nhân tới mạng đích, máy tự tạo một card mạng ảo (*TUN adapter*). Ví dụ: OpenVPN để vào lab HTB.
-   **SSL VPN:** chạy ngay trong trình duyệt, không cần cài thêm. Ví dụ: HTB Pwnbox.

**Split-Tunnel**  
Khi bật VPN của HTB, chỉ traffic tới lab mới đi qua hầm VPN, còn lại đi đường thường:

```
Máy bạn → 10.10.10.0/24 (lab HTB) → qua VPN
Máy bạn → Google, Facebook       → qua router nhà
```