<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="loginproyecto.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Iniciar Sesión</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            width: 100%;
            max-width: 400px;
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
        }
        .btn-login {
            background-color: #1e3c72;
            border: none;
            padding: 10px;
            font-weight: 600;
            border-radius: 8px;
        }
        .btn-login:hover {
            background-color: #2a5298;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="w-100 d-flex justify-content-center px-3">
        <div class="card login-card p-4 bg-white">
            <div class="card-body">
                <div class="text-center mb-4">
                    <h3 class="fw-bold text-dark">Bienvenido</h3>
                    <p class="text-muted small">Ingresa tus credenciales para continuar</p>
                </div>

                <div class="mb-3">
                    <label for="txtCorreo" class="form-label fw-semibold">Correo electrónico</label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control form-control-lg" placeholder="ejemplo@correo.com"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label for="txtClave" class="form-label fw-semibold">Contraseña</label>
                    <asp:TextBox ID="txtClave" runat="server" CssClass="form-control form-control-lg" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>

                <div class="d-grid mt-4">
                    <asp:Button ID="btnIngresar" runat="server" Text="Iniciar Sesión" CssClass="btn btn-primary btn-login text-white" OnClick="btnIngresar_Click" />
                </div>

                <div class="text-center mt-3">
                    <asp:Label ID="lblMensaje" runat="server" CssClass="text-danger fw-semibold small"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>