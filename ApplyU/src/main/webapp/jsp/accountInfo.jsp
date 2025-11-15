<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Account Info</title>
<script src="${pageContext.request.contextPath}/js/functions.js"></script>
<link id="style" rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>
	<div>
		<button onclick="toggleDarkMode()">
			<img class="lightDark"
				src="${pageContext.request.contextPath}/images/lightTheme.png"
				alt="/light/dark Theme button" />
		</button>
	</div>
	<div>
		<h2>Account Information</h2>
	</div>
	<div>
		<form onsubmit="return validate2();"
			action="${pageContext.request.contextPath}/AccountServlet"
			method="post">
			<table>
				<tr>
					<td>Email (User name)</td>
					<td><input id="email" name="email" type="text"
						value="${sessionScope.user.getEmail()}" /></td>
				</tr>
				<tr>
					<td>Password</td>
					<td><input id="password" name="password" type="text"
						value="${sessionScope.user.getPassword()}" /></td>
				</tr>
				<tr>
					<td>First Name</td>
					<td><input id="firstName" name="firstName" type="text"
						value="${sessionScope.user.getFirstName()}" /></td>
				</tr>
				<tr>
					<td>Last Name</td>
					<td><input id="lastName" name="lastName" type="text"
						value="${sessionScope.user.getLastName()}" /></td>
				</tr>
				<tr>
					<td>GPA</td>
					<td><input id="gpa" name="gpa" type="text"
						value="${sessionScope.user.getGpa()}" /></td>
				</tr>
				<tr>
					<td>Domestic / International</td>
					<td><input type="radio" id="domestic" name="isDemestic" value="domestic" ${sessionScope.user.getDomesticInternational() == 'domestic' ? 'checked' : '' } />Domestic 
						<input type="radio" id="international" name="isDemestic" value="international" ${sessionScope.user.getDomesticInternational() == 'international' ? 'checked' : '' }/>International</td>
				</tr>
				<tr>
					<td>Address</td>
					<td><input id="address" name="address" type="text"
						value="${sessionScope.user.getAddress()}" /></td>
				</tr>
			</table>
			<input type="hidden" name="toDo" value="${param.toDo}"> <br />
			<input type="submit" value="Save">
		</form>
		<button type="button" onclick="history.back()">Cancel</button>
	</div>
</body>
</html>
