package com.zoo.util;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DBUtil {
	private static String DRIVER = "com.mysql.cj.jdbc.Driver";
	private static String URL = "jdbc:mysql://localhost:3306/animal?serverTimezone=UTC&useUnicode=true&characterEncoding=UTF-8";
	private static String USERNAME = "root";
	private static String PASSWORD = "Why080610";
	static {
		try {
			Class.forName(DRIVER);
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("MySQL驱动加载失败", e);
		}
	}
	public static Connection getConnection() throws SQLException {
		return DriverManager.getConnection(URL, USERNAME, PASSWORD);
	}
	public static void close(Connection conn, Statement stmt, ResultSet rs) {
		try {
			if (rs != null) rs.close();
			if (stmt != null) stmt.close();
			if (conn != null) conn.close();
		} catch (SQLException e) {
			throw new RuntimeException("资源关闭失败", e);
		}
	}
	public static List<Map<String, Object>> executeQuery(String sql, String[] params) {
		List<Map<String, Object>> resultList = new ArrayList<>();
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		try {
			conn = getConnection();
			pstmt = conn.prepareStatement(sql);
			setParameters(pstmt, params);
			rs = pstmt.executeQuery();
			ResultSetMetaData rsmd = rs.getMetaData();

			while (rs.next()) {
				Map<String, Object> row = new HashMap<>();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					String columnName = rsmd.getColumnName(i);
					Object value = rs.getObject(i);
					row.put(columnName, value);
				}
				resultList.add(row);
			}
		} catch (SQLException e) {
			throw new RuntimeException("查询执行失败：" + sql, e);
		} finally {
			close(conn, pstmt, rs);
		}
		return resultList;
	}
	public static int executeUpdate(String sql, String[] params) {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int rowsAffected = 0;

		try {
			conn = getConnection();
			pstmt = conn.prepareStatement(sql);
			setParameters(pstmt, params);
			rowsAffected = pstmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("更新执行失败：" + sql, e);
		} finally {
			close(conn, pstmt, null);
		}
		return rowsAffected;
	}
	private static void setParameters(PreparedStatement pstmt, String[] params) throws SQLException {
		if (params != null) {
			for (int i = 0; i < params.length; i++) {
				String param = params[i];
				if (param == null) {
					pstmt.setNull(i + 1, Types.VARCHAR);
				} else {
					pstmt.setString(i + 1, param);
				}
			}
		}
	}
	public static int getTotalRows(String originalSql, String[] params) {
		String countSql = buildCountQuery(originalSql);
		List<Map<String, Object>> result = executeQuery(countSql, params);
		if (result.isEmpty()) return 0;

		Object countObj = result.get(0).get("total_rows");
		if (countObj instanceof Integer) {
			return (Integer) countObj;
		}
		return 0;
	}
	private static String buildCountQuery(String originalSql) {
		String lowerCaseSql = originalSql.toLowerCase();
		if (lowerCaseSql.contains("group by")) {
			return "SELECT COUNT(*) AS total_rows FROM (" + originalSql + ") AS temp";
		} else {
			int fromIndex = lowerCaseSql.indexOf("from");
			return "SELECT COUNT(*) AS total_rows " + originalSql.substring(fromIndex);
		}
	}
}