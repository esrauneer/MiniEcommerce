using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace MiniEcommerce
{
    public partial class Account : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MiniEcommerceDB"].ConnectionString;

        // 🔐 ŞİFRE HASH
        string Hash(string input)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(input));
                return Convert.ToBase64String(bytes);
            }
        }

        // 🔑 GİRİŞ
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT FullName FROM Users WHERE Email = @e AND Password = @p", con);

                cmd.Parameters.AddWithValue("@e", txtLoginEmail.Text);
                cmd.Parameters.AddWithValue("@p", Hash(txtLoginPassword.Text));

                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    Session["UserName"] = dr["FullName"].ToString();
                    Response.Redirect("Default.aspx");
                }
                else
                {
                    lblMessage.Text = "❌ E-posta veya şifre hatalı";
                }
            }

        }

        // 📝 KAYIT
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
    "INSERT INTO Users (FullName, Email, Password) VALUES (@n, @e, @p)", con);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@p", Hash(txtPassword.Text));

                con.Open();
                cmd.ExecuteNonQuery();

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "✅ Kayıt başarılı! Şimdi giriş yapabilirsiniz.";
            }
        }
    }
}
