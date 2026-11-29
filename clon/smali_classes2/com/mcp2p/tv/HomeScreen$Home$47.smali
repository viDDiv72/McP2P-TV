.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/HomeScreen$Home;

.field public final synthetic f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$47;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$47;->f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$47;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home$47;->f$1:Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    invoke-virtual {v0, p0, p1, p2}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$confirmDelete$33$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/content/DialogInterface;I)V

    return-void
.end method
