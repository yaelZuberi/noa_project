<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="sheilta.aspx.cs" Inherits="WebApplication2.sheilta" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
         h1{ text-align:center; color:chocolate;}
         h2{ direction:ltr; text-align:center;}
         h3{ text-align:center;}
         div{text-align:center;}
         .tblTH{border:1px solid black; text-align:center;}
         .tblTD1{border:1px solid black; text-align:center;}
         .tblTD2{border:1px solid black;}
         .tblTD3{border:1px solid black; text-align:left;}
    </style>
    <script>
        function detectField()
        {     
            var a = document.getElementById("field").value;
            if (a == "gender")
            {
                document.getElementById("query").innerHTML =
                    "<input type = 'radio' name='value' value = 'male' checked = 'checked'/>זכר" +
                    "<input type = 'radio' name='value' value = 'female' />נקבה";
            }
            else
                if (a == "yearBorn") {
                    var yearStr = "<select name = 'value'><option value='0'>בחר שנה</option>";
                    var year = new Date().getFullYear();
                    var fromYear = year - 30;
                    var toYear = year - 10;
                    for (var i = fromYear; i < toYear; i++)
                        yearStr += "<option value='" + i + "'>" + i + "</option>\n";
                    document.getElementById("query").innerHTML = yearStr + "</select>";

                }
                else
                   
                        if (a == "city")
                        {
                            var cityStr = "<select name='value'>";
                            cityStr += "<option value='c0'>בחר עיר</option>";
                            cityStr += "<option value='c1'>אשדוד</option>";
                            cityStr += "<option value='c2'>פתח תקוה</option>";
                            cityStr += "<option value='c8'>חיפה</option>";
                            cityStr += "<option value='c9'>רעננה</option>";
                            cityStr += "<option value='c11'>ירושלים</option>";
                            cityStr += "</select>";
                            document.getElementById("query").innerHTML = cityStr;
                        }
                        else
                           
                                document.getElementById("query").innerHTML = "<input type='text' name='value'/>";
                   
        }
    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h1>הצגת נתונים לפי חתך</h1>
    <form method="post" runat="server">
        <div>
        <select name="field" id ="field" onclick="detectField()">
            <option value="lastName">שם משפחה</option>
            <option value="firstName">שם פרטי</option>
            <option value="email">דוא"ל</option>
            <option value="gender">מגדר</option>
            <option value="yearBorn">שנת לידה</option>
            <option value="prefix">קידומת טלפון</option>
            <option value="phone">טלפון</option>
            <option value="city">עיר</option>
        </select>
        </div>
        <div id ="query"></div>
        <br />
        <br />
        <div>
        <input type="submit" name="submit" id ="submit"  value="  חפש  " />
        </div>
        <h2>
            <%= sql %>
        </h2>
        <table style ="direction:rtl; margin: 0px auto;border:1px solid black" >
            <%= st %>
        </table>
    <h3><%= msg %></h3>
    </form>

</asp:Content>
