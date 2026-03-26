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
import java.text.SimpleDateFormat;
import java.util.Date;

import bean.DB;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("gb2312");
        response.setContentType("text/html;charset=gb2312");

        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        String message = "";
        String forward = "GetAllGoodsServlet?pageNo=1";  // 默认跳回商品列表

        // 1. 检查登录
        if (username == null || username.trim().isEmpty()) {
            message = "请先登录后再下单！";
            request.setAttribute("message", message);
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // 2. 检查购物车是否为空
        if (session.getAttribute("cart") == null || ((java.util.List<?>)session.getAttribute("cart")).isEmpty()) {
            message = "购物车为空，无法下单！";
            request.setAttribute("message", message);
            request.getRequestDispatcher("cart.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            DB db = new DB();
            conn = db.createConn();

            // 生成订单号（用户名 + 时间戳，简单唯一）
            SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
            String orderid = username + sdf.format(new Date());

            // 当前日期
            java.sql.Date orderdate = new java.sql.Date(System.currentTimeMillis());

            // 其他字段（你可以用默认值，或以后从表单取）
            String orderstate = "待支付";
            String address = "请填写收货地址";
            String receivename = username;
            String tele = "13800138000";
            String zipcode = "100000";
            String paymode = "微信支付";

            // 插入订单
            String sql = "INSERT INTO ordertable (orderid, username, orderdate, orderstate, address, receivename, tele, zipcode, paymode) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, orderid);
            pstmt.setString(2, username);
            pstmt.setDate(3, orderdate);
            pstmt.setString(4, orderstate);
            pstmt.setString(5, address);
            pstmt.setString(6, receivename);
            pstmt.setString(7, tele);
            pstmt.setString(8, zipcode);
            pstmt.setString(9, paymode);

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                // 清空购物车
                session.removeAttribute("cart");

                message = "下单成功！订单号：" + orderid + "，购物车已清空～";
            } else {
                message = "下单失败，请重试！";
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

        // 设置提示并跳转
        session.setAttribute("message", message);
        response.sendRedirect(forward);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}