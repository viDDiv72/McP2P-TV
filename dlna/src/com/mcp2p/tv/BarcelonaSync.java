package com.mcp2p.tv;

import android.content.Context;
import android.database.Cursor;
import android.util.Log;

import java.util.ArrayList;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Partidos del FC Barcelona de agendas-deportivas.win/buscador: día, hora, partido y enlaces acestream.
 * Desactivada: la lista la carga el usuario a mano (ver check).
 */
final class BarcelonaSync {
    static final String PAGE = "https://agendas-deportivas.win/buscador/";
    static final String SOURCE = "https://agendas-deportivas.win/buscador/#fcbarcelona";
    static final String NAME = "FC Barcelona";
    static final long EVERY_MS = 6L * 60 * 60 * 1000;

    private static final Pattern ROW = Pattern.compile("<tr class=\"fila-evento\" data-texto=\"([^\"]*)\">(.*?)</tr>", Pattern.DOTALL);
    private static final Pattern CELL = Pattern.compile("<td[^>]*>(.*?)</td>", Pattern.DOTALL);
    private static final Pattern LINK = Pattern.compile("<a href=\"(acestream://[^\"]+)\"[^>]*>([^<]*)</a>");
    private static final Pattern TAG = Pattern.compile("<[^>]+>");

    private BarcelonaSync() {}

    /**
     * La lista FC Barcelona ya no se descarga ni se actualiza: el usuario la carga a mano.
     * Solo borra las copias que quedaron de versiones anteriores (mismo origen SOURCE).
     * Siempre devuelve false (no se ha creado ni actualizado ninguna lista).
     */
    static boolean check(Context c, boolean force) {
        try {
            for (int i = 0; i < 20; i++) {
                Long id = findId(c);
                if (id == null) break;
                HomeScreen.deletePlaylist(c, id);
            }
        } catch (Throwable t) {
            Log.w("Mcp2pHome", "No se pudo borrar la lista FC Barcelona antigua", t);
        }
        return false;
    }

    static ArrayList<Object> parse(String html) throws ReflectiveOperationException {
        ArrayList<Object> out = new ArrayList<>();
        java.lang.reflect.Constructor<?> k = Class.forName("W3.c").getConstructor(
                String.class, String.class, boolean.class, String.class, String.class, String.class, boolean.class);
        Matcher row = ROW.matcher(html);
        while (row.find()) {
            if (!row.group(1).toLowerCase(Locale.ROOT).contains("barcelona")) continue;
            ArrayList<String> cells = new ArrayList<>();
            Matcher cm = CELL.matcher(row.group(2));
            while (cm.find()) cells.add(clean(cm.group(1)));
            if (cells.size() < 6) continue;
            String when = cells.get(0) + " " + cells.get(1);
            String match = cells.get(4);
            String prefix = (when.trim() + " · " + match).trim();
            Matcher lm = LINK.matcher(row.group(2));
            while (lm.find()) {
                String title = prefix + " · " + linkName(lm.group(2));
                out.add(k.newInstance(title, lm.group(1), false, "", "", "FC Barcelona", false));
            }
        }
        return out;
    }

    /** «DAZN LA LIGA 1 FHD --> NEW ERA **» → «DAZN LA LIGA 1 · FHD · New Era». */
    static String linkName(String raw) {
        String t = raw.replace("▶", "").replace("*", "").trim();
        String provider = "";
        int arrow = t.indexOf("-->");
        if (arrow >= 0) {
            provider = t.substring(arrow + 3).trim();
            t = t.substring(0, arrow).trim();
        }
        String quality = "";
        Matcher qm = Pattern.compile("(?i)(2160p|4K|1080p|1080i|720p|FHD|HD)").matcher(t);
        if (qm.find()) {
            String q0 = qm.group(1);
            quality = q0.matches("\\d+p") ? q0.toLowerCase(Locale.ROOT) : q0.toUpperCase(Locale.ROOT);
            t = (t.substring(0, qm.start()) + t.substring(qm.end())).replaceAll(" +", " ").trim();
        }
        StringBuilder b = new StringBuilder(t);
        if (!quality.isEmpty()) b.append(" · ").append(quality);
        if (!provider.isEmpty()) b.append(" · ").append(provider);
        return b.toString().trim();
    }

    private static String clean(String html) {
        return TAG.matcher(html).replaceAll("").replace("&amp;", "&").trim();
    }

    private static Long findId(Context c) throws ReflectiveOperationException {
        Cursor cu = HomeScreen.db(c).rawQuery("SELECT _id FROM playlists WHERE source=? AND parent_playlist_id IS NULL ORDER BY _id DESC LIMIT 1",
                new String[]{SOURCE});
        try {
            if (!cu.moveToFirst()) return null;
            return cu.getLong(0);
        } finally {
            cu.close();
        }
    }
}
