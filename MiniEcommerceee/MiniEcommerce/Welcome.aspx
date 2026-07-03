<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Welcome.aspx.cs" Inherits="MiniEcommerce.Welcome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Mini Shop</title>

    <style>
        body {
            margin: 0;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma;
            background: linear-gradient(135deg, #ff416c, #ff4b2b, #ffcc00);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .welcome-box {
            background: white;
            padding: 50px 40px;
            width: 380px;
            text-align: center;
            border-radius: 18px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.25);
            animation: fadeIn 1s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo {
            font-size: 36px;
            font-weight: 900;
            letter-spacing: 3px;
            background: linear-gradient(90deg, #ff416c, #ff4b2b, #ffcc00);
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #555;
            margin-bottom: 35px;
            font-size: 15px;
        }

        .start-btn {
            background: linear-gradient(90deg, #ff416c, #ff4b2b);
            color: white;
            border: none;
            padding: 15px 35px;
            font-size: 18px;
            border-radius: 30px;
            cursor: pointer;
            transition: 0.3s;
        }

        .start-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        }
    </style>
</head>

<body>
<form runat="server">

    <div class="welcome-box">
        <div class="logo">MİNİ SHOP</div>
        <div class="subtitle">Keyifli ve hızlı alışveriş deneyimi</div>

        <asp:Button 
            ID="btnGo" 
            runat="server" 
            CssClass="start-btn"
            Text="🛍️ Alışverişe Başla"
            OnClick="btnGo_Click" />
    </div>

</form>
</body>
</html>