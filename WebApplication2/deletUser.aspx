<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type ="text/css">
        h1{ color: red; text-align: center;}
        h2{ direction: ltr; text-align: center;}
        h3{ text-align: center;}        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>מחיקת משתמש</h1>
    <table border ="1" style ="margin: 0px auto; text-align :center;">
        <%= st %>
    </table>
    <h3><%= msg %></h3>
    <h3><%= sqlDelete %></h3>

</asp:Content>
