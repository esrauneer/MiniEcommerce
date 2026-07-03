<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Account.aspx.cs" Inherits="MiniEcommerce.Account" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Hesabım</title>
    <style>
        body { font-family: Arial; background:#f5f5f5; }
        .box {
            width:400px; margin:40px auto; background:white;
            padding:20px; box-shadow:0 0 10px #ccc;
        }
        input { width:100%; padding:8px; margin:5px 0; }
        button { padding:8px 15px; margin-top:10px; }
        h2 { text-align:center; }
        hr { margin:20px 0; }
    </style>
</head>
<body>

<form runat="server">
<div class="box">

    <!-- GİRİŞ -->
    <h2>👤 Giriş Yap</h2>
    <asp:TextBox ID="txtLoginEmail" runat="server" placeholder="E-posta" />
    <asp:TextBox ID="txtLoginPassword" runat="server" TextMode="Password" placeholder="Şifre" />
    <asp:Button ID="btnLogin" runat="server" Text="Giriş Yap" OnClick="btnLogin_Click" />

    <hr />

    <!-- KAYIT -->
    <h2>📝 Kayıt Ol</h2>
    <asp:TextBox ID="txtName" runat="server" placeholder="Ad Soyad" />
    <asp:TextBox ID="txtEmail" runat="server" placeholder="E-posta" />
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Şifre" />
    <asp:Button ID="btnRegister" runat="server" Text="Kayıt Ol" OnClick="btnRegister_Click" />

    <br /><br />
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />

</div>
</form>

</body>
</html>
