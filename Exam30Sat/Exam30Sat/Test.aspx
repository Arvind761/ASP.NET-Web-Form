<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Test.aspx.cs" Inherits="Exam30Sat.Test" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>C# Question</h1>
            <p>
                1. Which exception is thrown when an attempt is made to divide by zero in C#?
                <br />
                <asp:RadioButton ID="rd1a" GroupName="grp1" runat="server" Text="a) InvalidOperationException" /><br />
                <asp:RadioButton ID="rd1b" GroupName="grp1" runat="server" Text="b) DivideByZeroException" /><br />
                <asp:RadioButton ID="rd1c" GroupName="grp1" runat="server" Text="c) ArgumentException " /><br />
                <asp:RadioButton ID="rd1d" GroupName="grp1" runat="server" Text="d) NullReferenceException" />
            </p>
            <p>
                2.What is the output of the following C# code?
                <br />
                int[] arr = { 1, 2, 3, 4, 5 };
                <br />
                Console.WriteLine(arr.Length);
                <br />
                <asp:RadioButton ID="rd2a" GroupName="grp2" runat="server" Text="a) 4" /><br />
                <asp:RadioButton ID="rd2b" GroupName="grp2" runat="server" Text="b) 5" /><br />
                <asp:RadioButton ID="rd2c" GroupName="grp2" runat="server" Text="c) 6" /><br />
                <asp:RadioButton ID="rd2d" GroupName="grp2" runat="server" Text="d) 0" />
            </p>
            <p>
                3. Which of the following is NOT a valid loop structure in C#? 
                <br />
                <asp:RadioButton ID="rd3a" GroupName="grp3" runat="server" Text="a) for loop " /><br />
                <asp:RadioButton ID="rd3b" GroupName="grp3" runat="server" Text="b) do-while loop " /><br />
                <asp:RadioButton ID="rd3c" GroupName="grp3" runat="server" Text="c) foreach loop" /><br />
                <asp:RadioButton ID="rd3d" GroupName="grp3" runat="server" Text="d) repeat-until loop" />
            </p>
            <p>
                4.Which of these C# types is a reference type? 
            <br />
                <asp:RadioButton ID="rd4a" GroupName="grp4" runat="server" Text="a) int " /><br />
                <asp:RadioButton ID="rd4b" GroupName="grp4" runat="server" Text="b) float" /><br />
                <asp:RadioButton ID="rd4c" GroupName="grp4" runat="server" Text="c) string" /><br />
                <asp:RadioButton ID="rd4d" GroupName="grp4" runat="server" Text="d) bool" />
            </p>
            <p>
                5. Which of these is an example of a value type in C#? 
         <br />
                <asp:RadioButton ID="rd5a" GroupName="grp5" runat="server" Text="a) int " /><br />
                <asp:RadioButton ID="rd5b" GroupName="grp5" runat="server" Text="b) string " /><br />
                <asp:RadioButton ID="rd5c" GroupName="grp5" runat="server" Text="c) class" /><br />
                <asp:RadioButton ID="rd5d" GroupName="grp5" runat="server" Text="d) object" />
            </p>
            <asp:Button ID="btnSubmit" runat="server" Text="submit" OnClick="btnSubmit_Click" />
            <br />
            <asp:Label ID="txtLabelT" runat="server"></asp:Label>




        </div>
    </form>
</body>
</html>
