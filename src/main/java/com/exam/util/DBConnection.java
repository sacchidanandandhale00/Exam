package com.exam.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class DBConnection {
	private static final String URL = "jdbc:mysql://localhost:3306/online_exam?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
	private static final String USER = "root";
	private static final String PASS = "7276201919";

	private static volatile boolean schemaInitialized = false;

	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(URL, USER, PASS);
			if (con != null && !schemaInitialized) {
				initializeSchema(con);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}

	private static synchronized void initializeSchema(Connection con) {
		if (schemaInitialized) {
			return;
		}
		try (Statement st = con.createStatement()) {
			st.executeUpdate(
					"CREATE TABLE IF NOT EXISTS admin ("
							+ "id INT AUTO_INCREMENT PRIMARY KEY,"
							+ "username VARCHAR(100) NOT NULL UNIQUE,"
							+ "password VARCHAR(255) NOT NULL"
							+ ")");

			st.executeUpdate(
					"CREATE TABLE IF NOT EXISTS student ("
							+ "id INT AUTO_INCREMENT PRIMARY KEY,"
							+ "name VARCHAR(120) NOT NULL,"
							+ "email VARCHAR(150) NOT NULL UNIQUE,"
							+ "password VARCHAR(255) NOT NULL,"
							+ "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP"
							+ ")");

			st.executeUpdate(
					"CREATE TABLE IF NOT EXISTS question ("
							+ "id INT AUTO_INCREMENT PRIMARY KEY,"
							+ "que TEXT NOT NULL,"
							+ "op_a VARCHAR(500) NOT NULL,"
							+ "op_b VARCHAR(500) NOT NULL,"
							+ "op_c VARCHAR(500) NOT NULL,"
							+ "op_d VARCHAR(500) NOT NULL,"
							+ "corr_a VARCHAR(10) NOT NULL"
							+ ")");

			st.executeUpdate(
					"CREATE TABLE IF NOT EXISTS result ("
							+ "id INT AUTO_INCREMENT PRIMARY KEY,"
							+ "student_id INT NOT NULL,"
							+ "score INT NOT NULL,"
							+ "total_questions INT NOT NULL,"
							+ "submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,"
							+ "FOREIGN KEY (student_id) REFERENCES student(id) ON DELETE CASCADE"
							+ ")");

			st.executeUpdate(
					"INSERT IGNORE INTO admin (username, password) VALUES ('admin', 'admin123')");

			schemaInitialized = true;
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
