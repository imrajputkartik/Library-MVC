<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Record</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #eef2f3;
}

.container {
	width: 700px;
	margin: 30px auto;
	background: #fff;
	padding: 20px;
	border-radius: 8px;
}

h2 {
	text-align: center;
}

input, textarea {
	width: 100%;
	padding: 8px;
	margin: 6px 0;
}

button {
	padding: 8px 15px;
	margin: 5px;
	cursor: pointer;
	border: none;
	color: white;
	border-radius: 4px;
}

.add {
	background: green;
}

.update {
	background: orange;
}

.delete {
	background: red;
}

.show {
	background: blue;
}

.records {
	margin-top: 20px;
}

.card {
	background: #f9f9f9;
	padding: 10px;
	margin-bottom: 10px;
	border-left: 5px solid #007bff;
}

.card p {
	margin: 4px 0;
}
</style>
</head>
<body>
	<form action="${pageContext.request.contextPath}/saveStudent" method="post">
		<div class="container">
			<h2>Student Record Form</h2>

			<input type="text" id="id" name="id" placeholder="Seat Number"> 
			<input type="text" id="name" name="name" placeholder="Student Name">
			<input type="text" id="no" name="no" placeholder="Mobile Number"> 
			<input type="text" id="adhar" name="adhar" placeholder="Aadhar Number">
			<textarea id="address" name="address" placeholder="Address:"></textarea>

			<button class="add" type="submit">Create</button>
			<button class="update" type="button">Update</button>
			<button class="delete" type="button">Delete</button>
			<button class="show" type="button">Show All</button>

			<div class="records" id="recordBox"></div>
		</div>
	</form>
</body>
</html>
