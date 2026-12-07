<%@ Page Title="Trang chủ" Language="C#" AutoEventWireup="true" CodeBehind="TrangChu.aspx.cs" Inherits="BTL2.TrangChu" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Trang chủ - NEWTECH - Điện thoại chính hãng</title>

    <link href="Content/base.css?v=5" rel="stylesheet" type="text/css" />
    <link href="Content/header.css?v=20261028_109" rel="stylesheet" type="text/css" />
    <link href="Content/footer.css?v=20261028_1" rel="stylesheet" type="text/css" />
    <link href="Content/trangchu.css?v=3" rel="stylesheet" type="text/css" />
    <link href="Content/sanpham.css?v=1001" rel="stylesheet" type="text/css" />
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
                            <li><a href="TrangChu.aspx" class="lien-ket-menu active">Trang chủ</a></li>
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
            <div class="site-container">

                <section class="phan-banner-chinh">
                    <div class="luoi-banner-chinh">
                        <div class="the-banner-trai">
                            <span class="nhan-huy-hieu">THẾ HỆ MỚI 2026</span>
                            <h1 class="tieu-de-banner">Đỉnh cao công nghệ.<br />Trong tầm tay bạn.</h1>
                            <p class="phu-de-banner">
                                NEWTECH tuyển chọn những dòng điện thoại cao cấp nhất từ Apple, Samsung, Google, Xiaomi và OPPO với chính sách bảo hành 12 tháng chính hãng.
                            </p>
                            <div class="nhom-nut-banner">
                                <a href="SanPham.aspx" class="nut-chinh">
                                    Khám phá bộ sưu tập
                                    <img src="Images/arrow-right-white.jpg" alt="Khám phá" width="18" height="18" />
                                </a>
                                <a href="SanPham.aspx" class="lien-ket-phu-banner">Trả góp 0% · Thu cũ đổi mới</a>
                            </div>
                        </div>

                        <div class="the-banner-phai">
                            <img src="Images/iphone16promax.jpg" alt="iPhone 16 Pro Max Flagship" />
                        </div>
                    </div>
                </section>

                <section class="phan-noi-bat">
                    <div class="khoi-dau-phan">
                        <h2 class="tieu-de-phan">Sản phẩm nổi bật</h2>
                    </div>

                    <div class="luoi-san-pham">
                        <asp:Repeater ID="rptDanhSachSanPham" runat="server" OnItemDataBound="rptDanhSachSanPham_ItemDataBound">
                            <ItemTemplate>
                                <div class="the-san-pham">
                                    <asp:HyperLink ID="lnkAnh" runat="server" CssClass="khung-anh-san-pham">
                                        <asp:Image ID="imgSP" runat="server" />
                                    </asp:HyperLink>

                                    <div class="thong-tin-san-pham">
                                        <h3 class="ten-san-pham">
                                            <asp:HyperLink ID="lnkTenSP" runat="server" />
                                        </h3>
                                        <div class="phu-de-san-pham"><asp:Literal ID="litMoTaNgan" runat="server" /></div>
                                        <div class="danh-gia-sao">★★★★★</div>

                                        <div class="hop-gia-san-pham">
                                            <span class="gia-hien-tai"><asp:Literal ID="litGia" runat="server" /></span>
                                        </div>

                                        <asp:Literal ID="litNutThemGio" runat="server" />
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </section>

                <section class="banner-thu-cu-doi-moi" id="services">
                    <div class="khung-anh-thu-cu">
                        <img src="Images/macro-phone.jpg" alt="NEWTECH Thu Cũ Đổi Mới" />
                    </div>

                    <div class="noi-dung-thu-cu">
                        <span class="huy-hieu-thu-cu">CHƯƠNG TRÌNH NEWTECH RENEW</span>
                        <h2 class="tieu-de-thu-cu">Lên đời điện thoại mới.<br />Trợ giá đến 3.000.000đ.</h2>
                        <p class="mo-ta-thu-cu">
                            Mang máy cũ của bạn đến bất kỳ chi nhánh NEWTECH nào để được định giá nhanh trong 5 phút. Hỗ trợ thu cũ đổi mới tất cả các hãng.
                        </p>
                        <a href="SanPham.aspx" class="nut-mau-chanh">
                            Khám phá ngay
                            <img src="Images/arrow-right.jpg" alt="Khám phá ngay" width="18" height="18" />
                        </a>
                    </div>
                </section>

                <section class="luoi-cam-ket" id="about">
                    <div class="the-cam-ket">
                        <span class="so-cam-ket">01</span>
                        <h3 class="tieu-de-cam-ket">Giao nhanh 2 giờ</h3>
                        <p class="mo-ta-cam-ket">Nhận máy sớm tại nội thành</p>
                    </div>

                    <div class="the-cam-ket">
                        <span class="so-cam-ket">02</span>
                        <h3 class="tieu-de-cam-ket">Bảo hành chính hãng</h3>
                        <p class="mo-ta-cam-ket">An tâm trong suốt quá trình sử dụng</p>
                    </div>

                    <div class="the-cam-ket">
                        <span class="so-cam-ket">03</span>
                        <h3 class="tieu-de-cam-ket">Đổi mới 30 ngày</h3>
                        <p class="mo-ta-cam-ket">Nhanh chóng và dễ dàng</p>
                    </div>
                </section>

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
    </form>

    <script>

        function themVaoGio(productId, productName) {
            window.location.href = 'GioHang.aspx?action=add&id=' + productId;
        }

        function muaNgay(productId) {
            window.location.href = 'GioHang.aspx?action=add&id=' + productId;
        }
    </script>
</body>
</html>
