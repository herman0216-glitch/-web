<%@ page language="java" import="java.util.*,java.sql.*,bean.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE HTML>
<html>
<head>
    <base href="<%=basePath%>">
    <title>修改用户信息</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <style>
        /* 保持和 userinfo 一致的样式 */
        body { font-family: "Microsoft YaHei", sans-serif; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 40px auto; background: white; border-radius: 10px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); overflow: hidden; }
        .header { background: #1890ff; color: white; padding: 20px; text-align: center; }
        .header h1 { margin: 0; font-size: 24px; }
        .welcome { font-size: 18px; margin-top: 10px; }
        .content { padding: 30px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: bold; color: #333; }
        .form-group input, .form-group select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-group input[type="radio"] { width: auto; margin-right: 10px; }
        .buttons { text-align: center; margin-top: 30px; }
        .btn { padding: 12px 30px; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; transition: 0.3s; }
        .btn-submit { background: #1890ff; color: white; }
        .btn-submit:hover { background: #40a9ff; }
        .btn-reset { background: #f0f0f0; color: #333; margin-left: 15px; }
        .btn-reset:hover { background: #e0e0e0; }
        .btn-back { background: #52c41a; color: white; margin-top: 20px; display: inline-block; }
        .btn-back:hover { background: #73d13d; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>修改用户信息</h1>
            <div class="welcome">
                欢迎您，<%= session.getAttribute("username") != null ? session.getAttribute("username") : "游客" %>！
            </div>
        </div>

        <div class="content">
            <%
                // 1. 检查登录
                String sessionUsername = (String)session.getAttribute("username");
                if (sessionUsername == null || sessionUsername.trim().isEmpty()) {
                    out.print("<p style='color:red;text-align:center;'>请先登录！</p>");
                    out.print("<p style='text-align:center;'><a href='login.jsp'>去登录</a></p>");
                    return;
                }

                // 2. 优先用 id 查询（如果传了 id）
                String idStr = request.getParameter("id");
                String sql = null;
                if (idStr != null && !idStr.trim().isEmpty() && !"null".equals(idStr)) {
                    try {
                        int targetId = Integer.parseInt(idStr);
                        sql = "SELECT * FROM user WHERE id=" + targetId;
                    } catch (NumberFormatException e) {
                        out.print("<p style='color:red;text-align:center;'>无效的用户ID</p>");
                        return;
                    }
                } else {
                    // 没传 id，默认查自己
                    sql = "SELECT * FROM user WHERE username='" + sessionUsername + "'";
                }

                DB db = new DB();
                ResultSet rs = null;
                try {
                    rs = db.executeQuery(sql);

                    if (rs != null && rs.next()) {
            %>
            <form action="ModifyServlet" name="form1" onSubmit="return validate(form1)">
                <div class="form-group">
                    <label>用户名：</label>
                    <input name="username" type="text" class="ipt-t" id="username" value="<%=rs.getString("username") %>"/>
                </div>
                <div class="form-group">
                    <label>密码：</label>
                    <input name="userpass" type="password" class="ipt-t" id="userpass" value="<%=rs.getString("userpass") %>"/>
                </div>
                <div class="form-group">
                    <label>重复密码：</label>
                    <input name="reuserpass" type="password" class="ipt-t" id="reuserpass" />
                </div>
                <div class="form-group">
                    <label>性别：</label>
                    <label><input type="radio" name="gender" value="男" <% if("男".equals(rs.getString("gender"))) out.print("checked"); %> />男</label>
                    <label><input type="radio" name="gender" value="女" <% if("女".equals(rs.getString("gender"))) out.print("checked"); %> />女</label>
                </div>
                <div class="form-group">
                    <label>出生日期：</label>
                    <input type="text" name="birthdate" class="ipt-t" value="<%=rs.getString("birthdate") %>"/>
                </div>
                <div class="form-group">
                    <label>籍贯：</label>
                    <select name="nativeplace" id="nativeplace">
                        <option value="浙江" <% if("浙江".equals(rs.getString("nativeplace"))) out.print("selected"); %>>浙江</option>
                        <option value="江苏" <% if("江苏".equals(rs.getString("nativeplace"))) out.print("selected"); %>>江苏</option>
                        <option value="山东" <% if("山东".equals(rs.getString("nativeplace"))) out.print("selected"); %>>山东</option>
                        <option value="北京" <% if("北京".equals(rs.getString("nativeplace"))) out.print("selected"); %>>北京</option>
                        <option value="上海" <% if("上海".equals(rs.getString("nativeplace"))) out.print("selected"); %>>上海</option>
                        <option value="天津" <% if("天津".equals(rs.getString("nativeplace"))) out.print("selected"); %>>天津</option>
                        <option value="湖北" <% if("湖北".equals(rs.getString("nativeplace"))) out.print("selected"); %>>湖北</option>
				        <option value="江西" <% if("江西".equals(rs.getString("nativeplace"))) out.print("selected"); %>>江西</option>
				        <option value="福建" <% if("福建".equals(rs.getString("nativeplace"))) out.print("selected"); %>>福建</option>
				        <option value="广东" <% if("广东".equals(rs.getString("nativeplace"))) out.print("selected"); %>>广东</option>
				        <option value="广西" <% if("广西".equals(rs.getString("nativeplace"))) out.print("selected"); %>>广西</option>
				        <option value="贵州" <% if("贵州".equals(rs.getString("nativeplace"))) out.print("selected"); %>>贵州</option>
				        <option value="云南" <% if("云南".equals(rs.getString("nativeplace"))) out.print("selected"); %>>云南</option>
				        <option value="重庆" <% if("重庆".equals(rs.getString("nativeplace"))) out.print("selected"); %>>重庆</option>
				        <option value="四川" <% if("四川".equals(rs.getString("nativeplace"))) out.print("selected"); %>>四川</option>
				        <option value="西藏" <% if("西藏".equals(rs.getString("nativeplace"))) out.print("selected"); %>>西藏</option>
				        <option value="新疆" <% if("新疆".equals(rs.getString("nativeplace"))) out.print("selected"); %>>新疆</option>
				        <option value="青海" <% if("青海".equals(rs.getString("nativeplace"))) out.print("selected"); %>>青海</option>
				        <option value="甘肃" <% if("甘肃".equals(rs.getString("nativeplace"))) out.print("selected"); %>>甘肃</option>
				        <option value="宁夏" <% if("宁夏".equals(rs.getString("nativeplace"))) out.print("selected"); %>>宁夏</option>
				        <option value="陕西" <% if("陕西".equals(rs.getString("nativeplace"))) out.print("selected"); %>>陕西</option>
				        <option value="内蒙古" <% if("内蒙古".equals(rs.getString("nativeplace"))) out.print("selected"); %>>内蒙古</option>
				        <option value="河南" <% if("河南".equals(rs.getString("nativeplace"))) out.print("selected"); %>>河南</option>
				        <option value="河北" <% if("河北".equals(rs.getString("nativeplace"))) out.print("selected"); %>>河北</option>
				        <option value="安徽" <% if("安徽".equals(rs.getString("nativeplace"))) out.print("selected"); %>>安徽</option>
				        <option value="黑龙江" <% if("黑龙江".equals(rs.getString("nativeplace"))) out.print("selected"); %>>黑龙江</option>
				        <option value="辽宁" <% if("辽宁".equals(rs.getString("nativeplace"))) out.print("selected"); %>>辽宁</option>
				        <option value="吉林" <% if("吉林".equals(rs.getString("nativeplace"))) out.print("selected"); %>>吉林</option>
                    </select>
                </div>
                <div class="buttons">
                    <input name="submit" type="submit" class="btn btn-submit" id="submit" value="提交修改" />
                    <input name="reset" type="reset" class="btn btn-reset" id="reset" value="重置" />
                </div>
            </form>

            <div style="text-align:center; margin-top: 30px;">
                <a href="userinfo.jsp" class="btn btn-back">返回个人中心</a>
            </div>
            <%
                    } else {
                        out.print("<p style='color:red;text-align:center;'>用户不存在 (id=" + (idStr != null ? idStr : "未传") + ")</p>");
                    }
                } catch (Exception e) {
                    out.print("<p style='color:red;text-align:center;'>查询出错：" + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) {
                        try { rs.close(); } catch (Exception e) {}
                    }
                }
            %>
        </div>
    </div>
</body>
</html>