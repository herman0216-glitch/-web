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

@WebServlet("/RemoveFavoriteServlet")
public class RemoveFavoriteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("gb2312");
        response.setContentType("text/html;charset=gb2312");

        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String cid = request.getParameter("cid");

        if (username == null || username.trim().isEmpty() || cid == null || cid.trim().isEmpty()) {
            session.setAttribute("message", "参数错误！");
            response.sendRedirect("favorites.jsp");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            DB db = new DB();
            conn = db.createConn();

            String sql = "DELETE FROM favorites WHERE username = ? AND cid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, cid);

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                session.setAttribute("message", "已取消收藏！");
            } else {
                session.setAttribute("message", "取消失败！");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("message", "数据库错误：" + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "系统异常：" + e.getMessage());
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }

        response.sendRedirect("favorites.jsp");
    }
}