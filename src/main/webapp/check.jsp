<%@ page language="java" import="java.util.*" pageEncoding="gb2312"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>My JSP 'check.jsp' starting page</title>
    
	<meta http-equiv="pragma" content="no-cache">
	<meta http-equiv="cache-control" content="no-cache">
	<meta http-equiv="expires" content="0">    
	<meta http-equiv="keywords" content="keyword1,keyword2,keyword3">
	<meta http-equiv="description" content="This is my page">
	<!--
	<link rel="stylesheet" type="text/css" href="styles.css">
	-->
	<%
		response.setHeader("Refresh","5;url=login.jsp");
	 %>

  </head>
  
  <body>
    <%
    	String msg = (String)session.getAttribute("message");
    	if(msg!=null){
    		out.print(msg+"5ÃëºóÒ³ÃæÌø×ªÖÁµÇÂ¼Ò³Ãæ");
    		
    	}else{
    		out.print("µÇÂ¼Ê§°Ü£¬ÇëÖØÊÔ£¬5ÃëºóÒ³ÃæÌø×ªÖÁµÇÂ¼Ò³Ãæ");
    		
    	}
     %>
  </body>
</html>
