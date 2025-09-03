<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Menuprincipal.aspx.cs" Inherits="ExamenFinal.Presentacion.Menuprincipal" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Menú principal</title>

    <link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        
        .menu-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #39D;
        }

        .circular-menu {
            width: 250px;
            height: 250px;
            position: relative;
        }

        .circle {
            width: 250px;
            height: 250px;
            opacity: 0;
            transform: scale(0);
            transition: all 0.4s ease-out;
        }
        .circle.open {
            opacity: 1;
            transform: scale(1);
        }

        .circle a {
            text-decoration: none;
            color: #fff;
            display: block;
            height: 40px;
            width: 40px;
            line-height: 40px;
            margin-left: -20px;
            margin-top: -20px;
            position: absolute;
            text-align: center;
            border-radius: 50%;
        }
        .circle a:hover { color: #eef; }

        .menu-button {
            position: absolute;
            top: calc(50% - 30px);
            left: calc(50% - 30px);
            text-decoration: none;
            text-align: center;
            color: #444;
            border-radius: 50%;
            display: block;
            height: 40px;
            width: 40px;
            line-height: 40px;
            padding: 10px;
            background: #dde;
        }
        .menu-button:hover { background-color: #eef; }
    </style>
</head>
<body>
<form id="form1" runat="server">
    <div class="menu-page">
        <nav class="circular-menu" aria-label="Menú circular principal">
            <div class="circle" id="circle">              
                <a href="Menuprincipal.aspx" class="fa fa-home fa-2x" title="Inicio" aria-label="Inicio"></a>
                <a href="Capa_Presentacion/Agente_Vista.aspx" class="fa fa-user fa-2x" title="Agentes" aria-label="Agentes"></a>
                <a href="Capa_Presentacion/Clientes_View.aspx" class="fa fa-address-book fa-2x" title="Clientes" aria-label="Clientes"></a>
                <a href="Capa_Presentacion/Venta_View.aspx" class="fa fa-shopping-cart fa-2x" title="Ventas" aria-label="Ventas"></a>             
                <a href="https://github.com/" target="_blank" rel="noopener" class="fa fa-github fa-2x" title="GitHub" aria-label="GitHub"></a>
                <a href="https://linkedin.com/" target="_blank" rel="noopener" class="fa fa-linkedin fa-2x" title="LinkedIn" aria-label="LinkedIn"></a>
                <a href="https://twitter.com/" target="_blank" rel="noopener" class="fa fa-twitter fa-2x" title="Twitter" aria-label="Twitter"></a>
                <a href="Logout.aspx" class="fa fa-sign-out fa-2x" title="Salir" aria-label="Salir"></a>
            </div>
            <a href="#" class="menu-button fa fa-bars fa-2x" title="Abrir menú" aria-expanded="false" aria-controls="circle"></a>
        </nav>
    </div>
    <script type="text/javascript">
        (function () {
            function positionItems() {
                var items = document.querySelectorAll('.circle a');
                var l = items.length;
                for (var i = 0; i < l; i++) {
                    items[i].style.left = (50 - 35 * Math.cos(-0.5 * Math.PI - 2 * (1 / l) * i * Math.PI)).toFixed(4) + "%";
                    items[i].style.top = (50 + 35 * Math.sin(-0.5 * Math.PI - 2 * (1 / l) * i * Math.PI)).toFixed(4) + "%";
                }
            }
            function initMenu() {
                var circle = document.querySelector('.circle');
                var btn = document.querySelector('.menu-button');
                if (!circle || !btn) return;

                positionItems(); 

                btn.addEventListener('click', function (e) {
                    e.preventDefault();
                    var isOpen = circle.classList.toggle('open');
                   
                    btn.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
                }, false);
            }

           
            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', initMenu);
            } else {
                initMenu();
            }
        })();
    </script>
</form>
</body>
</html>
