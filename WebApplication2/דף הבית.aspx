<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="דף הבית.aspx.cs" Inherits="WebApplication2.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
    margin: 0;
    font-family: 'Heebo', sans-serif;
    background-color: #f0f0f0;
    text-align: center;
    background-image: url("images/רקע (15).jpg");
    background-size: 300px;
    background-position: center;
    background-repeat: repeat;
    margin: 0;
    color: black;
    animation: fadeIn 1.2s ease; /* ← זה החדש */
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

@keyframes fadeIn {
    from {
        opacity: 0;
    }

    to {
        opacity: 1;
    }
}




#welcome-popup {
    position: fixed;
    top: -60px; /* מתחיל מחוץ למסך */
    left: 50%;
    transform: translateX(-50%);
    background-color: #ffb6c1;
    color: white;
    padding: 15px 30px;
    border-radius: 10px;
    font-weight: bold;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    z-index: 1000;
    transition: top 0.5s ease; /* אנימציה חלקה */
    direction: rtl;
}

       

.gallery-banner {
    max-width: 1000px;
    margin: 30px auto;
    padding: 20px;
    background: rgba(255,255,255,0.9);
    border-radius: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

.gallery-row {
    display: flex;
    gap: 20px;
    justify-content: center;
}

.gallery-img {
    width: 30%;
    height: 250px;
    object-fit: cover;
    border-radius: 20px;
    transition: opacity 0.6s ease, transform 0.3s;
}

    .gallery-img:hover {
        transform: scale(1.05);
    }
  



    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
          <div id="welcome-popup">ברוכים הבאים לאתר שלנו! 😊</div>
  <section class="gallery-banner">
      <div class="gallery-row">
          <img class ="gallery-img"id="img1"src= "images/9מגוון.jpg" />
          <img class="gallery-img" id="img2" src="images/מגוון (2).jpg">
          <img class="gallery-img" id="img3" src="images/מגוון (3).jpg">
      </div>
  </section>
    <script>
    
     
     /* ===== חלונית ברוכים הבאים ===== */
     window.addEventListener('load', () => {
         const popup = document.getElementById('welcome-popup');
         setTimeout(() => popup.style.top = '20px', 1000);
         setTimeout(() => popup.style.top = '-60px', 5000);
     });

     /* ===== טעימה מהגלריה – 3 תמונות מתחלפות ===== */
     const images = [
         "images/מגוון (8).jpg",
         "images/מגוון (4).jpg",
         "images/מגוון (5).jpg",
         "images/מגוון (7).jpg",
         "images/9מגוון.jpg",
         "images/מגוון12.jpg",
         "images/מגוון11.jpg",
         "images/10מגוון.jpg"
         
     ];

     let index = 0;
     const imgElements = [
         document.getElementById("img1"),
         document.getElementById("img2"),
         document.getElementById("img3")
     ];

     setInterval(() => {
         imgElements.forEach(img => img.style.opacity = 0);

         setTimeout(() => {
             for (let i = 0; i < 3; i++) {
                 imgElements[i].src = images[(index + i) % images.length];
                 imgElements[i].style.opacity = 1;
             }
             index = (index + 3) % images.length;
         }, 400);

     }, 3000);
    </script>

</asp:Content>
