using System;
using System.Web.UI;

namespace BTL2
{
    public partial class DangXuat : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Remove("TaiKhoan");
            Session.Remove("User");

            if (Request.Cookies["TenTaiKhoan"] != null)
            {
                Response.Cookies["TenTaiKhoan"].Expires = DateTime.Now.AddDays(-1);
            }
            if (Request.Cookies["UserEmail"] != null)
            {
                Response.Cookies["UserEmail"].Expires = DateTime.Now.AddDays(-1);
            }
            if (Request.Cookies["IsAdmin"] != null)
            {
                Response.Cookies["IsAdmin"].Expires = DateTime.Now.AddDays(-1);
            }

            Response.Redirect("~/TrangChu.aspx");
        }
    }
}
