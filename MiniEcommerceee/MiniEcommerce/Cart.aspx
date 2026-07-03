<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="MiniEcommerce.Cart" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Sepet</title>

<style>
.cart-container {
    max-width: 650px;
    margin: 30px auto;
}

.item {
    display: flex;
    align-items: center;
    gap: 15px;
    background: white;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    box-shadow: 0 0 8px #ccc;
}

.item img {
    width: 90px;
    height: 90px;
    object-fit: contain; /* 🔥 RESİM BÜYÜMEZ */
}

.item b {
    font-size: 15px;
}

.controls button {
    margin-right: 6px;
}
</style>
</head>
<body>
<form runat="server">

<h2>🛒 Sepetim</h2>
    <div class="cart-container">
<asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
<ItemTemplate>
    <div class="item">
        <img src="Images/<%# Eval("Image") %>" />
        <div> 
        <b><%# Eval("Name") %></b><br />
        Fiyat: <%# Eval("Price") %> ₺<br />
        Adet: <%# Eval("Quantity") %><br />
        Ara Toplam: <%# Eval("SubTotal") %> ₺<br />
            </div>
        <div class="controls">
        <asp:Button runat="server" Text="➕"
            CommandName="increase"
            CommandArgument='<%# Eval("Id") %>' />

        <asp:Button runat="server" Text="➖"
            CommandName="decrease"
            CommandArgument='<%# Eval("Id") %>' />

        <asp:Button runat="server" Text="❌ Sil"
            CommandName="delete"
            CommandArgument='<%# Eval("Id") %>' />
    </div>
    </div>
    <hr />
</ItemTemplate>
</asp:Repeater>

<h3>Toplam: <asp:Label ID="lblTotal" runat="server"></asp:Label> ₺</h3>

        <asp:Button 
    runat="server" 
    Text="🗑 Sepeti Temizle"
    OnClick="ClearCart"
    style="margin-top:15px; padding:8px 15px;" />

</form>
</body>
</html>
