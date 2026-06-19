package com.amthuchue.model;

import java.sql.Timestamp;

public class DanhGiaDonHang {
    private int maDanhGia;
    private String maSanPham;
    private String maNguoiDung;
    private String nguoiDungDanhGia;
    private Timestamp ngayDanhGia;

    public DanhGiaDonHang() {}

    public DanhGiaDonHang(int maDanhGia, String maSanPham, String maNguoiDung, String nguoiDungDanhGia, Timestamp ngayDanhGia) {
        this.maDanhGia = maDanhGia;
        this.maSanPham = maSanPham;
        this.maNguoiDung = maNguoiDung;
        this.nguoiDungDanhGia = nguoiDungDanhGia;
        this.ngayDanhGia = ngayDanhGia;
    }

    public int getMaDanhGia() { return maDanhGia; }
    public void setMaDanhGia(int maDanhGia) { this.maDanhGia = maDanhGia; }

    public String getMaSanPham() { return maSanPham; }
    public void setMaSanPham(String maSanPham) { this.maSanPham = maSanPham; }

    public String getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(String maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public String getNguoiDungDanhGia() { return nguoiDungDanhGia; }
    public void setNguoiDungDanhGia(String nguoiDungDanhGia) { this.nguoiDungDanhGia = nguoiDungDanhGia; }

    public Timestamp getNgayDanhGia() { return ngayDanhGia; }
    public void setNgayDanhGia(Timestamp ngayDanhGia) { this.ngayDanhGia = ngayDanhGia; }
}