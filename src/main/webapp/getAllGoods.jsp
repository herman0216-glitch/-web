<%@ page language="java" import="java.util.*" pageEncoding="gb2312"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>所有物品信息</title>
    <meta http-equiv="Content-Type" content="text/html; charset=gb2312">
    <style>
        body {
            font-family: "Microsoft YaHei", sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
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
        img {
            max-width: 120px;
            height: auto;
            border-radius: 6px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .action-link {
            color: #1890ff;
            text-decoration: none;
            font-weight: bold;
            margin: 0 10px;
        }
        .action-link:hover {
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
            margin-top: 40px;
            transition: 0.3s;
        }
        .back-btn:hover {
            background: #73d13d;
        }
        .btn-detail {
            background: #1890ff;
            color: white;
            padding: 8px 15px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.3s;
        }
        .btn-detail:hover {
            background: #40a9ff;
        }
        .btn-cart {
            background: #faad14;
            color: white;
            padding: 8px 15px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.3s;
        }
        .btn-cart:hover {
            background: #ffc53d;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>显示物品信息</h1>
    </div>

    <div class="content">
        <c:if test="${not empty message}">
            <p class="message">${message}</p>
        </c:if>

        <c:choose>
            <c:when test="${empty goodslist}">
                <p style="text-align:center; color:#666; font-size:18px;">暂无商品信息</p>
            </c:when>
            <c:otherwise>
                <table>
                    <tr>
                        <th>物品编号</th>
                        <th>物品名称</th>
                        <th>物品价格</th>
                        <th>图片</th>
                        <th>操作</th>
                    </tr>
                    <c:forEach items="${goodslist}" var="g">
                        <tr>
                            <td>${g.cid}</td>
                            <td>${g.cname}</td>
                            <td>${g.cprice}</td>
                            <td>
                                <c:if test="${not empty g.cimage}">
                                    <img src="${pageContext.request.contextPath}/${g.cimage}" alt="${g.cname}" width="120" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default.jpg';" />
                                </c:if>
                                <c:if test="${empty g.cimage}">
                                    无图片
                                </c:if>
                            </td>
                            <td>
                                <a href="showGoods.jsp?cid=${g.cid}" class="action-link btn-detail">查看详情</a>
                                <a href="AddToCart?cid=${g.cid}" class="action-link btn-cart">添加到购物车</a>
                            </td>
                        </tr>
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