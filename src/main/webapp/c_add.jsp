<%@ page language="java" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
    <title>添加商品 </title>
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
        .content { 
            padding: 40px 30px; 
        }
        .form-group { 
            margin-bottom: 25px; 
        }
        .form-group label { 
            display: block; 
            margin-bottom: 8px; 
            font-weight: bold; 
            color: #333; 
        }
        .form-group input, .form-group textarea, .form-group select { 
            width: 100%; 
            padding: 12px; 
            border: 1px solid #ddd; 
            border-radius: 6px; 
            box-sizing: border-box; 
            font-size: 16px; 
            transition: border 0.3s; 
        }
        .form-group input:focus, .form-group textarea:focus { 
            border-color: #1890ff; 
            outline: none; 
        }
        .form-group textarea { 
            resize: vertical; 
            min-height: 100px; 
        }
        .form-group input[type="file"] { 
            padding: 8px 0; 
        }
        .buttons { 
            text-align: center; 
            margin-top: 30px; 
        }
        .btn { 
            padding: 12px 40px; 
            border: none; 
            border-radius: 6px; 
            font-size: 16px; 
            cursor: pointer; 
            transition: 0.3s; 
        }
        .btn-submit { 
            background: #1890ff;  /* 红色提交按钮 */
            color: white; 
        }
        .btn-submit:hover { 
            background: #40a9ff;  /* hover 变深红 */
        }
        .btn-reset { 
            background: #f0f0f0; 
            color: #333; 
            margin-left: 15px; 
        }
        .btn-reset:hover { 
            background: #e0e0e0; 
        }
        .btn-back { 
            background: #52c41a;  /* 返回按钮绿色 */
            color: white; 
            margin-top: 20px; 
            display: inline-block; 
        }
        .btn-back:hover { 
            background: #73d13d; 
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>添加商品</h1>
        </div>
        
        <div class="content">
            <form action="AddGoodsServlet" method="post" name="form1" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="cid">商品编号</label>
                    <input type="text" name="cid" class="ipt-t" id="cid" value="g008" />
                </div>
                <div class="form-group">
                    <label for="cname">商品名称</label>
                    <input type="text" name="cname" class="ipt-t" id="cname" />
                </div>
                <div class="form-group">
                    <label for="cnumber">商品数量</label>
                    <input type="text" name="cnumber" class="ipt-t" id="cnumber" />
                </div>
                <div class="form-group">
                    <label for="cprice">商品价格</label>
                    <input type="text" name="cprice" class="ipt-t" id="cprice" />
                </div>
                <div class="form-group">
                    <label for="cintro">商品简介</label>
                    <textarea name="cintro" id="cintro" cols="20" rows="8" placeholder="请输入商品详细描述..."></textarea>
                </div>
                <div class="form-group">
                    <label for="cimage">商品图片</label>
                    <input name="cimage" type="file" id="cimage" accept="image/*" />
                </div>
                
                <div class="buttons">
                    <input type="submit" name="Submit" class="btn btn-submit" value="提交商品" />
                    <input type="reset" name="Submit2" class="btn btn-reset" value="重置" />
                </div>
            </form>
            
            <!-- 新增：返回个人中心按钮 -->
            <div style="text-align:center; margin-top: 30px;">
                <a href="userinfo.jsp" class="btn btn-back">返回个人中心</a>
            </div>
        </div>
    </div>
</body>
</html>