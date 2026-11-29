.class public final synthetic Lcom/mcp2p/tv/TvFocus$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mcp2p/tv/TvFocus$State;


# direct methods
.method public synthetic constructor <init>(Lcom/mcp2p/tv/TvFocus$State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/TvFocus$0;->f$0:Lcom/mcp2p/tv/TvFocus$State;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mcp2p/tv/TvFocus$0;->f$0:Lcom/mcp2p/tv/TvFocus$State;

    invoke-static {p0}, Lcom/mcp2p/tv/TvFocus;->lambda$scheduleRecovery$6(Lcom/mcp2p/tv/TvFocus$State;)V

    return-void
.end method
