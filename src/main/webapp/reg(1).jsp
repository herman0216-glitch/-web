<%@ page language="java" import="java.util.*" pageEncoding="UTF-8" contentType="text/html;charset=gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
  <title>注册</title>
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
      max-width: 500px;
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
    .form-group input, .form-group select {
      width: 100%;
      padding: 12px;
      border: 1px solid #ddd;
      border-radius: 6px;
      box-sizing: border-box;
      font-size: 16px;
      transition: border 0.3s;
    }
    .form-group input:focus, .form-group select:focus {
      border-color: #1890ff;
      outline: none;
    }
    .form-group input[type="radio"] {
      width: auto;
      margin-right: 10px;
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
      background: #1890ff;
      color: white;
    }
    .btn-submit:hover {
      background: #40a9ff;
    }
    .btn-reset {
      background: #f0f0f0;
      color: #333;
      margin-left: 15px;
    }
    .btn-reset:hover {
      background: #e0e0e0;
    }
    .login-link {
      text-align: center;
      margin-top: 30px;
      font-size: 16px;
    }
    .login-link a {
      color: #1890ff;
      text-decoration: none;
      font-weight: bold;
    }
    .login-link a:hover {
      text-decoration: underline;
    }
    .error {
      text-align: center;
      color: #ff4d4f;
      font-size: 18px;
      margin-bottom: 20px;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>注册</h1>
  </div>

  <div class="content">
    <c:if test="${not empty error}">
      <p class="error">${error}</p>
    </c:if>

    <form action="RegServlet" name="form1" method="post">
      <div class="form-group">
        <label for="username">用户名</label>
        <input name="username" type="text" class="ipt-t" id="username" required />
      </div>
      <div class="form-group">
        <label for="userpass">密码</label>
        <input name="userpass" type="password" class="ipt-t" id="userpass" required />
      </div>
      <div class="form-group">
        <label for="reuserpass">重复密码</label>
        <input name="reuserpass" type="password" class="ipt-t" id="reuserpass" required />
      </div>
      <div class="form-group">
        <label>性别</label>
        <label><input type="radio" name="gender" value="男" id="gender" /> 男</label>
        <label><input type="radio" name="gender" value="女" id="gender" /> 女</label>
      </div>
      <div class="form-group">
        <label for="birthdate">出生日期</label>
        <input type="date" name="birthdate" class="ipt-t" id="birthdate" />
      </div>
      <div class="form-group">
        <label for="nativeplace">籍贯</label>
        <select name="nativeplace" id="nativeplace">
          <option value="浙江">浙江</option>
          <option value="江苏" selected>江苏</option>
          <option value="山东">山东</option>
          <option value="山西">山西</option>
          <option value="北京">北京</option>
          <option value="上海">上海</option>
          <option value="天津">天津</option>
          <option value="湖南">湖南</option>
          <option value="湖北">湖北</option>
          <option value="江西">江西</option>
          <option value="福建">福建</option>
          <option value="广东">广东</option>
          <option value="广西">广西</option>
          <option value="贵州">贵州</option>
          <option value="云南">云南</option>
          <option value="重庆">重庆</option>
          <option value="四川">四川</option>
          <option value="西藏">西藏</option>
          <option value="新疆">新疆</option>
          <option value="青海">青海</option>
          <option value="甘肃">甘肃</option>
          <option value="宁夏">宁夏</option>
          <option value="陕西">陕西</option>
          <option value="内蒙古">内蒙古</option>
          <option value="河南">河南</option>
          <option value="河北">河北</option>
          <option value="安徽">安徽</option>
          <option value="黑龙江">黑龙江</option>
          <option value="辽宁">辽宁</option>
          <option value="吉林">吉林</option>
        </select>
      </div>

      <div class="buttons">
        <input name="submit" type="submit" class="btn btn-submit" id="submit" value="提交注册" />
        <input name="reset" type="reset" class="btn btn-reset" id="reset" value="重置" />
      </div>
    </form>

    <div class="login-link">
      已有账号？<a href="login.jsp">立即登录</a>
    </div>
  </div>
</div>
</body>
</html>