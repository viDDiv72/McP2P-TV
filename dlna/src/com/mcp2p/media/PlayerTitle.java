package com.mcp2p.media;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Muestra el nombre de la película arriba a la derecha del reproductor (junto a sus botones), junto a los controles
 * (aparece y se oculta con ellos). Funciona en el reproductor de AceStream/Telegram (media3) y en el de
 * la Mediateca (VLC). Lo llama PlayerActivity tras crear su vista.
 */
public final class PlayerTitle {
    static final float SIZE_SP = 40f;

    private PlayerTitle() {}

    public static void attach(final Activity a) {
        try {
            String title = a.getIntent() == null ? null : a.getIntent().getStringExtra("com.mcp2p.app.extra.TITLE");
            if (title == null || title.trim().isEmpty()) return;
            float d = a.getResources().getDisplayMetrics().density;
            String pkg = a.getPackageName();

            // Reproductor VLC (Mediateca): el título va arriba a la derecha y sigue a los controles.
            int vlcId = a.getResources().getIdentifier("vlc_controls", "id", pkg);
            View vlcControls = vlcId == 0 ? null : a.findViewById(vlcId);
            if (vlcControls != null && vlcControls.getParent() instanceof FrameLayout) {
                final View controls = vlcControls;
                FrameLayout root = (FrameLayout) vlcControls.getParent();
                final TextView t = makeTitle(a, title, d);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                        Gravity.END | Gravity.TOP);
                lp.rightMargin = (int) (16 * d);
                lp.topMargin = (int) (12 * d);
                root.addView(t, lp);
                t.setVisibility(controls.getVisibility());
                controls.getViewTreeObserver().addOnGlobalLayoutListener(
                        () -> t.setVisibility(controls.getVisibility()));
            }

            // Reproductor media3 (AceStream/Telegram): overlay sobre el PlayerView, arriba a la derecha.
            // Los controles de media3 (exo_top_controls) no se pintan en este reproductor, así que el
            // título va directamente sobre el PlayerView y sigue la visibilidad de los controles.
            int bottomId = a.getResources().getIdentifier("exo_bottom_bar", "id", pkg);
            View bottom = bottomId == 0 ? null : a.findViewById(bottomId);
            if (bottom == null || !(bottom.getParent() instanceof View)) return;
            final View controller = (View) bottom.getParent();          // PlayerControlView (se oculta con los controles)
            if (!(controller.getParent() instanceof FrameLayout)) return;
            FrameLayout root = (FrameLayout) controller.getParent();    // PlayerView
            final TextView t = makeTitle(a, title, d);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.END | Gravity.TOP);
            lp.rightMargin = (int) (16 * d);
            lp.topMargin = (int) (12 * d);
            root.addView(t, lp);
            t.setVisibility(controller.getVisibility());
            controller.getViewTreeObserver().addOnGlobalLayoutListener(
                    () -> t.setVisibility(controller.getVisibility()));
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
        t.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        t.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_END);
        t.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        t.setPadding((int) (16 * d), 0, (int) (16 * d), 0);
        return t;
    }
}
