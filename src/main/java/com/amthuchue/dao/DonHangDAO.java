package com.amthuchue.dao;

import com.amthuchue.model.ChiTietDonHang;
import com.amthuchue.model.DonHang;
import com.amthuchue.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DonHangDAO {

    public List<DonHang> getOrdersByUserId(int uid) {
        List<DonHang> list = new ArrayList<>();
        String sql = "SELECT * FROM donhang WHERE manguoidung = ? ORDER BY ngaydat DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, uid);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("madonhang"));
                dh.setMaNguoiDung(rs.getInt("manguoidung"));
                dh.setTongTien(rs.getDouble("tongtien"));
                dh.setDiaChiGiaoHang(rs.getString("diachigiaohang"));
                dh.setPhuongThucThanhToan(rs.getString("phuongthucthanhtoan"));
                dh.setNgayDat(rs.getTimestamp("ngaydat"));
                dh.setTrangThai(rs.getInt("trangthai"));
                list.add(dh);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2. Lấy 1 Đơn hàng cụ thể (Có kiểm tra bảo mật phải đúng của User đó)
    public DonHang getOrderById(int maDonHang, int uid) {
        String sql = "SELECT * FROM donhang WHERE madonhang = ? AND manguoidung = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, maDonHang);
            ps.setInt(2, uid);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("madonhang"));
                dh.setMaNguoiDung(rs.getInt("manguoidung"));
                dh.setTongTien(rs.getDouble("tongtien"));
                dh.setDiaChiGiaoHang(rs.getString("diachigiaohang"));
                dh.setPhuongThucThanhToan(rs.getString("phuongthucthanhtoan"));
                dh.setNgayDat(rs.getTimestamp("ngaydat"));
                dh.setTrangThai(rs.getInt("trangthai"));
                return dh;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 3. Lấy chi tiết các Sản phẩm trong 1 Đơn hàng
    // Sử dụng JOIN với bảng sanpham để lấy tên và ảnh sản phẩm
    public List<ChiTietDonHang> getOrderDetails(int maDonHang) {
        List<ChiTietDonHang> list = new ArrayList<>();
        String sql = "SELECT c.*, s.tensanpham, s.anhsanpham " +
                "FROM chitietdonhang c " +
                "JOIN sanpham s ON c.masanpham = s.masanpham " +
                "WHERE c.madonhang = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, maDonHang);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChiTietDonHang ct = new ChiTietDonHang();
                ct.setMaChiTiet(rs.getInt("machitiet"));
                ct.setMaDonHang(rs.getInt("madonhang"));
                ct.setMaSanPham(rs.getString("masanpham"));
                ct.setSoLuong(rs.getInt("soluong"));
                ct.setDonGia(rs.getDouble("dongia"));
                ct.setTongTien(rs.getDouble("tongtien"));

                // Thuộc tính nối từ bảng sanpham (hiển thị trên JSP)
                ct.setTenSanPham(rs.getString("tensanpham"));
                ct.setAnhSanPham(rs.getString("anhsanpham"));

                list.add(ct);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }


    // DÀNH CHO PHÍA ADMIN (QUẢN TRỊ VIÊN)


    // 4. Lấy tất cả đơn hàng kèm tên khách hàng (Trang Quản lý đơn hàng Admin)
    public List<DonHang> getAllOrders() {
        List<DonHang> list = new ArrayList<>();
        // JOIN với bảng nguoidung để lấy cột hoten hiển thị
        String sql = "SELECT dh.*, nd.hoten " +
                "FROM donhang dh " +
                "LEFT JOIN nguoidung nd ON dh.manguoidung = nd.uid " +
                "ORDER BY dh.ngaydat DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("madonhang"));
                dh.setMaNguoiDung(rs.getInt("manguoidung"));
                dh.setTongTien(rs.getDouble("tongtien"));
                dh.setDiaChiGiaoHang(rs.getString("diachigiaohang"));
                dh.setPhuongThucThanhToan(rs.getString("phuongthucthanhtoan"));
                dh.setNgayDat(rs.getTimestamp("ngaydat"));
                dh.setTrangThai(rs.getInt("trangthai"));

                // Thuộc tính nối từ bảng nguoidung
                dh.setHoTen(rs.getString("hoten"));

                list.add(dh);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 5. Lấy 1 đơn hàng cụ thể cho Admin (Không cần check uid của user)
    public DonHang getOrderByIdForAdmin(int maDonHang) {
        String sql = "SELECT dh.*, nd.hoten, nd.email, nd.sodienthoai " +
                "FROM donhang dh " +
                "LEFT JOIN nguoidung nd ON dh.manguoidung = nd.uid " +
                "WHERE dh.madonhang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, maDonHang);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("madonhang"));
                dh.setMaNguoiDung(rs.getInt("manguoidung"));
                dh.setTongTien(rs.getDouble("tongtien"));
                dh.setDiaChiGiaoHang(rs.getString("diachigiaohang"));
                dh.setPhuongThucThanhToan(rs.getString("phuongthucthanhtoan"));
                dh.setNgayDat(rs.getTimestamp("ngaydat"));
                dh.setTrangThai(rs.getInt("trangthai"));

                // Thông tin khách hàng để hiển thị trong trang Admin Detail
                dh.setHoTen(rs.getString("hoten"));
                // Lưu ý: Nếu Model DonHang có thêm biến email, soDienThoai thì set vào đây
                return dh;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 6. Cập nhật trạng thái đơn hàng (Dành cho Admin)
    public boolean updateStatus(int maDonHang, int trangThai) {
        String sql = "UPDATE donhang SET trangthai = ? WHERE madonhang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, trangThai);
            ps.setInt(2, maDonHang);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}