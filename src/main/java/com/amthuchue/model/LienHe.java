package com.amthuchue.model;

import java.sql.Timestamp;

public class LienHe {

    private int maLienHe;
    private String hoTen;
    private String soDienThoai;
    private String email;
    private String chuDe;
    private String noiDung;
    private Timestamp ngayGui;
    private int trangThai;

    public LienHe() {
    }

    public int getMaLienHe() {
        return maLienHe;
    }

    public void setMaLienHe(int maLienHe) {
        this.maLienHe = maLienHe;
    }

    public String getHoTen() {
        return hoTen;
    }

    public void setHoTen(String hoTen) {
        this.hoTen = hoTen;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getChuDe() {
        return chuDe;
    }

    public void setChuDe(String chuDe) {
        this.chuDe = chuDe;
    }

    public String getNoiDung() {
        return noiDung;
    }

    public void setNoiDung(String noiDung) {
        this.noiDung = noiDung;
    }

    public Timestamp getNgayGui() {
        return ngayGui;
    }

    public void setNgayGui(Timestamp ngayGui) {
        this.ngayGui = ngayGui;
    }

    public int getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(int trangThai) {
        this.trangThai = trangThai;
    }
}