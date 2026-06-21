<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="מחירון.aspx.cs" Inherits="WebApplication2.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    body {
        font-family: 'Heebo', sans-serif; /* הגופן הראשי של האתר */
        margin: 0; /* ביטול רווחים אוטומטיים של הדפדפן */
        min-height: 100vh; /* גובה מינימלי של כל המסך */
        display: flex; /* שימוש ב-Flexbox */
        flex-direction: column; /* סידור האלמנטים מלמעלה למטה */
        background-image: url("images/רקע (15).jpg"); /* תמונת רקע */
        background-size: 300px; /* גודל תמונת הרקע */
        background-position: center; /* מיקום הרקע במרכז */
        background-repeat: repeat; /* חזרה על הרקע */
        color: black; /* צבע טקסט כללי */
        text-align: center; /* יישור טקסט למרכז */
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

    .content {
        flex: 1; /* התוכן תופס את שאר גובה המסך */
        display: flex; /* שימוש ב-Flexbox */
        flex-direction: column; /* סידור אנכי */
        justify-content: center; /* ממרכז אנכית */
        align-items: center; /* ממרכז אופקית */
    }

    h1 {
        margin-bottom: 20px; /* רווח מתחת לכותרת */
    }

    p {
        margin-bottom: 15px; /* רווח מתחת לפסקה */
        font-size: 18px; /* גודל טקסט */
    }

    .highlight {
        font-weight: bold; /* הדגשת טקסט */
    }

    .contact {
        margin-top: 30px; /* רווח מעל אזור צור קשר */
        font-size: 18px; /* גודל טקסט */
    }

        .contact a {
            color: #c59d5f; /* צבע קישור זהוב */
            text-decoration: none; /* ביטול קו תחתון */
            font-weight: bold; /* טקסט מודגש */
        }

            .contact a:hover {
                text-decoration: underline; /* קו תחתון במעבר עכבר */
            }

    .table-title {
        text-align: center; /* יישור כותרת הטבלה למרכז */
        font-size: 28px; /* גודל כותרת */
        margin-bottom: 20px; /* רווח מתחת */
    }

    .photo-table {
        width: 80%; /* רוחב הטבלה */
        margin: auto; /* מרכז הטבלה */
        border-collapse: collapse; /* חיבור גבולות */
        background-color: #fff; /* רקע לבן */
        border-radius: 15px; /* פינות מעוגלות */
        overflow: hidden; /* הסתרת גלישה */
        box-shadow: 0 10px 25px rgba(0,0,0,0.08); /* צל */
    }

        .photo-table th {
            background-color: pink; /* רקע לכותרות הטבלה */
            color: black; /* צבע טקסט */
            padding: 15px; /* ריפוד */
            font-size: 18px; /* גודל טקסט */
        }

        .photo-table td {
            padding: 15px; /* ריפוד לתאים */
            text-align: center; /* יישור טקסט */
            font-size: 16px; /* גודל טקסט */
            border-bottom: 1px solid #f0f0f0; /* קו הפרדה */
        }

        .photo-table tr:last-child td {
            border-bottom: none; /* ביטול קו בתא האחרון */
        }

        .photo-table tr:hover {
            background-color: lavenderblush; /* שינוי רקע בשורה במעבר עכבר */
        }

   
    

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2 class="table-title">חבילות צילום</h2>

 <table class="photo-table" dir="rtl">
     <tr>
         <th>חבילה</th>
         <th>משך הצילום</th>
         <th>תמונות ערוכות</th>
         <th>מחיר</th>
     </tr>
     <tr>
         <td>ניו בורן</td>
         <td>חצי שעה</td>
         <td>10</td>
         <td>₪350</td>
     </tr>
     <tr>
         <td>גיל שנה</td>
         <td>שעה</td>
         <td>25</td>
         <td>₪700</td>
     </tr>
     <tr>
         <td>חאלקה</td>
         <td>שעתיים</td>
         <td>50</td>
         <td>₪1200</td>
     </tr>
     <tr>
         <td>משפחה</td>
         <td>שלוש שעות</td>
         <td>70</td>
         <td>₪1600</td>
     </tr>
 </table>
</asp:Content>
