package com.amthuchue.model;

public class CartItem {

    private String maSanPham;
    private String ten;
    private double gia;
    private String anh;
    private int soLuong;

    public CartItem() {
    }

    public CartItem(String maSanPham,
                    String ten,
                    double gia,
                    String anh,
                    int soLuong) {

        this.maSanPham = maSanPham;
        this.ten = ten;
        this.gia = gia;
        this.anh = anh;
        this.soLuong = soLuong;
    }

    public String getMaSanPham() {
        return maSanPham;
    }

    public void setMaSanPham(String maSanPham) {
        this.maSanPham = maSanPham;
    }

    public String getTen() {
        return ten;
    }

    public void setTen(String ten) {
        this.ten = ten;
    }

    public double getGia() {
        return gia;
    }

    public void setGia(double gia) {
        this.gia = gia;
    }

    public String getAnh() {
        return anh;
    }

    public void setAnh(String anh) {
        this.anh = anh;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public double getThanhTien() {
        return gia * soLuong;
    }
}