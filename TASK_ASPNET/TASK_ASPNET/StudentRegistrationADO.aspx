<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRegistrationADO.aspx.cs" Inherits="TASK_ASPNET.StudentRegistrationADO" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 align="center">User Registration Form</h1>
            <table align="center">
                <tr>
                    <td>Student Id</td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Student Name</td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>
                </tr>

                <tr>
                    <td>Student Email</td>
                    <td>
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Student Address</td>
                    <td>
                        <asp:TextBox ID="txtAddr" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Student Phone</td>
                    <td>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Student Gender</td>
                    <td>
                        <asp:RadioButton ID="rdMale" GroupName="Gender" Text="Male" runat="server" />
                        <asp:RadioButton ID="rdFemale" GroupName="Gender" Text="Female" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td>Select Course:</td>
                    <td>
                      <asp:DropDownList ID="slCourse" runat="server" >
                          <asp:ListItem Text="--Select Course--" Value="c1"/>
                          <asp:ListItem Text="Dot Net"/>
                          <asp:ListItem Text="Java "/>
                          <asp:ListItem Text="Python"/>
                      </asp:DropDownList> 
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnNew" runat="server" Text="New" OnClick="btnNew_Click"/>
                        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                        <asp:Button ID="btnShow" runat="server" Text="Show" OnClick="btnShow_Click" />
                    </td>
                </tr>
            </table>
            <asp:GridView ID="gvUser" runat="server" HorizontalAlign="Center" AutoGenerateColumns="true">
                
            </asp:GridView>
        </div>
    </form>
</body>
</html>
