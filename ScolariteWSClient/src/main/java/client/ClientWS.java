package client;
import proxy.ScolariteWS;
import proxy.ScolariteWS;
import proxy.ScolariteWS_Service;

public class ClientWS {

    public static void main(String[] args) {

        ScolariteWS proxy = new ScolariteWS_Service().getScolariteWSPort();
        var newNote = proxy.addNote("H15", "Mathématiques", 15.5);
        System.out.println("Nouvelle note ajoutée : Matière = " + newNote.getMatiere() + ", Note = " + newNote.getNote());
        /*var notes = proxy.getNotes("HE12");
        System.out.println("Les notes de l'étudiant HE12 sont :");
        for (var note : notes) {
            System.out.println("  Matière: " + note.getMatiere() + ", Note: " + note.getNote());
        }*/

    }

}
