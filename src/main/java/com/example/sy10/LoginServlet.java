package com.example.sy10;

import java.io.IOException;
import java.sql.*;
import bean.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class LoginServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {
        // 老驱动5.1用这个
        String classname = "com.mysql.jdbc.Driver";
        try {
            Class.forName(classname);
        } catch (ClassNotFoundException e) {
            throw new ServletException("数据库驱动加载失败: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 防止中文乱码
        request.setCharacterEncoding("gb2312");

        String username = request.getParameter("username");
        String userpass = request.getParameter("userpass");

        HttpSession session = request.getSession();

        // 简单参数校验
        if (username == null || userpass == null || username.trim().isEmpty() || userpass.isEmpty()) {
            session.setAttribute("message", "用户名或密码不能为空");
            response.sendRedirect("check.jsp");
            return;
        }

        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            String url = "jdbc:mysql://127.0.0.1:3306/login?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            conn = DriverManager.getConnection(url, "root", "123456");
            stmt = conn.createStatement();

            String sql = "SELECT * FROM user WHERE username='" + username + "' AND userpass='" + userpass + "'";
            rs = stmt.executeQuery(sql);

            if (rs != null && rs.next()) {  // 关键：加 rs != null 检查！防NPE
                session.setAttribute("message", username + " 用户登录成功！");
                session.setAttribute("username", username);
                response.sendRedirect("userinfo.jsp");
            } else {
                session.setAttribute("message", "用户名或密码错误");
                response.sendRedirect("check.jsp");  // 失败也跳check显示消息
            }

        } catch (Exception e) {  // 捕获所有异常，打印日志
            e.printStackTrace();  // Tomcat控制台能看到真错
            session.setAttribute("message", "登录异常：" + e.getMessage());
            response.sendRedirect("check.jsp");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    @Override
    public void destroy() {
        super.destroy();
    }
}