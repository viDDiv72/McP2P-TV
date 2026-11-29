.class public final synthetic Lcom/mcp2p/dlna/DlnaRenderer$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/dlna/DlnaRenderer;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/dlna/DlnaRenderer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/dlna/DlnaRenderer$0;->f$0:Lcom/mcp2p/dlna/DlnaRenderer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mcp2p/dlna/DlnaRenderer$0;->f$0:Lcom/mcp2p/dlna/DlnaRenderer;

    invoke-virtual {p0}, Lcom/mcp2p/dlna/DlnaRenderer;->lambda$stopPlayer$6$com-mcp2p-dlna-DlnaRenderer()V

    return-void
.end method
