<%@ page language="java" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>商品管理</title>
    <meta http-equiv="Content-Type" content="text/html; charset=gb2312">
    <style>
        body {
            font-family: "Microsoft YaHei", sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .container {
            max-width: 600px;
            width: 100%;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: #1890ff;
            color: white;
            padding: 30px 20px;
            text-align: center;
        }
        .header h1 {
            margin: 0;
            font-size: 28px;
        }
        .welcome {
            font-size: 18px;
            margin-top: 10px;
        }
        .content {
            padding: 40px 30px;
            text-align: center;
        }
        .manager-btn {
            display: inline-block;
            padding: 20px 40px;
            margin: 20px 10px;
            background: #1890ff;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-size: 20px;
            font-weight: bold;
            transition: 0.3s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .manager-btn:hover {
            background: #40a9ff;
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .back-btn {
            display: inline-block;
            padding: 12px 30px;
            margin-top: 40px;
            background: #52c41a;
            color: white;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.3s;
        }
        .back-btn:hover {
            background: #73d13d;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>商品管理</h1>
        <div class="welcome">
            欢迎您，<%= session.getAttribute("username") != null ? session.getAttribute("username") : "管理员" %>！
        </div>
    </div>

    <div class="content">
        <a href="c_add.jsp" class="manager-btn">商品添加</a>
        <a href="GetAllGoodsServlet" class="manager-btn">商品显示</a>

        <div style="margin-top: 50px;">
            <a href="userinfo.jsp" class="back-btn">返回个人中心</a>
        </div>
    </div>
</div>
</body>
</html>