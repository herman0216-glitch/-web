<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
  <title>商品详情</title>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  <style>
    body {
      font-family: "Microsoft YaHei", sans-serif;
      background: #f0f2f5;
      margin: 0;
      padding: 20px;
    }
    .container {
      max-width: 800px;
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
      padding: 40px 30px;
      text-align: center;
    }
    .detail-item {
      margin: 20px 0;
      font-size: 18px;
    }
    .detail-item strong {
      color: #333;
    }
    .detail-img {
      max-width: 400px;
      height: auto;
      border-radius: 10px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.15);
      margin: 20px auto;
      display: block;
    }
    .actions {
      margin-top: 40px;
      text-align: center;
    }
    .action-btn {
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
    .btn-modify {
      background: #1890ff;
      color: white;
    }
    .btn-modify:hover {
      background: #40a9ff;
    }
    .btn-favorite{
      background: hotpink;
      color: white;
    }
    .btn-favorite:hover{
      background: lightpink;
    }
    .btn-delete {
      background: #ff4d4f;
      color: white;
    }
    .btn-delete:hover {
      background: #f5222d;
    }
    .btn-back {
      display: inline-block;
      padding: 12px 30px;
      background: #52c41a;
      color: white;
      border-radius: 6px;
      text-decoration: none;
      margin-top: 30px;
      transition: 0.3s;
    }
    .btn-back:hover {
      background: #73d13d;
    }
    .empty {
      text-align: center;
      color: #666;
      font-size: 18px;
      margin: 50px 0;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>商品详情</h1>
  </div>

  <div class="content">
    <%
      String cid = request.getParameter("cid");
      if (cid == null || cid.trim().isEmpty()) {
        out.print("<p class='empty'>未指定商品ID</p>");
      } else {
        String sql = "SELECT * FROM goods WHERE cid = ?";
        DB db = new DB();
        java.sql.Connection conn = db.createConn();
        java.sql.PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, cid);
        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
    %>
    <div class="detail-item">
      <strong>商品编号：</strong> <%= rs.getString("cid") %>
    </div>
    <div class="detail-item">
      <strong>商品名称：</strong> <%= rs.getString("cname") %>
    </div>
    <div class="detail-item">
      <strong>商品价格：</strong> <%= rs.getFloat("cprice") %> 元
    </div>
    <div class="detail-item">
      <strong>商品数量：</strong> <%= rs.getInt("cnumber") %>
    </div>
    <div class="detail-item">
      <strong>商品简介：</strong><br>
      <%= rs.getString("cintro").replace("\n", "<br>") %>
    </div>
    <div>
      <strong>商品图片：</strong><br>
      <c:choose>
        <c:when test="${not empty g.cimage}">
          <img src="${pageContext.request.contextPath}/${g.cimage}"
               alt="${g.cname}"
               width="120"
               onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default.jpg';" />
        </c:when>
        <c:otherwise>
          无图片
        </c:otherwise>
      </c:choose>
    </div>

    <div class="actions">
      <a href="modifyGoods.jsp?cid=<%= rs.getString("cid") %>" class="action-btn btn-modify">修改商品</a>
      <a href="FavoriteServlet?cid=<%= rs.getString("cid") %>" class="action-btn btn-favorite">加入收藏</a>
      <a href="deleteGoods.jsp?cid=<%= rs.getString("cid") %>" class="action-btn btn-delete" onclick="return confirm('确定要删除这个商品吗？');">删除商品</a>
    </div>
    <%
        } else {
          out.print("<p class='empty'>未找到该商品</p>");
        }

        rs.close();
        pstmt.close();
        conn.close();
      }
    %>

    <!-- 返回按钮 -->
    <div style="text-align:center; margin-top:50px;">
      <a href="GetAllGoodsServlet?pageNo=1" class="btn-back">返回商品列表</a>
    </div>
  </div>
</div>
</body>
</html>