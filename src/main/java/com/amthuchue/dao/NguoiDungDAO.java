package com.amthuchue.dao;

import com.amthuchue.model.NguoiDung;
import com.amthuchue.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class NguoiDungDAO {

    private NguoiDung mapResultSetToNguoiDung(ResultSet rs) throws SQLException {
        NguoiDung user = new NguoiDung();
        user.setUid(rs.getInt("uid"));
        user.setId(rs.getString("id"));
        user.setHoTen(rs.getString("hoten"));
        user.setTenDangNhap(rs.getString("tendangnhap"));
        user.setMatKhau(rs.getString("matkhau"));
        user.setEmail(rs.getString("email"));
        user.setSoDienThoai(rs.getString("sodienthoai"));
        user.setDiaChi(rs.getString("diachi"));
        user.setVaiTro(rs.getInt("vaitro"));
        return user;
    }

    public NguoiDung checkLogin(String contact, String matKhau) {

        System.out.println("CONTACT = " + contact);
        System.out.println("PASSWORD = " + matKhau);

        String sql =
                "SELECT * FROM nguoidung " +
                        "WHERE (tendangnhap = ? OR email = ? OR sodienthoai = ?) " +
                        "AND matkhau = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, contact);
            ps.setString(2, contact);
            ps.setString(3, contact);
            ps.setString(4, matKhau);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                System.out.println("LOGIN SUCCESS");
                System.out.println("UID = " + rs.getInt("uid"));
                System.out.println("EMAIL = " + rs.getString("email"));
                System.out.println("VAITRO = " + rs.getInt("vaitro"));

                return mapResultSetToNguoiDung(rs);
            }

            System.out.println("LOGIN FAILED");

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public NguoiDung findByContact(String contact) {
        String sql = "SELECT * FROM nguoidung WHERE tendangnhap = ? OR email = ? OR sodienthoai = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, contact);
            ps.setString(2, contact);
            ps.setString(3, contact);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSetToNguoiDung(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    public NguoiDung findById(int uid) {
        String sql = "SELECT * FROM nguoidung WHERE uid = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, uid);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSetToNguoiDung(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    public boolean checkExist(String email, String soDienThoai) {
        String sql = "SELECT 1 FROM nguoidung WHERE email = ? OR sodienthoai = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, soDienThoai);
            ResultSet rs = ps.executeQuery();
            return rs.next(); // true nếu đã tồn tại

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return true; // Trả về true để chặn đăng ký nếu có lỗi Database để an toàn
    }


    public boolean create(NguoiDung user) {
        return insert(user); // Trỏ chung hàm insert cho tiện lợi
    }

    public boolean insert(NguoiDung user) {
        String sql = "INSERT INTO nguoidung (id, hoten, tendangnhap, matkhau, email, sodienthoai, diachi, vaitro) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getId());
            ps.setString(2, user.getHoTen());
            ps.setString(3, user.getTenDangNhap());
            ps.setString(4, user.getMatKhau());
            ps.setString(5, user.getEmail());
            ps.setString(6, user.getSoDienThoai());
            ps.setString(7, user.getDiaChi());
            ps.setInt(8, user.getVaiTro());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    public boolean update(NguoiDung user) {
        String sql = "UPDATE nguoidung SET hoten = ?, email = ?, sodienthoai = ?, diachi = ? WHERE uid = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getSoDienThoai());
            ps.setString(4, user.getDiaChi());
            ps.setInt(5, user.getUid());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Dành cho logic PHP cũ nếu Controller vẫn truyền từng biến
    public boolean updateUserInfo(int uid, String hoten, String email, String sodienthoai, String diachi) {
        NguoiDung tempUser = new NguoiDung();
        tempUser.setUid(uid);
        tempUser.setHoTen(hoten);
        tempUser.setEmail(email);
        tempUser.setSoDienThoai(sodienthoai);
        tempUser.setDiaChi(diachi);
        return update(tempUser);
    }


    public List<NguoiDung> getAll() {
        List<NguoiDung> list = new ArrayList<>();
        // Lấy danh sách, đẩy Admin (vaitro=1) lên đầu
        String sql = "SELECT * FROM nguoidung ORDER BY vaitro DESC, uid ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToNguoiDung(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateVaiTro(int uid, int vaiTro) {

        String sql =
                "UPDATE nguoidung SET vaitro = ? WHERE uid = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, vaiTro);
            ps.setInt(2, uid);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}