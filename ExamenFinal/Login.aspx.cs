using System;
using System.Web;
using System.Web.Security;

namespace ExamenFinal.Presentacion
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            ViewStateUserKey = (Session != null) ? Session.SessionID : Request.UserHostAddress;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text;

                bool ok = (username == "admin" && password == "admin");
                string rol = "Admin";

                if (ok)
                {
                    var ticket = new FormsAuthenticationTicket(
                        1, username, DateTime.Now, DateTime.Now.AddMinutes(30), false, rol);

                    string enc = FormsAuthentication.Encrypt(ticket);

                    var cookie = new HttpCookie(FormsAuthentication.FormsCookieName, enc)
                    {
                        HttpOnly = true,
                        Secure = FormsAuthentication.RequireSSL
                    };
#if NET472_OR_GREATER
                    cookie.SameSite = SameSiteMode.Strict;
#endif
                    Response.Cookies.Add(cookie);

                    Response.Redirect("~/Presentacion/Menuprincipal.aspx", true);
                }
                else
                {
                    ltError.Text = "<div class='error'>Usuario o contraseña inválidos. (Pista: admin/admin)</div>";
                }
            }
            catch (Exception ex)
            {
                ltError.Text = "<div class='error'>Error al iniciar sesión: "
                             + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }
    }
}


