<%@ page language="java" pageEncoding="gb2312"%>
<!DOCTYPE HTML>
<html>
<head>
  <title>登录 </title>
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
      max-width: 400px;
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
    .form-group input {
      width: 100%;
      padding: 12px;
      border: 1px solid #ddd;
      border-radius: 6px;
      box-sizing: border-box;
      font-size: 16px;
      transition: border 0.3s;
    }
    .form-group input:focus {
      border-color: #1890ff;
      outline: none;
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
    .register-link {
      text-align: center;
      margin-top: 20px;
      color: #666;
    }
    .register-link a {
      color: #1890ff;
      text-decoration: none;
      font-weight: bold;
    }
    .register-link a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>登录</h1>
  </div>

  <div class="content">
    <form id="login" name="login" method="post" action="LoginServlet">
      <div class="form-group">
        <label for="username">用户名</label>
        <input type="text" name="username" class="ipt-t" id="username" placeholder="请输入用户名" required />
      </div>
      <div class="form-group">
        <label for="userpass">密码</label>
        <input type="password" name="userpass" class="ipt-t" id="userpass" placeholder="请输入密码" required />
      </div>
      <div class="buttons">
        <input type="submit" name="submit" class="btn btn-submit" value="登录" />
        <input type="reset" class="btn btn-reset" value="重置" />
      </div>
    </form>

    <div class="register-link">
      还没有账号？<a href="reg(1).jsp">立即注册</a>
    </div>
  </div>
</div>
</body>
</html>