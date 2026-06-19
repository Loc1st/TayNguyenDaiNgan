package com.amthuchue.model;

import java.sql.Timestamp;

public class BaiViet {
    private int maBaiViet;
    private String tieuDe;
    private String noiDung;
    private String anhBaiViet;
    private String nguoiDang;
    private Timestamp ngayDang;

    public BaiViet() {}

    public BaiViet(int maBaiViet, String tieuDe, String noiDung, String anhBaiViet, String nguoiDang, Timestamp ngayDang) {
        this.maBaiViet = maBaiViet;
        this.tieuDe = tieuDe;
        this.noiDung = noiDung;
        this.anhBaiViet = anhBaiViet;
        this.nguoiDang = nguoiDang;
        this.ngayDang = ngayDang;
    }

    public int getMaBaiViet() { return maBaiViet; }
    public void setMaBaiViet(int maBaiViet) { this.maBaiViet = maBaiViet; }

    public String getTieuDe() { return tieuDe; }
    public void setTieuDe(String tieuDe) { this.tieuDe = tieuDe; }

    public String getNoiDung() { return noiDung; }
    public void setNoiDung(String noiDung) { this.noiDung = noiDung; }

    public String getAnhBaiViet() { return anhBaiViet; }
    public void setAnhBaiViet(String anhBaiViet) { this.anhBaiViet = anhBaiViet; }

    public String getNguoiDang() { return nguoiDang; }
    public void setNguoiDang(String nguoiDang) { this.nguoiDang = nguoiDang; }

    public Timestamp getNgayDang() { return ngayDang; }
    public void setNgayDang(Timestamp ngayDang) { this.ngayDang = ngayDang; }
}