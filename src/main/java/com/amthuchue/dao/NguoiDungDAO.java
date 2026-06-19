package com.amthuchue.dao;

import com.amthuchue.model.NguoiDung;
import com.amthuchue.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NguoiDungDAO {

    // 1. Hàm kiểm tra đăng nhập (Hỗ trợ đăng nhập bằng Tên, Email hoặc SĐT)
    public NguoiDung kiemTraDangNhap(String taiKhoan, String matKhau) {
        String sql = "SELECT * FROM nguoidung WHERE (tendangnhap = ? OR email = ? OR sodienthoai = ?) AND matkhau = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, taiKhoan);
            ps.setString(2, taiKhoan);
            ps.setString(3, taiKhoan);
            ps.setString(4, matKhau);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new NguoiDung(
                        rs.getString("id"),
                        rs.getString("tendangnhap"),
                        rs.getString("matkhau"),
                        rs.getString("email"),
                        rs.getString("sodienthoai"),
                        rs.getString("diachi")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 2. Hàm kiểm tra xem Email hoặc Tên đăng nhập đã tồn tại chưa
    public boolean kiemTraTonTai(String tenDangNhap, String email) {
        String sql = "SELECT id FROM nguoidung WHERE tendangnhap = ? OR email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, tenDangNhap);
            ps.setString(2, email);
            ResultSet rs = ps.executeQuery();
            return rs.next(); // Nếu có kết quả trả về true (đã tồn tại)

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // 3. Hàm thêm người dùng mới vào Database
    public boolean themNguoiDung(NguoiDung nd) {
        String sql = "INSERT INTO nguoidung (id, tendangnhap, matkhau, email, sodienthoai, diachi) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, nd.getId());
            ps.setString(2, nd.getTenDangNhap());
            ps.setString(3, nd.getMatKhau());
            ps.setString(4, nd.getEmail());
            ps.setString(5, nd.getSoDienThoai());
            ps.setString(6, nd.getDiaChi());

            int ketQua = ps.executeUpdate();
            return ketQua > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}