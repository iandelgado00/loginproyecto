using System;
using System.Data;
using Capa_Logica;

namespace loginproyecto
{
    public partial class Login : System.Web.UI.Page
    {
        private readonly Login_CL loginCL = new Login_CL();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            lblMensaje.Text = "";

            DataTable dt = loginCL.IniciarSesion(txtCorreo.Text, txtClave.Text);

            if (dt.Rows.Count > 0)
            {
                Session["UsuarioID"] = dt.Rows[0]["UsuarioID"].ToString();
                Session["UsuarioNombre"] = dt.Rows[0]["Nombre"].ToString();
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblMensaje.Text = "Correo o clave incorrectos.";
            }
        }
    }
}