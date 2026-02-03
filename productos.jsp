<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="controlador.muestraPagina" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Producto</title>
    <link rel="stylesheet" href="css/productos.css">
</head>

<body>

<div class="title">Luxury Bag</div>

<%
String articulo = request.getParameter("submit");
String nombre = articulo;
int precio = 0;

if(articulo.equals("MINI SHOPPER")) precio=200;
else if(articulo.equals("SHOPPER PIEL")) precio=240;
else if(articulo.equals("PIEL HOMBRO")) precio=250;
else if(articulo.equals("PIEL RIGIDO")) precio=300;
else if(articulo.equals("PIEL BANDOLERA")) precio=150;
else if(articulo.equals("RELIEVE")) precio=150;
else if(articulo.equals("MINI CITY")) precio=50;
else if(articulo.equals("ASA MELATICA")) precio=200;
else if(articulo.equals("MINI HOMBRO")) precio=250;
else if(articulo.equals("SHOPPER PINZAS")) precio=100;
%>

<div class="product-container">

    <div class="product-image">
        <img src="imagenes/<%= 
            articulo.equals("MINI SHOPPER") ? "bolsopielprimeroprod.jpg" :
            articulo.equals("SHOPPER PIEL") ? "bolsopielsegundoprod.jpg" :
            articulo.equals("PIEL HOMBRO") ? "bolsopielterceroprod.jpg" :
            articulo.equals("PIEL RIGIDO") ? "bolsopielcuartoprod.jpg" :
            articulo.equals("PIEL BANDOLERA") ? "bolsopielquintoprod.jpg" :
            articulo.equals("RELIEVE") ? "bolsopoliprimeroprod.jpg" :
            articulo.equals("MINI CITY") ? "bolsopolisegundoprod.jpg" :
            articulo.equals("ASA MELATICA") ? "bolsopoli5prod.jpg" :
            articulo.equals("MINI HOMBRO") ? "bolsopolicuartoprod.jpg" :
            articulo.equals("SHOPPER PINZAS") ? "bolsopoliquintoprod.jpg" :
            "bpoliblanco.jpeg" %>">
    </div>

    <div class="product-info">
        <h1>Bolso <%=articulo%></h1>

        <p class="desc">
            <p>
Bolso de gran capacidad diseñado para acompañarte en el día a día con comodidad.<br/>
Presenta un acabado suave y flexible que aporta un aspecto elegante y actual.<br/>
El interior espacioso permite organizar fácilmente tus objetos personales.<br/>
Una opción versátil pensada para un uso práctico sin renunciar al estilo.
</p>

        </p>

        <h2><%=precio%>,00 €</h2>

        <form method="post" action="muestraPagina">
            <input type="hidden" name="origen" value="productos">
            <input type="hidden" name="nombre" value="<%=nombre%>">
            <input type="hidden" name="precio" value="<%=precio%>">

            Cantidad:
            <input type="number" name="cantidad" value="1" min="1" max="10">

            <br><br>
            <input type="submit" value="Añadir al carrito" class="btn">
        </form>

        <form method="post" action="muestraPagina">
            <input type="hidden" name="origen" value="Cancelar">
            <input type="submit" value="Cancelar" class="btn secondary">
        </form>
    </div>

</div>

            
</body>
</html>
