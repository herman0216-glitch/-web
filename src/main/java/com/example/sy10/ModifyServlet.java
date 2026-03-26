package com.example.sy10;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import bean.DB;

@WebServlet("/ModifyServlet")
public class ModifyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        String currentUsername = (String) session.getAttribute("username");

        if (currentUsername == null || currentUsername.trim().isEmpty()) {
            session.setAttribute("message", "请先登录！");
            response.sendRedirect("login.jsp");
            return;
        }

        // 获取表单参数（从 modifyUser.jsp 提交的）
        String username = request.getParameter("username");
        String userpass = request.getParameter("userpass");
        String gender = request.getParameter("gender");
        String birthdate = request.getParameter("birthdate");
        String nativeplace = request.getParameter("nativeplace");

        String message = "";
        String forward = "userinfo.jsp";

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            DB db = new DB();
            conn = db.createConn();

            // 更新 user 表（用当前登录用户名作为条件，防止改别人）
            String sql = "UPDATE user SET userpass=?, gender=?, birthdate=?, nativeplace=? WHERE username=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userpass);
            pstmt.setString(2, gender);
            pstmt.setString(3, birthdate);
            pstmt.setString(4, nativeplace);
            pstmt.setString(5, currentUsername);  // 关键！只改当前用户

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                // 更新 session 中的用户名（如果允许改用户名）
                if (username != null && !username.trim().isEmpty() && !username.equals(currentUsername)) {
                    session.setAttribute("username", username);
                }
                message = "个人信息修改成功！";
            } else {
                message = "修改失败，用户不存在或数据未变！";
            }

        } catch (SQLException e) {
            e.printStackTrace();
            message = "数据库错误：" + e.getMessage();
        } catch (Exception e) {
            e.printStackTrace();
            message = "系统异常：" + e.getMessage();
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }

        // 设置提示并跳转回个人中心
        session.setAttribute("message", message);
        response.sendRedirect(forward);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}