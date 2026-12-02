using System.Data;
using CapaDatos;

namespace Capa_Logica
{
    public class Login_CL
    {
        private readonly Login_CD loginCD = new Login_CD();

        public DataTable IniciarSesion(string correo, string clave)
        {
            if (string.IsNullOrWhiteSpace(correo) || string.IsNullOrWhiteSpace(clave))
            {
                return new DataTable();
            }

            return loginCD.ValidarUsuario(correo.Trim(), clave.Trim());
        }
    }
}