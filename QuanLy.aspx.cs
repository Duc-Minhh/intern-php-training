using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL2
{
    public partial class QuanLy : Page
    {
        public string ThongBaoThanhCong { get; set; } = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                if (Request.Form["hanhDongSP"] == "luu")
                {
                    XuLyLuuSanPham();
                }
                else if (Request.Form["hanhDongTK"] == "luu")
                {
                    XuLyLuuTaiKhoan();
                }
            }

            if (!IsPostBack)
            {
                TaiDuLieu();
            }
        }

        private void XuLyLuuTaiKhoan()
        {
            string emailGoc = Request.Form["hfEmailGoc"] != null ? Request.Form["hfEmailGoc"].Trim() : "";
            string hoTen = Request.Form["txtTKHoTen"] != null ? Request.Form["txtTKHoTen"].Trim() : "";
            string emailMoi = Request.Form["txtTKEmail"] != null ? Request.Form["txtTKEmail"].Trim() : "";
            string queQuan = Request.Form["txtTKQueQuan"] != null ? Request.Form["txtTKQueQuan"].Trim() : "";
            string lopHanhChinh = Request.Form["txtTKLopHanhChinh"] != null ? Request.Form["txtTKLopHanhChinh"].Trim() : "";
            string vaiTro = Request.Form["selTKVaiTro"] != null ? Request.Form["selTKVaiTro"].Trim() : "Khách hàng";

            if (string.IsNullOrEmpty(emailGoc) || string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(emailMoi))
            {
                return;
            }

            var dsTK = Application["DanhSachTaiKhoan"] as List<TaiKhoan>;
            if (dsTK == null)
            {
                dsTK = new List<TaiKhoan>();
                Application["DanhSachTaiKhoan"] = dsTK;
            }

            var tk = dsTK.FirstOrDefault(u => u.Email.Equals(emailGoc, StringComparison.OrdinalIgnoreCase));
            if (tk != null)
            {
                Application.Lock();
                tk.HoTen = hoTen;
                tk.Email = emailMoi;
                if (!string.IsNullOrEmpty(queQuan)) tk.QueQuan = queQuan;
                if (!string.IsNullOrEmpty(lopHanhChinh)) tk.LopHanhChinh = lopHanhChinh;
                tk.VaiTro = vaiTro;
                Application.UnLock();

                var currentUser = Session["TaiKhoan"] as TaiKhoan;
                if (currentUser != null && currentUser.Email.Equals(emailGoc, StringComparison.OrdinalIgnoreCase))
                {
                    currentUser.HoTen = hoTen;
                    currentUser.Email = emailMoi;
                    currentUser.VaiTro = vaiTro;
                    Session["TaiKhoan"] = currentUser;

                    if (Response.Cookies["TenTaiKhoan"] != null)
                    {
                        Response.Cookies["TenTaiKhoan"].Value = Server.UrlEncode(hoTen);
                    }
                    if (Response.Cookies["UserEmail"] != null)
                    {
                        Response.Cookies["UserEmail"].Value = emailMoi;
                    }
                }

                ThongBaoThanhCong = "Đã cập nhật thông tin tài khoản: " + hoTen;
            }

            TaiDuLieu();
        }

        private void XuLyLuuSanPham()
        {
            int maSP = 0;
            int.TryParse(Request.Form["hfMaSP"], out maSP);

            string tenSP = Request.Form["txtTenSP"] != null ? Request.Form["txtTenSP"].Trim() : "";
            string thuongHieu = Request.Form["txtThuongHieu"] != null ? Request.Form["txtThuongHieu"].Trim() : "";

            decimal gia = 0;
            string strGia = Request.Form["txtGia"] != null ? Request.Form["txtGia"].Trim().Replace(".", "").Replace(",", "") : "0";
            decimal.TryParse(strGia, out gia);

            string dungLuong = Request.Form["txtDungLuong"] != null ? Request.Form["txtDungLuong"].Trim() : "";
            string mauSac = Request.Form["txtMauSac"] != null ? Request.Form["txtMauSac"].Trim() : "";
            string moTaNgan = Request.Form["txtMoTaNgan"] != null ? Request.Form["txtMoTaNgan"].Trim() : "";
            string hinhAnh = Request.Form["txtHinhAnh"] != null ? Request.Form["txtHinhAnh"].Trim() : "";
            if (string.IsNullOrEmpty(hinhAnh)) hinhAnh = "Images/iphone16promax.jpg";

            string moTa = Request.Form["txtMoTa"] != null ? Request.Form["txtMoTa"].Trim() : "";
            string thongSoRaw = Request.Form["txtThongSo"] != null ? Request.Form["txtThongSo"].Trim() : "";
            var listThongSo = thongSoRaw.Split(new[] { "\r\n", "\r", "\n" }, StringSplitOptions.RemoveEmptyEntries)
                                        .Select(s => s.Trim())
                                        .Where(s => !string.IsNullOrEmpty(s))
                                        .ToList();

            if (string.IsNullOrEmpty(tenSP) || gia <= 0)
            {
                return;
            }

            var dsSP = Application["DanhSachSanPham"] as List<SanPham>;
            if (dsSP == null)
            {
                dsSP = new List<SanPham>();
                Application["DanhSachSanPham"] = dsSP;
            }

            Application.Lock();
            if (maSP > 0)
            {
                var sp = dsSP.FirstOrDefault(p => p.MaSP == maSP || p.Id == maSP);
                if (sp != null)
                {
                    sp.TenSP = tenSP;
                    sp.ThuongHieu = !string.IsNullOrEmpty(thuongHieu) ? thuongHieu : "Khác";
                    sp.Gia = gia;
                    sp.DungLuong = dungLuong;
                    sp.MauSac = mauSac;
                    sp.MoTaNgan = !string.IsNullOrEmpty(moTaNgan) ? moTaNgan : (dungLuong + (!string.IsNullOrEmpty(mauSac) ? " · " + mauSac : ""));
                    sp.HinhAnh = hinhAnh;
                    sp.MoTa = moTa;
                    sp.ThongSo = listThongSo;
                }
                ThongBaoThanhCong = "Đã cập nhật thông tin sản phẩm: " + tenSP;
            }
            else
            {
                int maxId = dsSP.Count > 0 ? dsSP.Max(p => Math.Max(p.MaSP, p.Id)) : 0;
                int newId = maxId + 1;
                dsSP.Insert(0, new SanPham
                {
                    MaSP = newId,
                    TenSP = tenSP,
                    ThuongHieu = !string.IsNullOrEmpty(thuongHieu) ? thuongHieu : "Khác",
                    Gia = gia,
                    DungLuong = dungLuong,
                    MauSac = mauSac,
                    MoTaNgan = !string.IsNullOrEmpty(moTaNgan) ? moTaNgan : (dungLuong + (!string.IsNullOrEmpty(mauSac) ? " · " + mauSac : "")),
                    HinhAnh = hinhAnh,
                    MoTa = !string.IsNullOrEmpty(moTa) ? moTa : (tenSP + " chính hãng phân phối bởi hệ thống NEWTECH."),
                    ThongSo = listThongSo.Count > 0 ? listThongSo : new List<string> { "Sản phẩm chính hãng", "Bảo hành 12 tháng" }
                });
                ThongBaoThanhCong = "Đã thêm thành công sản phẩm mới: " + tenSP;
            }
            Application.UnLock();

            TaiDuLieu();
        }

        private void TaiDuLieu()
        {
            rptDonHang.DataSource = Application["DanhSachDonHang"] as List<DonHang> ?? new List<DonHang>();
            rptDonHang.DataBind();

            rptSanPham.DataSource = Application["DanhSachSanPham"] as List<SanPham> ?? new List<SanPham>();
            rptSanPham.DataBind();

            rptTaiKhoan.DataSource = Application["DanhSachTaiKhoan"] as List<TaiKhoan> ?? new List<TaiKhoan>();
            rptTaiKhoan.DataBind();
        }

        protected void rptDonHang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "XacNhan")
            {
                string maDon = e.CommandArgument.ToString();
                var dsDonHang = Application["DanhSachDonHang"] as List<DonHang>;
                var don = dsDonHang?.FirstOrDefault(d => d.MaDon == maDon);
                if (don != null)
                {
                    Application.Lock();
                    don.TrangThai = "Đang giao";
                    Application.UnLock();
                }
                TaiDuLieu();
            }
        }

        protected void rptSanPham_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Xoa")
            {
                int maSP = Convert.ToInt32(e.CommandArgument);
                var dsSP = Application["DanhSachSanPham"] as List<SanPham>;
                if (dsSP != null)
                {
                    Application.Lock();
                    dsSP.RemoveAll(p => p.MaSP == maSP || p.Id == maSP);
                    Application.UnLock();
                }
                TaiDuLieu();
            }
        }

        protected void rptTaiKhoan_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Xoa")
            {
                string email = e.CommandArgument.ToString();
                if (!email.Equals("admin@gmail.com", StringComparison.OrdinalIgnoreCase))
                {
                    var dsTaiKhoan = Application["DanhSachTaiKhoan"] as List<TaiKhoan>;
                    if (dsTaiKhoan != null)
                    {
                        Application.Lock();
                        dsTaiKhoan.RemoveAll(u => u.Email.Equals(email, StringComparison.OrdinalIgnoreCase));
                        Application.UnLock();
                    }
                    TaiDuLieu();
                }
            }
        }
    }
}
