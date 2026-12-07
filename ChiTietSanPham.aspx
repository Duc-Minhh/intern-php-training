<%@ Page Title="Chi tiết sản phẩm" Language="C#" AutoEventWireup="true" CodeBehind="ChiTietSanPham.aspx.cs" Inherits="BTL2.ChiTietSanPham" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Chi tiết sản phẩm - NEWTECH</title>

    <link href="Content/base.css?v=5" rel="stylesheet" type="text/css" />
    <link href="Content/header.css?v=20261028_109" rel="stylesheet" type="text/css" />
    <link href="Content/footer.css?v=20261028_1" rel="stylesheet" type="text/css" />
    <link href="Content/sanpham.css?v=1002" rel="stylesheet" type="text/css" />
    <link href="Content/responsive.css?v=3" rel="stylesheet" type="text/css" />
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
                            <li><a href="SanPham.aspx" class="lien-ket-menu active">Sản phẩm</a></li>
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
            <div class="site-container khung-trang-chi-tiet">
                <div class="thanh-quay-lai">
                    <a href="javascript:history.back()" class="nut-quay-lai-chi-tiet">‹ Quay lại</a>
                </div>

                <asp:Panel ID="pnlChiTiet" runat="server">
                    <div class="the-chi-tiet-san-pham">
                        <div class="cot-trai-chi-tiet">
                            <div class="khung-anh-chinh-chi-tiet">
                                <asp:Image ID="imgSanPham" runat="server" />
                            </div>
                            <div class="hang-anh-nho-chi-tiet">
                                <div class="nut-anh-nho-chi-tiet">
                                    <asp:Image ID="imgThumbDetail" runat="server" />
                                </div>
                            </div>
                        </div>

                        <div class="cot-phai-chi-tiet">
                            <asp:Literal ID="litThuongHieu" runat="server" Visible="false" />
                            <h1 class="tieu-de-san-pham-chi-tiet"><asp:Literal ID="litTenSP" runat="server" /></h1>
                            <div class="phu-de-san-pham-chi-tiet"><asp:Literal ID="litMoTaNgan" runat="server" /></div>
                            <div class="danh-gia-sao-chi-tiet">★★★★★</div>

                            <div class="hang-gia-chi-tiet">
                                <span class="nhan-gia-chi-tiet">Giá bán:</span>
                                <span class="gia-hien-tai-chi-tiet"><asp:Literal ID="litGia" runat="server" /></span>
                            </div>

                            <div class="hop-thong-so-chi-tiet">
                                <div class="tieu-de-hop-thong-so">Thông số kỹ thuật</div>
                                <div class="danh-sach-hop-thong-so">
                                    <asp:Repeater ID="rptThongSo" runat="server" OnItemDataBound="rptThongSo_ItemDataBound">
                                        <ItemTemplate>
                                            <div class="muc-thong-so-chi-tiet">
                                                <asp:Literal ID="litThongSo" runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <asp:Literal ID="litPhienBan" runat="server" Visible="false" />
                            </div>

                            <div class="hang-nut-thao-tac-chi-tiet">
                                <button type="button" id="btnThemVaoGio" runat="server" class="nut-them-gio-chi-tiet">
                                    <span>THÊM VÀO GIỎ</span>
                                </button>
                                <button type="button" id="btnMuaNgay" runat="server" class="nut-mua-ngay-chi-tiet">
                                    <span>MUA NGAY</span>
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="the-mo-ta-chi-tiet">
                        <h2 class="tieu-de-the-mo-ta">Mô tả sản phẩm</h2>
                        <p class="noi-dung-the-mo-ta"><asp:Literal ID="litMoTa" runat="server" /></p>
                    </div>
                    <section class="phan-san-pham-lien-quan">
                        <div class="hang-tieu-de-lien-quan">
                            <h2 class="tieu-de-lien-quan">Sản phẩm liên quan</h2>
                            <a href="SanPham.aspx" class="xem-tat-ca-lien-quan">Xem tất cả →</a>
                        </div>

                        <div class="luoi-san-pham">
                            <asp:Repeater ID="rptSanPhamLienQuan" runat="server" OnItemDataBound="rptSanPhamLienQuan_ItemDataBound">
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
                </asp:Panel>

                <asp:Panel ID="pnlKhongTonTai" runat="server" Visible="false">
                    <div class="khung-khong-ton-tai">
                        <h2>Sản phẩm không tồn tại</h2>
                        <p class="mo-ta-khong-ton-tai">Sản phẩm bạn đang tìm kiếm không tồn tại hoặc đã ngừng kinh doanh.</p>
                        <a href="SanPham.aspx" class="nut-chinh">Quay lại danh sách sản phẩm</a>
                    </div>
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
    </form>

    <script>
        function themVaoGio(prodId) {
            if (prodId > 0) {
                window.location.href = 'GioHang.aspx?action=add&id=' + prodId;
            }
        }
        function muaNgay(prodId) {
            if (prodId > 0) {
                window.location.href = 'GioHang.aspx?action=add&id=' + prodId;
            }
        }
    </script>
</body>
</html>
