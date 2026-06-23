package com.amthuchue.dao;

import com.amthuchue.model.SanPham;
import com.amthuchue.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap;
import java.util.Map;

public class SanPhamDAO {

    /**
     * Chuyển một dòng dữ liệu trong ResultSet thành đối tượng SanPham
     */
    private SanPham mapResultSetToSanPham(ResultSet rs) throws SQLException {
        SanPham sanPham = new SanPham();

        sanPham.setMaSanPham(rs.getString("masanpham"));
        sanPham.setTenSanPham(rs.getString("tensanpham"));
        sanPham.setSoLuong(rs.getInt("soluong"));
        sanPham.setGiaBan(rs.getDouble("giaban"));
        sanPham.setAnhSanPham(rs.getString("anhsanpham"));
        sanPham.setMoTa(rs.getString("mota"));
        sanPham.setMaDanhMuc(rs.getInt("madanhmuc"));

        // Lấy từ JOIN bảng danhmuc
        try {
            sanPham.setTenDanhMuc(rs.getString("tendanhmuc"));
        } catch (SQLException ignored) {
            // Một số câu SELECT không JOIN bảng danh mục
        }

        return sanPham;
    }

    /**
     * Lấy toàn bộ danh sách sản phẩm
     */
    public List<SanPham> findAll() {

        List<SanPham> list = new ArrayList<>();

        String sql = """
            SELECT sp.*, dm.tendanhmuc
            FROM sanpham sp
            LEFT JOIN danhmuc dm
                ON sp.madanhmuc = dm.madanhmuc
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToSanPham(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Lấy thông tin một sản phẩm theo mã sản phẩm
     */
    public SanPham findById(String maSanPham) {

        String sql = """
            SELECT sp.*, dm.tendanhmuc
            FROM sanpham sp
            LEFT JOIN danhmuc dm
                ON sp.madanhmuc = dm.madanhmuc
            WHERE sp.masanpham = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maSanPham);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapResultSetToSanPham(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Tìm kiếm sản phẩm theo tên, mô tả hoặc danh mục
     */
    public List<SanPham> search(String keyword) {

        List<SanPham> list = new ArrayList<>();

        String sql = """
            SELECT sp.*, dm.tendanhmuc
            FROM sanpham sp
            LEFT JOIN danhmuc dm
                ON sp.madanhmuc = dm.madanhmuc
            WHERE sp.tensanpham LIKE ?
               OR sp.mota LIKE ?
               OR dm.tendanhmuc LIKE ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String searchKeyword = "%" + keyword + "%";

            ps.setString(1, searchKeyword);
            ps.setString(2, searchKeyword);
            ps.setString(3, searchKeyword);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapResultSetToSanPham(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Thêm một sản phẩm mới
     */
    public boolean insert(SanPham sanPham) {

        String sql = """
            INSERT INTO sanpham
            (masanpham, tensanpham, giaban, mota,
             anhsanpham, madanhmuc, soluong)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sanPham.getMaSanPham());
            ps.setString(2, sanPham.getTenSanPham());
            ps.setDouble(3, sanPham.getGiaBan());
            ps.setString(4, sanPham.getMoTa());
            ps.setString(5, sanPham.getAnhSanPham());
            ps.setInt(6, sanPham.getMaDanhMuc());
            ps.setInt(7, sanPham.getSoLuong());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Cập nhật thông tin sản phẩm
     */
    public boolean update(SanPham sanPham) {

        String sql = """
            UPDATE sanpham
            SET
                tensanpham = ?,
                giaban = ?,
                mota = ?,
                anhsanpham = ?,
                madanhmuc = ?,
                soluong = ?
            WHERE masanpham = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sanPham.getTenSanPham());
            ps.setDouble(2, sanPham.getGiaBan());
            ps.setString(3, sanPham.getMoTa());
            ps.setString(4, sanPham.getAnhSanPham());
            ps.setInt(5, sanPham.getMaDanhMuc());
            ps.setInt(6, sanPham.getSoLuong());
            ps.setString(7, sanPham.getMaSanPham());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Xóa sản phẩm theo mã sản phẩm
     */
    public boolean delete(String maSanPham) {

        String sql = "DELETE FROM sanpham WHERE masanpham = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maSanPham);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Lấy điểm đánh giá trung bình và tổng số lượt đánh giá
     */
    public Map<String, Object> getDanhGiaTrungBinh(String maSanPham) {

        Map<String, Object> result = new HashMap<>();

        String sql = """
            SELECT
                AVG(sosao) AS tb,
                COUNT(*) AS tong
            FROM danhgia
            WHERE masanpham = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maSanPham);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                result.put("tb", rs.getDouble("tb"));
                result.put("tong", rs.getInt("tong"));

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return result;
    }

}