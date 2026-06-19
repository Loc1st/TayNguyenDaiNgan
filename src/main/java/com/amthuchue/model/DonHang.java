package com.amthuchue.model;

import java.sql.Timestamp;

public class DonHang {
    private String maDonHang;
    private String maNguoiDung;
    private double tongTien;
    private String diaChiGiaoHang;
    private String phuongThucThanhToan;
    private Timestamp ngayDat;
    private Timestamp ngayNhan;

    public DonHang() {}

    public DonHang(String maDonHang, String maNguoiDung, double tongTien, String diaChiGiaoHang, String phuongThucThanhToan, Timestamp ngayDat, Timestamp ngayNhan) {
        this.maDonHang = maDonHang;
        this.maNguoiDung = maNguoiDung;
        this.tongTien = tongTien;
        this.diaChiGiaoHang = diaChiGiaoHang;
        this.phuongThucThanhToan = phuongThucThanhToan;
        this.ngayDat = ngayDat;
        this.ngayNhan = ngayNhan;
    }

    public String getMaDonHang() { return maDonHang; }
    public void setMaDonHang(String maDonHang) { this.maDonHang = maDonHang; }

    public String getMaNguoiDung() { return maNguoiDung; }
    public void setMaNguoiDung(String maNguoiDung) { this.maNguoiDung = maNguoiDung; }

    public double getTongTien() { return tongTien; }
    public void setTongTien(double tongTien) { this.tongTien = tongTien; }

    public String getDiaChiGiaoHang() { return diaChiGiaoHang; }
    public void setDiaChiGiaoHang(String diaChiGiaoHang) { this.diaChiGiaoHang = diaChiGiaoHang; }

    public String getPhuongThucThanhToan() { return phuongThucThanhToan; }
    public void setPhuongThucThanhToan(String phuongThucThanhToan) { this.phuongThucThanhToan = phuongThucThanhToan; }

    public Timestamp getNgayDat() { return ngayDat; }
    public void setNgayDat(Timestamp ngayDat) { this.ngayDat = ngayDat; }

    public Timestamp getNgayNhan() { return ngayNhan; }
    public void setNgayNhan(Timestamp ngayNhan) { this.ngayNhan = ngayNhan; }
}