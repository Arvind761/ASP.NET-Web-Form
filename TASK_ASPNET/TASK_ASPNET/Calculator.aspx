<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Calculator.aspx.cs" Inherits="TASK_ASPNET.Calculator" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            
            <table align="center">
                <caption>Calculator</caption>
                <tr>
                    <td>Enter first Number: </td>
                    <td>
                        <asp:TextBox ID="txtNum1" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Second Number: </td>
                    <td>
                        <asp:TextBox ID="txtNum2" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Obtained Result: </td>
                    <td>
                        <asp:TextBox ID="txtResult" runat="server"></asp:TextBox></td>
                </tr>
                <tr >
                    <td colspan="2" align="center">
                        <asp:Button ID="btnAdd" Text="Add" runat="server" OnClick="btnAdd_Click"/>
                        <asp:Button ID="btnSub" Text="Sub" runat="server" OnClick="btnAdd_Click"/>
                        <asp:Button ID="btnMul" Text="Multi" runat="server" OnClick="btnAdd_Click"/>
                        <asp:Button ID="btnDiv" Text="Divide" runat="server" OnClick="btnAdd_Click"/>
                    </td>

                </tr>
            </table>
        </div>
    </form>
</body>
</html>
