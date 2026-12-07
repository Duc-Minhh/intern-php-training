using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;

namespace BTL2
{
    public partial class DangNhap : Page
    {
        public string ThongBaoLoi { get; set; } = "";
        public string ThongBaoThanhCong { get; set; } = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["dangky"] == "success")
                {
                    ThongBaoThanhCong = " Đăng ký tài khoản thành công! Vui lòng đăng nhập.";
                }
            }

            if (IsPostBack || Request.HttpMethod == "POST")
            {
                XuLyDangNhap();
            }
        }

        private void XuLyDangNhap()
        {
            string thuDienTu = Request.Form["email"] != null ? Request.Form["email"].Trim() : "";
            string pass = Request.Form["matKhau"] ?? "";

            if (string.IsNullOrEmpty(thuDienTu) || string.IsNullOrEmpty(pass))
            {
                ThongBaoLoi = "Vui lòng nhập đầy đủ Email và Mật khẩu!";
                return;
            }

            if ((thuDienTu.Equals("admin", StringComparison.OrdinalIgnoreCase) || 
                 thuDienTu.Equals("admin@gmail.com", StringComparison.OrdinalIgnoreCase)) 
                && (pass == "admin123" || pass == "admin"))
            {
                TaiKhoan adminTK = new TaiKhoan
                {
                    HoTen = "NEWTECH Admin",
                    Email = "admin@gmail.com",
                    VaiTro = "Quản trị viên"
                };
                Session["TaiKhoan"] = adminTK;

                Response.Cookies.Add(new HttpCookie("TenTaiKhoan", Server.UrlEncode(adminTK.HoTen)) { Path = "/" });
                Response.Cookies.Add(new HttpCookie("UserEmail", Server.UrlEncode(adminTK.Email)) { Path = "/" });
                Response.Cookies.Add(new HttpCookie("IsAdmin", "true") { Path = "/" });
                Response.Redirect("QuanLy.aspx");
                return;
            }

            List<TaiKhoan> dsTaiKhoan = Application["DanhSachTaiKhoan"] as List<TaiKhoan>;
            TaiKhoan taiKhoan = null;

            if (dsTaiKhoan != null)
            {
                taiKhoan = dsTaiKhoan.Find(tk => 
                    (tk.Email.Equals(thuDienTu, StringComparison.OrdinalIgnoreCase) || 
                     (!string.IsNullOrEmpty(tk.HoTen) && tk.HoTen.Equals(thuDienTu, StringComparison.OrdinalIgnoreCase))) 
                    && tk.MatKhau == pass);
            }

            if (taiKhoan == null)
            {
                ThongBaoLoi = "Email hoặc mật khẩu không chính xác!";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email hoặc mật khẩu không chính xác!');", true);
                return;
            }

            Session["TaiKhoan"] = taiKhoan;

            string tenHienThi = !string.IsNullOrEmpty(taiKhoan.HoTen) ? taiKhoan.HoTen : "Thành viên";
            Response.Cookies.Add(new HttpCookie("TenTaiKhoan", Server.UrlEncode(tenHienThi)) { Path = "/" });
            Response.Cookies.Add(new HttpCookie("UserEmail", Server.UrlEncode(taiKhoan.Email)) { Path = "/" });

            if (taiKhoan.IsAdmin)
            {
                Response.Cookies.Add(new HttpCookie("IsAdmin", "true") { Path = "/" });
                Response.Redirect("QuanLy.aspx");
            }
            else
            {
                Response.Cookies.Add(new HttpCookie("IsAdmin", "") { Path = "/", Expires = DateTime.Now.AddDays(-1) });
                Response.Redirect("TrangChu.aspx");
            }
        }
    }
}
