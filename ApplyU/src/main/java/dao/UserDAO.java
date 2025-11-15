package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import model.User;

public class UserDAO {
	private String path;

	static {
		try {
			Class.forName("org.sqlite.JDBC");
		}
		catch (ClassNotFoundException ex) {
		}
	}

	public String getPath() {
		return path;
	}

	public void setPath(String path) {
		this.path = path;
	}

	// complete this method
	private Connection getConnection() throws SQLException {

		Connection con = null;
		try {
			con = DriverManager.getConnection("jdbc:sqlite:" + this.getPath());
		}
		catch (SQLException e) {
			e.printStackTrace();
		}

		return con;
	}

	private void closeConnection(Connection connection) {
		if (connection == null)
			return;
		try {
			connection.close();
		}
		catch (SQLException ex) {
		}
	}

	public User checkUserNameAndPassWord(String email, String password) {
		String sql = "SELECT * FROM users WHERE email = ? AND user_password = ?";
		Connection connection = null;
		User user = null;
		try {
			connection = getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			statement.setString(1, email);
			statement.setString(2, password);
			ResultSet rs = statement.executeQuery();

			if (rs.next()) {
				user = new User();
				user.setUserID(rs.getInt("user_id"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("user_password"));
				user.setFirstName(rs.getString("first_name"));
				user.setLastName(rs.getString("last_name"));
				user.setGpa(rs.getFloat("gpa"));
				user.setDomesticInternational(rs.getString("domestic_international"));
				user.setAddress(rs.getString("address"));
			}

		}
		catch (SQLException e) {
			e.printStackTrace();
		}
		finally {
			this.closeConnection(connection);
		}

		return user;
	}

	public void insertUserInfo(User user) {
		String sql = "INSERT INTO users (email, user_password, first_name, last_name, gpa, domestic_international, address) VALUES (?, ?, ?, ?, ?, ?, ?)";
		Connection connection = null;

		try {
			connection = getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			statement.setString(1, user.getEmail());
			statement.setString(2, user.getPassword());
			statement.setString(3, user.getFirstName());
			statement.setString(4, user.getLastName());
			statement.setFloat(5, user.getGpa());
			statement.setString(6, user.getDomesticInternational());
			System.out.println(user.getDomesticInternational());
			statement.setString(7, user.getAddress());

			int rowsInserted = statement.executeUpdate();

			if (rowsInserted > 0) {
				// Retrieve the last auto-generated ID from SQLite
				Statement lastIdStatement = connection.createStatement();
				ResultSet rs = lastIdStatement.executeQuery("SELECT last_insert_rowid()");
				if (rs.next()) {
					user.setUserID(rs.getInt(1));
				}
				rs.close();
				lastIdStatement.close();
			}
		}
		catch (SQLException e) {
			e.printStackTrace();
		}
		finally {
			this.closeConnection(connection);
		}
	}

	public void updateUserInfo(User user) {
		String sql = "UPDATE users SET email = ?, user_password = ?, first_name = ?, last_name = ?, gpa = ?, domestic_international = ?, address = ? WHERE user_id = ?";
		Connection connection = null;

		try {
			connection = getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			statement.setString(1, user.getEmail());
			statement.setString(2, user.getPassword());
			statement.setString(3, user.getFirstName());
			statement.setString(4, user.getLastName());
			statement.setDouble(5, user.getGpa());
			statement.setString(6, user.getDomesticInternational());
			statement.setString(7, user.getAddress());
			statement.setInt(8, user.getUserID());

			int rowsUpdated = statement.executeUpdate();
			if (rowsUpdated > 0) {
				System.out.println("User updated successfully!");
			}
		}
		catch (SQLException e) {
			e.printStackTrace();
		}
		finally {
			this.closeConnection(connection);
		}
	}

	public void deleteAccount(User user) {
		String sql = "DELETE FROM users WHERE user_id = ?";
		Connection connection = null;

		try {
			connection = getConnection();
			PreparedStatement statement = connection.prepareStatement(sql);
			statement.setInt(1, user.getUserID());

			int rowsUpdated = statement.executeUpdate();
			if (rowsUpdated > 0) {
				System.out.println("User deleted successfully!");
			}
		}
		catch (SQLException e) {
			e.printStackTrace();
		}
		finally {
			this.closeConnection(connection);
		}
	}

}
