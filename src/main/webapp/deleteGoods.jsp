<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<%--<%--%>
<%--  out.print("<p style='color:blue;'>调试：传进来的 cid 参数 = [" + request.getParameter("cid") + "]</p>");--%>
<%--  out.print("<p style='color:blue;'>调试：session username = " + session.getAttribute("username") + "</p>");--%>
<%--%>--%>
<!DOCTYPE HTML>
<html>
<head>
  <title>删除商品</title>
  <meta http-equiv="Content-Type" content="text/html; charset=gb2312">
  <style>
    body {
      font-family: "Microsoft YaHei", sans-serif;
      background: #f0f2f5;
      margin: 0;
      padding: 20px;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }
    .container {
      max-width: 500px;
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.1);
      padding: 40px;
      text-align: center;
    }
    h1 { color: #ff4d4f; margin-bottom: 20px; }
    .message { font-size: 18px; margin: 20px 0; }
    .btn-back {
      padding: 12px 30px;
      background: #52c41a;
      color: white;
      border-radius: 6px;
      text-decoration: none;
      transition: 0.3s;
    }
    .btn-back:hover { background: #73d13d; }
  </style>
</head>
<body>
<div class="container">
  <h1>删除商品</h1>

  <%
    String cid = request.getParameter("cid");
    String message = "";
    if (cid == null || cid.trim().isEmpty()) {
      message = "缺少商品编号，无法删除！";
    } else {
      try {
        String sql = "DELETE FROM goods WHERE cid = '" + cid + "'";
        DB db = new DB();
        boolean success = db.executeUpdate(sql);  // 改成 boolean
        if (success) {
          message = "商品删除成功！";
        } else {
          message = "删除失败，商品不存在或操作异常！";
        }
      } catch (Exception e) {
        message = "删除出错：" + e.getMessage();
      }
    }
  %>

  <p class="message"><%= message %></p>

  <a href="GetAllGoodsServlet" class="btn-back">返回商品列表</a>
</div>
</body>
</html>