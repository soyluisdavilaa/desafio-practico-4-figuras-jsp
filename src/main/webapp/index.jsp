<%-- 
    Archivo: index.jsp
    Descripción: Página principal con el formulario para capturar hasta cuatro (4)
                 valores numéricos en cualquier orden y enviarlos para su análisis.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Identificador de Figuras Geométricas</title>
    <!-- Enlace a la hoja de estilos CSS -->
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Identificador de Figuras Geométricas</h1>
        <p class="subtitulo">Ingrese los valores en cualquiera de los campos disponibles</p>

        <!-- Instrucciones rápidas para el usuario -->
        <div class="instrucciones">
            <strong>¿Cómo funciona?</strong>
            <ul>
                <li><strong>1 valor:</strong> Círculo (corresponde al radio).</li>
                <li><strong>3 valores:</strong> Triángulo (lados a, b y c).</li>
                <li><strong>4 valores iguales:</strong> Cuadrado.</li>
                <li><strong>4 valores (2 pares iguales):</strong> Rectángulo.</li>
            </ul>
        </div>

        <!-- Formulario que envía los datos por método POST a procesarFigura.jsp -->
        <form action="procesarFigura.jsp" method="post">
            <div class="campo">
                <label for="valor1">Valor 1:</label>
                <input type="number" id="valor1" name="valor1" step="any" min="0.01" placeholder="Ej: 5">
            </div>

            <div class="campo">
                <label for="valor2">Valor 2:</label>
                <input type="number" id="valor2" name="valor2" step="any" min="0.01" placeholder="Opcional">
            </div>

            <div class="campo">
                <label for="valor3">Valor 3:</label>
                <input type="number" id="valor3" name="valor3" step="any" min="0.01" placeholder="Opcional">
            </div>

            <div class="campo">
                <label for="valor4">Valor 4:</label>
                <input type="number" id="valor4" name="valor4" step="any" min="0.01" placeholder="Opcional">
            </div>

            <!-- Botones para enviar o limpiar el formulario -->
            <div class="botones">
                <button type="submit" class="btn btn-primario">Analizar Figura</button>
                <button type="reset" class="btn btn-secundario">Limpiar</button>
            </div>
        </form>
    </div>
</body>
</html>
