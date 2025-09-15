<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MCQExam.aspx.cs" Inherits="TASK_ASPNET.MCQExam" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p>
                1. What is the output of the following code?<br />
                int a5, b-10:<br />
                Console.WriteLineta + b);
            </p>
            <p>
                <asp:RadioButton GroupName="grp1" ID="rd1a" Text="(a) 5" runat="server" />&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp1" ID="rd1b" Text="(b) 10" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp1" ID="rd1c" Text="(c) 15" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp1" ID="rd1d" Text="(d) 20" runat="server"></asp:RadioButton>&nbsp;
            </p>



            <p>
                2. Choose ".NET class" name from which data type "UInt" is derived?
            </p>
            <p>
                <asp:RadioButton GroupName="grp2" ID="rd2a" Text="a) System.Int16" runat="server" />&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp2" ID="rd2b" Text="b) System.UInt32" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp2" ID="rd2c" Text="c) System. UInt64" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp2" ID="rd2d" Text="d) System. UInt16" runat="server"></asp:RadioButton>&nbsp;
            </p>

            <p>
                3. Correct Declaration of Values to variables 'a' and 'b"?

            </p>
            <p>
                <asp:RadioButton GroupName="grp3" ID="rd3a" Text="a) a = 32 b = 40.6" runat="server" />&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp3" ID="rd3b" Text="b) a = 42 b = 40" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp3" ID="rd3c" Text="c) int a = 12 int b = 40" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp3" ID="rd3d" Text="d) a = b = 42" runat="server"></asp:RadioButton>&nbsp;
            </p>

            <p>
                4. Which of the following are the classes defined by the namespace System.Net?

            </p>
            <p>
                <asp:RadioButton GroupName="grp4" ID="rd4a" Text="a) Cookie" runat="server" />&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp4" ID="rd4b" Text="b) Cookief ontainer" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp4" ID="rd4c" Text="c) File WebReser" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <p>
                <asp:RadioButton GroupName="grp4" ID="rd4d" Text="d)All of the montamed" runat="server"></asp:RadioButton>&nbsp;
            </p>
            <asp:Button ID="btnSubmit" Text="Submit" runat="server" OnClick="btnSubmit_Click"/>
            <asp:Label ID="txtLabel" runat="server"></asp:Label>

        </div>
    </form>
</body>
</html>





