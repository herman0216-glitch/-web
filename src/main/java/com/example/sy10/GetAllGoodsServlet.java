package com.example.sy10;

import bean.GoodsBean;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

public class GetAllGoodsServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 统一用 UTF-8（避免中文乱码）
		request.setCharacterEncoding("gb2312");
		response.setContentType("text/html;charset=gb2312");

		PrintWriter out = response.getWriter();

		// 第一步：获取页码（默认第1页）
		int pageNo = 1;
		String strPageNo = request.getParameter("pageNo");
		if (strPageNo != null && !strPageNo.trim().isEmpty()) {
			try {
				pageNo = Integer.parseInt(strPageNo);
				if (pageNo < 1) pageNo = 1;  // 防负数
			} catch (Exception e) {
				pageNo = 1;
			}
		}

		// 第二步：调用 GoodsBean 查询
		GoodsBean g = new GoodsBean();
		ArrayList goodslist = new ArrayList();
		int pageCount = 0;

		try {
			goodslist = g.getGoodsByPage(pageNo);  // 分页查询商品
			pageCount = g.getPageCount();  // 总页数
		} catch (Exception e) {
			e.printStackTrace();  // 打印异常到控制台（重要！）
			request.setAttribute("errorMsg", "查询商品失败：" + e.getMessage());
		}

		// 第三步：设置属性，转发到 JSP
		request.setAttribute("goodslist", goodslist);
		request.setAttribute("pageNo", pageNo);
		request.setAttribute("pageCount", pageCount);

		String forward = "getAllGoods.jsp";
		RequestDispatcher rd = request.getRequestDispatcher(forward);
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}