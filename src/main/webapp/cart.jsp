<%@ page language="java" import="java.util.*" pageEncoding="gb2312"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE HTML>
<html>
<head>
	<title>购物车信息</title>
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
			padding: 15px;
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
		.action-btn {
			padding: 8px 15px;
			margin: 5px;
			border: none;
			border-radius: 6px;
			cursor: pointer;
			font-size: 14px;
			transition: 0.3s;
		}
		.btn-update {
			background: #1890ff;
			color: white;
		}
		.btn-update:hover {
			background: #40a9ff;
		}
		.btn-delete {
			background: #ff4d4f;
			color: white;
		}
		.btn-delete:hover {
			background: #f5222d;
		}
		.cart-actions {
			text-align: center;
			margin: 30px 0;
		}
		.cart-btn {
			padding: 12px 30px;
			margin: 0 15px;
			border: none;
			border-radius: 6px;
			font-size: 16px;
			cursor: pointer;
			transition: 0.3s;
			text-decoration: none;
			display: inline-block;
		}
		.btn-clear {
			background: #ff4d4f;
			color: white;
		}
		.btn-clear:hover {
			background: #f5222d;
		}
		.btn-shop {
			background: #1ac4be;
			color: white;
		}
		.btn-shop:hover {
			background: #8fe8e0;
		}
		.btn-checkout {
			background: #faad14;
			color: white;
		}
		.btn-checkout:hover {
			background: #ffc53d;
		}
		.back-btn {
			display: inline-block;
			padding: 12px 30px;
			background: #52c41a;
			color: white;
			border-radius: 6px;
			text-decoration: none;
			margin-top: 40px;
			transition: 0.3s;
		}
		.back-btn:hover {
			background: #73d13d;
		}
		.empty-cart {
			text-align: center;
			color: #666;
			font-size: 18px;
			margin: 50px 0;
		}
		.empty-link {
			color: #1890ff;
			font-weight: bold;
			text-decoration: none;
		}
		.empty-link:hover {
			text-decoration: underline;
		}
		.message {
			text-align: center;
			color: #ff4d4f;
			font-size: 18px;
			margin-bottom: 20px;
		}
	</style>
	<script type="text/javascript">
		function showMessage() {
			var info = "${info}";
			if (info && info.trim() !== "") {
				alert(info);
			}
		}
		<c:if test="${!empty info}">
		window.onload = showMessage;
		</c:if>
	</script>
</head>
<body>
<div class="container">
	<div class="header">
		<h1>购物车信息</h1>
	</div>

	<div class="content">
		<c:if test="${not empty message}">
			<p class="message">${message}</p>
		</c:if>

		<c:choose>
			<c:when test="${empty cart}">
				<div class="empty-cart">
					您的购物车空空如也～<br>
					<a href="GetAllGoodsServlet" class="empty-link">点击这里继续购物</a>
				</div>
			</c:when>
			<c:otherwise>
				<div class="cart-actions">
					<a href="GetAllGoodsServlet" class="cart-btn btn-shop">继续购物</a>
					<a href="buyinfo.jsp" class="cart-btn btn-checkout">进入结算</a>
				</div>

				<table>
					<tr>
						<th>物品编号</th>
						<th>物品名称</th>
						<th>物品价格</th>
						<th>数量</th>
						<th>操作</th>
					</tr>
					<c:forEach items="${cart}" var="item">
						<form action="ProcessCart" method="post">
							<input type="hidden" name="cid" value="${item.goods.cid}" />
							<tr>
								<td>${item.goods.cid}</td>
								<td>${item.goods.cname}</td>
								<td>${item.goods.cprice}</td>
								<td>
									<input name="quantity" type="number" value="${item.quantity}" min="1" style="width:80px; padding:8px; border:1px solid #ddd; border-radius:4px;" />
								</td>
								<td>
									<input type="submit" name="action" value="删除" class="action-btn btn-delete" />
								</td>
							</tr>
						</form>
					</c:forEach>
				</table>
			</c:otherwise>
		</c:choose>

		<!-- 返回按钮 -->
		<div style="text-align:center; margin-top:40px;">
			<a href="userinfo.jsp" class="back-btn">返回个人中心</a>
		</div>
	</div>
</div>
</body>
</html>