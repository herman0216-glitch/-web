<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>我的订单</title>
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
        th {
            background: #f0f7ff;
            color: #1890ff;
            font-weight: bold;
        }
        tr:hover {
            background: #e6f7ff;
            transition: 0.3s;
        }
        .message {
            text-align: center;
            color: #666;
            font-size: 18px;
            margin: 50px 0;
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
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>我的订单</h1>
        <div class="welcome">
            欢迎您，<%= session.getAttribute("username") != null ? session.getAttribute("username") : "用户" %>！
        </div>
    </div>

    <div class="content">
        <%
            String username = (String)session.getAttribute("username");
            if (username == null || username.trim().isEmpty()) {
                out.print("<p class='message'>请先登录！</p>");
                out.print("<p style='text-align:center;'><a href='login.jsp'>去登录</a></p>");
            } else {
                // 用 username 查询 ordertable 表
                String sql = "SELECT * FROM ordertable WHERE username = '" + username + "' ORDER BY orderdate DESC";
                DB db = new DB();
                ResultSet rs = null;

                try {
                    rs = db.executeQuery(sql);

                    if (rs != null && rs.next()) {
        %>
        <table>
            <tr>
                <th>订单号</th>
                <th>下单日期</th>
                <th>订单状态</th>
                <th>收货人</th>
                <th>收货地址</th>
                <th>电话</th>
                <th>邮编</th>
                <th>支付方式</th>
            </tr>
            <%
                do {
            %>
            <tr>
                <td><%= rs.getString("orderid") %></td>
                <td><%= rs.getDate("orderdate") %></td>
                <td><%= rs.getString("orderstate") %></td>
                <td><%= rs.getString("receivename") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("tele") %></td>
                <td><%= rs.getString("zipcode") %></td>
                <td><%= rs.getString("paymode") %></td>
            </tr>
            <%
                } while (rs.next());
            %>
        </table>
        <%
                    } else {
                        out.print("<p class='message'>您还没有订单哦～快去购物吧！</p>");
                    }
                    if (rs != null) rs.close();
                } catch (Exception e) {
                    out.print("<p class='message'>查询出错：" + e.getMessage() + "</p>");
                }
            }
        %>

        <!-- 返回按钮 -->
        <div style="text-align:center; margin-top:40px;">
            <a href="cart.jsp" class="back-btn">返回购物车</a>
            <a href="userinfo.jsp" class="back-btn">返回个人中心</a>
        </div>
    </div>
</div>
</body>
</html>