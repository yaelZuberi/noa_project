<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="גלריה.aspx.cs" Inherits="WebApplication2.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    body {
        font-family: 'Heebo', sans-serif; /* קביעת גופן עיקרי לכל הדף */
        background-image: url("images/רקע (15).jpg"); /* תמונת רקע */
        background-size: 300px; /* גודל הרקע */
        background-position: center; /* מיקום הרקע במרכז */
        background-repeat: repeat; /* חזרה על התמונה כמו טפט */
        height: 100vh; /* גובה הדף הוא 100% מגובה חלון הדפדפן */
        color: black; /* צבע טקסט ראשי */
        animation: fadeIn 1.2s ease;
    }
    @keyframes fadeIn {
        from {
            opacity: 0;
        }

        to {
            opacity: 1;
        }
    }

    table {
        margin: 0 auto; /* מרכז את הטבלה אופקית */
        border-collapse: collapse; /* מחבר גבולות תאים כדי להראות מסגרת אחת */
    }

    td {
        padding: 10px; /* ריפוד פנימי לכל תא בטבלה */
    }

    h1, h2 {
        text-align: center; /* יישור כותרות למרכז */
    }

    .zoom {
        transition: transform 0.3s ease; /* אנימציה חלקה לשינוי גודל */
        border-radius: 5px; /* פינות מעוגלות קלות */
    }

        .zoom:hover {
            transform: scale(1.1); /* הגדלת האלמנט ב-10% כשמרחפים עליו */
        }

   
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<h1>גלריה </h1>
<table>
    <tr>
        <td>
            <img class="zoom" src="images/ניו בורן (2).jpg" width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/ניו בורן (3).jpg " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/ניו בורן (4).jpg " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/ניו בורן.jpg " width="220" height="240" />
        </td>
    </tr>
    <tr>
        <td>
            <img class="zoom" src="images/גיל שנה.png " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שנה.jpg " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שנה (3).jpg " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שנה (2).jpg " width="220" height="240" />
        </td>
    </tr>
    <tr>
        <td>
            <img class="zoom" src="images/גיל שלוש (4).png " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שלוש.png " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שלוש (2).png " width="220" height="240" />
        </td>
        <td>
            <img class="zoom" src="images/גיל שלוש (3).png " width="220" height="240" />
        </td>
    </tr>
</table>
    
</asp:Content>
