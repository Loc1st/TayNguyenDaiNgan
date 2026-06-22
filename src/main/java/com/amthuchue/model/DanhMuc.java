package com.amthuchue.model;

public class DanhMuc {
    private int maDanhMuc; // DB là int
    private String tenDanhMuc;

    public DanhMuc() {}

    // Getters and Setters
    public int getMaDanhMuc() { return maDanhMuc; }
    public void setMaDanhMuc(int maDanhMuc) { this.maDanhMuc = maDanhMuc; }

    public String getTenDanhMuc() { return tenDanhMuc; }
    public void setTenDanhMuc(String tenDanhMuc) { this.tenDanhMuc = tenDanhMuc; }
}