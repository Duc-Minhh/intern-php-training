using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace BTL2
{
    public partial class TrangSanPham : Page
    {
        public string ThuongHieuDaChon { get; set; } = "Tất cả";
        public string TuKhoaTimKiem { get; set; } = "";
        public int TrangHienTai { get; set; } = 1;
        public int TongSoTrang { get; set; } = 1;
        public int TongSoSanPham { get; set; } = 0;
        public const int SoSanPhamMoiTrang = 8;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string thuongHieu = Request.QueryString["brand"] ?? Request.QueryString["hang"];
                if (!string.IsNullOrEmpty(thuongHieu))
                {
                    ThuongHieuDaChon = thuongHieu;
                }

                string tuKhoa = Request.QueryString["q"] ?? Request.QueryString["tukhoa"];
                if (!string.IsNullOrEmpty(tuKhoa))
                {
                    TuKhoaTimKiem = tuKhoa.Trim();
                }

                string pageStr = Request.QueryString["page"] ?? Request.QueryString["trang"];
                int p;
                if (!string.IsNullOrEmpty(pageStr) && int.TryParse(pageStr, out p) && p > 0)
                {
                    TrangHienTai = p;
                }
                else
                {
                    TrangHienTai = 1;
                }

                TaiDanhSachSanPham();
            }
        }

        public string LayDuongDanLoc(string thuongHieu)
        {
            var qs = new List<string>();
            if (!string.IsNullOrEmpty(thuongHieu) && thuongHieu != "Tất cả")
            {
                qs.Add("brand=" + Server.UrlEncode(thuongHieu));
            }
            if (!string.IsNullOrEmpty(TuKhoaTimKiem))
            {
                qs.Add("q=" + Server.UrlEncode(TuKhoaTimKiem));
            }

            return qs.Count > 0 ? "SanPham.aspx?" + string.Join("&", qs) : "SanPham.aspx";
        }

        public string LayDuongDanTrang(int soTrang)
        {
            var qs = new List<string>();
            if (!string.IsNullOrEmpty(ThuongHieuDaChon) && ThuongHieuDaChon != "Tất cả")
            {
                qs.Add("brand=" + Server.UrlEncode(ThuongHieuDaChon));
            }
            if (!string.IsNullOrEmpty(TuKhoaTimKiem))
            {
                qs.Add("q=" + Server.UrlEncode(TuKhoaTimKiem));
            }
            if (soTrang > 1)
            {
                qs.Add("page=" + soTrang);
            }

            return qs.Count > 0 ? "SanPham.aspx?" + string.Join("&", qs) : "SanPham.aspx";
        }

        private void TaiDanhSachSanPham()
        {
            List<SanPham> ds = Application["DanhSachSanPham"] as List<SanPham> ?? new List<SanPham>();

            if (!string.IsNullOrEmpty(ThuongHieuDaChon) && ThuongHieuDaChon != "Tất cả")
            {
                ds = ds.Where(p => p.ThuongHieu.Equals(ThuongHieuDaChon, StringComparison.OrdinalIgnoreCase)).ToList();
            }

            if (!string.IsNullOrEmpty(TuKhoaTimKiem))
            {
                ds = ds.Where(p => 
                    p.TenSP.IndexOf(TuKhoaTimKiem, StringComparison.OrdinalIgnoreCase) >= 0 ||
                    p.ThuongHieu.IndexOf(TuKhoaTimKiem, StringComparison.OrdinalIgnoreCase) >= 0 ||
                    (!string.IsNullOrEmpty(p.MoTaNgan) && p.MoTaNgan.IndexOf(TuKhoaTimKiem, StringComparison.OrdinalIgnoreCase) >= 0)
                ).ToList();
            }

            TongSoSanPham = ds.Count;

            if (TongSoSanPham == 0)
            {
                luoiSanPham.Visible = false;
                pnlKhongCoKetQua.Visible = true;
                pnlPhanTrang.Visible = false;
            }
            else
            {
                luoiSanPham.Visible = true;
                pnlKhongCoKetQua.Visible = false;

                TongSoTrang = (int)Math.Ceiling((double)TongSoSanPham / SoSanPhamMoiTrang);
                if (TongSoTrang < 1) TongSoTrang = 1;

                if (TrangHienTai > TongSoTrang)
                {
                    TrangHienTai = TongSoTrang;
                }
                if (TrangHienTai < 1)
                {
                    TrangHienTai = 1;
                }

                var dsHienThi = ds.Skip((TrangHienTai - 1) * SoSanPhamMoiTrang).Take(SoSanPhamMoiTrang).ToList();

                rptDanhSachSanPham.DataSource = dsHienThi;
                rptDanhSachSanPham.DataBind();

                TaoThanhPhanTrang();
            }
        }

        private void TaoThanhPhanTrang()
        {
            if (TongSoTrang <= 1)
            {
                pnlPhanTrang.Visible = false;
                return;
            }

            pnlPhanTrang.Visible = true;

            var sb = new System.Text.StringBuilder();

            for (int i = 1; i <= TongSoTrang; i++)
            {
                if (i == TrangHienTai)
                {
                    sb.AppendFormat("<span class=\"nut-trang active\">{0}</span>", i);
                }
                else
                {
                    sb.AppendFormat("<a href=\"{0}\" class=\"nut-trang\">{1}</a>", LayDuongDanTrang(i), i);
                }
            }

            litNutPhanTrang.Text = sb.ToString();
        }

        protected void rptDanhSachSanPham_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || 
                e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
            {
                var sp = (SanPham)e.Item.DataItem;
                if (sp == null) return;

                var lnkAnh = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkAnh");
                if (lnkAnh != null)
                {
                    lnkAnh.NavigateUrl = "ChiTietSanPham.aspx?id=" + sp.MaSP;
                }

                var imgSP = (System.Web.UI.WebControls.Image)e.Item.FindControl("imgSP");
                if (imgSP != null)
                {
                    imgSP.ImageUrl = ResolveUrl("~/" + sp.HinhAnh);
                    imgSP.AlternateText = sp.TenSP;
                }

                var litMoTaNgan = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litMoTaNgan");
                if (litMoTaNgan != null)
                {
                    if (!string.IsNullOrEmpty(sp.MauSac) && !string.IsNullOrEmpty(sp.DungLuong))
                    {
                        litMoTaNgan.Text = string.Format("{0}, {1}", sp.MauSac, sp.DungLuong);
                    }
                    else if (!string.IsNullOrEmpty(sp.MauSac))
                    {
                        litMoTaNgan.Text = sp.MauSac;
                    }
                    else
                    {
                        litMoTaNgan.Text = sp.MoTaNgan;
                    }
                }

                var lnkTenSP = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkTenSP");
                if (lnkTenSP != null)
                {
                    lnkTenSP.NavigateUrl = "ChiTietSanPham.aspx?id=" + sp.MaSP;
                    lnkTenSP.Text = sp.TenSP;
                }

                var litMauSac = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litMauSac");
                if (litMauSac != null)
                {
                    litMauSac.Text = !string.IsNullOrEmpty(sp.MauSac) ? sp.MauSac : "";
                }

                var litGia = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litGia");
                if (litGia != null)
                {
                    litGia.Text = sp.GiaDinhDang;
                }

                var litNutThemGio = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litNutThemGio");
                if (litNutThemGio != null)
                {
                    litNutThemGio.Text = string.Format(
                        "<div class=\"hang-duoi-san-pham\">" +
                        "<a href=\"ChiTietSanPham.aspx?id={0}\" class=\"nut-mua-ngay\">Mua ngay</a>" +
                        "<a href=\"GioHang.aspx?action=add&id={0}\" class=\"nut-them-vao-gio\">Thêm vào giỏ hàng</a>" +
                        "</div>", sp.MaSP);
                }
            }
        }
    }
}
