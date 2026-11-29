.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/HomeScreen$Home;

.field public final synthetic f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$34;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$34;->f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$34;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home$34;->f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    invoke-virtual {v0, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$listCard$21$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/view/View;)Z

    move-result p0

    return p0
.end method
