.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/HomeScreen$Home;

.field public final synthetic f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$35;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$35;->f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$35;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home$35;->f$1:Lcom/mcp2p/tv/HomeScreen$FavItem;

    invoke-virtual {v0, p0}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$favOptions$37$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    return-void
.end method
