<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="controlador.muestraPagina" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Luxury Bag</title>
    <link rel="shortcut icon" href="imagenes/favicon-16x16.png" />
    <link rel="stylesheet" href="css/estilos.css">
    <script src="javascript/script.js" defer></script>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Lavishly+Yours&family=Noto+Sans&family=Signika+Negative:wght@400&display=swap" rel="stylesheet">
</head>

<body>

<header>
    <div class="imgHead">
        <h1>Luxury Bag</h1>
        
    </div>
</header>

<!-- NAV VACÍO (NO FRANJA NEGRA) -->
<nav class="nav-simple"></nav>

<!-- CARRITO -->
<div class="cart">
    <form method="post" action="Compra">
        <input type="hidden" name="origen" value="carrito"/>
        <label>
            <span class="circle"><%= muestraPagina.cont %></span>
            <img src="imagenes/compracarrito1.png" alt="carrito"/>
            <input type="submit" style="display:none"/>
        </label>
    </form>
</div>

<!-- ===== BLOQUES GRANDES PIEL / POLIPIEL ===== -->
<section class="top-products">
    <a href="#bottom-products-h5" class="top-product">
        <img src="imagenes/1bolsopiel.jpg" alt="Bolsos de piel">
        <span class="top-text">PIEL</span>
    </a>

    <a href="#bottom-products-h6" class="top-product">
        <img src="imagenes/2bolsopoli.jpg" alt="Bolsos de polipiel">
        <span class="top-text">POLIPIEL</span>
    </a>
</section>

<div class="container" id="productos">

<!-- ================= PIEL ================= -->
<form method="post" action="muestraPagina" class="bottom-products" id="bottom-products-h5">
<input type="hidden" name="origen" value="index"/>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopielprimero.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text">BOLSO PIEL MINI SHOPPER </div>
    <input type="submit" name="submit" value="MINI SHOPPER" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopielsegundo.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text2">BOLSO PIEL SHOPPER</div>
    <input type="submit" name="submit" value="SHOPPER PIEL" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopieltercero.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text3">BOLSO PIEL HOMBRO</div>
    <input type="submit" name="submit" value="PIEL HOMBRO" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopielcuarto.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text3">BOLSO PIEL RIGIDO</div>
    <input type="submit" name="submit" value="PIEL RIGIDO" hidden/>
</div>
</label>
<label>
<div class="bottom-product">
    <img src="imagenes/bolsopielquinto.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text3">BOLSO PIEL BANDOLERA</div>
    <input type="submit" name="submit" value="PIEL BANDOLERA" hidden/>
</div>
</label>

</form>

<!-- ================= POLIPIEL ================= -->
<form method="post" action="muestraPagina" class="bottom-products" id="bottom-products-h6">
<input type="hidden" name="origen" value="index"/>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopoliprimero.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text4">BOLSO BOWLING RELIEVE</div>
    <input type="submit" name="submit" value="RELIEVE" hidden/>
</div>
</label>


<label>
<div class="bottom-product">
    <img src="imagenes/bolsopolisegundo.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text5">BOLSO MINI CITY</div>
    <input type="submit" name="submit" value="MINI CITY" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopoli5.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text6">BOLSO ASA METALICA</div>
    <input type="submit" name="submit" value="ASA MELATICA" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopolicuarto.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text4">MINI BOLSO DE HOMBRO</div>
    <input type="submit" name="submit" value="MINI HOMBRO" hidden/>
</div>
</label>

<label>
<div class="bottom-product">
    <img src="imagenes/bolsopoliquinto.jpg"/>
    <span class="fav">♡</span>
    <div class="image-text4">BOLSO SHOPPER PINZAS</div>
    <input type="submit" name="submit" value="SHOPPER PINZAS" hidden/>
</div>
</label>

</form>

</div>

<footer>
    <p>© 2024 Luxury Bag. Todos los derechos reservados.</p>
</footer>

</body>
</html>
