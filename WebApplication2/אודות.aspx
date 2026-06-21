<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="אודות.aspx.cs" Inherits="WebApplication2.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
         body {
     font-family: 'Heebo', sans-serif; /* גופן עיקרי */
     background-image: url("images/רקע (15).jpg");
     background-size: 300px;
     background-position: center;
     background-repeat: repeat;
     margin: 0;
     color: black;
     display: flex; /* הפוך ל-flex container */
     flex-direction: column; /* סידור תוכן מלמעלה למטה */
     min-height: 100vh; /* לפחות גובה המסך */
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


 .about {
     max-width: 700px;
     background-color: white;
     padding: 40px;
     text-align: center;
     line-height: 1.7;
     border-radius: 10px;
     box-shadow: 0 0 15px rgba(0,0,0,0.1);
     margin: 40px 0;
     align-self: center; /* שורה חדשה! מכוונת את התיבה למרכז האופקי */
 }


 h1 {
     margin-bottom: 25px; /* רווח מתחת לכותרת */
 }

 p {
     margin-bottom: 18px; /* רווח מתחת לפסקאות */
 }

 .intro {
     font-size: 20px; /* גודל טקסט גדול יותר לפסקה הקדמית */
     margin-bottom: 25px; /* רווח מתחת */
 }

     .intro span {
         color: #c59d5f; /* צבע זהב לטקסט בתוך הספאן */
         font-weight: bold; /* הדגשה לטקסט */
     }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about">

    <h1>אודות</h1>

    <p class="intro">

        שלום, כאן <span>יעל וייס</span> – צלמת מקצועית
    </p>

    <p>

        האהבה שלי לצילום התחילה מגיל צעיר, מתוך רצון לעצור רגעים קטנים
        ולהפוך אותם לזיכרונות שנשארים לנצח.
        תמיד סיקרן אותי איך תמונה אחת יכולה להעביר רגש, סיפור ואווירה – בלי מילים.
    </p>

    <p>

        אני מאמינה שצילום טוב הוא כזה שמספר סיפור:
        סיפור של אנשים, רגשות ורגעים אמיתיים.
        בעבודות שלי אני שמה דגש על טבעיות, אור נכון וחיבור אישי לכל מצולם,
        כדי שהתוצאה תרגיש אמיתית ולא מבוימת.
    </p>

    <p>

        חשוב לי שתהליך הצילום יהיה חוויה נעימה וכיפית,
        כזו שמאפשרת להשתחרר ולהיות עצמך.
        אני משתדלת ליצור אווירה נינוחה, עם הרבה סבלנות והקשבה,
        כך שכל אחד ירגיש בנוח מול המצלמה.
    </p>

    <p>

        בין אם מדובר בצילומי משפחה, בוק אישי או אירועים –
        אני מגיעה עם אהבה גדולה למקצוע ורצון ליצור תמונות שמרגשות,
        משמחות ונשארות איתך גם הרבה אחרי שהרגע חולף.
    </p>
</div>

  
</asp:Content>
