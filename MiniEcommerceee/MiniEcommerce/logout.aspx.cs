using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;



   

    namespace MiniEcommerce
    {
        public partial class Logout :Page
        {
            protected void Page_Load(object sender, EventArgs e)
            {
                Session.Clear();
                Session.Abandon();
                Response.Redirect("Welcome.aspx");
            }
        }
    }
