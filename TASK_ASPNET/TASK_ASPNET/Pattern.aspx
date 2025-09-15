<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pattern.aspx.cs" Inherits="TASK_ASPNET.Pattern" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
         <div>
     <h1>Pattern Program  
     </h1>
     <table>
         <tr>
             <td>Entet the Number of Rows : </td>
             <td>
                 <asp:TextBox ID="txtNum" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td>
                 <asp:Button Text="Pattern" runat="server" ID="btnPattern" OnClick="btnPattern_Click"/></td>
         </tr>
     </table>
     <asp:Label ID="txtLabel" runat="server"></asp:Label>
 </div>
    </form>
</body>
</html>
