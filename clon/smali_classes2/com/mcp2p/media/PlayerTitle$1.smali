.class public final synthetic Lcom/mcp2p/media/PlayerTitle$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/media/PlayerTitle$1;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mcp2p/media/PlayerTitle$1;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/media/PlayerTitle$1;->f$0:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/mcp2p/media/PlayerTitle$1;->f$1:Landroid/view/View;

    invoke-static {v0, p0}, Lcom/mcp2p/media/PlayerTitle;->lambda$attach$1(Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
