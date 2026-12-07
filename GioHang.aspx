<%@ Page Title="Giỏ hàng" Language="C#" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="BTL2.GioHang" %>

<script runat="server">
    protected string LayTenTaiKhoan()
    {
        var tk = Session["TaiKhoan"] as BTL2.TaiKhoan;
        if (tk != null && !string.IsNullOrEmpty(tk.HoTen))
        {
            return tk.HoTen;
        }
        if (Request.Cookies["TenTaiKhoan"] != null && !string.IsNullOrEmpty(Request.Cookies["TenTaiKhoan"].Value))
        {
            return Server.UrlDecode(Request.Cookies["TenTaiKhoan"].Value);
        }
        return "";
    }
</script>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Giỏ hàng - NEWTECH</title>

    <link href="Content/base.css?v=5" rel="stylesheet" type="text/css" />
    <link href="Content/header.css?v=20261028_109" rel="stylesheet" type="text/css" />
    <link href="Content/footer.css?v=20261028_1" rel="stylesheet" type="text/css" />
    <link href="Content/giohang.css?v=6" rel="stylesheet" type="text/css" />
    <link href="Content/responsive.css?v=2" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="mainForm" runat="server">
        <header class="phan-dau-trang">
            <div class="dau-trang-tren">
                <div class="site-container khoi-tren-header">
                    <a href="TrangChu.aspx" class="logo-thuong-hieu" title="NEWTECH - Trang chủ">
                        <img src="Images/logo-newtech.png" alt="NEWTECH" class="anh-logo-newtech" />
                    </a>
                    <div class="khung-tim-kiem">
                        <input type="text" name="q" id="topSearchInput" class="o-nhap-tim-kiem" 
                               placeholder="Tìm kiếm điện thoại..." 
                               onkeydown="if(event.key === 'Enter'){ event.preventDefault(); window.location.href = 'SanPham.aspx?q=' + encodeURIComponent(this.value); }" />
                        <button type="button" class="nut-tim-kiem" onclick="var v = document.getElementById('topSearchInput').value; window.location.href = 'SanPham.aspx?q=' + encodeURIComponent(v);">Tìm kiếm</button>
                    </div>
                    <div class="nhom-tai-khoan-header">
                        <% 
                            var taiKhoanHienTai = (BTL2.TaiKhoan)Session["TaiKhoan"];
                            if (taiKhoanHienTai == null && Request.Cookies["TenTaiKhoan"] != null && !string.IsNullOrEmpty(Request.Cookies["TenTaiKhoan"].Value))
                            {
                                string ten = Server.UrlDecode(Request.Cookies["TenTaiKhoan"].Value);
                                if (!string.IsNullOrEmpty(ten))
                                {
                                    taiKhoanHienTai = new BTL2.TaiKhoan { 
                                        HoTen = ten, 
                                        Email = Request.Cookies["UserEmail"] != null ? Request.Cookies["UserEmail"].Value : "",
                                        VaiTro = (Request.Cookies["IsAdmin"] != null && Request.Cookies["IsAdmin"].Value == "true") ? "Quản trị viên" : "Khách hàng"
                                    };
                                    Session["TaiKhoan"] = taiKhoanHienTai;
                                }
                            }
                            bool laAdmin = (taiKhoanHienTai != null && taiKhoanHienTai.IsAdmin) || (Request.Cookies["IsAdmin"] != null && Request.Cookies["IsAdmin"].Value == "true");
                            if (taiKhoanHienTai == null) { 
                        %>
                            <a href="DangNhap.aspx" class="nut-header-auth">Đăng nhập</a>
                            <span class="chu-noi-auth">hoặc</span>
                            <a href="DangKy.aspx" class="nut-header-auth">Đăng ký</a>
                        <% } else { %>
                            <span class="loi-chao-nguoi-dung-dark">Chào, <%= Server.HtmlEncode(taiKhoanHienTai.HoTen) %></span>
                            <a href="DangXuat.aspx" class="nut-header-dang-xuat" title="Đăng xuất">Đăng xuất</a>
                        <% } %>
                    </div>
                </div>
            </div>
            <div class="thanh-dieu-huong-duoi">
                <div class="site-container khoi-duoi-header">
                    <nav class="menu-chinh-wrapper">
                        <ul class="menu-dieu-huong">
                            <li><a href="TrangChu.aspx" class="lien-ket-menu">Trang chủ</a></li>
                            <li><a href="SanPham.aspx" class="lien-ket-menu">Sản phẩm</a></li>
                            <li><a href="GioiThieu.aspx" class="lien-ket-menu">Giới thiệu</a></li>
                            <li><a href="DichVu.aspx" class="lien-ket-menu">Dịch vụ</a></li>
                            <li><a href="BaoHanh.aspx" class="lien-ket-menu">Bảo hành</a></li>
                            <% if (laAdmin) { %>
                                <li><a href="QuanLy.aspx" class="lien-ket-menu">Quản lý</a></li>
                            <% } %>
                        </ul>
                    </nav>
                    <a href="GioHang.aspx" class="nut-gio-hang" title="Giỏ hàng">
                        <span>Giỏ hàng</span>
                    </a>
                </div>
            </div>
        </header>

        <main class="khung-chinh-trang">
            <div class="site-container khung-trang-gio-hang">
                <asp:Panel ID="pnlDatHangThanhCong" runat="server" Visible="false" CssClass="khung-gio-hang-trong">
                    <div class="vong-tron-icon-gio-trong icon-thanh-cong">
                        <img src="Images/check.jpg" alt="Đặt hàng thành công" width="32" height="32" />
                    </div>
                    <h1 class="tieu-de-gio-trong">Đặt hàng thành công!</h1>
                    <p class="phu-de-gio-trong">
                        Cảm ơn bạn đã lựa chọn NEWTECH. Nhân viên tư vấn sẽ liên hệ để xác nhận và giao hàng nhanh trong 2 giờ.
                    </p>
                    <a href="SanPham.aspx" class="nut-kham-pha-san-pham">Tiếp tục mua sắm</a>
                </asp:Panel>

                <asp:Panel ID="pnlCoSanPham" runat="server">
                    <span style="display:none;">
                        <asp:Literal ID="litSoLuongTieuDe" runat="server" />
                        <asp:Literal ID="litSoLuongTamTinh" runat="server" />
                        <asp:Literal ID="litTongTienTamTinh" runat="server" />
                        <asp:LinkButton ID="btnXoaGioHang" runat="server" OnClick="btnXoaGioHang_Click" />
                    </span>

                    <h1 class="tieu-de-tuy-chinh-gio-hang">Giỏ hàng của bạn</h1>

                    <div class="hop-tuy-chinh-gio-hang">
                        <div class="danh-sach-muc-gio-hang">
                            <asp:Repeater ID="rptGioHang" runat="server" OnItemDataBound="rptGioHang_ItemDataBound">
                                <ItemTemplate>
                                    <div class="muc-gio-hang">
                                        <div class="cot-trai-muc-gio">
                                            <div class="hop-anh-muc-gio">
                                                <asp:Image ID="imgThumb" runat="server" />
                                            </div>
                                            <div class="thong-tin-chu-muc-gio">
                                                <h3 class="tieu-de-muc-gio">
                                                    <asp:HyperLink ID="lnkTenSP" runat="server" />
                                                </h3>
                                                <div class="phu-de-muc-gio">
                                                    <asp:Literal ID="litSubTitle" runat="server" />
                                                </div>
                                                <div class="the-thuong-hieu-muc-gio">
                                                    <asp:Literal ID="litBrandColor" runat="server" />
                                                </div>
                                            </div>
                                        </div>

                                        <div class="cot-phai-muc-gio">
                                            <div class="bo-tang-giam-so-luong">
                                                <asp:HyperLink ID="lnkGiam" runat="server" CssClass="nut-tang-giam" ToolTip="Giảm">−</asp:HyperLink>
                                                <span class="gia-tri-tang-giam"><asp:Literal ID="litSoLuong" runat="server" /></span>
                                                <asp:HyperLink ID="lnkTang" runat="server" CssClass="nut-tang-giam" ToolTip="Tăng">+</asp:HyperLink>
                                            </div>

                                            <div class="gia-tien-muc-gio">
                                                <asp:Literal ID="litThanhTien" runat="server" />
                                            </div>

                                            <asp:HyperLink ID="lnkXoa" runat="server" CssClass="nut-xoa-muc-gio" ToolTip="Xóa sản phẩm">Xóa</asp:HyperLink>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <div class="duong-phan-cach-gio-hang"></div>

                        <div class="chan-hop-gio-hang">
                            <div class="hang-tong-tien-gio-hang">
                                <span class="chu-tong-tien-gio-hang">Tổng tiền:</span>
                                <span class="so-tong-tien-gio-hang">
                                    <asp:Literal ID="litTongThanhToan" runat="server" />
                                </span>
                            </div>

                            <div class="hang-thao-tac-gio-hang">
                                <a href="SanPham.aspx" class="nut-tiep-tuc-mua-sam">Tiếp tục mua sắm</a>
                                <button type="button" class="nut-dat-hang-gio-hang" onclick="moModalThanhToan()">Đặt hàng</button>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlGioHangTrong" runat="server" Visible="false" CssClass="khung-gio-hang-trong">
                    <div class="vong-tron-icon-gio-trong">
                        <img src="Images/cart.png" alt="Giỏ hàng trống" width="28" height="28" />
                    </div>
                    <h1 class="tieu-de-gio-trong">Giỏ hàng đang trống</h1>
                    <p class="phu-de-gio-trong">Hãy chọn một chiếc điện thoại bạn yêu thích.</p>
                    <a href="SanPham.aspx" class="nut-kham-pha-san-pham">Khám phá sản phẩm</a>
                </asp:Panel>
            </div>
        </main>

        <footer class="phan-chan-trang">
            <div class="site-container">
                <div class="luoi-chan-trang">
                    <section class="cot-chan-trang">
                        <a href="TrangChu.aspx" class="logo-chan-trang" title="NEWTECH - Trang chủ">
                            <img src="Images/logo-newtech.png" alt="NEWTECH" class="anh-logo-chan-trang" />
                        </a>
                        <p>Điện thoại chính hãng, dịch vụ tử tế và trải nghiệm mua sắm không phức tạp.</p>
                        <b>KẾT NỐI CÔNG NGHỆ, NÂNG TẦM TRẢI NGHIỆM</b>
                    </section>
                    <nav class="cot-chan-trang">
                        <h4>Khám phá</h4>
                        <ul>
                            <li><a href="TrangChu.aspx">Trang chủ</a></li>
                            <li><a href="SanPham.aspx">Sản phẩm</a></li>
                            <li><a href="GioiThieu.aspx">Giới thiệu</a></li>
                            <li><a href="DichVu.aspx">Dịch vụ</a></li>
                            <li><a href="GioHang.aspx">Giỏ hàng</a></li>
                        </ul>
                    </nav>
                    <nav class="cot-chan-trang">
                        <h4>Hỗ trợ khách hàng</h4>
                        <ul>
                            <li><a href="BaoHanh.aspx">Chính sách bảo hành</a></li>
                            <li><a href="GioiThieu.aspx">Về chúng tôi</a></li>
                            <li><a href="GioHang.aspx">Kiểm tra giỏ hàng</a></li>
                            <li><a href="TrangChu.aspx#about">Điều khoản sử dụng</a></li>
                        </ul>
                    </nav>
                    <address class="cot-chan-trang">
                        <h4>Liên hệ NEWTECH</h4>
                        <p>
                            <small>HOTLINE</small>
                            <a href="tel:0399999999" class="hotline-lien-he">039 9999999</a>
                        </p>
                        <p>
                            <small>EMAIL</small>
                            <a href="mailto:minhnguyen76@gmail.com">minhnguyen76@gmail.com</a>
                        </p>
                        <p>
                            <small>GIỜ PHỤC VỤ</small>
                            <span>08:00 – 22:00, Thứ 2 – Chủ nhật</span>
                        </p>
                    </address>
                </div>

                <hr />

                <div class="day-chan-trang">
                    <small>© 2026 NEWTECH. Bảo lưu mọi quyền.</small>
                    <p>Sản phẩm chính hãng · Thanh toán an toàn · Hỗ trợ tận tâm</p>
                </div>
            </div>
        </footer>
        <div id="modalXacNhanGiaoHang" class="lop-phu-hop-thoai-thanh-toan" style="display: none;">
            <div class="hop-thoai-thanh-toan">
                <div class="dau-hop-thoai">
                    <h2 class="tieu-de-hop-thoai">Xác nhận người nhận</h2>
                    <button type="button" class="nut-dong-hop-thoai" onclick="dongModalThanhToan()">Đóng</button>
                </div>

                <div id="modalErrorMsg" class="thong-bao-loi-hop-thoai" style="display: none;"></div>

                <div class="nhom-nhap-hop-thoai">
                    <label class="nhan-nhap-hop-thoai" for="txtHoTenNhan">Họ và tên người nhận</label>
                    <input type="text" id="txtHoTenNhan" name="txtHoTenNhan" class="o-nhap-hop-thoai o-nhap-chi-doc" readonly="readonly" value="<%= Server.HtmlEncode(LayTenTaiKhoan()) %>" placeholder="Họ và tên người nhận" />
                </div>

                <div class="hang-nhap-hop-thoai">
                    <div class="nhom-nhap-hop-thoai">
                        <label class="nhan-nhap-hop-thoai" for="txtSoDienThoai">Số điện thoại</label>
                        <input type="tel" id="txtSoDienThoai" name="txtSoDienThoai" class="o-nhap-hop-thoai" placeholder="Ví dụ: 0901234567" value="" />
                    </div>
                    <div class="nhom-nhap-hop-thoai">
                        <label class="nhan-nhap-hop-thoai" for="txtEmailNhan">Email</label>
                        <input type="email" id="txtEmailNhan" name="txtEmailNhan" class="o-nhap-hop-thoai" placeholder="Ví dụ: ban@example.com" value="" />
                    </div>
                </div>

                <div class="nhom-nhap-hop-thoai">
                    <label class="nhan-nhap-hop-thoai" for="txtDiaChiNhan">Địa chỉ nhận hàng</label>
                    <input type="text" id="txtDiaChiNhan" name="txtDiaChiNhan" class="o-nhap-hop-thoai" placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố" value="" />
                </div>

                <div class="nhom-nhap-hop-thoai">
                    <label class="nhan-nhap-hop-thoai" for="txtGhiChu">Ghi chú (không bắt buộc)</label>
                    <input type="text" id="txtGhiChu" name="txtGhiChu" class="o-nhap-hop-thoai" placeholder="Ví dụ: Gọi trước khi giao" value="" />
                </div>

                <div class="hang-nut-hop-thoai">
                    <button type="button" class="nut-huy-hop-thoai" onclick="dongModalThanhToan()">Hủy</button>
                    <asp:Button ID="btnDatHang" runat="server" Text="Xác nhận thông tin" CssClass="nut-xac-nhan-hop-thoai" OnClick="btnDatHang_Click" OnClientClick="return kiemTraXacNhanGiaoHang();" />
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function moModalThanhToan() {
            var modal = document.getElementById("modalXacNhanGiaoHang");
            if (!modal) return;

            var hoTenServer = "<%= Server.HtmlEncode(LayTenTaiKhoan()) %>";
            var hoTenInput = document.getElementById("txtHoTenNhan");

            if (!hoTenServer) {
                var cookies = document.cookie.split(";");
                for (var i = 0; i < cookies.length; i++) {
                    var c = cookies[i].trim();
                    if (c.indexOf("TenTaiKhoan=") === 0) {
                        try {
                            hoTenServer = decodeURIComponent(c.substring("TenTaiKhoan=".length));
                        } catch (e) { }
                        break;
                    }
                }
            }

            if (!hoTenServer) {
                var currentUser = JSON.parse(localStorage.getItem("currentUser") || "null");
                if (currentUser && (currentUser.hoTen || currentUser.username)) {
                    hoTenServer = currentUser.hoTen || currentUser.username;
                }
            }

            if (!hoTenServer) {
                alert("Vui lòng đăng nhập tài khoản để đặt hàng!");
                window.location.href = "DangNhap.aspx";
                return;
            }

            if (hoTenInput) {
                hoTenInput.value = hoTenServer;
                hoTenInput.readOnly = true;
            }

            var sdtInput = document.getElementById("txtSoDienThoai");
            var emailInput = document.getElementById("txtEmailNhan");
            var diaChiInput = document.getElementById("txtDiaChiNhan");
            var ghiChuInput = document.getElementById("txtGhiChu");

            if (sdtInput) sdtInput.value = "";
            if (emailInput) emailInput.value = "";
            if (diaChiInput) diaChiInput.value = "";
            if (ghiChuInput) ghiChuInput.value = "";

            var errDiv = document.getElementById("modalErrorMsg");
            if (errDiv) {
                errDiv.style.display = "none";
                errDiv.innerText = "";
            }

            modal.style.display = "flex";
            document.body.style.overflow = "hidden";
        }

        function dongModalThanhToan() {
            var modal = document.getElementById("modalXacNhanGiaoHang");
            if (modal) {
                modal.style.display = "none";
                document.body.style.overflow = "auto";
            }
        }

        function kiemTraXacNhanGiaoHang() {
            var hoTen = document.getElementById("txtHoTenNhan").value.trim();
            var sdt = document.getElementById("txtSoDienThoai").value.trim();
            var email = document.getElementById("txtEmailNhan").value.trim();
            var diaChi = document.getElementById("txtDiaChiNhan").value.trim();
            var errDiv = document.getElementById("modalErrorMsg");

            errDiv.style.display = "none";
            errDiv.innerText = "";

            if (!hoTen) {
                errDiv.innerText = "Vui lòng đăng nhập tài khoản để đặt hàng!";
                errDiv.style.display = "block";
                return false;
            }
            if (!sdt) {
                errDiv.innerText = "Vui lòng nhập số điện thoại nhận hàng!";
                errDiv.style.display = "block";
                return false;
            }
            if (email) {
                var emailReg = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!emailReg.test(email)) {
                    errDiv.innerText = "Địa chỉ email không hợp lệ!";
                    errDiv.style.display = "block";
                    return false;
                }
            }
            if (!diaChi) {
                errDiv.innerText = "Vui lòng nhập địa chỉ nhận hàng!";
                errDiv.style.display = "block";
                return false;
            }
            return true;
        }

        window.addEventListener("click", function (e) {
            var modal = document.getElementById("modalXacNhanGiaoHang");
            if (e.target === modal) {
                dongModalThanhToan();
            }
        });
    </script>
</body>
</html>
