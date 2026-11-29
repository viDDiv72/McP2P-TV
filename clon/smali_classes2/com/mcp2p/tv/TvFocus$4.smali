.class public final synthetic Lcom/mcp2p/tv/TvFocus$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnCapturedPointerListener;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/TvFocus$State;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/TvFocus$State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/TvFocus$4;->f$0:Lcom/mcp2p/tv/TvFocus$State;

    return-void
.end method


# virtual methods
.method public final onCapturedPointer(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mcp2p/tv/TvFocus$4;->f$0:Lcom/mcp2p/tv/TvFocus$State;

    invoke-static {p0, p1, p2}, Lcom/mcp2p/tv/TvFocus;->lambda$capturePointer$4(Lcom/mcp2p/tv/TvFocus$State;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
