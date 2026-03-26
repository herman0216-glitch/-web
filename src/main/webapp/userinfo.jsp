<%@ page language="java" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>个人中心</title>
    <meta http-equiv="Content-Type" content="text/html; charset=gb2312">
    <style>
        body { font-family: "Microsoft YaHei", sans-serif; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 800px; margin: 40px auto; background: white; border-radius: 10px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); overflow: hidden; }
        .header { background: #1890ff; color: white; padding: 20px; text-align: center; }
        .header h1 { margin: 0; font-size: 24px; }
        .welcome { font-size: 18px; margin-top: 10px; }
        .content { padding: 30px; }
        .links { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; }
        .link-item { background: #f8f9fa; border-radius: 8px; padding: 20px; text-align: center; transition: 0.3s; }
        .link-item:hover { background: #e6f7ff; transform: translateY(-5px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .link-item a { text-decoration: none; color: #1890ff; font-size: 16px; font-weight: bold; }
        .link-item a:hover { color: #40a9ff; }
        .logout { margin-top: 30px; text-align: center; }
        .logout a { color: #ff4d4f; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>个人中心</h1>
            <div class="welcome">
                欢迎您，<%= session.getAttribute("username") != null ? session.getAttribute("username") : "游客" %>！
            </div>
        </div>

        <div class="content">
            <div class="links">
                <!-- 已有的功能入口 -->
                <div class="link-item">
                    <a href="modifyUser.jsp">个人信息修改</a>
                </div>
                <div class="link-item">
                    <a href="showUser.jsp">查看所有用户信息</a>
                </div>
                <div class="link-item">
                    <a href="c_add.jsp">商品上架</a>
                </div>
                <div class="link-item">
                        <a href="GetAllGoodsServlet?pageNo=1">商品显示 / 继续购物</a>
                </div>
                <div class="link-item">
                    <a href="cart.jsp">我的购物车</a>
                </div>
                <div class="link-item">
                    <a href="myOrders.jsp">我的订单</a>
                </div>

                <!-- 我之前加的实用功能 -->
                <div class="link-item">
                    <a href="favorites.jsp">我的收藏</a>
                </div>
                <div class="link-item">
                    <a href="javascript:void(0);" onclick="luckyDraw()">幸运抽奖 </a>
                </div>


            </div>

            <div class="logout">
                <a href="login.jsp" onclick="return confirm('确定退出？');">安全注销</a>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function luckyDraw() {
            // 获取今天日期
            var today = new Date().toDateString();
            var drawData = localStorage.getItem("luckyDrawData");
            var drawsLeft = 5;  // 每天次数
            var lastDate = null;

            if (drawData) {
                var data = JSON.parse(drawData);
                lastDate = data.date;
                if (lastDate === today) {
                    drawsLeft = data.remaining;
                }
            }

            if (drawsLeft <= 0) {
                alert("今天抽奖次数已用完啦！明天再来吧～（每天5次）");
                return;
            }

            // 模拟抽奖动画
            alert("转盘启动... 3... 2... 1...");

            // 随机奖励（概率可调）
            var rand = Math.random() * 100;
            var prize = "谢谢惠顾！";
            if (rand < 30) prize = "5元优惠券！";
            else if (rand < 50) prize = "10%折扣券！";
            else if (rand < 60) prize = "免运费券！";

            // 显示结果
            alert("恭喜您抽中：" + prize + "\n已发放到您的账户～\n今天剩余次数：" + (drawsLeft - 1));

            // 更新剩余次数
            localStorage.setItem("luckyDrawData", JSON.stringify({
                date: today,
                remaining: drawsLeft - 1
            }));
        }

        function updateDrawCount() {
            var today = new Date().toDateString();
            var data = localStorage.getItem("luckyDrawData");
            var left = 5;
            if (data) {
                var parsed = JSON.parse(data);
                if (parsed.date === today) left = parsed.remaining;
            }
            document.getElementById("drawLeft").innerText = left;
        }
        window.onload = updateDrawCount;
    </script>
</body>
</html>