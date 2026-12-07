using System;
using System.Collections.Generic;
using System.Web.UI;

namespace BTL2
{
    public partial class DangKy : Page
    {
        public string ThongBaoLoi { get; set; } = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack || Request.HttpMethod == "POST")
            {
                XuLyDangKy();
            }
        }

        private void XuLyDangKy()
        {
            string ten = Request.Form["hoTen"] != null ? Request.Form["hoTen"].Trim() : "";
            string thuDienTu = Request.Form["email"] != null ? Request.Form["email"].Trim() : "";
            string soDienThoai = Request.Form["sdt"] != null ? Request.Form["sdt"].Trim() : "";
            string queQuan = Request.Form["queQuan"] != null ? Request.Form["queQuan"].Trim() : "";
            string lopHanhChinh = Request.Form["lopHanhChinh"] != null ? Request.Form["lopHanhChinh"].Trim() : "";
            string pass = Request.Form["matKhau"] ?? "";
            string passXacNhan = Request.Form["xacNhanMatKhau"] ?? "";

            if (string.IsNullOrEmpty(ten) || string.IsNullOrEmpty(thuDienTu) || string.IsNullOrEmpty(pass) || string.IsNullOrEmpty(passXacNhan))
            {
                ThongBaoLoi = "Vui lòng nhập đầy đủ thông tin!";
                return;
            }

            if (pass.Length < 6)
            {
                ThongBaoLoi = "Mật khẩu phải có tối thiểu 6 ký tự!";
                return;
            }

            if (pass != passXacNhan)
            {
                ThongBaoLoi = "Mật khẩu xác nhận không trùng khớp!";
                return;
            }

            List<TaiKhoan> dsTaiKhoan = (List<TaiKhoan>)Application["DanhSachTaiKhoan"];
            if (dsTaiKhoan == null)
            {
                dsTaiKhoan = new List<TaiKhoan>();
                Application["DanhSachTaiKhoan"] = dsTaiKhoan;
            }

            foreach (TaiKhoan tk in dsTaiKhoan)
            {
                if (tk.Email.Equals(thuDienTu, StringComparison.OrdinalIgnoreCase))
                {
                    ThongBaoLoi = "Email này đã được sử dụng. Vui lòng đăng nhập hoặc dùng email khác!";
                    return;
                }
            }

            Application.Lock();
            dsTaiKhoan.Add(new TaiKhoan
            {
                HoTen = ten,
                Email = thuDienTu,
                SoDienThoai = soDienThoai,
                QueQuan = queQuan,
                LopHanhChinh = lopHanhChinh,
                MatKhau = pass,
                VaiTro = "Khách hàng"
            });
            Application.UnLock();
            ClientScript.RegisterStartupScript(this.GetType(), "thongBao", "alert('Đăng ký tài khoản thành công!');", true);
        }
    }
}
