package com.exam.dao;

import com.exam.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminDAO {
	public boolean validateAdmin(String username, String password) {
		String query = "SELECT id FROM admin WHERE username = ? AND password = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, username);
				ps.setString(2, password);
				try (ResultSet rs = ps.executeQuery()) {
					return rs.next();
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
