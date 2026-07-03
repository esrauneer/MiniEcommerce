using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace MiniEcommerce
{
    public partial class Welcome : System.Web.UI.Page
    {
       

            protected void btnGo_Click(object sender, EventArgs e)
            {
                Response.Redirect("Account.aspx");
            }

        }

    }
