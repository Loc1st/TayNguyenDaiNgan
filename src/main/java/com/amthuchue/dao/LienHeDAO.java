package com.amthuchue.dao;

import com.amthuchue.model.LienHe;
import com.amthuchue.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LienHeDAO {

    private LienHe map(ResultSet rs) throws SQLException {

        LienHe lh = new LienHe();

        lh.setMaLienHe(rs.getInt("malienhe"));
        lh.setHoTen(rs.getString("hoten"));
        lh.setSoDienThoai(rs.getString("sodienthoai"));
        lh.setEmail(rs.getString("email"));
        lh.setChuDe(rs.getString("chude"));
        lh.setNoiDung(rs.getString("noidung"));
        lh.setNgayGui(rs.getTimestamp("ngaygui"));
        lh.setTrangThai(rs.getInt("trangthai"));

        return lh;
    }

    // Lưu liên hệ
    public boolean insert(LienHe lienHe) {

        String sql = """
                INSERT INTO lienhe
                (hoten,sodienthoai,email,chude,noidung)
                VALUES (?,?,?,?,?)
                """;

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)){

            ps.setString(1,lienHe.getHoTen());
            ps.setString(2,lienHe.getSoDienThoai());
            ps.setString(3,lienHe.getEmail());
            ps.setString(4,lienHe.getChuDe());
            ps.setString(5,lienHe.getNoiDung());

            return ps.executeUpdate()>0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }

    // Admin lấy danh sách
    public List<LienHe> findAll(){

        List<LienHe> list = new ArrayList<>();

        String sql="""
                SELECT *
                FROM lienhe
                ORDER BY ngaygui DESC
                """;

        try(Connection conn=DBConnection.getConnection();
            PreparedStatement ps=conn.prepareStatement(sql);
            ResultSet rs=ps.executeQuery()){

            while(rs.next()){
                list.add(map(rs));
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    // Cập nhật trạng thái
    public boolean updateTrangThai(int maLienHe,int trangThai){

        String sql="UPDATE lienhe SET trangthai=? WHERE malienhe=?";

        try(Connection conn=DBConnection.getConnection();
            PreparedStatement ps=conn.prepareStatement(sql)){

            ps.setInt(1,trangThai);
            ps.setInt(2,maLienHe);

            return ps.executeUpdate()>0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }

}