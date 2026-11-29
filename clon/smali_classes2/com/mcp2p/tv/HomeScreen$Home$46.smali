.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/HomeScreen$Home;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/HomeScreen$Home;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$46;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iput p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$46;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$46;->f$0:Lcom/mcp2p/tv/HomeScreen$Home;

    iget p0, p0, Lcom/mcp2p/tv/HomeScreen$Home$46;->f$1:I

    invoke-virtual {v0, p0}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$reload$47$com-mcp2p-tv-HomeScreen$Home(I)V

    return-void
.end method
