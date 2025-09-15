<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ValidationLogin.aspx.cs" Inherits="TASK_ASPNET.ValidationLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table>
                <tr>
                    <td>First Name: </td>
                    <td>
                        <asp:TextBox ID="txtFirst" runat="server"> </asp:TextBox></td>
                   <td><asp:RequiredFieldValidator ID="rvFName" ControlToValidate="txtFirst" ForeColor="Red" ErrorMessage="first Name is required" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>Last Name: </td>
                    <td>
                        <asp:TextBox ID="txtLast" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvLName" ControlToValidate="txtLast" ForeColor="Red" ErrorMessage="Last Name is required" runat="server"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>Email : </td>
                    <td>
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rvEmail" ControlToValidate="txtEmail" ForeColor="Red" ErrorMessage="Email is required" runat="server"></asp:RequiredFieldValidator>

                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnSubmit" Text="Login" runat="server" OnClick="btnSubmit_Click" /></td>
                </tr>

            </table>
            <asp:Label ID="txtLabel" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
