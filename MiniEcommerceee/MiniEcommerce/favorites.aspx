<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Favorites.aspx.cs" Inherits="MiniEcommerce.Favorites" %>

<form runat="server">

<h2>❤️ Favorilerim</h2>

<asp:Repeater ID="rptFav" runat="server"
    OnItemCommand="rptFav_ItemCommand">

<ItemTemplate>

    <div style="
        width:200px;
        display:inline-block;
        margin:10px;
        padding:12px;
        text-align:center;
        box-shadow:0 0 10px #ccc;
        border-radius:8px;
    ">

        <!-- RESİM -->
        <img src="Images/<%# Eval("Image") %>"
             style="width:100%; height:130px; object-fit:contain;" />

        <!-- ÜRÜN ADI -->
        <div style="font-weight:bold; margin-top:8px;">
            <%# Eval("Name") %>
        </div>

        <!-- FİYAT -->
        <div style="color:green; margin:5px 0;">
            <%# Eval("Price") %> ₺
        </div>

        <!-- FAVORİDEN KALDIR -->
        <asp:Button
            runat="server"
            Text="❌ Favorilerden Kaldır"
            CommandName="remove"
            CommandArgument='<%# Eval("Id") %>'
            style="
                background:#e74c3c;
                color:white;
                border:none;
                padding:6px 10px;
                border-radius:5px;
                cursor:pointer;
            " />

    </div>

</ItemTemplate>
</asp:Repeater>

</form>
