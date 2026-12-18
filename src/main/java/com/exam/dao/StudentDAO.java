package com.exam.dao;

import com.exam.model.Student;
import com.exam.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
	public boolean emailExists(String email) {
		String query = "SELECT id FROM student WHERE email = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, email);
				try (ResultSet rs = ps.executeQuery()) {
					return rs.next();
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean registerStudent(Student student) {
		String query = "INSERT INTO student (name, email, password) VALUES (?, ?, ?)";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
				ps.setString(1, student.getName());
				ps.setString(2, student.getEmail());
				ps.setString(3, student.getPassword());
				int affected = ps.executeUpdate();
				if (affected > 0) {
					try (ResultSet keys = ps.getGeneratedKeys()) {
						if (keys.next()) {
							student.setId(keys.getInt(1));
						}
					}
					return true;
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public Student loginStudent(String email, String password) {
		String query = "SELECT id, name, email, password, created_at FROM student WHERE email = ? AND password = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return null;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, email);
				ps.setString(2, password);
				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						return mapStudent(rs);
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public List<Student> getAllStudents() {
		List<Student> students = new ArrayList<>();
		String query = "SELECT id, name, email, password, created_at FROM student ORDER BY id DESC";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return students;
			}
			try (Statement st = con.createStatement();
					ResultSet rs = st.executeQuery(query)) {
				while (rs.next()) {
					students.add(mapStudent(rs));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return students;
	}

	private Student mapStudent(ResultSet rs) throws Exception {
		Student s = new Student();
		s.setId(rs.getInt("id"));
		s.setName(rs.getString("name"));
		s.setEmail(rs.getString("email"));
		s.setPassword(rs.getString("password"));
		s.setCreatedAt(rs.getTimestamp("created_at"));
		return s;
	}
}
