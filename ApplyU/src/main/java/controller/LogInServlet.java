package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;

/**
 * Servlet implementation class LogInServlet
 */
@WebServlet("/LogInServlet")
public class LogInServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public LogInServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		// create userDao object and set the path
		String path = this.getServletContext().getRealPath("/dbFile/applyU.db");
		UserDAO userDao = new UserDAO();
		userDao.setPath(path);
		User user = userDao.checkUserNameAndPassWord(email, password);
		if (user != null) {
			// get session
			HttpSession session = request.getSession(true);
			session.setAttribute("user", user);
			// Login successful, redirect to a welcome page
			RequestDispatcher dispatcher = request.getRequestDispatcher("jsp/mainPage.jsp");
			dispatcher.forward(request, response);
		}
		else {
			// Login failed, set error message and forward back to homepage
			request.setAttribute("errorMessage", "Email or password is not valid.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("jsp/homePage.jsp");
			dispatcher.forward(request, response);
		}
	}

}
