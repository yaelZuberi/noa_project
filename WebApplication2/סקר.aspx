<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="סקר.aspx.cs" Inherits="WebApplication2.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style>
        body {
            font-family: 'Heebo', sans-serif;
            background-image: url("images/רקע (15).jpg");
            background-size: 300px;
            background-position: center;
            background-repeat: repeat;
            margin: 0;
            color: black;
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
                 
        .survey-container {
            background: white;
            width: 350px;
            padding: 20px;
            border-radius: 20px;
            border: 2px solid #f1c6d8;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            direction: rtl;
            margin: 20px auto; /* מרכז אופקית ומעט מרווח מלמעלה */
        }

        h1 {
            text-align: center;
            color: #b48a3d; /* זהב עדין */
            margin-bottom: 10px;
        }

        p {
            text-align: center;
            color: #555;
            margin-bottom: 25px;
        }

        .question {
            margin-bottom: 20px;
        }

            .question label {
                display: block;
                margin-bottom: 10px;
                font-weight: bold;
                color: #444;
            }

        .options label {
            display: block;
            background: #fff3f8;
            border: 1px solid #f1c6d8;
            border-radius: 12px;
            padding: 10px;
            margin-bottom: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

            .options label:hover {
                background: #fbe2ec;
            }

        input[type="radio"] {
            margin-left: 8px;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            border-radius: 10px;
            border: 1px solid #ccc;
            margin-top: 8px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #f2c1d6, #d4af37);
            border: none;
            border-radius: 25px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
            transition: 0.3s;
        }

            button:hover {
                opacity: 0.9;
            }
       

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="survey-container">
        <h1>💗 סקר צילום 💗</h1>
        <p>נשמח לדעת איזה סוג צילום מעניין אותך</p>

        <form id="surveyForm" dir="rtl">

            <div class="question">
                <label>איזה סוג צילום הכי מתאים לך?</label>
                <div class="options">
                    <label>
                        <input type="radio" name="shoot" value="חאלקה">
                        חאלקה
                    </label>
                    <label>
                        <input type="radio" name="shoot" value="ניו בורן">
                        ניו בורן
                    </label>
                    <label>
                        <input type="radio" name="shoot" value="משפחה">
                        משפחה
                    </label>
                    <label>
                        <input type="radio" name="shoot" value="אחר">
                        אחר
                    </label>
                </div>
            </div>

            <div class="question">
                <label>אם בחרת "אחר" – איזה סוג?</label>
                <input type="text" placeholder="כתבי כאן...">
            </div>

            <button type="submit">שליחה ✨</button>

        </form>
    </div>
    <div id="thankYou" style="
    display:none;
    position: fixed;
    top: 20px;
    left: 50%;
    transform: translateX(-50%);
    background-color: #fce4ec;
    color: #d81b60;
    padding: 15px 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    font-weight: bold;
    z-index: 1000;
    direction: rtl;

">
        תודה על המשוב שלך! 💗
        <script>
    
   
    
            // ===== JavaScript - סקר =====
            const form = document.getElementById('surveyForm'); // קישור לטופס
            const thankYou = document.getElementById('thankYou'); // הודעת תודה

            form.addEventListener('submit', function (event) {
                event.preventDefault(); // מונע רענון דף
                thankYou.style.display = 'block'; // הצגת הודעת תודה
                form.reset(); // איפוס הטופס
                setTimeout(() => {
                    thankYou.style.display = 'none'; // הסתרה אחרי 3 שניות
                }, 3000);
    });
        </script>
    </div>
    <br />
    <br />
    <br />
    <br />
</asp:Content>
