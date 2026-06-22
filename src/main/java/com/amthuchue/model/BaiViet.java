package com.amthuchue.model;

import java.sql.Timestamp;

public class BaiViet {
    private int maBaiViet;
    private String tieuDe;
    private String tomTat;
    private String noiDung;
    private String anhBaiViet;
    private int nguoiDang;
    private Timestamp ngayDang;
    private int trangThai;

    public BaiViet() {}

    // Getters and Setters
    public int getMaBaiViet() { return maBaiViet; }
    public void setMaBaiViet(int maBaiViet) { this.maBaiViet = maBaiViet; }

    public String getTieuDe() { return tieuDe; }
    public void setTieuDe(String tieuDe) { this.tieuDe = tieuDe; }

    public String getTomTat() { return tomTat; }
    public void setTomTat(String tomTat) { this.tomTat = tomTat; }

    public String getNoiDung() { return noiDung; }
    public void setNoiDung(String noiDung) { this.noiDung = noiDung; }

    public String getAnhBaiViet() { return anhBaiViet; }
    public void setAnhBaiViet(String anhBaiViet) { this.anhBaiViet = anhBaiViet; }

    public int getNguoiDang() { return nguoiDang; }
    public void setNguoiDang(int nguoiDang) { this.nguoiDang = nguoiDang; }

    public Timestamp getNgayDang() { return ngayDang; }
    public void setNgayDang(Timestamp ngayDang) { this.ngayDang = ngayDang; }

    public int getTrangThai() { return trangThai; }
    public void setTrangThai(int trangThai) { this.trangThai = trangThai; }
}