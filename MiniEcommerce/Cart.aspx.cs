using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MiniEcommerce
{
    public partial class Cart : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Kullanıcı giriş kontrolü
           

            if (!IsPostBack)
                LoadCart();
        }

        void LoadCart()
        {
            Dictionary<int, int> cart =
                Session["Cart"] as Dictionary<int, int>;

            if (cart == null || cart.Count == 0)
                return;

            string ids = string.Join(",", cart.Keys);

            DataTable dt = new DataTable();
            dt.Columns.Add("Id", typeof(int));
            dt.Columns.Add("Name");
            dt.Columns.Add("Image");
            dt.Columns.Add("Price", typeof(decimal));
            dt.Columns.Add("Quantity", typeof(int));
            dt.Columns.Add("SubTotal", typeof(decimal));

            decimal total = 0;

            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["MiniEcommerceDB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT * FROM Products WHERE Id IN (" + ids + ")", con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    int id = (int)dr["Id"];
                    decimal price = Convert.ToDecimal(dr["Price"]);
                    int qty = cart[id];
                    decimal sub = price * qty;

                    total += sub;

                    dt.Rows.Add(id, dr["Name"], dr["Image"], price, qty, sub);
                }
            }

            rptCart.DataSource = dt;
            rptCart.DataBind();
            lblTotal.Text = total.ToString("0.00");
        }

        protected void rptCart_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            Dictionary<int, int> cart =
                Session["Cart"] as Dictionary<int, int>;

            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "increase")
                cart[id]++;
            else if (e.CommandName == "decrease")
            {
                cart[id]--;
                if (cart[id] <= 0)
                    cart.Remove(id);
            }
            else if (e.CommandName == "delete")
                cart.Remove(id);

            Session["Cart"] = cart;
            LoadCart();
        }
            protected void ClearCart(object sender, EventArgs e)
        {
            Session["Cart"] = null;
            Response.Redirect("Cart.aspx");
        }
    }
    }
