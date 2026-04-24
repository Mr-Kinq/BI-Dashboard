// 🔐 AUTH CHECK
function requireLogin(){
    const user = localStorage.getItem("user_id");
    if(!user){
        window.location.href = "login.html";
    }
}

// 🎨 APPLY THEME EVERYWHERE
function applyTheme(){
    const theme = localStorage.getItem("theme") || "dark";

    if(theme === "light"){
        document.body.style.background = "#f4f6f9";
        document.body.style.color = "#111";
    } else {
        document.body.style.background = "#0f172a";
        document.body.style.color = "white";
    }
}

// ⚙️ GET REFRESH TIME
function getRefreshTime(){
    return (localStorage.getItem("refreshTime") || 10) * 1000;
}
