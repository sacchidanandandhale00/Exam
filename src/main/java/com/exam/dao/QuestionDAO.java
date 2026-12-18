package com.exam.dao;

import com.exam.model.Question;
import com.exam.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO {
	public boolean addQuestion(Question q) {
		String query = "INSERT INTO question (que, op_a, op_b, op_c, op_d, corr_a) VALUES (?, ?, ?, ?, ?, ?)";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, q.getQue());
				ps.setString(2, q.getOp_a());
				ps.setString(3, q.getOp_b());
				ps.setString(4, q.getOp_c());
				ps.setString(5, q.getOp_d());
				ps.setString(6, q.getCorr_a());
				return ps.executeUpdate() > 0;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean updateQuestion(Question q) {
		String query = "UPDATE question SET que = ?, op_a = ?, op_b = ?, op_c = ?, op_d = ?, corr_a = ? WHERE id = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setString(1, q.getQue());
				ps.setString(2, q.getOp_a());
				ps.setString(3, q.getOp_b());
				ps.setString(4, q.getOp_c());
				ps.setString(5, q.getOp_d());
				ps.setString(6, q.getCorr_a());
				ps.setInt(7, q.getId());
				return ps.executeUpdate() > 0;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean deleteQuestion(int id) {
		String query = "DELETE FROM question WHERE id = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return false;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setInt(1, id);
				return ps.executeUpdate() > 0;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public Question getQuestionById(int id) {
		String query = "SELECT id, que, op_a, op_b, op_c, op_d, corr_a FROM question WHERE id = ?";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return null;
			}
			try (PreparedStatement ps = con.prepareStatement(query)) {
				ps.setInt(1, id);
				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						return mapQuestion(rs);
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public List<Question> getAllQuestion() {
		List<Question> list = new ArrayList<>();
		String query = "SELECT id, que, op_a, op_b, op_c, op_d, corr_a FROM question ORDER BY id ASC";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return list;
			}
			try (Statement st = con.createStatement();
					ResultSet rs = st.executeQuery(query)) {
				while (rs.next()) {
					list.add(mapQuestion(rs));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	private Question mapQuestion(ResultSet rs) throws Exception {
		Question q = new Question();
		q.setId(rs.getInt("id"));
		q.setQue(rs.getString("que"));
		q.setOp_a(rs.getString("op_a"));
		q.setOp_b(rs.getString("op_b"));
		q.setOp_c(rs.getString("op_c"));
		q.setOp_d(rs.getString("op_d"));
		q.setCorr_a(rs.getString("corr_a"));
		return q;
	}
}
