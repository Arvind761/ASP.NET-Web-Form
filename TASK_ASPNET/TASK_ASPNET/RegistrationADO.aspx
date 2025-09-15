<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationADO.aspx.cs" Inherits="TASK_ASPNET.RegistrationADO" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">Student Registration Form</h1>
            <table align="center">
                <tr>
                    <td>Enter Student Id: </td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Student Name: </td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Student Last Name: </td>
                    <td>
                        <asp:TextBox ID="txtLName" runat="server"></asp:TextBox></td>
                </tr>
               
                <tr>
                    <td>Enter Student Address: </td>
                    <td>
                        <asp:TextBox ID="txtAddr" runat="server" OnTextChanged="txtAddr_TextChanged"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Student Mobile Number: </td>
                    <td>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td></td>
                    <td><asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click"/></td>
                </tr>
            </table>
            <asp:GridView ID="gvStudent" runat="server" HorizontalAlign="Center"></asp:GridView>
            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
