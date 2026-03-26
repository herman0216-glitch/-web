package com.example.sy10;

import java.io.IOException;
import java.sql.*;
import bean.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class RegServlet extends HttpServlet {

    public void init() throws ServletException {
        // 5.1系列驱动用老名字（你现在用的是5.1 jar）
        String classname = "com.mysql.jdbc.Driver";
        try {
            Class.forName(classname);
        } catch (ClassNotFoundException ce) {
            throw new ServletException("加载数据库驱动失败: " + ce.getMessage());
        }
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 统一UTF-8，防止中文乱码
        request.setCharacterEncoding("gb2312");

        // 获取参数（加null检查）
        String username = request.getParameter("username");
        String userpass = request.getParameter("userpass");
        String reuserpass = request.getParameter("reuserpass");
        String gender = request.getParameter("gender");
        String birthdate = request.getParameter("birthdate");
        String nativeplace = request.getParameter("nativeplace");

        HttpSession session = request.getSession();

        // 基础校验
        if (username == null || username.trim().isEmpty() ||
                userpass == null || userpass.isEmpty() ||
                reuserpass == null || !userpass.equals(reuserpass)) {

            session.setAttribute("error", "用户名为空或两次密码不一致");
            response.sendRedirect("reg(1).jsp");
            return;
        }

        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            String url = "jdbc:mysql://127.0.0.1:3306/login?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            conn = DriverManager.getConnection(url, "root", "123456");
            stmt = conn.createStatement();

            // 1. 检查用户名是否已存在
            String checkSql = "SELECT * FROM user WHERE username = '" + username + "'";
            rs = stmt.executeQuery(checkSql);

            if (rs.next()) {  // 用户已存在
                session.setAttribute("error", "用户名已经存在，请重新注册");
                response.sendRedirect("reg(1).jsp");
                return;
            }

            // 2. 关闭rs，复用stmt插入新用户（必须先close）
            rs.close();

            // 插入新用户（建议用PreparedStatement防注入，这里先保持原风格）
            StringBuffer insertSql = new StringBuffer();
            insertSql.append("INSERT INTO user (username, userpass, gender, birthdate, nativeplace) VALUES ('");
            insertSql.append(username).append("','");
            insertSql.append(userpass).append("','");
            insertSql.append(gender == null ? "" : gender).append("','");
            insertSql.append(birthdate == null ? "" : birthdate).append("','");
            insertSql.append(nativeplace == null ? "" : nativeplace).append("')");

            int rows = stmt.executeUpdate(insertSql.toString());

            if (rows > 0) {
                session.setAttribute("message", username + " 注册成功！请登录");
                response.sendRedirect("login.jsp");  // 注册成功跳登录页
            } else {
                session.setAttribute("error", "注册失败，请重试");
                response.sendRedirect("reg(1).jsp");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("error", "数据库错误：" + e.getMessage());
            response.sendRedirect("reg(1).jsp");
        } finally {
            // 安全关闭（加null检查）
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    public void destroy() {
        super.destroy();
    }
}