<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRowCommand.aspx.cs" Inherits="TASK_ASPNET.StudentRowCommand" %>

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
                        <asp:DropDownList ID="slCourse" runat="server">
                            <asp:ListItem Text="--Select Course--" />
                            <asp:ListItem Text="Dot Net" />
                            <asp:ListItem Text="Java " />
                            <asp:ListItem Text="Python" />
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Hobbies:
                    </td>
                    <td>
                        <asp:CheckBox ID="checkCri" Text="Cricket" runat="server" />
                        <asp:CheckBox ID="checkBolly" Text="BollyBoll" runat="server" />
                        <asp:CheckBox ID="checkBat" Text="BatMinton" runat="server" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>

                        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" />


                    </td>
                </tr>
            </table>
            <asp:GridView ID="gvUser" runat="server" HorizontalAlign="Center" AutoGenerateColumns="false" OnRowCommand="gvUser_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="Student Id">
                        <ItemTemplate>
                            <%#Eval("StdId") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Student Name">
                        <ItemTemplate>

                            <%#Eval("StdName") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Student Email">
                        <ItemTemplate>
                            <%#Eval("EmailId") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Student Address">
                        <ItemTemplate>
                            <%#Eval("Address") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Mobile No.">
                        <ItemTemplate>
                            <%#Eval("stdPhone") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Gender">
                        <ItemTemplate>
                            <%#Eval("Gender") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Course">
                        <ItemTemplate>
                            <%#Eval("Course") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" Text="Edit" CommandName="A" CommandArgument='<%#Eval("StdId") %>' />
                            <asp:LinkButton ID="btnDelete" runat="server" Text="Delete" CommandName="B" CommandArgument='<%#Eval("StdId") %>' />
                            <asp:LinkButton ID="btnNew" runat="server" Text="New" OnClick="btnNew_Click" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

            </asp:GridView>
        </div>
    </form>
</body>
</html>
