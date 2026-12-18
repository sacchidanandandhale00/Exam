package com.exam.dao;

import com.exam.model.Result;
import com.exam.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ResultDAO {
	public boolean saveResult(int studentId, int score, int totalQuestions) {
		String query = "INSERT INTO result (student_id, score, total_questions) VALUES (?, ?, ?)";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setInt(1, studentId);
				ps.setInt(2, score);
				ps.setInt(3, totalQuestions);
				return ps.executeUpdate() > 0;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public List<Result> getResultsByStudent(int studentId) {
		List<Result> list = new ArrayList<>();
		String query = "SELECT r.id, r.student_id, s.name AS student_name, s.email AS student_email, "
				+ "r.score, r.total_questions, r.submitted_at "
				+ "FROM result r JOIN student s ON r.student_id = s.id "
				+ "WHERE r.student_id = ? ORDER BY r.submitted_at DESC, r.id DESC";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return list;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setInt(1, studentId);
				try (ResultSet rs = ps.executeQuery()) {
					while (rs.next()) {
						list.add(mapResult(rs));
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public List<Result> getAllResults() {
		List<Result> list = new ArrayList<>();
		String query = "SELECT r.id, r.student_id, s.name AS student_name, s.email AS student_email, "
				+ "r.score, r.total_questions, r.submitted_at "
				+ "FROM result r JOIN student s ON r.student_id = s.id "
				+ "ORDER BY r.submitted_at DESC, r.id DESC";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return list;
			}
			try (Statement st = con.createStatement();
					ResultSet rs = st.executeQuery(query)) {
				while (rs.next()) {
					list.add(mapResult(rs));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	private Result mapResult(ResultSet rs) throws Exception {
		Result r = new Result();
		r.setId(rs.getInt("id"));
		r.setStudentId(rs.getInt("student_id"));
		r.setStudentName(rs.getString("student_name"));
		r.setStudentEmail(rs.getString("student_email"));
		r.setScore(rs.getInt("score"));
		r.setTotalQuestions(rs.getInt("total_questions"));
		r.setSubmittedAt(rs.getTimestamp("submitted_at"));
		return r;
	}
}
