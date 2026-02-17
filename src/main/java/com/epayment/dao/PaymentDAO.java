package com.epayment.dao;

import com.epayment.config.DBConnection;
import com.epayment.model.Payment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaymentDAO {

    // INSERT with new fields
    public boolean insertPayment(Payment payment) {
        boolean isSuccess = false;
        String sql = "INSERT INTO payments (student_id, amount, payment_type, payment_method, transaction_ref, status) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, payment.getStudentId());
            ps.setDouble(2, payment.getAmount());
            ps.setString(3, payment.getPaymentType());
            ps.setString(4, payment.getPaymentMethod());
            ps.setString(5, payment.getTransactionRef());
            ps.setString(6, payment.getStatus());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) { e.printStackTrace(); }
        return isSuccess;
    }

    // SELECT ALL with new fields
    public List<Payment> selectAllPayments() {
        List<Payment> list = new ArrayList<>();
        String sql = "SELECT * FROM payments ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new Payment(
                        rs.getInt("id"),
                        rs.getString("student_id"),
                        rs.getDouble("amount"),
                        rs.getString("payment_type"),
                        rs.getString("payment_method"),
                        rs.getString("transaction_ref"),
                        rs.getString("status"),
                        rs.getTimestamp("date_created")
                ));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // UPDATE STATUS (Manager Only)
    public boolean verifyPayment(int id) {
        boolean isUpdated = false;
        String sql = "UPDATE payments SET status = 'VERIFIED' WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            if (ps.executeUpdate() > 0) isUpdated = true;
        } catch (SQLException e) { e.printStackTrace(); }
        return isUpdated;
    }


}