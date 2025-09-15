<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="TASK_ASPNET.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">Welcome to the Login Page</h1>
            <table align="center">
                
                <tr>
                    <td>Enter Your Name: </td>
                    <td>
                        <asp:TextBox ID="txtname" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Your Password: </td>
                    <td>
                        <asp:TextBox ID="txtPwd" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnLogin" Text="Login" runat="server" OnClick="btnLogin_Click" /></td>
                </tr>
                
            </table>
            <asp:Label ID="txtLabel" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
