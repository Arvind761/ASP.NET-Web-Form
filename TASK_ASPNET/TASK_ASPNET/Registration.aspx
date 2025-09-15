<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="TASK_ASPNET.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">Student Mark List Form</h1>
            <table align="center">
                <tr>
                    <td>Student RollNO: </td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server"></asp:TextBox></td>
                </tr>
                
                <tr>
                    <td>Student Name: </td>
                    <td>
                        <asp:TextBox  ID="txtName" runat="server"></asp:TextBox>

                    </td>
                </tr>
                <tr>
                    <td>Sub1 : </td>
                    <td>
                        <asp:TextBox ID="txtSub1" runat="server"></asp:TextBox>

                    </td>
                </tr>
                <tr>
                    <td>Sub2 : </td>
                    <td>
                        <asp:TextBox ID="txtSub2" runat="server"></asp:TextBox>

                    </td>
                </tr>
                <tr>
                    <td>Sub3 : </td>
                    <td>
                        <asp:TextBox ID="txtSub3" runat="server"></asp:TextBox>

                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="txtSubmit" Text="Submit" runat="server" OnClick="txtSubmit_Click" />
                        <asp:Button ID="txtReset" Text="Reset" runat="server" OnClick="txtReset_Click" />
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label align="center" ID="txtLabel" runat="server"></asp:Label>
                    </td>

                </tr>
            </table>
            
        </div>
    </form>
</body>
</html>
