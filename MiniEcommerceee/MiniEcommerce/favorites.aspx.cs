using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniEcommerce
{
    public partial class Favorites : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));

            if (!IsPostBack)
                LoadFavorites();
        }
        void LoadFavorites()
        {
            List<int> favs = Session["Favorites"] as List<int>;

            if (favs == null || favs.Count == 0)
            {
                rptFav.DataSource = null;
                rptFav.DataBind();
                return;
            }

            string ids = string.Join(",", favs);

            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["MiniEcommerceDB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT Id, Name, Image, Price FROM Products WHERE Id IN (" + ids + ")", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }

            rptFav.DataSource = dt;
            rptFav.DataBind();
        }

        // 🔥 ASPX BURAYI ARIYOR
        protected void rptFav_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "remove")
            {
                List<int> favs = Session["Favorites"] as List<int>;
                if (favs == null) return;

                int id = Convert.ToInt32(e.CommandArgument);
                favs.Remove(id);
                Session["Favorites"] = favs;

                
               
                // 🔥 TARAYICI GEÇMİŞİNİ TEMİZLER
                Response.Redirect("Favorites.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }
    }
        }
    
