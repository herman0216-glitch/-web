<%@ page language="java" import="java.util.*" pageEncoding="gb2312"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>进入结算</title>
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
        .header h1 { margin: 0; font-size: 28px; }
        .content { padding: 30px; }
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
        th { background: #f0f7ff; color: #1890ff; font-weight: bold; }
        tr:hover { background: #e6f7ff; transition: 0.3s; }
        .total-price {
            font-size: 24px;
            font-weight: bold;
            text-align: right;
            margin: 30px 0;
            color: #ff4d4f;
        }
        .buttons {
            text-align: center;
            margin-top: 40px;
        }
        .btn {
            padding: 14px 40px;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            cursor: pointer;
            transition: 0.3s;
            margin: 0 15px;
        }
        .btn-back { background: #52c41a; color: white; }
        .btn-back:hover { background: #73d13d; }
        .btn-order { background: #faad14; color: white; }
        .btn-order:hover { background: #ffc53d; }
    </style>
    <script type="text/javascript">
        function confirmOrder() {
            if (confirm("确定要下单吗？下单后将清空购物车！")) {
                // 提交到下单 Servlet（清空购物车）
                window.location.href = "OrderServlet";  // 改成你的下单 Servlet
            }
        }
    </script>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>进入结算</h1>
        <div class="welcome">
            欢迎您，<%= session.getAttribute("username") != null ? session.getAttribute("username") : "用户" %>！
        </div>
    </div>

    <div class="content">
        <c:if test="${not empty message}">
            <p style="text-align:center; color:#ff4d4f; font-size:18px;">${message}</p>
        </c:if>

        <c:choose>
            <c:when test="${empty cart}">
                <p style="text-align:center; color:#666; font-size:18px;">您的购物车空空如也～</p>
                <div style="text-align:center; margin-top:30px;">
                    <a href="GetAllGoodsServlet" class="btn btn-back">去选购商品</a>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <tr>
                        <th>物品编号</th>
                        <th>物品名称</th>
                        <th>单价</th>
                        <th>数量</th>
                        <th>小计</th>
                    </tr>
                    <c:set var="totalPrice" value="0" />
                    <c:forEach items="${cart}" var="item">
                        <c:set var="subtotal" value="${item.goods.cprice * item.quantity}" />
                        <c:set var="totalPrice" value="${totalPrice + subtotal}" />
                        <tr>
                            <td>${item.goods.cid}</td>
                            <td>${item.goods.cname}</td>
                            <td>${item.goods.cprice}</td>
                            <td>${item.quantity}</td>
                            <td>${subtotal}</td>
                        </tr>
                    </c:forEach>
                </table>

                <p class="total-price">总价：${totalPrice} 元</p>

                <div class="buttons">
                    <a href="cart.jsp" class="btn btn-back">返回购物车</a>
                    <button type="button" class="btn btn-order" onclick="window.location.href='OrderServlet'">确认下单</button>
                </div>
            </c:otherwise>
        </c:choose>

    </div>
</div>
</body>
</html>