<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="updateUser.aspx.cs" Inherits="WebApplication2.updateUser" %>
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
                            cityStr += "<option value='c2'>אשקלוון</option>";
                            cityStr += "<option value='c3'>בני ברק</option>";
                            cityStr += "<option value='c4'>בת ים</option>";
                            cityStr += "<option value='c5'>גדרה</option>";
                            cityStr += "<option value='c6'>הרצליה</option>";
                            cityStr += "<option value='c7'>זכרון יעקב</option>";
                            cityStr += "<option value='c8'>חיפה</option>";
                            cityStr += "<option value='c9'>טבריה</option>";
                            cityStr += "<option value='c10'>יפו</option>";
                            cityStr += "<option value='c11'>ירושלים</option>";
                            cityStr += "<option value='c12'>כפר סבא</option>";
                            cityStr += "</select>";
                            document.getElementById("query").innerHTML = cityStr;
                        }
                            else
                                document.getElementById("query").innerHTML = "<input type='text' name='value'/>";
                   
        }
        </script>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <form method="post" runat="server">
   <h1> עדכון פרטי המשתמש</h1>
 
    
        
        <div>
        <select name="field" id ="field" onclick="detectField()">
            <option value="lastName">שם משפחה</option>
            <option value="firstName">שם פרטי</option>
            <option value="email">דוא"ל</option>
            <option value="yearBorn">שנת לידה</option>
            <option value="phone">טלפון</option>
            <option value="city">עיר</option>
        </select>
        </div>
        <div id ="query"></div>
        <br />
        <br />
        <div>
        <input type="submit" name="submit" id ="submit"  value="  עדכן  " />
        </div>
        <h2 style ="direction:ltr;"><%= sqlSelect %></h2>
        <h3> <%= st %></h3>
       <h2> <%= sql %></h2>
        </form>

</asp:Content>
