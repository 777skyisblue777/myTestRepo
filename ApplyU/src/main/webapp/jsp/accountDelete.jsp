<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<title>Account Delete</title>
		<script src="${pageContext.request.contextPath}/js/functions.js"></script>
		<link
			id="style"
			rel="stylesheet"
			type="text/css"
			href="${pageContext.request.contextPath}/css/style.css" />
	</head>
	<body>
		<div>
			<button onclick="toggleDarkMode()">
				<img
					class="lightDark"
					src="${pageContext.request.contextPath}/images/lightTheme.png"
					alt="light/dark Theme button" />
			</button>
		</div>
		<div><h2>Do you really want to delete your account?</h2></div>
		<div>
			<table>
				<tr>
					<td>
						<a href="${pageContext.request.contextPath}/DeleteAccountServlet">
							<button>Yes</button>
						</a>
					</td>
					<td>&nbsp;&nbsp;&nbsp;</td>
					<td>
						<a href="${pageContext.request.contextPath}/jsp/mainPage.jsp">
							<button>no</button>
						</a>
					</td>
				</tr>
			</table>
		</div>
	</body>
</html>