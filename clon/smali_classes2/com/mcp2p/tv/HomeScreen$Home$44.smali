.class public final synthetic Lcom/mcp2p/tv/HomeScreen$Home$44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;

.field public final synthetic f$1:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home$44;->f$0:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home$44;->f$1:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 11

    .line 0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home$44;->f$0:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home$44;->f$1:Landroid/graphics/drawable/GradientDrawable;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v0 .. v10}, Lcom/mcp2p/tv/HomeScreen$Home;->lambda$favCard$24(Landroid/widget/ImageView;Landroid/graphics/drawable/GradientDrawable;Landroid/view/View;IIIIIIII)V

    return-void
.end method
