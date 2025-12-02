<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes" />

    <!-- Plantilla raíz -->
    <xsl:template match="/">
	<xsl:variable name="mes">11</xsl:variable>
	<html lang="es">
		<head>
	    		<link href="./css/estilo.css" rel="stylesheet" type="text/css" />
			<meta charset="utf-8"/>
			<meta name="description" content="Página principal" />
			<title>titulo de la web</title>
            	</head>
	    	<body>
			<header>
				<img src= "./img/logotipo.png" alt= "Reservas" />
				<a href="./zonas.xml">Zonas</a>
				<a href="./plantas.xml">Plantas</a>
				<a href="./actividades.xml">Actividades</a>
			</header>

			<main>
				<h1>Actividades del mes 11</h1>
				<xsl:apply-templates select="jardinBotanico/actividades/actividad[substring(fechaHora,6,2) = $mes]">
          				<xsl:sort select="fechaHora" data-type="text" order="ascending"/>
        			</xsl:apply-templates>
			</main>
			<footer>
				<address>&#169; Desarrollado por info@birt.eus</address>
			</footer>
		</body>
	</html>
    </xsl:template>

    <!-- Plantilla para cada zona -->
    <xsl:template match="actividad">
	<article class="actividades">
		<h4><xsl:value-of select="titulo"/></h4>
		<h2>Fecha: <xsl:value-of select="substring-before(fechaHora, 'T')"/></h2>
		<h2>Hora: <xsl:value-of select="substring(substring-after(fechaHora, 'T'),1,5)"/></h2>
		<h2>Lugar: <xsl:value-of select="@sala"/></h2>
		<ul>
			<xsl:apply-templates select="responsables/responsable"/>
		</ul>
	</article>
    </xsl:template>

    <xsl:template match="responsable">
		<li><xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/></li>
    </xsl:template>

</xsl:stylesheet>



