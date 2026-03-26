package com.example.sy10;

import bean.CartManager;
import bean.GoodsBean;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;

public class ProcessCart extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 统一用 UTF-8 编码（解决乱码关键！）
		request.setCharacterEncoding("gb2312");
		response.setContentType("text/html;charset=gb2312");

		HttpSession session = request.getSession(true);
		ArrayList cart = (ArrayList) session.getAttribute("cart");

		// 如果购物车为空，初始化
		if (cart == null) {
			cart = new ArrayList();
			session.setAttribute("cart", cart);
		}

		CartManager cartManager = new CartManager();
		cartManager.setCart(cart);

		String action = request.getParameter("action");
		String cid = request.getParameter("cid");
		String quantityStr = request.getParameter("quantity");

		String info = "";
		String forward = "cart.jsp";

		try {
			 if ("删除".equals(action) && cid != null) {
				cartManager.delete(cid);
				info = "删除成功！";
			} else {
				info = "操作无效！";
			}

			// 更新 session 中的 cart（关键！）
			session.setAttribute("cart", cartManager.getCart());

		} catch (NumberFormatException e) {
			info = "数量必须是数字！";
			e.printStackTrace();
		} catch (Exception e) {
			info = "系统异常：" + e.getMessage();
			e.printStackTrace();
		}

		// 设置提示信息
		request.setAttribute("info", info);

		// 跳转回购物车（或结算页，根据需求）
		RequestDispatcher rd = request.getRequestDispatcher(forward);
		rd.forward(request, response);
	}
}