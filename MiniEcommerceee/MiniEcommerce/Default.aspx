<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MiniEcommerce.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Mini Shop</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma;
            background: #f3e8ff; /* 🌸 AÇIK LİLA */
        }

        /* 🔝 ÜST BAR */
        .topbar {
            width: 100%;
            padding: 14px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-sizing: border-box;
            background: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);

            ❤️ Favorilerim (<%= Session["Favorites"] != null ? ((List<int>)Session["Favorites"]).Count : 0 %>)
        }

        .logo {
            font-size: 28px;
            font-weight: 900;
            letter-spacing: 2px;
            background: linear-gradient(90deg, #ff416c, #ff4b2b, #ffcc00);
            -webkit-background-clip: text;
            color: transparent;
            white-space: nowrap;
        }

        .menu {
            display: flex;
            align-items: center;
            gap: 14px;
            white-space: nowrap;
            font-size: 15px;
        }

        .menu a {
            text-decoration: none;
            color: #333;
            font-weight: 600;
        }

        .menu a:hover {
            color: #ff4b2b;
        }

        hr {
            margin: 0;
            border: none;
            height: 1px;
            background: #ddd;
        }

        /* 🛍 ÜRÜNLER */
        .products-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            max-width: 900px;
            margin: 30px auto;
        }

        .product {
            background: white;
            padding: 12px;
            box-shadow: 0 0 8px #ccc;
            border-radius: 8px;
            text-align: center;
        }

        .product img {
            width: 100%;
            height: 130px;
            object-fit: contain;
        }

        .product h3 {
            font-size: 15px;
            margin: 8px 0;
        }

        .product b {
            font-size: 14px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- 🔝 TOP BAR -->
    <div class="topbar">
        <div class="logo">MİNİ SHOP</div>

        <div class="menu">

            <!-- ❤️ FAVORİLER -->
            <a href="Favorites.aspx">
                ❤️ Favorilerim
                <% 
                    if (Session["Favorites"] != null)
                    {
                        var favs = Session["Favorites"] as List<int>;
                        Response.Write("(" + favs.Count + ")");
                    }
                %>
            </a>

            <!-- 🛒 SEPET -->
            <a href="Cart.aspx">
                🛒 Sepetim
                <%
                    if (Session["Cart"] != null)
                    {
                        var cart = Session["Cart"] as Dictionary<int, int>;
                        int total = 0;
                        foreach (var item in cart)
                            total += item.Value;

                        Response.Write("(" + total + ")");
                    }
                %>
            </a>

            <% if (Session["UserName"] != null) { %>
                👤 <%= Session["UserName"] %>
                <a href="Logout.aspx">Çıkış</a>
            <% } else { %>
                <a href="Account.aspx">Giriş Yap</a>
            <% } %>

        </div>
    </div>

    <hr />

    <!-- 🛍 ÜRÜNLER -->
    <div class="products-container">
        <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
            <ItemTemplate>
                <div class="product">
                    <img src="Images/<%# Eval("Image") %>" />
                    <h3><%# Eval("Name") %></h3>
                    <b><%# Eval("Price") %> ₺</b><br /><br />

                    <asp:Button
                        runat="server"
                        Text="Sepete Ekle"
                        CommandName="AddToCart"
                        CommandArgument='<%# Eval("Id") %>' />

                    <asp:Button
                        runat="server"
                        Text="❤️"
                        CommandName="fav"
                        CommandArgument='<%# Eval("Id") %>' />
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</form>
</body>
</html>