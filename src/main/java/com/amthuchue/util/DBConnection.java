package com.amthuchue.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Cấu hình thông tin kết nối MySQL trong XAMPP
    private static final String URL = "jdbc:mysql://localhost:3306/quangbaamthuc?useUnicode=true&characterEncoding=UTF-8&useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Nạp driver MySQL (Bắt buộc với các phiên bản cũ, bản mới có thể tự nhận nhưng viết vào cho chắc chắn)
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Tạo kết nối
            conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.err.println(" Không tìm thấy Driver MySQL! Hãy kiểm tra lại pom.xml.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println(" Kết nối Database thất bại! Hãy kiểm tra XAMPP hoặc tên Database.");
            e.printStackTrace();
        }
        return conn;
    }

    // Hàm main dùng để TEST nhanh xem kết nối thành công hay thất bại
    public static void main(String[] args) {
        System.out.println(" Đang thử kết nối đến database `quangbaamthuc`...");
        Connection connection = DBConnection.getConnection();

        if (connection != null) {
            System.out.println(" Chúc mừng bạn! Kết nối đến MySQL XAMPP THÀNH CÔNG ");
            try {
                // Đóng kết nối sau khi test xong
                connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } else {
            System.out.println("Kết nối THẤT BẠI. Vui lòng kiểm tra lại các bước.");
        }
    }
}