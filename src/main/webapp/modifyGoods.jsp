<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<%--<%--%>
<%--  out.print("<p style='color:blue;'>调试：传进来的 cid 参数 = [" + request.getParameter("cid") + "]</p>");--%>
<%--  out.print("<p style='color:blue;'>调试：session username = " + session.getAttribute("username") + "</p>");--%>
<%--%>--%>
<!DOCTYPE HTML>
<html>
<head>
  <title>修改商品信息</title>
  <meta http-equiv="Content-Type" content="text/html; charset=gb2312">
  <style>
    body { font-family: "Microsoft YaHei", sans-serif; background: #f0f2f5; margin: 0; padding: 20px; }
    .container { max-width: 600px; margin: 40px auto; background: white; border-radius: 10px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); overflow: hidden; }
    .header { background: #1890ff; color: white; padding: 30px 20px; text-align: center; }
    .header h1 { margin: 0; font-size: 28px; }
    .content { padding: 30px; }
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; margin-bottom: 8px; font-weight: bold; color: #333; }
    .form-group input, .form-group textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
    .form-group textarea { resize: vertical; min-height: 100px; }
    .form-group input[type="file"] { padding: 8px 0; }
    .buttons { text-align: center; margin-top: 30px; }
    .btn { padding: 12px 30px; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; transition: 0.3s; }
    .btn-submit { background: #1890ff; color: white; }
    .btn-submit:hover { background: #40a9ff; }
    .btn-back { background: #52c41a; color: white; margin-left: 15px; }
    .btn-back:hover { background: #73d13d; }
    .message { text-align: center; color: #ff4d4f; font-size: 18px; margin-bottom: 20px; }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>修改商品信息</h1>
  </div>

  <div class="content">
    <%
      String cid = request.getParameter("cid");
      if (cid == null || cid.trim().isEmpty()) {
        out.print("<p class='message'>缺少商品编号，无法修改</p>");
      } else {
        try {
          String sql = "SELECT * FROM goods WHERE cid = '" + cid + "'";
          DB db = new DB();
          ResultSet rs = db.executeQuery(sql);

          if (rs != null && rs.next()) {
    %>
    <form action="ModifyGoodsServlet" method="post" enctype="multipart/form-data">
      <input type="hidden" name="cid" value="<%= cid %>">
      <div class="form-group">
        <label>商品编号</label>
        <input type="text" name="cid" value="<%= rs.getString("cid") %>" readonly>
      </div>
      <div class="form-group">
        <label>商品名称</label>
        <input type="text" name="cname" value="<%= rs.getString("cname") %>" required>
      </div>
      <div class="form-group">
        <label>商品数量</label>
        <input type="number" name="cnumber" value="<%= rs.getInt("cnumber") %>" min="0" required>
      </div>
      <div class="form-group">
        <label>商品价格</label>
        <input type="number" name="cprice" value="<%= rs.getFloat("cprice") %>" step="0.01" required>
      </div>
      <div class="form-group">
        <label>商品简介</label>
        <textarea name="cintro" required><%= rs.getString("cintro") %></textarea>
      </div>
      <div class="form-group">
        <label>商品图片（重新上传会替换原图）</label>
        <img src="${pageContext.request.contextPath}/${g.cimage}" alt="${g.cname}" width="120" onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default.jpg';" />
        <input type="file" name="cimage" accept="image/*">
        <p style="color:#666; font-size:14px; margin-top:5px;">原图路径：<%= rs.getString("cimage") %></p>
      </div>

      <div class="buttons">
        <input type="submit" value="保存修改" class="btn btn-submit">
        <a href="GetAllGoodsServlet" class="btn btn-back">返回列表</a>
      </div>
    </form>
    <%
          } else {
            out.print("<p class='message'>商品不存在</p>");
          }
          if (rs != null) rs.close();
        } catch (Exception e) {
          out.print("<p class='message'>查询出错：" + e.getMessage() + "</p>");
        }
      }
    %>
  </div>
</div>
</body>
</html>