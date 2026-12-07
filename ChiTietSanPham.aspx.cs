using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace BTL2
{
    public partial class ChiTietSanPham : Page
    {
        public SanPham SanPhamHienTai { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var ds = Application["DanhSachSanPham"] as List<SanPham> ?? new List<SanPham>();

                int maSP;
                if (int.TryParse(Request.QueryString["id"] ?? Request.QueryString["masp"], out maSP))
                {
                    SanPhamHienTai = ds.FirstOrDefault(p => p.MaSP == maSP || p.Id == maSP);
                }

                if (SanPhamHienTai == null && ds.Count > 0)
                {
                    SanPhamHienTai = ds[0];
                }

                if (SanPhamHienTai != null)
                {
                    Page.Title = SanPhamHienTai.TenSP + " - NEWTECH";
                    pnlChiTiet.Visible = true;
                    pnlKhongTonTai.Visible = false;

                    imgSanPham.ImageUrl = ResolveUrl("~/" + SanPhamHienTai.HinhAnh);
                    imgSanPham.AlternateText = SanPhamHienTai.TenSP;

                    if (imgThumbDetail != null)
                    {
                        imgThumbDetail.ImageUrl = ResolveUrl("~/" + SanPhamHienTai.HinhAnh);
                        imgThumbDetail.AlternateText = SanPhamHienTai.TenSP;
                    }

                    litThuongHieu.Text = SanPhamHienTai.ThuongHieu.ToUpper();
                    litTenSP.Text = SanPhamHienTai.TenSP;
                    litMoTaNgan.Text = string.Format("{0} · Chính hãng VN/A · {1}", SanPhamHienTai.DungLuong, SanPhamHienTai.MauSac);
                    litGia.Text = SanPhamHienTai.GiaDinhDang;

                    if (litPhienBan != null)
                    {
                        litPhienBan.Text = string.Format("{0} · Chính hãng VN/A · {1}", SanPhamHienTai.DungLuong, SanPhamHienTai.MauSac);
                    }

                    litMoTa.Text = SanPhamHienTai.MoTa;

                    if (SanPhamHienTai.ThongSo != null && SanPhamHienTai.ThongSo.Count > 0)
                    {
                        rptThongSo.DataSource = SanPhamHienTai.ThongSo;
                        rptThongSo.DataBind();
                    }

                    if (btnThemVaoGio != null)
                    {
                        btnThemVaoGio.Attributes["onclick"] = string.Format("window.location.href='GioHang.aspx?action=add&id={0}'; return false;", SanPhamHienTai.MaSP);
                    }
                    if (btnMuaNgay != null)
                    {
                        btnMuaNgay.Attributes["onclick"] = string.Format("window.location.href='GioHang.aspx?action=add&id={0}'; return false;", SanPhamHienTai.MaSP);
                    }

                    var lienQuan = ds.Where(p => p.MaSP != SanPhamHienTai.MaSP && p.ThuongHieu.Equals(SanPhamHienTai.ThuongHieu, StringComparison.OrdinalIgnoreCase)).Take(4).ToList();
                    if (lienQuan.Count < 4)
                    {
                        var boSung = ds.Where(p => p.MaSP != SanPhamHienTai.MaSP && !lienQuan.Any(x => x.MaSP == p.MaSP)).Take(4 - lienQuan.Count).ToList();
                        lienQuan.AddRange(boSung);
                    }

                    if (rptSanPhamLienQuan != null)
                    {
                        rptSanPhamLienQuan.DataSource = lienQuan;
                        rptSanPhamLienQuan.DataBind();
                    }
                }
                else
                {
                    pnlChiTiet.Visible = false;
                    pnlKhongTonTai.Visible = true;
                }
            }
        }

        protected void rptThongSo_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item ||
                e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
            {
                var thongSo = e.Item.DataItem as string;
                var litThongSo = (System.Web.UI.WebControls.Literal)e.Item.FindControl("litThongSo");
                if (litThongSo != null && thongSo != null)
                {
                    litThongSo.Text = thongSo;
                }
            }
        }

        protected void rptSanPhamLienQuan_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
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
