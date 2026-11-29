.class public final synthetic Lcom/mcp2p/media/MediaScreen$Screen$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/media/MediaScreen$Screen;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/media/MediaScreen$Screen;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/media/MediaScreen$Screen$3;->f$0:Lcom/mcp2p/media/MediaScreen$Screen;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mcp2p/media/MediaScreen$Screen$3;->f$0:Lcom/mcp2p/media/MediaScreen$Screen;

    invoke-virtual/range {p0 .. p5}, Lcom/mcp2p/media/MediaScreen$Screen;->lambda$buildCatalog$2$com-mcp2p-media-MediaScreen$Screen(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
