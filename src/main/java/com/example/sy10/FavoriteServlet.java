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

@WebServlet("/FavoriteServlet")
public class FavoriteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String cid = request.getParameter("cid");

        System.out.println("FavoriteServlet: username = " + username + ", cid = " + cid);  // 日志

        String message = "";
        String forward = "GetAllGoodsServlet?pageNo=1";

        if (username == null || username.trim().isEmpty()) {
            message = "请先登录！";
        } else if (cid == null || cid.trim().isEmpty()) {
            message = "商品编号不能为空！";
        } else {
            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                DB db = new DB();
                conn = db.createConn();

                String sql = "INSERT INTO favorites (username, cid) VALUES (?, ?) ";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, username);
                pstmt.setString(2, cid);

                int rows = pstmt.executeUpdate();

                if (rows > 0) {
                    message = "已加入收藏！";
                } else {
                    message = "收藏失败，请重试！";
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
        }

        session.setAttribute("message", message);
        response.sendRedirect(forward);
    }
}