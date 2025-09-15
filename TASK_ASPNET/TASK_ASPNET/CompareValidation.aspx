<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CompareValidation.aspx.cs" Inherits="TASK_ASPNET.CompareValidation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Email Confirmation</h1>
            <table>
                <tr>
                    <td>Email : </td>
                    <td><asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
                    <td><asp:RequiredFieldValidator ID="rvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email Mantory" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                    <td>Confirm Email : </td>
                    <td><asp:TextBox ID="txtCEmail" runat="server"></asp:TextBox></td>
                    <td><asp:RequiredFieldValidator ID="rvCEmail" runat="server" ControlToValidate="txtCEmail" ErrorMessage="Confirm Email Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator></td>
                    <td><asp:CompareValidator ID="cmEmail" runat="server" ControlToValidate="txtCEmail" ControlToCompare="txtEmail" ErrorMessage="Email should be Match" ForeColor="Red" Display="Dynamic"></asp:CompareValidator></td>
                </tr>
                <tr>
                    <td></td>
                    <td><asp:Button ID="btnSubmit" runat="server" Text="Login" OnClick="btnSubmit_Click"/></td>
                </tr>
            </table>
            <asp:Label ID="txtLabel" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>
