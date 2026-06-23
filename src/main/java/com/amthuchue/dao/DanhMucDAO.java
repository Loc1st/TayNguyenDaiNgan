package com.amthuchue.dao;

import com.amthuchue.model.DanhMuc;
import com.amthuchue.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DanhMucDAO {

    public List<DanhMuc> findAll() {

        List<DanhMuc> list = new ArrayList<>();

        String sql = "SELECT * FROM danhmuc";

        try (
                Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                DanhMuc dm = new DanhMuc();

                dm.setMaDanhMuc(
                        rs.getInt("madanhmuc")
                );

                dm.setTenDanhMuc(
                        rs.getString("tendanhmuc")
                );

                list.add(dm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}