package com.amthuchue.dao;

import com.amthuchue.model.BaiViet;
import com.amthuchue.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BaiVietDAO {

    /**
     * Chuyển ResultSet thành đối tượng BaiViet
     */
    private BaiViet mapResultSetToBaiViet(ResultSet rs) throws SQLException {

        BaiViet baiViet = new BaiViet();

        baiViet.setMaBaiViet(rs.getInt("mabaiviet"));
        baiViet.setTieuDe(rs.getString("tieude"));
        baiViet.setTomTat(rs.getString("tomtat"));
        baiViet.setNoiDung(rs.getString("noidung"));
        baiViet.setAnhBaiViet(rs.getString("anhbaiviet"));
        baiViet.setNguoiDang(rs.getString("nguoidang"));
        baiViet.setNgayDang(rs.getTimestamp("ngaydang"));
        baiViet.setTrangThai(rs.getInt("trangthai"));

        return baiViet;
    }

    /**
     * Danh sách bài viết công khai
     */
    public List<BaiViet> findAllPublic() {

        List<BaiViet> list = new ArrayList<>();

        String sql = """
                SELECT *
                FROM baiviet
                WHERE trangthai = 1
                ORDER BY ngaydang DESC
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToBaiViet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Danh sách tất cả bài viết
     */
    public List<BaiViet> findAll() {

        List<BaiViet> list = new ArrayList<>();

        String sql = """
                SELECT *
                FROM baiviet
                ORDER BY ngaydang DESC
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToBaiViet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Chi tiết bài viết
     */
    public BaiViet findById(int maBaiViet) {

        String sql = """
                SELECT *
                FROM baiviet
                WHERE mabaiviet = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, maBaiViet);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapResultSetToBaiViet(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Thêm bài viết
     */
    public boolean create(BaiViet baiViet) {

        String sql = """
                INSERT INTO baiviet
                (tieude,tomtat,noidung,anhbaiviet,nguoidang)
                VALUES (?,?,?,?,?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, baiViet.getTieuDe());
            ps.setString(2, baiViet.getTomTat());
            ps.setString(3, baiViet.getNoiDung());
            ps.setString(4, baiViet.getAnhBaiViet());
            ps.setString(5, baiViet.getNguoiDang());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Cập nhật bài viết
     */
    public boolean update(BaiViet baiViet) {

        String sql = """
                UPDATE baiviet
                SET tieude=?,
                    tomtat=?,
                    noidung=?,
                    anhbaiviet=?,
                    trangthai=?
                WHERE mabaiviet=?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, baiViet.getTieuDe());
            ps.setString(2, baiViet.getTomTat());
            ps.setString(3, baiViet.getNoiDung());
            ps.setString(4, baiViet.getAnhBaiViet());
            ps.setInt(5, baiViet.getTrangThai());
            ps.setInt(6, baiViet.getMaBaiViet());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Xóa bài viết
     */
    public boolean delete(int maBaiViet) {

        String sql = "DELETE FROM baiviet WHERE mabaiviet=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, maBaiViet);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

}