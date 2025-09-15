<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SimplePage.aspx.cs" Inherits="TASK_ASPNET.SimplePage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table  cellspacing="2" cellpadding="5">
                <tr>
                    <td>Enter Studnet ID: </td>
                    <td>
                        <asp:TextBox  ID="txtID" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Studnet Name: </td>
                    <td>
                        <asp:TextBox  ID="txtName" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Enter Studnet Age: </td>
                    <td>
                        <asp:TextBox  ID="txtAge" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>
                        <asp:Button Text="Save" ID="btnSave" runat="server" OnClick="btnSave_Click" />
                    </td>
                </tr>

            </table>
            
        </div>
    </form>
</body>
</html>
