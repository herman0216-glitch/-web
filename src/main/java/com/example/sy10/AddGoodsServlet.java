package com.example.sy10;

import bean.DB;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.Calendar;
import java.util.List;

@WebServlet("/AddGoodsServlet")
@MultipartConfig(
		fileSizeThreshold = 1024 * 1024, // 1MB
		maxFileSize = 200 * 1024 * 1024, // 200MB（放宽，防报错）
		maxRequestSize = 1024 * 1024 * 1024 // 1GB
)
public class AddGoodsServlet extends HttpServlet {

	private static final List<String> ALLOWED_FILE_EXTENSIONS = Arrays.asList("jpg", "jpeg", "gif", "png");
	private static final String UPLOAD_BASE_URL = "upload/";

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		System.out.println("AddGoodsServlet doPost 开始执行");  // 日志1

		request.setCharacterEncoding("gb2312");
		response.setContentType("text/html;charset=gb2312");

		String info = "";
		String forward = "c_add.jsp";

		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			// 1. 普通参数
			String cid = request.getParameter("cid");
			String cname = request.getParameter("cname");
			String number = request.getParameter("cnumber");
			String price = request.getParameter("cprice");
			String cintro = request.getParameter("cintro");

			int cnumber = Integer.parseInt(number);
			float cprice = Float.parseFloat(price);

			// 2. 文件上传
			Part filePart = request.getPart("cimage");
			String cimage = "";

			if (filePart != null && filePart.getSize() > 0) {
				String fileName = getSubmittedFileName(filePart);
				String fileExt = getFileExtension(fileName).toLowerCase();

				if (!ALLOWED_FILE_EXTENSIONS.contains(fileExt)) {
					info = "只允许上传 jpg/jpeg/gif/png 格式图片！";
				} else {
					Calendar cal = Calendar.getInstance();
					String newFileName = cal.getTimeInMillis() + "." + fileExt;

					String realUploadPath = request.getServletContext().getRealPath("/") + UPLOAD_BASE_URL;
					File uploadDir = new File(realUploadPath);
					if (!uploadDir.exists()) {
						uploadDir.mkdirs();  // 自动创建
					}

					String fullSavePath = realUploadPath + newFileName;
					filePart.write(fullSavePath);

					cimage = UPLOAD_BASE_URL + newFileName;
				}
			} else {
				info = "请选择要上传的图片！";
			}

			// 3. 如果图片OK，入库
			if (info.isEmpty()) {
				DB db = new DB();
				conn = db.createConn();
				String sql = "INSERT INTO goods(cid, cname, cnumber, cprice, cintro, cimage) VALUES (?, ?, ?, ?, ?, ?)";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1, cid);
				pstmt.setString(2, cname);
				pstmt.setInt(3, cnumber);
				pstmt.setFloat(4, cprice);
				pstmt.setString(5, cintro);
				pstmt.setString(6, cimage);

				int rows = pstmt.executeUpdate();

				if (rows > 0) {
					info = "商品添加成功！";
					forward = "c_manager.jsp";
				} else {
					info = "数据库插入失败！";
				}
			}

		} catch (NumberFormatException e) {
			e.printStackTrace();
			info = "参数格式错误（数量或价格必须是数字）！";
		} catch (SQLException e) {
			e.printStackTrace();
			info = "数据库操作异常：" + e.getMessage();
		} catch (Exception e) {
			e.printStackTrace();
			info = "系统异常：" + e.getMessage();
		} finally {
			try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
			try { if (conn != null) conn.close(); } catch (Exception e) {}
		}

		System.out.println("AddGoodsServlet 执行结束，info = " + info);  // 日志2

		request.setAttribute("info", info);
		RequestDispatcher rd = request.getRequestDispatcher(forward);
		rd.forward(request, response);
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}

	private String getSubmittedFileName(Part part) {
		String header = part.getHeader("content-disposition");
		for (String segment : header.split(";")) {
			if (segment.trim().startsWith("filename")) {
				return segment.substring(segment.indexOf("=") + 1).trim().replace("\"", "");
			}
		}
		return null;
	}

	private String getFileExtension(String fileName) {
		if (fileName == null || !fileName.contains(".")) return "";
		return fileName.substring(fileName.lastIndexOf(".") + 1);
	}
}