<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
	<title>所有用户信息</title>
	<meta http-equiv="Content-Type" content="text/html; charset=gb2312">
	<style>
		body {
			font-family: "Microsoft YaHei", sans-serif;
			background: #f0f2f5;
			margin: 0;
			padding: 20px;
		}
		.container {
			max-width: 1000px;
			margin: 40px auto;
			background: white;
			border-radius: 10px;
			box-shadow: 0 4px 20px rgba(0,0,0,0.1);
			overflow: hidden;
		}
		.header {
			background: #1890ff;
			color: white;
			padding: 30px 20px;
			text-align: center;
		}
		.header h1 {
			margin: 0;
			font-size: 28px;
		}
		.content {
			padding: 30px;
		}
		table {
			width: 100%;
			border-collapse: collapse;
			margin-top: 20px;
		}
		th, td {
			padding: 12px 15px;
			text-align: center;
			border-bottom: 1px solid #ddd;
		}
		th {
			background: #f0f7ff;
			color: #1890ff;
			font-weight: bold;
		}
		tr:hover {
			background: #e6f7ff;
			transition: 0.3s;
		}
		.action-link {
			margin-right: 15px;
			text-decoration: none;
			font-weight: bold;
			transition: 0.3s;
		}
		.action-delete {
			color: #ff4d4f;
		}
		.action-delete:hover {
			color: #f5222d;
			text-decoration: underline;
		}
		.action-modify {
			color: #1890ff;
		}
		.action-modify:hover {
			color: #40a9ff;
			text-decoration: underline;
		}
		.message {
			text-align: center;
			color: #ff4d4f;
			font-size: 18px;
			margin-bottom: 20px;
		}
		.back-btn {
			display: inline-block;
			padding: 12px 30px;
			background: #52c41a;
			color: white;
			border-radius: 6px;
			text-decoration: none;
			margin-top: 30px;
			transition: 0.3s;
		}
		.back-btn:hover {
			background: #73d13d;
		}
	</style>
</head>
<body>
<div class="container">
	<div class="header">
		<h1>所有用户信息</h1>
	</div>

	<div class="content">
		<%
			if (session.getAttribute("username") != null) {
				String sql = "SELECT * FROM user";
				DB db = new DB();
				ResultSet rs = db.executeQuery(sql);

				String message = (String)session.getAttribute("message");
				if (message != null) {
					out.print("<p class='message'>" + message + "</p>");
					session.removeAttribute("message");
				}
		%>
		<table>
			<tr>
				<th>序号</th>
				<th>用户名</th>
				<th>性别</th>
				<th>出生日期</th>
				<th>籍贯</th>
				<th>操作</th>
			</tr>
			<%
				int i = 1;
				while (rs.next()) {
					String modifyURL = "modifyUser.jsp?id=" + rs.getInt(1);
					String deleteURL = "deleteUser.jsp?id=" + rs.getInt(1);
			%>
			<tr>
				<td><%= i %></td>
				<td><%= rs.getString(2) %></td>
				<td><%= rs.getString(4) %></td>
				<td><%= rs.getString(5) %></td>
				<td><%= rs.getString(6) %></td>
				<td>
					<a href="<%= deleteURL %>" class="action-link action-delete">删除</a>
					<a href="<%= modifyURL %>" class="action-link action-modify">修改</a>
				</td>
			</tr>
			<%
					i++;
				}
			%>
		</table>

		<div style="text-align:center; margin-top:40px;">
			<a href="userinfo.jsp" class="back-btn">返回个人中心</a>
		</div>

		<%
			} else {
				out.print("<p class='message'>未登录，请重新登陆！</p>");
				out.print("<p style='text-align:center;'><a href='login.jsp' style='color:#1890ff; font-weight:bold;'>去登录</a></p>");
			}
		%>
	</div>
</div>
</body>
</html>