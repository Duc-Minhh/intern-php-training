using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace BTL2
{
    public partial class TrangChu : Page
    {
        public string ThuongHieuDaChon { get; set; } = "Tất cả";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string thuongHieu = Request.QueryString["brand"] ?? Request.QueryString["hang"];
                if (!string.IsNullOrEmpty(thuongHieu))
                {
                    ThuongHieuDaChon = thuongHieu;
                }

                HienThiSanPham();
            }
        }

        private void HienThiSanPham()
        {
            List<SanPham> ds = Application["DanhSachSanPham"] as List<SanPham> ?? new List<SanPham>();
            List<SanPham> danhSachSanPham;

            if (string.IsNullOrEmpty(ThuongHieuDaChon) || ThuongHieuDaChon == "Tất cả")
            {
                danhSachSanPham = ds;
            }
            else
            {
                danhSachSanPham = ds.Where(p => p.ThuongHieu.Equals(ThuongHieuDaChon, StringComparison.OrdinalIgnoreCase)).ToList();
            }

            rptDanhSachSanPham.DataSource = danhSachSanPham.Take(4).ToList();
            rptDanhSachSanPham.DataBind();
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
