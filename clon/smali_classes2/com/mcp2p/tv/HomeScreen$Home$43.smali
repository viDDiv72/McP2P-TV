.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/HomeScreen$Home;

.field public final synthetic f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$43;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$43;->f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$43;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home$43;->f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;

    invoke-virtual {v0, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$favCard$23$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;Landroid/view/View;)Z

    move-result p0

    return p0
.end method
