using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace BTL2
{
    public partial class GioHang : Page
    {
        public string TongTienDinhDang { get; set; } = "0đ";
        public int SoLuongGioHang { get; set; } = 0;
        public string HoTenNguoiDung { get; set; } = "";

        private void LayThongTinNguoiDung()
        {
            var user = Session["TaiKhoan"] as TaiKhoan;
            if (user == null && Request.Cookies["TenTaiKhoan"] != null && !string.IsNullOrEmpty(Request.Cookies["TenTaiKhoan"].Value))
            {
                string ten = Server.UrlDecode(Request.Cookies["TenTaiKhoan"].Value);
                if (!string.IsNullOrEmpty(ten))
                {
                    user = new TaiKhoan { HoTen = ten, Email = Request.Cookies["UserEmail"] != null ? Request.Cookies["UserEmail"].Value : "" };
                    Session["TaiKhoan"] = user;
                }
            }
            if (user != null && !string.IsNullOrEmpty(user.HoTen))
            {
                HoTenNguoiDung = user.HoTen;
            }
        }

        private List<ChiTietGioHang> LayGioHang()
        {
            var gioHang = Session["GioHang"] as List<ChiTietGioHang>;
            if (gioHang == null)
            {
                gioHang = new List<ChiTietGioHang>();
                Session["GioHang"] = gioHang;
            }
            return gioHang;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            LayThongTinNguoiDung();
            XuLyHanhDong();

            if (!IsPostBack)
            {
                HienThiGioHang();
            }
        }

        private void XuLyHanhDong()
        {
            string hanhDong = Request.QueryString["action"] ?? Request.QueryString["hanhdong"];
            int maSP;
            if (!int.TryParse(Request.QueryString["id"] ?? Request.QueryString["masp"], out maSP))
            {
                maSP = 0;
            }

            if (!string.IsNullOrEmpty(hanhDong) && maSP > 0)
            {
                var gioHang = LayGioHang();
                var item = gioHang.FirstOrDefault(c => c.SanPham.MaSP == maSP);

                if (hanhDong == "add" || hanhDong == "them")
                {
                    int sl = 1;
                    int.TryParse(Request.QueryString["qty"] ?? Request.QueryString["soluong"], out sl);
                    if (sl <= 0) sl = 1;

                    if (item != null)
                    {
                        item.SoLuong += sl;
                    }
                    else
                    {
                        var dsSP = Application["DanhSachSanPham"] as List<SanPham>;
                        var sp = dsSP?.FirstOrDefault(p => p.MaSP == maSP);
                        if (sp != null)
                        {
                            gioHang.Add(new ChiTietGioHang { SanPham = sp, SoLuong = sl });
                        }
                    }
                }
                else if ((hanhDong == "inc" || hanhDong == "tang") && item != null)
                {
                    item.SoLuong += 1;
                }
                else if ((hanhDong == "dec" || hanhDong == "giam") && item != null)
                {
                    item.SoLuong -= 1;
                    if (item.SoLuong <= 0)
                    {
                        gioHang.Remove(item);
                    }
                }
                else if (hanhDong == "del" || hanhDong == "xoa")
                {
                    gioHang.RemoveAll(c => c.SanPham.MaSP == maSP);
                }

                Response.Redirect("~/GioHang.aspx");
            }
        }

        private void HienThiGioHang()
        {
            var gioHang = LayGioHang();
            if (gioHang.Count == 0)
            {
                pnlCoSanPham.Visible = false;
                pnlGioHangTrong.Visible = true;
            }
            else
            {
                pnlCoSanPham.Visible = true;
                pnlGioHangTrong.Visible = false;

                rptGioHang.DataSource = gioHang;
                rptGioHang.DataBind();

                decimal tongTien = gioHang.Sum(c => c.ThanhTien);
                SoLuongGioHang = gioHang.Sum(c => c.SoLuong);
                TongTienDinhDang = string.Format("{0:N0}đ", tongTien).Replace(",", ".");

                litSoLuongTieuDe.Text = SoLuongGioHang.ToString();
                litSoLuongTamTinh.Text = SoLuongGioHang.ToString();
                litTongTienTamTinh.Text = TongTienDinhDang;
                litTongThanhToan.Text = TongTienDinhDang;
            }
        }

        protected void rptGioHang_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || 
                e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
            {
                var item = (ChiTietGioHang)e.Item.DataItem;
                if (item == null || item.SanPham == null) return;

                var imgThumb = (System.Web.UI.WebControls.Image)(e.Item.FindControl("imgThumb") ?? e.Item.FindControl("imgSP"));
                if (imgThumb != null)
                {
                    string hinhAnh = item.SanPham.HinhAnh ?? "";
                    if (hinhAnh.StartsWith("~/"))
                    {
                        imgThumb.ImageUrl = ResolveUrl(hinhAnh);
                    }
                    else if (hinhAnh.StartsWith("/"))
                    {
                        imgThumb.ImageUrl = hinhAnh;
                    }
                    else
                    {
                        imgThumb.ImageUrl = ResolveUrl("~/" + hinhAnh);
                    }
                    imgThumb.AlternateText = item.SanPham.TenSP;
                }

                var lnkTenSP = (System.Web.UI.WebControls.HyperLink)(e.Item.FindControl("lnkTenSP") ?? e.Item.FindControl("lnkTen"));
                if (lnkTenSP != null)
                {
                    lnkTenSP.NavigateUrl = "ChiTietSanPham.aspx?id=" + item.SanPham.MaSP;
                    lnkTenSP.Text = item.SanPham.TenSP;
                }

                var litSubTitle = (System.Web.UI.WebControls.Literal)(e.Item.FindControl("litSubTitle") ?? e.Item.FindControl("litMeta"));
                if (litSubTitle != null)
                {
                    litSubTitle.Text = !string.IsNullOrEmpty(item.SanPham.MoTaNgan) 
                        ? item.SanPham.MoTaNgan 
                        : (item.SanPham.DungLuong ?? "");
                }

                var litBrandColor = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litBrandColor");
                if (litBrandColor != null)
                {
                    var parts = new List<string>();
                    if (!string.IsNullOrEmpty(item.SanPham.ThuongHieu)) parts.Add(item.SanPham.ThuongHieu);
                    if (!string.IsNullOrEmpty(item.SanPham.MauSac)) parts.Add(item.SanPham.MauSac);
                    litBrandColor.Text = string.Join(" · ", parts);
                }

                var litDonGia = (System.Web.UI.WebControls.Literal)(e.Item.FindControl("litDonGia") ?? e.Item.FindControl("litGia"));
                if (litDonGia != null)
                {
                    litDonGia.Text = item.SanPham.GiaDinhDang;
                }

                var litSoLuong = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litSoLuong");
                if (litSoLuong != null)
                {
                    litSoLuong.Text = item.SoLuong.ToString();
                }

                var litThanhTien = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litThanhTien");
                if (litThanhTien != null)
                {
                    litThanhTien.Text = item.ThanhTienDinhDang;
                }

                var lnkGiam = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkGiam");
                if (lnkGiam != null)
                {
                    lnkGiam.NavigateUrl = "GioHang.aspx?action=dec&id=" + item.SanPham.MaSP;
                }

                var lnkTang = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkTang");
                if (lnkTang != null)
                {
                    lnkTang.NavigateUrl = "GioHang.aspx?action=inc&id=" + item.SanPham.MaSP;
                }

                var lnkXoa = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkXoa");
                if (lnkXoa != null)
                {
                    lnkXoa.NavigateUrl = "GioHang.aspx?action=del&id=" + item.SanPham.MaSP;
                }
            }
        }

        protected void btnXoaGioHang_Click(object sender, EventArgs e)
        {
            Session["GioHang"] = new List<ChiTietGioHang>();
            HienThiGioHang();
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            var gioHang = LayGioHang();
            if (gioHang != null && gioHang.Count > 0)
            {
                string tenNguoiNhan = !string.IsNullOrWhiteSpace(HoTenNguoiDung) ? HoTenNguoiDung : Request.Form["txtHoTenNhan"];
                if (string.IsNullOrWhiteSpace(tenNguoiNhan)) tenNguoiNhan = "Khách hàng";
                string tenSP = string.Join(", ", gioHang.Select(c => c.SanPham.TenSP + (c.SoLuong > 1 ? " (x" + c.SoLuong + ")" : "")));
                decimal tongTien = gioHang.Sum(c => c.ThanhTien);

                var dsDonHang = Application["DanhSachDonHang"] as List<DonHang>;
                if (dsDonHang != null)
                {
                    Application.Lock();
                    dsDonHang.Insert(0, new DonHang
                    {
                        MaDon = "#MB" + (new Random().Next(1000, 9999)),
                        TenKhachHang = tenNguoiNhan.Trim(),
                        SanPham = tenSP,
                        TongTien = tongTien,
                        TrangThai = "Chờ xác nhận",
                        NgayDat = DateTime.Now.ToString("dd/MM/yyyy"),
                        ThanhToan = "COD"
                    });
                    Application.UnLock();
                }
            }

            Session["GioHang"] = new List<ChiTietGioHang>();

            pnlCoSanPham.Visible = false;
            pnlGioHangTrong.Visible = false;
            pnlDatHangThanhCong.Visible = true;
        }
    }
}
