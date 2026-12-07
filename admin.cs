using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.SessionState;

namespace BTL2
{
    public class SanPham
    {
        public int Id { get; set; }
        public string Ten { get; set; }
        public string ThuongHieu { get; set; }
        public string Anh { get; set; }
        public decimal Gia { get; set; }
        public string Specs { get; set; }
        public string Type { get; set; }

        public int MaSP { get => Id; set => Id = value; }
        public string TenSP { get => Ten; set => Ten = value; }
        public string HinhAnh { get => Anh; set => Anh = value; }
        public string MoTaNgan { get; set; }
        public string Nhan { get; set; }
        public string MauSac { get; set; }
        public string DungLuong { get; set; }
        public string MoTa { get; set; }
        public List<string> ThongSo { get; set; } = new List<string>();

        public string GiaDinhDang => string.Format("{0:N0}₫", Gia).Replace(",", ".");
    }

    public class DonHang
    {
        public string MaDon { get; set; }
        public string TenKhachHang { get; set; }
        public decimal TongTien { get; set; }
        public string TrangThai { get; set; }
        public string NgayDat { get; set; }
        public string ThanhToan { get; set; }
        public string SanPham { get; set; }

        public string KhachHang { get => TenKhachHang; set => TenKhachHang = value; }
        public string TongTienDinhDang => string.Format("{0:N0}₫", TongTien).Replace(",", ".");
    }

    public class TaiKhoan
    {
        public string HoTen { get; set; }
        public string Email { get; set; }
        public string MatKhau { get; set; }
        public string SoDienThoai { get; set; }
        public string QueQuan { get; set; }
        public string LopHanhChinh { get; set; }
        public string VaiTro { get; set; } = "Khách hàng";
        public bool IsAdmin => VaiTro == "Quản trị viên" || Email.Equals("admin@gmail.com", StringComparison.OrdinalIgnoreCase);
    }

    public class ChiTietGioHang
    {
        public SanPham SanPham { get; set; }
        public int SoLuong { get; set; }
        public decimal ThanhTien => (SanPham != null ? SanPham.Gia : 0) * SoLuong;
        public string ThanhTienDinhDang => string.Format("{0:N0}đ", ThanhTien).Replace(",", ".");

        public static int DemSoLuong(HttpSessionState session)
        {
            var gh = session != null ? session["GioHang"] as List<ChiTietGioHang> : null;
            return gh != null ? gh.Sum(c => c.SoLuong) : 0;
        }
    }
}
