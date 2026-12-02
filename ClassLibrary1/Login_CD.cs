using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CapaDatos
{
    public class Login_CD
    {
        private readonly string cadenaConexion =
            ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        public DataTable ValidarUsuario(string correo, string clave)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(cadenaConexion))
            {
                using (SqlCommand cmd = new SqlCommand("ValidarLogin", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Correo", SqlDbType.VarChar, 100).Value = correo;
                    cmd.Parameters.Add("@Clave", SqlDbType.VarChar, 50).Value = clave;

                    con.Open();
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }

            return dt;
        }
    }
}