<%@ page import="proxy.ScolariteWS" %>
<%@ page import="proxy.ScolariteWS_Service" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Moyenne de l'étudiant</title>
</head>
<body>
    <h2>Calculer la moyenne d'un étudiant</h2>
    <form method="post" action="getMoyenne.jsp">
        <label for="numInscription">Numéro d'inscription:</label>
        <input type="text" id="numInscription" name="numInscription" required>
        <button type="submit">Calculer la moyenne</button>
    </form>
    <br/>

    <%
        String numInscription = request.getParameter("numInscription");
        if (numInscription != null && !numInscription.isEmpty()) {
            try {
                ScolariteWS proxy = new ScolariteWS_Service().getScolariteWSPort();
                double moyenne = proxy.getMoyenne(numInscription);
    %>
                <h3>Moyenne pour l'étudiant <%= numInscription %> : <%= moyenne %></h3>
    <%
            } catch (Exception e) {
    %>
                <p style="color:red">Erreur lors du calcul de la moyenne (L'étudiant existe-t-il ?): <%= e.getMessage() %></p>
    <%
            }
        }
    %>
    <br/>
    <a href="index.jsp">Retour à l'accueil</a>
</body>
</html>