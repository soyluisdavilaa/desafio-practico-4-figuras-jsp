# Aplicación Web JSP: Identificación y Cálculo de Figuras Geométricas

Aplicación web desarrollada en **Java / JSP / HTML / CSS** que permite capturar hasta cuatro (4) valores numéricos en cualquier orden, identificar automáticamente la figura geométrica correspondiente y calcular sus propiedades.

## Estructura del Proyecto

```text
interfaz/
├── README.md
└── src/
    └── main/
        └── webapp/
            ├── index.jsp              # Formulario principal de captura de datos
            ├── procesarFigura.jsp     # Lógica de validación, identificación y cálculo
            ├── css/
            │   └── estilos.css        # Estilos visuales de la aplicación
            └── WEB-INF/
                └── web.xml            # Configuración de la aplicación web
```

## Figuras Soportadas

1. **Círculo** (1 valor ingresado en cualquier campo):
   - Calcula radio, diámetro, circunferencia y área.
2. **Triángulo** (3 valores ingresados en cualquier campo):
   - Valida que los lados formen un triángulo válido.
   - Clasifica en **Equilátero**, **Isósceles** o **Escaleno**.
   - Calcula el área con la fórmula de Herón.
3. **Cuadrado** (4 valores iguales):
   - Calcula perímetro y área.
4. **Rectángulo** (4 valores con 2 pares de lados iguales):
   - Calcula perímetro y área.

## Cómo ejecutar

1. Copiar el contenido de `src/main/webapp/` en un proyecto Web de **NetBeans**, **Eclipse** o **IntelliJ IDEA** con **Apache Tomcat** (Tomcat 10+ para Jakarta EE 5, o ajustar `web.xml` si usa Tomcat 9).
2. Iniciar el servidor Tomcat y abrir en el navegador `http://localhost:8080/<nombre-del-proyecto>/`.
