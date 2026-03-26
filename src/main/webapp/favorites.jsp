<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="UTF-8"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>我的收藏</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 1200px; margin: 40px auto; background: white; border-radius: 10px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); overflow: hidden; }
        .header { background: #1890ff; color: white; padding: 30px 20px; text-align: center; }
        .header h1 { margin: 0; font-size: 28px; }
        .content { padding: 30px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 15px; text-align: center; border-bottom: 1px solid #ddd; }
        th { background: #f0f7ff; color: #1890ff; font-weight: bold; }
        tr:hover { background: #e6f7ff; transition: 0.3s; }
        img { max-width: 120px; height: auto; border-radius: 6px; }
        .action-link { color: #1890ff; text-decoration: none; font-weight: bold; margin: 0 10px; }
        .action-link:hover { color: #40a9ff; text-decoration: underline; }
        .back-btn { padding: 12px 30px; background: #52c41a; color: white; border-radius: 6px; text-decoration: none; margin-top: 40px; display: inline-block; transition: 0.3s; }
        .back-btn:hover { background: #73d13d; }
        .message { text-align: center; color: #ff4d4f; font-size: 18px; margin-bottom: 20px; }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>我的收藏</h1>
    </div>

    <div class="content">
        <%
            String username = (String)session.getAttribute("username");
            if (username == null || username.trim().isEmpty()) {
                out.print("<p class='message'>请先登录！</p>");
                out.print("<p style='text-align:center;'><a href='login.jsp'>去登录</a></p>");
            } else {
                username = username.trim();  // 去空格
                String sql = "SELECT f.*, g.cname, g.cprice, g.cimage FROM favorites f " +
                        "JOIN goods g ON f.cid = g.cid " +
                        "WHERE f.username = '" + username + "'";
                DB db = new DB();
                ResultSet rs = null;

                try {
                    rs = db.executeQuery(sql);

                    if (rs != null && rs.next()) {
        %>
        <table>
            <tr>
                <th>商品图片</th>
                <th>商品名称</th>
                <th>价格</th>
                <th>操作</th>
            </tr>
            <%
                do {
            %>
            <tr>
                <td>
                    <img src="${pageContext.request.contextPath}/<%= rs.getString("cimage") %>" width="80" alt="<%= rs.getString("cname") %>" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default.jpg';" />
                </td>
                <td><%= rs.getString("cname") %></td>
                <td><%= rs.getFloat("cprice") %> 元</td>
                <td>
                    <a href="AddToCart?cid=<%= rs.getString("cid") %>" class="action-link">加入购物车</a>
                    <a href="RemoveFavoriteServlet?cid=<%= rs.getString("cid") %>" class="action-link" onclick="return confirm('确定取消收藏吗？');">取消收藏</a>
                </td>
            </tr>
            <%
                } while (rs.next());
            %>
        </table>
        <%
                    } else {
                        out.print("<p class='message'>您还没有收藏任何商品～快去逛逛吧！</p>");
                    }
                    if (rs != null) rs.close();
                } catch (Exception e) {
                    out.print("<p class='message'>查询出错：" + e.getMessage() + "</p>");
                }
            }
        %>

        <div style="text-align:center; margin-top:40px;">
            <a href="userinfo.jsp" class="back-btn">返回个人中心</a>
        </div>
    </div>
</div>
</body>
</html>