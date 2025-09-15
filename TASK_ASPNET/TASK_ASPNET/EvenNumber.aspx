<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EvenNumber.aspx.cs" Inherits="TASK_ASPNET.EvenNumber" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Even Number</title>
    <style>
        html, body { height: 100%; margin: 0; }
        body {
            min-height: 100vh;
            display: grid;
            place-items: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>
                Even Number Program  
            </h1>
            <table>
                <tr>
                    <td> Entet the Number : </td>
                    <td><asp:TextBox ID="txtNum" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><asp:Button Text="Even Number" runat="server" OnClick="Unnamed_Click" /></td>
                </tr>
            </table>
            <asp:Label ID="txtLabel" runat="server"></asp:Label>
            
        </div>
    </form>
</body>
</html>
