<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserForm.aspx.cs" Inherits="Crud_In_WebForm.UserForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>User Form</h1>
            <table>
                <tr>
                    <td>Name: </td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server" /></td>
                    <asp:RequiredFieldValidator runat="server" ValidationGroup="insert" ControlToValidate="txtName" Display="None" ErrorMessage="Name Is Required"></asp:RequiredFieldValidator>
                    
                </tr>
                <tr>
                    <td>City:  </td>
                    <td>
                        <asp:TextBox ID="txtcity" runat="server" />
                        <asp:RequiredFieldValidator runat="server" ValidationGroup="insert" ControlToValidate="txtcity" Display="None" ErrorMessage="City Is Required"></asp:RequiredFieldValidator>

                    </td>
                </tr>
                <tr>
                    <td>Salary:  </td>
                    <td>

                        <asp:TextBox ID="txtsalary" runat="server" />
                        <asp:RequiredFieldValidator runat="server" ValidationGroup="insert" ControlToValidate="txtsalary" Display="None" ErrorMessage="Salary Is Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator runat="server" ValidationGroup="insert" ControlToValidate="txtsalary" Display="None"  ErrorMessage="Salary should be only digits"    ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
    
                    </td>


                </tr>
                <tr>
                    <td>Age: </td>
                    <td>
                        <asp:TextBox ID="txtage" runat="server" />
                        <asp:RequiredFieldValidator runat="server" ValidationGroup="insert" ControlToValidate="txtage" Display="None" ErrorMessage="Age Is Required"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator runat="server" ValidationGroup="insert" ControlToValidate="txtage" Display="None"  ErrorMessage="age should be only digits"    ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
                    </td>

                </tr>
            </table>

            <asp:ValidationSummary runat="server" ID="popup" ValidationGroup="insert" ShowMessageBox="true" ShowSummary="false" />




            <asp:Button ID="btninsert" runat="server" ValidationGroup="insert" Text="Insert" OnClick="btninsert_Click" />
        </div>
        <asp:GridView runat="server" ID="gview" AutoGenerateColumns="false" OnRowCommand="gview_RowCommand">

            <Columns>
                <asp:TemplateField HeaderText="Id">
                    <ItemTemplate>
                        <%#Eval("id") %>
                    </ItemTemplate>
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="Name">
     <ItemTemplate>
         <%#Eval("UserName") %>
     </ItemTemplate>
 </asp:TemplateField>
                 <asp:TemplateField HeaderText="City">
     <ItemTemplate>
         <%#Eval("city") %>
     </ItemTemplate>
 </asp:TemplateField>
                                <asp:TemplateField HeaderText="Salary">
    <ItemTemplate>
        <%#Eval("salary") %>
    </ItemTemplate>
</asp:TemplateField>
                                <asp:TemplateField HeaderText="Age">
    <ItemTemplate>
        <%#Eval("age") %>
    </ItemTemplate>
</asp:TemplateField>
                
                                <asp:TemplateField >
    <ItemTemplate>
       <asp:LinkButton runat="server" ID="btndelete" Text="Delete" CommandName="A" CommandArgument='<%#Eval("id")%>'></asp:LinkButton>
    </ItemTemplate>
</asp:TemplateField>
<asp:TemplateField >
    <ItemTemplate>
       <asp:LinkButton runat="server" ID="btnEdit" Text="Edit" CommandName="B" CommandArgument='<%#Eval("id")%>'></asp:LinkButton>
    </ItemTemplate>
</asp:TemplateField>
            </Columns>

        </asp:GridView>
    </form>
</body>
</html>
