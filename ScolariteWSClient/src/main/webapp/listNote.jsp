<%@ page import="java.util.ArrayList" %>
<%@ page import="proxy.ScolariteWS" %>
<%@ page import="proxy.ScolariteWS_Service" %>
<%@ page import="proxy.Note" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Liste des Notes</title>
</head>
<body>
    <h2>Consulter les notes d'un étudiant</h2>
    <form method="post" action="listNote.jsp">
        <label for="numInscription">Numéro d'inscription:</label>
        <input type="text" id="numInscription" name="numInscription" required>
        <button type="submit">Afficher les notes</button>
    </form>
    <br/>

    <%
        String numInscription = request.getParameter("numInscription");
        if (numInscription != null && !numInscription.isEmpty()) {
            try {
                ScolariteWS proxy = new ScolariteWS_Service().getScolariteWSPort();
                List<Note> listNotes = proxy.getNotes(numInscription);
                if (listNotes != null && !listNotes.isEmpty()) {
    %>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID Note</th>
                                <th>Matière</th>
                                <th>Note</th>
                            </tr>
                        </thead>
                        <tbody>
    <%
                    for (Note n : listNotes) {
    %>
                            <tr>
                                <td><%= n.getIdNote() %></td>
                                <td><%= n.getMatiere() %></td>
                                <td><%= n.getNote() %></td>
                            </tr>
    <%
                    }
    %>
                        </tbody>
                    </table>
    <%
                } else {
    %>
                    <p>Aucune note trouvée pour l'étudiant <%= numInscription %>.</p>
    <%
                }
            } catch (Exception e) {
    %>
                <p style="color:red">Erreur lors de la récupération des notes: <%= e.getMessage() %></p>
    <%
            }
        }
    %>
    <br/>
    <a href="index.jsp">Retour à l'accueil</a>
</body>
</html>