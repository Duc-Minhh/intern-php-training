using System;
using System.Collections.Generic;
using System.Web;

namespace BTL2
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            List<TaiKhoan> dsTaiKhoan = new List<TaiKhoan>();
            Application["DanhSachTaiKhoan"] = dsTaiKhoan;

            List<SanPham> dsSanPham = new List<SanPham>
            {
                new SanPham
                {
                    MaSP = 1,
                    TenSP = "iPhone 16 Pro Max",
                    ThuongHieu = "Apple",
                    MoTaNgan = "256GB · Chính hãng VN/A",
                    MauSac = "Titan Sa Mạc",
                    DungLuong = "256GB",
                    Gia = 33990000m,
                    HinhAnh = "Images/iphone16promax.jpg",
                    MoTa = "Thiết kế titan cao cấp, chip A18 Pro mạnh mẽ và hệ thống camera chuyên nghiệp.",
                    ThongSo = new List<string> { "Màn hình Super Retina XDR 6.9 inch", "Chip Apple A18 Pro", "Camera chính Fusion 48MP", "Pin xem video đến 33 giờ" }
                },
                new SanPham
                {
                    MaSP = 2,
                    TenSP = "Samsung Galaxy S25 Ultra",
                    ThuongHieu = "Samsung",
                    MoTaNgan = "256GB · Snapdragon 8 Elite",
                    MauSac = "Titan Xám",
                    DungLuong = "256GB",
                    Gia = 29990000m,
                    HinhAnh = "Images/s25ultra.jpg",
                    MoTa = "Khung viền titan bền bỉ, tích hợp bút S Pen tiện lợi cùng sức mạnh Galaxy AI.",
                    ThongSo = new List<string> { "Màn hình Dynamic AMOLED 2X 6.8 inch", "Snapdragon 8 Elite", "Camera 200MP zoom quang 100x", "Pin 5000mAh" }
                },
                new SanPham
                {
                    MaSP = 3,
                    TenSP = "iPhone 15",
                    ThuongHieu = "Apple",
                    MoTaNgan = "128GB · Chính hãng VN/A",
                    MauSac = "Đen",
                    DungLuong = "128GB",
                    Gia = 18490000m,
                    HinhAnh = "Images/iphone15.jpg",
                    MoTa = "Mặt lưng kính pha màu, Dynamic Island thông minh và cổng kết nối USB-C hiện đại.",
                    ThongSo = new List<string> { "Màn hình 6.1 inch", "Chip Apple A16 Bionic", "Camera chính 48MP", "Cổng USB-C" }
                },
                new SanPham
                {
                    MaSP = 4,
                    TenSP = "Google Pixel 9 Pro",
                    ThuongHieu = "Google",
                    MoTaNgan = "256GB · Gemini AI",
                    MauSac = "Đen Thạch Anh",
                    DungLuong = "256GB",
                    Gia = 25990000m,
                    HinhAnh = "Images/pixel9pro.jpg",
                    MoTa = "Trải nghiệm Android thuần khiết với trợ lý AI Gemini và camera chụp đêm đỉnh cao.",
                    ThongSo = new List<string> { "Màn hình 6.3 inch 120Hz", "Google Tensor G4", "Cụm 3 camera AI", "Cập nhật phần mềm 7 năm" }
                },
                new SanPham
                {
                    MaSP = 5,
                    TenSP = "Xiaomi 14 Ultra",
                    ThuongHieu = "Xiaomi",
                    MoTaNgan = "512GB · Leica Optics",
                    MauSac = "Trắng Titan",
                    DungLuong = "512GB",
                    Gia = 26990000m,
                    HinhAnh = "Images/iphone16promax.jpg",
                    MoTa = "Nhiếp ảnh di động đỉnh cao với 4 camera quang học Leica, cảm biến 1 inch.",
                    ThongSo = new List<string> { "Màn hình AMOLED 6.73 inch 120Hz", "Snapdragon 8 Gen 3", "Camera Leica 50MP", "Sạc nhanh 90W" }
                },
                new SanPham
                {
                    MaSP = 6,
                    TenSP = "OPPO Find X8 Pro",
                    ThuongHieu = "OPPO",
                    MoTaNgan = "512GB · Hasselblad",
                    MauSac = "Đen Ngọc",
                    DungLuong = "512GB",
                    Gia = 22990000m,
                    HinhAnh = "Images/s25ultra.jpg",
                    MoTa = "Cụm camera kép tiềm vọng Hasselblad, pin Silicon-Carbon 5910mAh bền bỉ.",
                    ThongSo = new List<string> { "Màn hình AMOLED 6.78 inch", "Dimensity 9400", "Camera Hasselblad", "Pin 5910mAh" }
                },
                new SanPham
                {
                    MaSP = 7,
                    TenSP = "iPhone 16",
                    ThuongHieu = "Apple",
                    MoTaNgan = "128GB · Chip A18",
                    MauSac = "Hồng Pastel",
                    DungLuong = "128GB",
                    Gia = 21990000m,
                    HinhAnh = "Images/iphone15.jpg",
                    MoTa = "Nút điều khiển Camera Control đột phá, thời lượng pin ấn tượng và màu sắc tươi trẻ.",
                    ThongSo = new List<string> { "Màn hình OLED 6.1 inch", "Chip Apple A18", "Camera 48MP Fusion", "Hỗ trợ Apple Intelligence" }
                },
                new SanPham
                {
                    MaSP = 8,
                    TenSP = "Samsung Galaxy S24 FE",
                    ThuongHieu = "Samsung",
                    MoTaNgan = "128GB · Galaxy AI",
                    MauSac = "Xanh Mint",
                    DungLuong = "128GB",
                    Gia = 14990000m,
                    HinhAnh = "Images/s25ultra.jpg",
                    MoTa = "Trải nghiệm tính năng Galaxy AI cao cấp với mức giá dễ tiếp cận, màn hình 120Hz mượt mà.",
                    ThongSo = new List<string> { "Màn hình Dynamic AMOLED 2X 6.7 inch", "Exynos 2400e", "Camera 50MP OIS", "Pin 4700mAh" }
                },
                new SanPham
                {
                    MaSP = 9,
                    TenSP = "iPhone 16 Pro",
                    ThuongHieu = "Apple",
                    MoTaNgan = "128GB · Titan Tự Nhiên",
                    MauSac = "Titan Tự Nhiên",
                    DungLuong = "128GB",
                    Gia = 28490000m,
                    HinhAnh = "Images/iphone16promax.jpg",
                    MoTa = "Khung viền titan cấp độ 5, chip A18 Pro và camera zoom quang 5x chuyên nghiệp.",
                    ThongSo = new List<string> { "Màn hình 6.3 inch Super Retina XDR", "Chip A18 Pro 3nm", "Camera zoom 5x 120mm", "Khung viền Titan" }
                },
                new SanPham
                {
                    MaSP = 10,
                    TenSP = "Google Pixel 8a",
                    ThuongHieu = "Google",
                    MoTaNgan = "128GB · Tensor G3",
                    MauSac = "Xanh Bay",
                    DungLuong = "128GB",
                    Gia = 11990000m,
                    HinhAnh = "Images/pixel9pro.jpg",
                    MoTa = "Nhiếp ảnh chân thực tốt nhất phân khúc tầm trung với tính năng Best Take và Magic Audio Eraser.",
                    ThongSo = new List<string> { "Màn hình Actua 6.1 inch 120Hz", "Google Tensor G3", "Camera chính 64MP", "Kháng nước IP67" }
                },
                new SanPham
                {
                    MaSP = 11,
                    TenSP = "Xiaomi 14T Pro",
                    ThuongHieu = "Xiaomi",
                    MoTaNgan = "256GB · Leica Summilux",
                    MauSac = "Xám Titan",
                    DungLuong = "256GB",
                    Gia = 16490000m,
                    HinhAnh = "Images/macro-phone.jpg",
                    MoTa = "Ống kính quang học Leica Summilux, vi xử lý Dimensity 9300+ mạnh mẽ và sạc siêu nhanh 120W.",
                    ThongSo = new List<string> { "Màn hình CrystalRes 144Hz", "MediaTek Dimensity 9300+", "Ống kính Leica 50MP", "Sạc 120W HyperCharge" }
                },
                new SanPham
                {
                    MaSP = 12,
                    TenSP = "OPPO Reno 12 5G",
                    ThuongHieu = "OPPO",
                    MoTaNgan = "256GB · AI Portrait",
                    MauSac = "Bạc Vũ Trụ",
                    DungLuong = "256GB",
                    Gia = 11990000m,
                    HinhAnh = "Images/iphone15.jpg",
                    MoTa = "Thiết kế mỏng nhẹ sang trọng, bộ công cụ chỉnh ảnh AI thông minh và độ bền chuẩn kháng nước.",
                    ThongSo = new List<string> { "Màn hình cong 3D 120Hz", "Dimensity 7300-Energy", "Camera Sony 50MP OIS", "Sạc nhanh 80W SuperVOOC" }
                }
            };
            Application["DanhSachSanPham"] = dsSanPham;

            List<DonHang> dsDonHang = new List<DonHang>
            {
                new DonHang { MaDon = "#MB1048", KhachHang = "Nguyễn Minh Anh", SanPham = "iPhone 16 Pro Max", TongTien = 33990000m, TrangThai = "Chờ xác nhận" },
                new DonHang { MaDon = "#MB1047", KhachHang = "Trần Đức Long", SanPham = "Samsung Galaxy S25 Ultra", TongTien = 29990000m, TrangThai = "Đang giao" },
                new DonHang { MaDon = "#MB1046", KhachHang = "Lê Hoàng Yến", SanPham = "iPhone 15", TongTien = 18490000m, TrangThai = "Hoàn thành" },
                new DonHang { MaDon = "#MB1045", KhachHang = "Phạm Quốc Bảo", SanPham = "Google Pixel 9 Pro", TongTien = 25990000m, TrangThai = "Hoàn thành" }
            };
            Application["DanhSachDonHang"] = dsDonHang;
        }

        protected void Session_Start(object sender, EventArgs e)
        {
            Session["GioHang"] = new List<ChiTietGioHang>();
        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {
        }

        protected void Application_AuthenticateRequest(object sender, EventArgs e)
        {
        }

        protected void Application_Error(object sender, EventArgs e)
        {
        }

        protected void Session_End(object sender, EventArgs e)
        {
        }

        protected void Application_End(object sender, EventArgs e)
        {
        }
    }
}
