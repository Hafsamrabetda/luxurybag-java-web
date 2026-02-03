<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="controlador.Compra"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Producto" %>
<%@ page import="model.guardaProducto" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Finalizar Pedido</title>
    <link rel="shortcut icon" href="imagenes/favicon-16x16.png" />
    <link rel="stylesheet" href="css/finCompra.css">
    <script src="javascript/confirmacionCompra.js"></script>
</head>

<body>

<div class="title">Luxury Bag</div>

<%
ArrayList<Producto> itemsPedido =
    (ArrayList<Producto>) session.getAttribute("itemsPedido");

int totalEuros = 0;

if (itemsPedido == null || itemsPedido.isEmpty()) {
%>

    <!-- CARRITO VACÍO -->
    <div class="cart-container">
        <h2>Tu carrito está vacío</h2>
        <a href="index.jsp" class="volver">Volver a la tienda</a>
    </div>

<%
} else {
%>

    <!-- CARRITO CON PRODUCTOS -->
    <div class="cart-container">

        <h1>Confirma tu pedido:</h1>

        <table cellpadding="5" cellspacing="5">
            <tr>
                <th>Artículo</th>
                <th>Unidades</th>
                <th>Precio</th>
                <th></th>
            </tr>

<%
for (int i = 0; i < itemsPedido.size(); i++) {
    Producto producto = itemsPedido.get(i);

    int cantidad = Integer.parseInt(producto.getCantidad());
    int precioUnitario = Integer.parseInt(producto.getPrecio());
    int precioTotalProducto = precioUnitario * cantidad;

    totalEuros += precioTotalProducto;
%>

            <tr>
                <td>BOLSO <%= producto.getNombre() %></td>

                <td>
                    <form method="post" action="Compra" style="display:inline;">
                        <input type="hidden" name="origen" value="actualizar"/>
                        <input type="hidden" name="productoIndex" value="<%= i %>"/>
                        <input type="hidden" name="cantidad" value="<%= cantidad - 1 %>"/>
                        <input type="submit" value="−"/>
                    </form>

                    <strong><%= cantidad %></strong>

                    <form method="post" action="Compra" style="display:inline;">
                        <input type="hidden" name="origen" value="actualizar"/>
                        <input type="hidden" name="productoIndex" value="<%= i %>"/>
                        <input type="hidden" name="cantidad" value="<%= cantidad + 1 %>"/>
                        <input type="submit" value="+"/>
                    </form>
                </td>

                <td><%= precioTotalProducto %></td>
                <td></td>
            </tr>

<%
}
%>

            <tr>
                <td colspan="2">Total en euros:</td>
                <td><%= totalEuros %></td>
                <td></td>
            </tr>
        </table>

        <form method="post" action="Compra" onsubmit="return confirmarPedido()">
            <input type="hidden" name="origen" value="confirmacion"/>
            <input type="submit" value="Confirmar pedido" class="buton1"/>
        </form>

        <form method="post" action="Compra">
            <input type="hidden" name="origen" value="Cancelar"/>
            <input type="submit" value="Cancelar" class="buton"/>
        </form>

    </div>

<%
}
%>

</body>
</html>
