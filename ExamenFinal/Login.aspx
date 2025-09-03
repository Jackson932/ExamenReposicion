<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ExamenFinal.Presentacion.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
  <title>Iniciar sesión</title>
  <style>
    body { font-family: Arial, sans-serif; background:#f4f4f4; margin:0; height:100vh; display:flex; align-items:center; justify-content:center;}
    .login-container { width:300px; background:#fff; padding:20px; border-radius:8px; box-shadow:0 0 10px rgba(0,0,0,.1);}
    .form-group { margin-bottom:16px;}
    .form-group label { display:block; font-weight:bold; margin-bottom:6px;}
    .form-group input { width:100%; padding:10px; border:1px solid #ccc; border-radius:5px;}
    .btn-submit { width:100%; padding:10px; background:#007bff; color:#fff; border:none; border-radius:5px; cursor:pointer;}
    .btn-submit:hover { background:#0056b3;}
    .error { color:#b00020; margin-top:8px; }
  </style>
</head>
<body>
<form id="form1" runat="server">
  <div class="login-container">
    <h2>Iniciar sesión</h2>

    <div class="form-group">
      <label for="txtUsername">Usuario</label>
      <asp:TextBox ID="txtUsername" runat="server" />
    </div>

    <div class="form-group">
      <label for="txtPassword">Contraseña</label>
      <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
    </div>

    <asp:Button ID="btnLogin" runat="server" Text="Iniciar sesión" CssClass="btn-submit" OnClick="btnLogin_Click" />
    <asp:Literal ID="ltError" runat="server" EnableViewState="false" />
  </div>
</form>
</body>
</html>


