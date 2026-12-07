<%@ Page Title="Đăng ký tài khoản" Language="C#" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs"
    Inherits="BTL2.DangKy" %>

    <!DOCTYPE html>
    <html lang="vi">

    <head runat="server">
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Đăng ký tài khoản - NEWTECH</title>

        <link href="Content/base.css?v=5" rel="stylesheet" type="text/css" />
        <link href="Content/header.css?v=20261028_109" rel="stylesheet" type="text/css" />
        <link href="Content/footer.css?v=20261028_1" rel="stylesheet" type="text/css" />
        <link href="Content/taikhoan.css?v=20261106_2col" rel="stylesheet" type="text/css" />
        <link href="Content/responsive.css?v=2" rel="stylesheet" type="text/css" />
        <style>
            .khung-dang-ky .hop-dang-ky {
                max-width: 760px !important;
                width: 100% !important;
            }
            .luoi-hai-cot {
                display: grid !important;
                grid-template-columns: 1fr 1fr !important;
                gap: 0 20px !important;
            }
            .cot-toan-chieu {
                grid-column: span 2 !important;
            }
            @media (max-width: 650px) {
                .luoi-hai-cot {
                    grid-template-columns: 1fr !important;
                }
                .cot-toan-chieu {
                    grid-column: span 1 !important;
                }
            }
        </style>
    </head>

    <body>
        <form id="mainForm" runat="server" novalidate="novalidate">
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
                            <button type="button" class="nut-tim-kiem"
                                onclick="var v = document.getElementById('topSearchInput').value; window.location.href = 'SanPham.aspx?q=' + encodeURIComponent(v);">Tìm
                                kiếm</button>
                        </div>
                        <div class="nhom-tai-khoan-header">
                            <% var taiKhoanHienTai=(BTL2.TaiKhoan)Session["TaiKhoan"]; if (taiKhoanHienTai==null &&
                                Request.Cookies["TenTaiKhoan"] !=null &&
                                !string.IsNullOrEmpty(Request.Cookies["TenTaiKhoan"].Value)) { string
                                ten=Server.UrlDecode(Request.Cookies["TenTaiKhoan"].Value); if
                                (!string.IsNullOrEmpty(ten)) { taiKhoanHienTai=new BTL2.TaiKhoan { HoTen=ten,
                                Email=Request.Cookies["UserEmail"] !=null ? Request.Cookies["UserEmail"].Value : "" ,
                                VaiTro=(Request.Cookies["IsAdmin"] !=null && Request.Cookies["IsAdmin"].Value=="true" )
                                ? "Quản trị viên" : "Khách hàng" }; Session["TaiKhoan"]=taiKhoanHienTai; } } bool
                                laAdmin=(taiKhoanHienTai !=null && taiKhoanHienTai.IsAdmin) ||
                                (Request.Cookies["IsAdmin"] !=null && Request.Cookies["IsAdmin"].Value=="true" ); if
                                (taiKhoanHienTai==null) { %>
                                <a href="DangNhap.aspx" class="nut-header-auth">Đăng nhập</a>
                                <span class="chu-noi-auth">hoặc</span>
                                <a href="DangKy.aspx" class="nut-header-auth">Đăng ký</a>
                                <% } else { %>
                                    <span class="loi-chao-nguoi-dung-dark">Chào, <%=
                                            Server.HtmlEncode(taiKhoanHienTai.HoTen) %></span>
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

            <main class="khung-chinh-trang khung-dang-ky">
                <div class="hop-dang-ky">
                    <h1 class="tieu-de-dang-ky">ĐĂNG KÝ</h1>

                    <div class="luoi-hai-cot">
                        <div class="nhom-nhap-lieu">
                            <label for="hoTen">
                                <span>Họ và tên <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiHoTen" style="color: #e02424;"></span>
                            </label>
                            <input type="text" id="hoTen" name="hoTen" placeholder="Nhập họ và tên" />
                        </div>

                        <div class="nhom-nhap-lieu">
                            <label for="email">
                                <span>Email <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiEmail" style="color: #e02424;"></span>
                            </label>
                            <input type="text" id="email" name="email" placeholder="Nhập địa chỉ email" />
                        </div>

                        <div class="nhom-nhap-lieu">
                            <label for="sdt">
                                <span>Số điện thoại <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiSdt" style="color: #e02424;"></span>
                            </label>
                            <input type="text" id="sdt" name="sdt" placeholder="Nhập số điện thoại" />
                        </div>

                        <div class="nhom-nhap-lieu">
                            <label for="lopHanhChinh">
                                <span>Lớp hành chính <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiLopHanhChinh" style="color: #e02424;"></span>
                            </label>
                            <input type="text" id="lopHanhChinh" name="lopHanhChinh" placeholder="Ví dụ: 21CNTT1 (5-10 ký tự, 2 số đầu)" />
                        </div>

                        <div class="nhom-nhap-lieu cot-toan-chieu">
                            <label for="queQuan">
                                <span>Quê quán <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiQueQuan" style="color: #e02424;"></span>
                            </label>
                            <select name="queQuan" id="queQuan">
                                <option value="">-- Chọn Quê Quán --</option>
                                <option value="Hà Nội">Hà Nội</option>
                                <option value="Hải Phòng">Hải Phòng</option>
                                <option value="Hải Dương">Hải Dương</option>
                                <option value="Sơn La">Sơn La</option>
                                <option value="Đà Nẵng">Đà Nẵng</option>
                                <option value="TP. Hồ Chí Minh">TP. Hồ Chí Minh</option>
                                <option value="Nam Định">Nam Định</option>
                                <option value="Thái Bình">Thái Bình</option>
                                <option value="Nghệ An">Nghệ An</option>
                                <option value="Thanh Hóa">Thanh Hóa</option>
                                <option value="Khác">Khác</option>
                            </select>
                        </div>

                        <div class="nhom-nhap-lieu">
                            <label for="matKhau">
                                <span>Mật khẩu <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiMatKhau" style="color: #e02424;"></span>
                            </label>
                            <input type="password" id="matKhau" name="matKhau" placeholder="Tối thiểu 6 ký tự" />
                        </div>

                        <div class="nhom-nhap-lieu">
                            <label for="xacNhanMatKhau">
                                <span>Xác nhận mật khẩu <span style="color: red;">*</span></span>
                                <span class="thong-bao-loi-nhap" id="loiXacNhanMatKhau" style="color: #e02424;"></span>
                            </label>
                            <input type="password" id="xacNhanMatKhau" name="xacNhanMatKhau"
                                placeholder="Nhập lại mật khẩu" />
                        </div>
                    </div>

                    <div class="hop-kiem-mat-khau">
                        <input type="checkbox" id="showPassword" onclick="togglePasswordVisibility()" />
                        <label for="showPassword">Hiện mật khẩu</label>
                    </div>

                    <button type="submit" id="btnDangKy" name="btnDangKy" class="nut-dang-ky"
                        onclick="return xuLyDangKy();">
                        ĐĂNG KÝ
                    </button>

                    <p class="chuyen-trang">
                        Bạn đã có tài khoản? <a href="DangNhap.aspx">Đăng nhập</a>
                    </p>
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

        <script type="text/javascript">
            function xuLyDangKy() {
                var hopLe = true;

                var hoTen = document.getElementById("hoTen").value.trim();
                var email = document.getElementById("email").value.trim();
                var sdt = document.getElementById("sdt") ? document.getElementById("sdt").value.trim() : "";
                var queQuan = document.getElementById("queQuan") ? document.getElementById("queQuan").value : "";
                var lopHanhChinh = document.getElementById("lopHanhChinh") ? document.getElementById("lopHanhChinh").value.trim() : "";
                var matKhau = document.getElementById("matKhau").value;
                var xacNhan = document.getElementById("xacNhanMatKhau").value;

                var emailReg = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
                var sdtReg = /^[0-9]{10,11}$/;
                var haiSoDauReg = /^[0-9]{2}/;

                if (hoTen === "") {
                    document.getElementById("loiHoTen").innerText = "Vui lòng nhập họ và tên";
                    hopLe = false;
                } else {
                    document.getElementById("loiHoTen").innerText = "";
                }

                if (email === "") {
                    document.getElementById("loiEmail").innerText = "Vui lòng nhập email";
                    hopLe = false;
                } else if (!emailReg.test(email)) {
                    document.getElementById("loiEmail").innerText = "Định dạng Email không hợp lệ!";
                    hopLe = false;
                } else {
                    document.getElementById("loiEmail").innerText = "";
                }

                if (document.getElementById("loiSdt")) {
                    if (sdt === "") {
                        document.getElementById("loiSdt").innerText = "Vui lòng nhập số điện thoại";
                        hopLe = false;
                    } else if (!sdtReg.test(sdt)) {
                        document.getElementById("loiSdt").innerText = "Số điện thoại phải từ 10 đến 11 chữ số!";
                        hopLe = false;
                    } else {
                        document.getElementById("loiSdt").innerText = "";
                    }
                }
                if (queQuan === "") {
                    document.getElementById("loiQueQuan").innerText = "Vui lòng chọn quê quán!";
                    hopLe = false;
                } else {
                    document.getElementById("loiQueQuan").innerText = "";
                }
                if (lopHanhChinh === "") {
                    document.getElementById("loiLopHanhChinh").innerText = "Vui lòng nhập lớp hành chính!";
                    hopLe = false;
                } else if (lopHanhChinh.length < 5 || lopHanhChinh.length > 10) {
                    document.getElementById("loiLopHanhChinh").innerText = "Lớp hành chính phải từ 5 đến 10 ký tự!";
                    hopLe = false;
                } else if (!haiSoDauReg.test(lopHanhChinh)) {
                    document.getElementById("loiLopHanhChinh").innerText = "2 ký tự đầu bắt buộc phải là số!";
                    hopLe = false;
                } else {
                    document.getElementById("loiLopHanhChinh").innerText = "";
                }

                if (matKhau === "") {
                    document.getElementById("loiMatKhau").innerText = "Vui lòng nhập mật khẩu";
                    hopLe = false;
                } else {
                    document.getElementById("loiMatKhau").innerText = "";
                }

                if (xacNhan === "") {
                    document.getElementById("loiXacNhanMatKhau").innerText = "Vui lòng xác nhận mật khẩu";
                    hopLe = false;
                } else if (matKhau !== xacNhan) {
                    document.getElementById("loiXacNhanMatKhau").innerText = "Mật khẩu không khớp";
                    hopLe = false;
                } else {
                    document.getElementById("loiXacNhanMatKhau").innerText = "";
                }

                return hopLe;
            }

            function togglePasswordVisibility() {
                var p = document.getElementById("matKhau");
                var pc = document.getElementById("xacNhanMatKhau");
                if (p.type === "password") {
                    p.type = "text";
                    pc.type = "text";
                } else {
                    p.type = "password";
                    pc.type = "password";
                }
            }
        </script>
    </body>

    </html>