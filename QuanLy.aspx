<%@ Page Title="Quản lý cửa hàng - NEWTECH Admin" Language="C#" AutoEventWireup="true" CodeBehind="QuanLy.aspx.cs" Inherits="BTL2.QuanLy" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Tổng quan cửa hàng - NEWTECH Administration</title>

    <link href="Content/base.css?v=5" rel="stylesheet" type="text/css" />
    <link href="Content/header.css?v=20261028_109" rel="stylesheet" type="text/css" />
    <link href="Content/footer.css?v=20261028_1" rel="stylesheet" type="text/css" />
    <link href="Content/quanly.css?v=4" rel="stylesheet" type="text/css" />
    <link href="Content/responsive.css?v=2" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="formQuanLy" runat="server">
        <% if (!string.IsNullOrEmpty(ThongBaoThanhCong)) { %>
            <div class="toast-thanh-cong-ql" id="toastThanhCong">
                <span><%= Server.HtmlEncode(ThongBaoThanhCong) %></span>
                <button type="button" onclick="this.parentElement.remove()" style="background:none; border:none; color:#fff; cursor:pointer; font-size:16px; margin-left:8px;">✕</button>
            </div>
            <script type="text/javascript">
                setTimeout(function () {
                    var t = document.getElementById('toastThanhCong');
                    if (t) t.remove();
                }, 4000);
            </script>
        <% } %>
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
                        <span class="loi-chao-nguoi-dung-dark">Quản trị viên <strong>Admin</strong></span>
                        <a href="DangXuat.aspx" class="nut-header-dang-xuat" title="Đăng xuất">Đăng xuất</a>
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
                            <li><a href="QuanLy.aspx" class="lien-ket-menu active">Quản lý</a></li>
                        </ul>
                    </nav>
                    <a href="GioHang.aspx" class="nut-gio-hang" title="Giỏ hàng">
                        <span>Giỏ hàng</span>
                    </a>
                </div>
            </div>
        </header>
        <main class="khung-chinh-quan-ly">
            <div class="site-container">
                <div class="dau-trang-quan-ly">
                    <h1 class="tieu-de-trang-quan-ly">Tổng quan cửa hàng</h1>
                </div>
                <div class="luoi-thong-ke-quan-ly">
                    <div class="the-thong-ke">
                        <div class="nhan-thong-ke">Doanh thu hôm nay</div>
                        <div class="gia-tri-thong-ke">108,4 triệu</div>
                    </div>
                    <div class="the-thong-ke">
                        <div class="nhan-thong-ke">Đơn hàng mới</div>
                        <div class="gia-tri-thong-ke">24</div>
                    </div>
                    <div class="the-thong-ke">
                        <div class="nhan-thong-ke">Sản phẩm</div>
                        <div class="gia-tri-thong-ke">128</div>
                    </div>
                    <div class="the-thong-ke">
                        <div class="nhan-thong-ke">Khách hàng</div>
                        <div class="gia-tri-thong-ke">2.840</div>
                    </div>
                </div>
                <div class="the-noi-dung-quan-ly">
                    <div class="dau-the-quan-ly">
                        <div>
                            <h2 class="tieu-de-the-quan-ly">Đơn hàng gần đây</h2>
                        </div>
                        <span class="huy-hieu-vien-thuoc"><%= ((List<BTL2.DonHang>)Application["DanhSachDonHang"])?.Count ?? 0 %> đơn</span>
                    </div>

                    <div class="khung-bang-quan-ly">
                        <table class="bang-quan-ly">
                            <thead>
                                <tr>
                                    <th>MÃ ĐƠN</th>
                                    <th>KHÁCH HÀNG</th>
                                    <th>SẢN PHẨM</th>
                                    <th>TỔNG TIỀN</th>
                                    <th>TRẠNG THÁI</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptDonHang" runat="server" OnItemCommand="rptDonHang_ItemCommand">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="ma-don-hang"><%# Eval("MaDon") %></td>
                                            <td class="khach-hang-don-hang"><%# Eval("KhachHang") %></td>
                                            <td class="san-pham-don-hang"><%# Eval("SanPham") %></td>
                                            <td class="tong-tien-don-hang"><%# Eval("TongTienDinhDang") %></td>
                                            <td>
                                                <%# Eval("TrangThai").ToString() == "Chờ xác nhận" ? 
                                                    "<span class='huy-hieu-trang-thai-don trang-thai-cho'>Chờ xác nhận</span>" : 
                                                    Eval("TrangThai").ToString() == "Đang giao" ? 
                                                    "<span class='huy-hieu-trang-thai-don trang-thai-dang-giao'>Đang giao</span>" : 
                                                    "<span class='huy-hieu-trang-thai-don trang-thai-hoan-thanh'>Hoàn thành</span>" %>

                                                <asp:PlaceHolder runat="server" Visible='<%# Eval("TrangThai").ToString() == "Chờ xác nhận" %>'>
                                                    <asp:LinkButton runat="server" CommandName="XacNhan" CommandArgument='<%# Eval("MaDon") %>' CssClass="nut-xac-nhan-don">
                                                        Xác nhận
                                                    </asp:LinkButton>
                                                </asp:PlaceHolder>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="the-noi-dung-quan-ly">
                    <div class="dau-the-quan-ly">
                        <div>
                            <h2 class="tieu-de-the-quan-ly">Danh sách sản phẩm</h2>
                        </div>
                        <button type="button" class="nut-them-san-pham" onclick="moModalThemSP()">+ Thêm sản phẩm</button>
                    </div>

                    <div class="khung-bang-quan-ly">
                        <table class="bang-quan-ly">
                            <thead>
                                <tr>
                                    <th>SẢN PHẨM</th>
                                    <th>THƯƠNG HIỆU</th>
                                    <th>GIÁ BÁN</th>
                                    <th>MÀU SẮC</th>
                                    <th>THAO TÁC</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptSanPham" runat="server" OnItemCommand="rptSanPham_ItemCommand">
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <div class="o-san-pham">
                                                    <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSP") %>' class="anh-nho-san-pham" />
                                                    <div>
                                                        <div class="tieu-de-san-pham"><%# Eval("TenSP") %></div>
                                                        <div class="phu-chu-san-pham"><%# Eval("MoTaNgan") %></div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><%# Eval("ThuongHieu") %></td>
                                            <td>
                                                <span class="gia-san-pham-dam"><%# Eval("GiaDinhDang") %></span>
                                            </td>
                                            <td><%# Eval("MauSac") %></td>
                                            <td>
                                                <div class="thao-tac-bang">
                                                    <button type="button" class="nut-thao-tac-vien-thuoc"
                                                        data-masp='<%# Eval("MaSP") %>'
                                                        data-tensp='<%# Server.HtmlEncode(Eval("TenSP")?.ToString() ?? "") %>'
                                                        data-thuonghieu='<%# Server.HtmlEncode(Eval("ThuongHieu")?.ToString() ?? "") %>'
                                                        data-gia='<%# Eval("Gia", "{0:0}") %>'
                                                        data-dungluong='<%# Server.HtmlEncode(Eval("DungLuong")?.ToString() ?? "") %>'
                                                        data-mausac='<%# Server.HtmlEncode(Eval("MauSac")?.ToString() ?? "") %>'
                                                        data-motangan='<%# Server.HtmlEncode(Eval("MoTaNgan")?.ToString() ?? "") %>'
                                                        data-hinhanh='<%# Server.HtmlEncode(Eval("HinhAnh")?.ToString() ?? "") %>'
                                                        data-mota='<%# Server.HtmlEncode(Eval("MoTa")?.ToString() ?? "") %>'
                                                        data-thongso='<%# Server.HtmlEncode(string.Join("\n", ((List<string>)Eval("ThongSo")) ?? new List<string>())) %>'
                                                        onclick="moModalSuaSP(this)">
                                                        Sửa
                                                    </button>
                                                    <asp:LinkButton runat="server" CommandName="Xoa" CommandArgument='<%# Eval("MaSP") %>' 
                                                        CssClass="nut-thao-tac-vien-thuoc nut-xoa" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?');">
                                                        Xóa
                                                    </asp:LinkButton>
                                                </div>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="the-noi-dung-quan-ly">
                    <div class="dau-the-quan-ly">
                        <div>
                            <h2 class="tieu-de-the-quan-ly">Quản lý tài khoản</h2>
                        </div>
                    </div>

                    <div class="khung-bang-quan-ly">
                        <table class="bang-quan-ly">
                            <thead>
                                <tr>
                                    <th>TÀI KHOẢN</th>
                                    <th>EMAIL</th>
                                    <th>QUÊ QUÁN</th>
                                    <th>LỚP HÀNH CHÍNH</th>
                                    <th>VAI TRÒ</th>
                                    <th>THAO TÁC</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptTaiKhoan" runat="server" OnItemCommand="rptTaiKhoan_ItemCommand">
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <span class="ten-tai-khoan"><%# Eval("HoTen") %></span>
                                            </td>
                                            <td>
                                                <span><%# Eval("Email") ?? "-" %></span>
                                            </td>
                                            <td>
                                                <span><%# Eval("LopHanhChinh") ?? "-" %></span>
                                            </td>
                                            <td>
                                                <span class='<%# Eval("VaiTro").ToString() == "Quản trị viên" ? "vai-tro-quan-tri" : "vai-tro-khach-hang" %>'>
                                                    <%# Eval("VaiTro") %>
                                                </span>
                                            </td>
                                            <td>
                                                <div class="thao-tac-bang">
                                                    <button type="button" class="nut-thao-tac-vien-thuoc" 
                                                        data-hoten='<%# Server.HtmlEncode(Eval("HoTen")?.ToString() ?? "") %>'
                                                        data-email='<%# Server.HtmlEncode(Eval("Email")?.ToString() ?? "") %>'
                                                        data-quequan='<%# Server.HtmlEncode(Eval("QueQuan")?.ToString() ?? "") %>'
                                                        data-lophanhchinh='<%# Server.HtmlEncode(Eval("LopHanhChinh")?.ToString() ?? "") %>'
                                                        data-vaitro='<%# Server.HtmlEncode(Eval("VaiTro")?.ToString() ?? "Khách hàng") %>'
                                                        onclick="moModalSuaTK(this)">Sửa</button>
                                                    <asp:LinkButton runat="server" CommandName="Xoa" CommandArgument='<%# Eval("Email") %>' 
                                                        CssClass="nut-thao-tac-vien-thuoc nut-xoa" 
                                                        Visible='<%# Eval("Email").ToString().ToLower() != "admin@gmail.com" %>'
                                                        OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tài khoản này?');">
                                                        Xóa
                                                    </asp:LinkButton>
                                                </div>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </main>
        <footer class="phan-chan-trang">
            <div class="site-container">
                <div class="luoi-chan-trang">
                    <div class="cot-chan-trang">
                        <a href="TrangChu.aspx" class="logo-chan-trang" title="NEWTECH - Trang chủ">
                            <img src="Images/logo-newtech.png" alt="NEWTECH" class="anh-logo-chan-trang" />
                        </a>
                        <p class="mo-ta-chan-trang">
                            Điện thoại chính hãng, dịch vụ tử tế và trải nghiệm mua sắm không phức tạp.
                        </p>
                        <div class="khau-hieu-chan-trang">
                            KẾT NỐI CÔNG NGHỆ, NÂNG TẦM TRẢI NGHIỆM
                        </div>
                    </div>
                    <div class="cot-chan-trang">
                        <h4 class="tieu-de-cot-chan-trang">Khám phá</h4>
                        <ul class="danh-sach-lien-ket-chan-trang">
                            <li><a href="TrangChu.aspx">Trang chủ</a></li>
                            <li><a href="SanPham.aspx">Sản phẩm</a></li>
                            <li><a href="GioiThieu.aspx">Giới thiệu</a></li>
                            <li><a href="DichVu.aspx">Dịch vụ</a></li>
                            <li><a href="GioHang.aspx">Giỏ hàng</a></li>
                        </ul>
                    </div>
                    <div class="cot-chan-trang">
                        <h4 class="tieu-de-cot-chan-trang">Hỗ trợ khách hàng</h4>
                        <ul class="danh-sach-lien-ket-chan-trang">
                            <li><a href="BaoHanh.aspx">Chính sách bảo hành</a></li>
                            <li><a href="GioiThieu.aspx">Về chúng tôi</a></li>
                            <li><a href="GioHang.aspx">Kiểm tra giỏ hàng</a></li>
                            <li><a href="TrangChu.aspx#about">Điều khoản sử dụng</a></li>
                        </ul>
                    </div>
                    <div class="cot-chan-trang">
                        <h4 class="tieu-de-cot-chan-trang">Liên hệ NEWTECH</h4>
                        <div class="nhom-lien-he-chan-trang">
                            <div class="muc-lien-he-chan-trang">
                                <span class="nhan-lien-he">Hotline tư vấn</span>
                                <a href="tel:0399999999" class="gia-tri-lien-he">039 9999999</a>
                            </div>
                            <div class="muc-lien-he-chan-trang">
                                <span class="nhan-lien-he">Email hỗ trợ</span>
                                <a href="mailto:minhnguyen76@gmail.com" class="gia-tri-lien-he">minhnguyen76@gmail.com</a>
                            </div>
                            <div class="muc-lien-he-chan-trang">
                                <span class="nhan-lien-he">Địa chỉ showroom</span>
                                <span class="gia-tri-lien-he">Tầng 1, TTTM Grand Plaza, Cầu Giấy, Hà Nội</span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="duong-ke-chan-trang"></div>

                <div class="day-chan-trang">
                    <div class="ban-quyen-chan-trang">
                        © 2026 NEWTECH. Bảo lưu mọi quyền.
                    </div>
                    <div class="tin-cay-chan-trang">
                        Sản phẩm chính hãng · Thanh toán an toàn · Hỗ trợ tận tâm
                    </div>
                </div>
            </div>
        </footer>
        <div id="modalSanPham" class="lop-phu-hop-thoai-quan-ly" style="display: none;">
            <div class="hop-thoai-quan-ly hop-thoai-sp">
                <div class="dau-hop-thoai-sp">
                    <div>
                        <span class="nhan-hop-thoai-sp" id="modalBadge">QUẢN LÝ DANH MỤC</span>
                        <h2 class="tieu-de-the-quan-ly" id="modalTieuDe" style="font-size: 26px; font-weight: 800; color: #121e17; margin: 0; line-height: 1.2;">Chỉnh sửa sản phẩm</h2>
                    </div>
                    <button type="button" class="nut-dong-hop-thoai" onclick="dongModalSP()">Đóng</button>
                </div>
                <div id="modalLoiSP" class="thong-bao-loi-modal" style="display: none;"></div>
                <input type="hidden" id="hfMaSP" name="hfMaSP" value="0" />
                <input type="hidden" id="hanhDongSP" name="hanhDongSP" value="" />

                <div class="than-hop-thoai-sp">
                    <div>
                        <label class="nhan-o-nhap-sp" for="txtTenSP">Tên sản phẩm</label>
                        <input type="text" id="txtTenSP" name="txtTenSP" class="o-nhap-sp" placeholder="Ví dụ: iPhone 16 Pro Max" />
                    </div>
                    <div class="luoi-2-hop-thoai-sp">
                        <div>
                            <label class="nhan-o-nhap-sp" for="txtThuongHieu">Thương hiệu</label>
                            <input type="text" id="txtThuongHieu" name="txtThuongHieu" class="o-nhap-sp" placeholder="Ví dụ: Apple, Samsung..." />
                        </div>
                        <div>
                            <label class="nhan-o-nhap-sp" for="txtMauSac">Màu sắc</label>
                            <input type="text" id="txtMauSac" name="txtMauSac" class="o-nhap-sp" placeholder="Ví dụ: Titan Sa Mạc" />
                        </div>
                    </div>
                    <div class="luoi-2-hop-thoai-sp">
                        <div>
                            <label class="nhan-o-nhap-sp" for="txtGia">Giá bán</label>
                            <input type="text" id="txtGia" name="txtGia" class="o-nhap-sp" placeholder="33990000" inputmode="numeric" oninput="this.value = this.value.replace(/[^0-9]/g, '')" />
                        </div>
                        <div>
                            <label class="nhan-o-nhap-sp" for="txtMoTaNgan">Thông tin ngắn</label>
                            <input type="text" id="txtMoTaNgan" name="txtMoTaNgan" class="o-nhap-sp" placeholder="Ví dụ: 256GB · Chính hãng VN/A" />
                        </div>
                    </div>
                    <div>
                        <label class="nhan-o-nhap-sp" for="txtHinhAnh">URL hình ảnh</label>
                        <input type="text" id="txtHinhAnh" name="txtHinhAnh" class="o-nhap-sp" placeholder="URL hình ảnh (Images/... hoặc https://...)" />
                    </div>
                    <div>
                        <label class="nhan-o-nhap-sp" for="txtMoTa">Mô tả</label>
                        <textarea id="txtMoTa" name="txtMoTa" class="o-nhap-sp o-nhap-nhieu-dong-sp" rows="3" placeholder="Thiết kế titan cao cấp, chip A18 Pro mạnh mẽ..."></textarea>
                    </div>
                    <div>
                        <label class="nhan-o-nhap-sp" for="txtThongSo">
                            Thông số kỹ thuật <span class="chu-phu-nhan-sp">(mỗi dòng một thông số)</span>
                        </label>
                        <textarea id="txtThongSo" name="txtThongSo" class="o-nhap-sp o-nhap-thong-so-sp" rows="5" placeholder="Màn hình Super Retina XDR 6.9 inch&#10;Chip Apple A18 Pro&#10;Camera chính Fusion 48MP&#10;Pin xem video đến 33 giờ"></textarea>
                    </div>
                </div>
                <div class="hang-nut-hop-thoai-sp">
                    <button type="button" class="nut-huy-modal" onclick="dongModalSP()">Hủy</button>
                    <button type="button" id="btnLuuSP" class="nut-xac-nhan-modal" onclick="xacNhanLuuSanPham()">Lưu thay đổi</button>
                </div>
            </div>
        </div>
        <div id="modalTaiKhoan" class="lop-phu-hop-thoai-quan-ly" style="display: none;">
            <div class="hop-thoai-quan-ly hop-thoai-tk">
                <div class="dau-hop-thoai-tk">
                    <div>
                        <span class="nhan-hop-thoai-tk">QUẢN LÝ NGƯỜI DÙNG</span>
                        <h2 class="tieu-de-hop-thoai-tk">Chỉnh sửa tài khoản</h2>
                    </div>
                    <button type="button" class="nut-dong-hop-thoai" onclick="dongModalTK()">Đóng</button>
                </div>
                <div id="modalLoiTK" class="thong-bao-loi-modal" style="display: none;"></div>
                <input type="hidden" id="hfEmailGoc" name="hfEmailGoc" value="" />
                <input type="hidden" id="hanhDongTK" name="hanhDongTK" value="" />

                <div class="than-hop-thoai-tk">
                    <div class="truong-nhap-tk">
                        <label class="nhan-o-nhap-tk" for="txtTKHoTen">Họ và tên</label>
                        <input type="text" id="txtTKHoTen" name="txtTKHoTen" class="o-nhap-tk" placeholder="Nguyễn Minh Anh" />
                    </div>
                    <div class="truong-nhap-tk">
                        <label class="nhan-o-nhap-tk" for="txtTKEmail">Email</label>
                        <input type="email" id="txtTKEmail" name="txtTKEmail" class="o-nhap-tk" placeholder="minhanh@example.com" />
                    </div>
                    <div class="truong-nhap-tk">
                        <label class="nhan-o-nhap-tk" for="txtTKQueQuan">Quê quán</label>
                        <input type="text" id="txtTKQueQuan" name="txtTKQueQuan" class="o-nhap-tk" placeholder="Hà Nội" />
                    </div>
                    <div class="truong-nhap-tk">
                        <label class="nhan-o-nhap-tk" for="txtTKLopHanhChinh">Lớp hành chính</label>
                        <input type="text" id="txtTKLopHanhChinh" name="txtTKLopHanhChinh" class="o-nhap-tk" placeholder="21CNTT1" />
                    </div>
                    <div class="truong-nhap-tk">
                        <label class="nhan-o-nhap-tk" for="selTKVaiTro">Vai trò</label>
                        <div class="khung-chon-tk">
                            <select id="selTKVaiTro" name="selTKVaiTro" class="o-nhap-tk o-chon-tk">
                                <option value="Khách hàng">Khách hàng</option>
                                <option value="Quản trị viên">Quản trị viên</option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="hang-nut-hop-thoai-tk">
                    <button type="button" class="nut-huy-modal" onclick="dongModalTK()">Hủy</button>
                    <button type="button" id="btnLuuTK" class="nut-xac-nhan-modal" onclick="xacNhanLuuTaiKhoan()">Lưu thay đổi</button>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function moModalThemSP() {
            document.getElementById("modalBadge").innerText = "QUẢN LÝ DANH MỤC";
            document.getElementById("modalTieuDe").innerText = "Thêm sản phẩm mới";
            document.getElementById("btnLuuSP").innerText = "Thêm sản phẩm";
            document.getElementById("hfMaSP").value = "0";

            document.getElementById("txtTenSP").value = "";
            document.getElementById("txtThuongHieu").value = "Apple";
            document.getElementById("txtMauSac").value = "";
            document.getElementById("txtGia").value = "";
            document.getElementById("txtMoTaNgan").value = "";
            document.getElementById("txtHinhAnh").value = "Images/iphone16promax.jpg";
            document.getElementById("txtMoTa").value = "";
            document.getElementById("txtThongSo").value = "";

            document.getElementById("modalLoiSP").style.display = "none";
            document.getElementById("modalLoiSP").innerText = "";

            document.getElementById("modalSanPham").style.display = "flex";
            document.body.style.overflow = "hidden";
        }

        function moModalSuaSP(btn) {
            document.getElementById("modalBadge").innerText = "QUẢN LÝ DANH MỤC";
            document.getElementById("modalTieuDe").innerText = "Chỉnh sửa sản phẩm";
            document.getElementById("btnLuuSP").innerText = "Lưu thay đổi";

            var maSP = btn.getAttribute("data-masp") || "0";
            var tenSP = btn.getAttribute("data-tensp") || "";
            var thuongHieu = btn.getAttribute("data-thuonghieu") || "";
            var mauSac = btn.getAttribute("data-mausac") || "";
            var gia = btn.getAttribute("data-gia") || "";
            var moTaNgan = btn.getAttribute("data-motangan") || "";
            var hinhAnh = btn.getAttribute("data-hinhanh") || "";
            var moTa = btn.getAttribute("data-mota") || "";
            var thongSo = btn.getAttribute("data-thongso") || "";

            document.getElementById("hfMaSP").value = maSP;
            document.getElementById("txtTenSP").value = tenSP;
            document.getElementById("txtThuongHieu").value = thuongHieu;
            document.getElementById("txtMauSac").value = mauSac;
            document.getElementById("txtGia").value = gia;
            document.getElementById("txtMoTaNgan").value = moTaNgan;
            document.getElementById("txtHinhAnh").value = hinhAnh;
            document.getElementById("txtMoTa").value = moTa;
            document.getElementById("txtThongSo").value = thongSo;

            document.getElementById("modalLoiSP").style.display = "none";
            document.getElementById("modalLoiSP").innerText = "";

            document.getElementById("modalSanPham").style.display = "flex";
            document.body.style.overflow = "hidden";
        }

        function dongModalSP() {
            var modal = document.getElementById("modalSanPham");
            if (modal) {
                modal.style.display = "none";
                document.body.style.overflow = "auto";
            }
        }

        function xacNhanLuuSanPham() {
            var ten = document.getElementById("txtTenSP").value.trim();
            var gia = parseFloat(document.getElementById("txtGia").value);
            var errDiv = document.getElementById("modalLoiSP");

            errDiv.style.display = "none";
            errDiv.innerText = "";

            if (!ten) {
                errDiv.innerText = "Vui lòng nhập tên sản phẩm!";
                errDiv.style.display = "block";
                document.getElementById("txtTenSP").focus();
                return;
            }
            if (isNaN(gia) || gia <= 0) {
                errDiv.innerText = "Vui lòng nhập giá bán hợp lệ (lớn hơn 0)!";
                errDiv.style.display = "block";
                document.getElementById("txtGia").focus();
                return;
            }

            document.getElementById("hanhDongSP").value = "luu";
            document.getElementById("formQuanLy").submit();
        }

        function moModalSuaTK(btn) {
            var hoTen = btn.getAttribute("data-hoten") || "";
            var email = btn.getAttribute("data-email") || "";
            var queQuan = btn.getAttribute("data-quequan") || "";
            var lopHanhChinh = btn.getAttribute("data-lophanhchinh") || "";
            var vaiTro = btn.getAttribute("data-vaitro") || "Khách hàng";

            document.getElementById("hfEmailGoc").value = email;
            document.getElementById("txtTKHoTen").value = hoTen;
            document.getElementById("txtTKEmail").value = email;
            if (document.getElementById("txtTKQueQuan")) document.getElementById("txtTKQueQuan").value = queQuan;
            if (document.getElementById("txtTKLopHanhChinh")) document.getElementById("txtTKLopHanhChinh").value = lopHanhChinh;
            document.getElementById("selTKVaiTro").value = vaiTro;

            var errDiv = document.getElementById("modalLoiTK");
            if (errDiv) {
                errDiv.style.display = "none";
                errDiv.innerText = "";
            }

            document.getElementById("modalTaiKhoan").style.display = "flex";
            document.body.style.overflow = "hidden";
        }

        function dongModalTK() {
            var modal = document.getElementById("modalTaiKhoan");
            if (modal) {
                modal.style.display = "none";
                document.body.style.overflow = "auto";
            }
        }

        function xacNhanLuuTaiKhoan() {
            var hoTen = document.getElementById("txtTKHoTen").value.trim();
            var email = document.getElementById("txtTKEmail").value.trim();
            var errDiv = document.getElementById("modalLoiTK");

            errDiv.style.display = "none";
            errDiv.innerText = "";

            if (!hoTen) {
                errDiv.innerText = "Vui lòng nhập họ và tên!";
                errDiv.style.display = "block";
                document.getElementById("txtTKHoTen").focus();
                return;
            }

            if (!email) {
                errDiv.innerText = "Vui lòng nhập địa chỉ email!";
                errDiv.style.display = "block";
                document.getElementById("txtTKEmail").focus();
                return;
            }

            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                errDiv.innerText = "Định dạng email không hợp lệ!";
                errDiv.style.display = "block";
                document.getElementById("txtTKEmail").focus();
                return;
            }

            document.getElementById("hanhDongTK").value = "luu";
            document.getElementById("formQuanLy").submit();
        }

        window.addEventListener("click", function (e) {
            var modalSP = document.getElementById("modalSanPham");
            if (e.target === modalSP) {
                dongModalSP();
            }
            var modalTK = document.getElementById("modalTaiKhoan");
            if (e.target === modalTK) {
                dongModalTK();
            }
        });

        window.addEventListener("keydown", function (e) {
            if (e.key === "Escape") {
                dongModalSP();
                dongModalTK();
            }
        });
    </script>
</body>
</html>
