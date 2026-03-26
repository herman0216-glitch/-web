<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="gb2312"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>My JSP 'deleteUser.jsp' starting page</title>
    
	<meta http-equiv="pragma" content="no-cache">
	<meta http-equiv="cache-control" content="no-cache">
	<meta http-equiv="expires" content="0">    
	<meta http-equiv="keywords" content="keyword1,keyword2,keyword3">
	<meta http-equiv="description" content="This is my page">
	<!--
	<link rel="stylesheet" type="text/css" href="styles.css">
	-->

  </head>
  
  <body>
    <%
    String sql="delete from user where id="+request.getParameter("id");
    DB db = new DB();
    boolean i = db.executeUpdate(sql);
    if(i)
    {
    	//用session保存删除成功的提示语句
    	session.setAttribute("message","删除成功");
    
    
    }
    else
    {
    	//用session保存删除失败的提示语句
    	session.setAttribute("message","删除失败");
    
    }
    //跳转到showUser.jsp
    response.sendRedirect("showUser.jsp");
     %>
  </body>
</html>
