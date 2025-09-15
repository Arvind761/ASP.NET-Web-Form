<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PalindromeNum.aspx.cs" Inherits="TASK_ASPNET.PalindromeNum" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Palindrome Number Program  
            </h1>
            <table>
                <tr>
                    <td>Entet the Number : </td>
                    <td>
                        <asp:TextBox ID="txtNum" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>
                        <asp:Button Text="Palindrome Number" runat="server" ID="btncheckPalin" OnClick="btncheckPalin_Click"/></td>
                </tr>
            </table>
            <asp:Label ID="txtLabel" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
