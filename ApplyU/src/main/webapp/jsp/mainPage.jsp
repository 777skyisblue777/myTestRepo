<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Main Page</title>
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
		<table>
			<tr>
				<td><h2>Welcome, ${sessionScope.user.getFirstName()}</h2></td>
				<td><form
						action="${pageContext.request.contextPath}/jsp/accountInfo.jsp">
						<input type="hidden" name="toDo" value="updateAccount"> <input
							type="submit" value="Change account info">
					</form>
					<form action="${pageContext.request.contextPath}/LogOutServlet">
						<input type="hidden" name="toDo" value="logOut"> <input
							type="submit" value="Log out">
					</form>
					<form
						action="${pageContext.request.contextPath}/jsp/accountDelete.jsp">
						<input type="hidden" name="toDo" value="deleteAccount"> <input
							type="submit" value="Delete account">
					</form></td>
			</tr>
			<tr>
				<td></td>
				<td></td>
			</tr>
			<tr>
				<td><h2>Please select additional filters</h2></td>
				<td></td>
			</tr>
		</table>
	</div>
	<div>
		<table>
			<tr>
				<td>Location</td>
				<td><select name="" id="">
						<option value="Ontario">Ontario</option>
						<option value="Alberta">Alberta</option>
						<option value="British Columbia">British Columbia</option>
						<option value="Quebec">Quebec</option>
				</select></td>
			</tr>
			<tr>
				<td>Tuition range</td>
				<td><input type="number" id="tuition-from" placeholder="from" />
					<input type="number" id="tuition-to" placeholder="to" /></td>
			</tr>
		</table>
	</div>
	<div>
		<button>Search</button>
	</div>
	<div>
		<h2>University info</h2>
		<table border="1">
			<tr>
				<th>Name</th>
				<th>Location</th>
				<th>Program</th>
				<th>Type</th>
				<th>Tuition</th>
				<th>Match%</th>
			</tr>
			<tr>
				<td>York University</td>
				<td>Ontario</td>
				<td>Computer science</td>
				<td>Domestic</td>
				<td>$1500</td>
				<td>70%</td>
				<td></td>
			</tr>
			<tr>
				<td>University of Waterloo</td>
				<td>Ontario</td>
				<td>Computer science</td>
				<td>Domestic</td>
				<td>$3500</td>
				<td>50%</td>
				<td></td>
			</tr>
		</table>
	</div>
</body>
</html>
