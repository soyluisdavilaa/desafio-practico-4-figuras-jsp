<%-- 
    Archivo: procesarFigura.jsp
    Descripción: Recibe los valores del formulario, los valida, identifica la figura
                 geométrica correspondiente y muestra los cálculos solicitados.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%
    // 1. Guardamos los nombres de los cuatro campos del formulario
    String[] nombresCampos = {"valor1", "valor2", "valor3", "valor4"};

    // Lista donde almacenaremos únicamente los valores numéricos válidos ingresados
    List<Double> valores = new ArrayList<>();

    // Variables para controlar errores de validación
    boolean hayError = false;
    String mensajeError = "";

    // 2. Recorremos los cuatro campos para leer los datos sin importar el orden
    for (String campo : nombresCampos) {
        String texto = request.getParameter(campo);

        // Si el campo no es nulo y tiene contenido (no está vacío)
        if (texto != null && !texto.trim().isEmpty()) {
            try {
                double numero = Double.parseDouble(texto.trim());

                // Verificamos que el valor sea mayor a cero
                if (numero <= 0) {
                    hayError = true;
                    mensajeError = "Todos los valores ingresados deben ser mayores a cero (0).";
                    break;
                }

                // Agregamos el número válido a la lista
                valores.add(numero);
            } catch (NumberFormatException e) {
                hayError = true;
                mensajeError = "Por favor, ingrese únicamente valores numéricos válidos.";
                break;
            }
        }
    }

    // 3. Variables para guardar el resultado del análisis
    String figura = "";
    StringBuilder detalles = new StringBuilder();

    // 4. Si no hubo errores al leer los números, identificamos la figura según la cantidad de valores
    if (!hayError) {
        int cantidad = valores.size();

        if (cantidad == 1) {
            // --- CASO 1: CÍRCULO (1 valor = radio) ---
            double radio = valores.get(0);
            double diametro = 2 * radio;
            double circunferencia = 2 * Math.PI * radio;
            double area = Math.PI * Math.pow(radio, 2);

            figura = "Círculo";
            detalles.append("<p><strong>Radio:</strong> ").append(String.format("%.2f", radio)).append("</p>");
            detalles.append("<p><strong>Diámetro:</strong> ").append(String.format("%.2f", diametro)).append("</p>");
            detalles.append("<p><strong>Circunferencia:</strong> ").append(String.format("%.2f", circunferencia)).append("</p>");
            detalles.append("<p><strong>Área:</strong> ").append(String.format("%.2f", area)).append("</p>");

        } else if (cantidad == 3) {
            // --- CASO 2: TRIÁNGULO (3 valores = lados a, b, c) ---
            double a = valores.get(0);
            double b = valores.get(1);
            double c = valores.get(2);

            // Validamos la desigualdad triangular: la suma de dos lados debe ser mayor al tercero
            if ((a + b > c) && (a + c > b) && (b + c > a)) {
                // Clasificamos el triángulo según sus lados
                String tipoTriangulo;
                if (a == b && b == c) {
                    tipoTriangulo = "Equilátero (todos los lados son iguales)";
                } else if (a == b || a == c || b == c) {
                    tipoTriangulo = "Isósceles (dos lados son iguales)";
                } else {
                    tipoTriangulo = "Escaleno (todos los lados son diferentes)";
                }

                // Calculamos el área usando la fórmula de Herón
                double s = (a + b + c) / 2.0; // Semiperímetro
                double area = Math.sqrt(s * (s - a) * (s - b) * (s - c));

                figura = "Triángulo";
                detalles.append("<p><strong>Lados ingresados:</strong> ")
                        .append(String.format("%.2f, %.2f, %.2f", a, b, c)).append("</p>");
                detalles.append("<p><strong>Tipo de triángulo:</strong> ").append(tipoTriangulo).append("</p>");
                detalles.append("<p><strong>Semiperímetro (s):</strong> ").append(String.format("%.2f", s)).append("</p>");
                detalles.append("<p><strong>Área (Herón):</strong> ").append(String.format("%.2f", area)).append("</p>");
            } else {
                hayError = true;
                mensajeError = "Los tres valores ingresados (" + a + ", " + b + ", " + c + ") no forman un triángulo válido.";
            }

        } else if (cantidad == 4) {
            // --- CASO 3: CUADRADO O RECTÁNGULO (4 valores) ---
            // Ordenamos los 4 valores de menor a mayor para comparar fácilmente sin importar el orden en que se escribieron
            Collections.sort(valores);
            double v0 = valores.get(0);
            double v1 = valores.get(1);
            double v2 = valores.get(2);
            double v3 = valores.get(3);

            if (v0 == v1 && v1 == v2 && v2 == v3) {
                // Los 4 lados son iguales -> Cuadrado
                double lado = v0;
                double perimetro = lado * 4;
                double area = Math.pow(lado, 2);

                figura = "Cuadrado";
                detalles.append("<p><strong>Lado:</strong> ").append(String.format("%.2f", lado)).append("</p>");
                detalles.append("<p><strong>Perímetro:</strong> ").append(String.format("%.2f", perimetro)).append("</p>");
                detalles.append("<p><strong>Área:</strong> ").append(String.format("%.2f", area)).append("</p>");

            } else if (v0 == v1 && v2 == v3) {
                // Hay dos pares de lados iguales -> Rectángulo
                double base = v2;
                double altura = v0;
                double perimetro = 2 * (base + altura);
                double area = base * altura;

                figura = "Rectángulo";
                detalles.append("<p><strong>Base:</strong> ").append(String.format("%.2f", base)).append("</p>");
                detalles.append("<p><strong>Altura:</strong> ").append(String.format("%.2f", altura)).append("</p>");
                detalles.append("<p><strong>Perímetro:</strong> ").append(String.format("%.2f", perimetro)).append("</p>");
                detalles.append("<p><strong>Área:</strong> ").append(String.format("%.2f", area)).append("</p>");

            } else {
                hayError = true;
                mensajeError = "Los cuatro valores ingresados no corresponden a un Cuadrado (4 lados iguales) ni a un Rectángulo (2 pares de lados iguales).";
            }

        } else if (cantidad == 0) {
            hayError = true;
            mensajeError = "No ingresó ningún valor. Por favor, complete al menos un campo.";
        } else {
            // Caso cantidad == 2
            hayError = true;
            mensajeError = "Se ingresaron 2 valores. Ingrese 1 valor para Círculo, 3 para Triángulo o 4 para Cuadrado/Rectángulo.";
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado del Análisis - Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Resultado del Análisis</h1>
        <p class="subtitulo">Procesamiento de valores ingresados</p>

        <% if (hayError) { %>
            <!-- Bloque mostrado cuando ocurre un error o los valores no forman una figura válida -->
            <div class="error">
                <h2>No se pudo identificar la figura</h2>
                <p><%= mensajeError %></p>
            </div>
        <% } else { %>
            <!-- Bloque mostrado cuando se identifica la figura correctamente -->
            <div class="resultado">
                <h2>Figura identificada: <%= figura %></h2>
                <%= detalles.toString() %>
            </div>
        <% } %>

        <!-- Botón para regresar al formulario principal -->
        <div class="botones">
            <a href="index.jsp" class="btn btn-primario">Volver a intentar</a>
        </div>
    </div>
</body>
</html>
