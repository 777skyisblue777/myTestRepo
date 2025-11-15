<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Main Page</title>
<script src="functions.js"></script>
<link id="style" rel="stylesheet" type="text/css" href="style.css" />
</head>
<body>
	<div>
		<button onclick="toggleDarkMode()">
			<img class="lightDark" src="images/lightTheme.png"
				alt="light/dark Theme button" />
		</button>
	</div>
	<div>
		<table>
			<tr>
				<td><h2>Welcome, Peter</h2></td>
				<td><a href="accountInfo.jsp">
						<button>Change account info</button>
				</a> <a href="homePage.html">
						<button>Log out</button>
				</a> <a href="accountDelete.jsp">
						<button>Delete account</button>
				</a></td>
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
