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
 * Servlet implementation class AccountServlet
 */
@WebServlet("/AccountServlet")
public class AccountServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AccountServlet() {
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
		// retrieve data
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		float gpa = Float.parseFloat(request.getParameter("gpa"));
		String isDomestic = request.getParameter("isDemestic");
		String address = request.getParameter("address");
		String toDo = request.getParameter("toDo");

		// create userDao object and set the path
		String path = this.getServletContext().getRealPath("/dbFile/applyU.db");
		UserDAO userDao = new UserDAO();
		userDao.setPath(path);

		HttpSession session = request.getSession(true);
		// create account
		if (toDo.equals("createAccount")) {
			// make user object and fill the data
			User user = new User();

			user.setEmail(email);
			user.setPassword(password);
			user.setFirstName(firstName);
			user.setLastName(lastName);
			user.setGpa(gpa);
			user.setDomesticInternational(isDomestic);
			user.setAddress(address);

			// update account
			userDao.insertUserInfo(user);
			// add new user to session
			session.setAttribute("user", user);
		}
		else if (toDo.equals("updateAccount")) {
			User user = (User) session.getAttribute("user");

			user.setEmail(email);
			user.setPassword(password);
			user.setFirstName(firstName);
			user.setLastName(lastName);
			user.setGpa(gpa);
			user.setDomesticInternational(isDomestic);
			user.setAddress(address);

			userDao.updateUserInfo(user);
		}

		RequestDispatcher dispatcher = request.getRequestDispatcher("jsp/mainPage.jsp");
		dispatcher.forward(request, response);
	}
}
