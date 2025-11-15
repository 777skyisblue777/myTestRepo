<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>ApplyU Login</title>
<script src="${pageContext.request.contextPath}/js/functions.js"></script>
<link id="style" rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>
	<div>
		<button onclick="toggleDarkMode()">
			<img class="lightDark"
				src="${pageContext.request.contextPath}/images/lightTheme.png"
				alt="light/dark Theme button" />
		</button>
	</div>
	<div>
		<h1>ApplyU</h1>
		<h3>Where your future begins ...</h3>
		<br />
	</div>
	<div>
		<form onsubmit="return validate();"
			action="${pageContext.request.contextPath}/LogInServlet"
			method="post">
			<table>
				<tr>
					<td>Email (User Name)</td>
					<td><input id="email" name="email" type="text" /></td>
				</tr>
				<tr>
					<td>Password</td>
					<td><input id="password" name="password" type="password" /></td>
				</tr>
			</table>
			<p style="color: red;">${errorMessage}</p>
			<input type="submit" value="Log in">
		</form>
	</div>
	<div>
		<form action="${pageContext.request.contextPath}/jsp/accountInfo.jsp"
			method="post">
			<input type="hidden" name="toDo" value="createAccount"> <input
				type="submit" value="Create Account?">
		</form>
	</div>
</body>
</html>