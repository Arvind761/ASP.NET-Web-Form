<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="checkbox.aspx.cs" Inherits="TASK_ASPNET.checkbox" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>Id : </td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Name : </td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Gender</td>
                    <td>
                        <asp:RadioButton ID="rdMale" GroupName="Gender" runat="server" Text="Male" />
                        <asp:RadioButton ID="rdFemale" GroupName="Gender" runat="server" Text="Female" />
                    </td>
                </tr>
                <tr>
                    <td>Select Course: </td>
                    <td>
                        <asp:DropDownList ID="slcousre" runat="server">
                            <asp:ListItem Text="-Select Option-" />
                            <asp:ListItem Text="B.Tech" />
                            <asp:ListItem Text="B.C.A" />
                            <asp:ListItem Text="M.C.A" />
                        </asp:DropDownList>

                    </td>
                </tr>
                <tr>
                    <td>Hobbies</td>
                    <td>
                        <asp:CheckBox ID="checkCri" runat="server" Text="Cricket" />
                        <asp:CheckBox ID="checkBolly" runat="server" Text="BollyBoll" />
                        <asp:CheckBox ID="checkBat" runat="server" Text="BatMinton" />
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click"/></td>
                </tr>
            </table>
            <asp:GridView ID="gvUser" runat="server" AutoGenerateColumns="false" HorizontalAlign="Center" OnRowCommand="gvUser_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="User Id">
                        <ItemTemplate>
                            <%#Eval("U_id") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="User Name">
                        <ItemTemplate>
                            <%#Eval("Uname") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Gender">
                        <ItemTemplate>
                            <%#Eval("Ugender") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Course">
                        <ItemTemplate>
                            <%#Eval("Ucourse") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hobbies">
                        <ItemTemplate>
                            <%#Eval("Uhobbies") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" Text="Edit" CommandName="A" CommandArgument='<%#Eval("U_id") %>' />
                            <asp:LinkButton ID="btnDelete" runat="server" Text="Delete" CommandName="B" CommandArgument='<%#Eval("U_id") %>' />
                            <asp:LinkButton ID="btnNew" runat="server" Text="New" OnClick="btnNew_Click" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
