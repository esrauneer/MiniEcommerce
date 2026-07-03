using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace MiniEcommerce
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            // GİRİŞ YOKSA -> WELCOME SAYFASINA GÖNDER
            if (Session["UserName"] == null)
            {
                Response.Redirect("Welcome.aspx");
                return;
            }


            if (!IsPostBack)
            {
                LoadProducts();
            }
        }


        void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["MiniEcommerceDB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Products", con);
                con.Open();
                rptProducts.DataSource = cmd.ExecuteReader();
                rptProducts.DataBind();
            }
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "fav")
            {
                List<int> favs = Session["Favorites"] as List<int> ?? new List<int>();
                if (!favs.Contains(id))
                    favs.Add(id);

                Session["Favorites"] = favs;

              

                Response.Redirect("Default.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }

            if (e.CommandName == "AddToCart")
            {
                var cart = Session["Cart"] as Dictionary<int, int> ?? new Dictionary<int, int>();

                if (cart.ContainsKey(id))
                    cart[id]++;
                else
                    cart.Add(id, 1);

                Session["Cart"] = cart;

                Response.Redirect(Request.RawUrl);
            }
        }
    }
    }
