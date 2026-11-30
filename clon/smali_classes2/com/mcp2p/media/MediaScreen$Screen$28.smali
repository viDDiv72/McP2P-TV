.class public final synthetic Lcom/mcp2p/media/MediaScreen$Screen$28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/media/MediaScreen$Screen;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/media/MediaScreen$Screen;ILjava/util/List;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$0:Lcom/mcp2p/media/MediaScreen$Screen;

    iput p2, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$1:I

    iput-object p3, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$2:Ljava/util/List;

    iput p4, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$3:I

    iput-object p5, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$0:Lcom/mcp2p/media/MediaScreen$Screen;

    iget v1, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$1:I

    iget-object v2, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$2:Ljava/util/List;

    iget v3, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$3:I

    iget-object p0, p0, Lcom/mcp2p/media/MediaScreen$Screen$28;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/mcp2p/media/MediaScreen$Screen;->lambda$loadMore$5$com-mcp2p-media-MediaScreen$Screen(ILjava/util/List;ILjava/lang/String;)V

    return-void
.end method
