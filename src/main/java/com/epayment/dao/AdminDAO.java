package com.epayment.dao;

import com.epayment.config.DBConnection;
import com.epayment.model.FeeType;
import com.epayment.model.PaymentMethod;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AdminDAO {

    // 1. Add Bank (Admin)
    public boolean addBank(String name, String accNum) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("INSERT INTO payment_methods (method_name, account_number) VALUES (?, ?)")) {
            ps.setString(1, name);
            ps.setString(2, accNum);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // 2. Get All Banks (Student & Admin)
    public List<PaymentMethod> getAllBanks() {
        List<PaymentMethod> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM payment_methods");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new PaymentMethod(rs.getInt("id"), rs.getString("method_name"), rs.getString("account_number")));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // 3. Add Fee Type with Amount (Manager) - UPDATED
    public boolean addFeeType(String feeName, double amount) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("INSERT INTO fee_types (fee_name, amount) VALUES (?, ?)")) {
            ps.setString(1, feeName);
            ps.setDouble(2, amount);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // 4. Get All Fees with Amount (Student & Manager) - UPDATED
    public List<FeeType> getAllFees() {
        List<FeeType> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM fee_types");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new FeeType(rs.getInt("id"), rs.getString("fee_name"), rs.getDouble("amount")));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    // 5. Update Fee Type (Manager)
    public boolean updateFeeType(int id, String feeName, double amount) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE fee_types SET fee_name = ?, amount = ? WHERE id = ?")) {

            ps.setString(1, feeName);
            ps.setDouble(2, amount);
            ps.setInt(3, id);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
    // 6. Delete Fee Type (Manager)
    public boolean deleteFeeType(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM fee_types WHERE id = ?")) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
}