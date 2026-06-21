<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="טופס רישום.aspx.cs" Inherits="WebApplication2.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
     body {
         margin: 0;
         font-family: 'Heebo', sans-serif;
         background-image: url("images/רקע (15).jpg");
         background-size: 300px;
         background-position: center;
         background-repeat: repeat;
         min-height: 100vh;
         color: black;
         text-align: center;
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
     
     

     /* FORM CONTAINER */
     .form-container {
         width: 400px;
         padding: 20px;
         background-color: white;
         border: 2px solid #ccc;
         border-radius: 10px;
         text-align: center;
         box-shadow: 0 5px 15px rgba(0,0,0,0.3);
         margin: 20px auto; /* מרכז אופקית */
         direction: rtl;
     }

     h2 {
         margin-bottom: 20px;
     }

     input[type="text"],
     input[type="tel"],
     input[type="email"],
     input[type="password"],
     select {
         width: 90%;
         padding: 8px;
         margin-bottom: 10px;
         border-radius: 6px;
         border: 1px solid #ccc;
     }

     input[type="submit"] {
         background-color: lightpink;
         color: white;
         padding: 12px 25px;
         border: none;
         border-radius: 8px;
         cursor: pointer;
         font-size: 16px;
         transition: background-color 0.3s;
         margin-top: 15px;
     }
    
 </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
    <h2>טופס רישום</h2>
    <form>

        <label>הכנס שם משתמש 🪪:</label><br>
        <input type="text" name="username" /><br>

        <label>הכנס שם פרטי 👤:</label><br>
        <input type="text" name="firstname" /><br>

        <label>הכנס שם משפחה‍ 👨‍👩‍👧:</label><br>
        <input type="text" name="familyname" /><br>

        <label>הכנס מספר פלאפון 📞:</label><br>
        <input type="tel" name="phone" /><br>

        <label>הכנס כתובת מייל 📧:</label><br>
        <input type="email" name="email" /><br>

        <label>בחר מגדר 👫:</label><br>
        זכר 👦 <input type="radio" name="gender" value="male" /><br>
        נקבה 👧 <input type="radio" name="gender" value="female" /><br>

        <label>הכנס שנת לידה 🗓️:</label><br>
        <input type="tel" name="year" /><br>

        <label>בחר ישוב 🏙️:</label><br>
        <select>
            <option value="">בחר עיר</option>
            <option value="petah-tikva">פתח תקוה</option>
            <option value="tel-aviv">תל אביב</option>
            <option value="jerosalem">ירושלים</option>
            <option value="haifa">חיפה</option>
            <option value="ashdod">אשדוד</option>
            <option value="ranana">רעננה</option>
        </select><br>

        <label>בחר סוג צילומים 📸:</label><br>
        ניו בורן 🍼 <input type="radio" name="poto" value="newborn" /><br>
        גיל שנה 👶 <input type="radio" name="poto" value="one-year" /><br>
        חאלקה ✂️ <input type="radio" name="poto" value="halake" /><br>
        משפחה ‍👩‍👧 <input type="radio" name="poto" value="family" /><br>
        אחר <input type="radio" name="poto" value="other" /><br>

        <label>הכנס סיסמא 🔒:</label><br>
        <input type="password" name="password" /><br>

        <label>אימות סיסמא 🔒:</label><br>
        <input type="password" name="password-check" /><br>

        <input type="submit" value="שלח">
    </form>
</div>


</asp:Content>
