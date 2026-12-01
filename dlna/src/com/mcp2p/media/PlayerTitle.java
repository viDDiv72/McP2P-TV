package com.mcp2p.media;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Muestra el nombre de la película arriba a la izquierda del reproductor, junto a los controles
 * (aparece y se oculta con ellos). Funciona en el reproductor de AceStream/Telegram (media3) y en el de
 * la Mediateca (VLC). Lo llama PlayerActivity tras crear su vista.
 */
public final class PlayerTitle {
    static final float SIZE_SP = 42f;

    private PlayerTitle() {}

    public static void attach(final Activity a) {
        try {
            String title = a.getIntent() == null ? null : a.getIntent().getStringExtra("com.mcp2p.app.extra.TITLE");
            if (title == null || title.trim().isEmpty()) return;
            float d = a.getResources().getDisplayMetrics().density;
            String pkg = a.getPackageName();

            // Reproductor VLC (Mediateca): el título va arriba a la izquierda y sigue a los controles.
            int vlcId = a.getResources().getIdentifier("vlc_controls", "id", pkg);
            View vlcControls = vlcId == 0 ? null : a.findViewById(vlcId);
            if (vlcControls != null && vlcControls.getParent() instanceof FrameLayout) {
                final View controls = vlcControls;
                FrameLayout root = (FrameLayout) vlcControls.getParent();
                final TextView t = makeTitle(a, title, d);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                        Gravity.START | Gravity.TOP);
                lp.leftMargin = (int) (16 * d);
                lp.topMargin = (int) (12 * d);
                root.addView(t, lp);
                t.setVisibility(controls.getVisibility());
                controls.getViewTreeObserver().addOnGlobalLayoutListener(
                        () -> t.setVisibility(controls.getVisibility()));
                return;
            }

            // Reproductor media3 (AceStream/Telegram): en la barra superior de los controles.
            int id = a.getResources().getIdentifier("exo_top_controls", "id", pkg);
            View top = id == 0 ? null : a.findViewById(id);
            if (!(top instanceof ViewGroup)) return;
            ViewGroup bar = (ViewGroup) top;
            TextView t = makeTitle(a, title, d);
            bar.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            if (bar instanceof LinearLayout) {
                ((LinearLayout) bar).setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                bar.addView(t, 0, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
            } else {
                bar.addView(t, 0, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                        ViewGroup.LayoutParams.MATCH_PARENT, Gravity.START | Gravity.CENTER_VERTICAL));
            }
        } catch (Throwable ignored) {
            // si no se puede mostrar, el reproductor sigue igual
        }
    }

    private static TextView makeTitle(Activity a, String title, float d) {
        TextView t = new TextView(a);
        t.setText(title.trim());
        t.setTextSize(SIZE_SP);
        t.setTextColor(0xFFFFFFFF);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        t.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        t.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
        t.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        t.setPadding((int) (16 * d), 0, (int) (16 * d), 0);
        return t;
    }
}
