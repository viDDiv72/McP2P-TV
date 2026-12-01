.class public final Lcom/mcp2p/media/PlayerTitle;
.super Ljava/lang/Object;
.source "PlayerTitle.java"


# static fields
.field static final SIZE_SP:F = 40.0f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 14

    .line 23
    const-string v0, "id"

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "com.mcp2p.app.extra.TITLE"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_7

    .line 24
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 25
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 26
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 29
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "vlc_controls"

    invoke-virtual {v5, v6, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_2

    move-object v5, v2

    goto :goto_1

    .line 30
    :cond_2
    invoke-virtual {p0, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    :goto_1
    const/high16 v6, 0x41400000    # 12.0f

    const/high16 v7, 0x41800000    # 16.0f

    const v8, 0x800035

    const/4 v9, -0x2

    if-eqz v5, :cond_3

    .line 31
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v10, v10, Landroid/widget/FrameLayout;

    if-eqz v10, :cond_3

    .line 33
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    check-cast v10, Landroid/widget/FrameLayout;

    .line 34
    invoke-static {p0, v1, v3}, Lcom/mcp2p/media/PlayerTitle;->makeTitle(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v11

    .line 35
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v9, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    mul-float v13, v3, v7

    float-to-int v13, v13

    .line 38
    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    mul-float v13, v3, v6

    float-to-int v13, v13

    .line 39
    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 40
    invoke-virtual {v10, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    invoke-virtual {v5}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v10

    new-instance v12, Lcom/mcp2p/media/PlayerTitle$0;

    invoke-direct {v12, v11, v5}, Lcom/mcp2p/media/PlayerTitle$0;-><init>(Landroid/widget/TextView;Landroid/view/View;)V

    invoke-virtual {v10, v12}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 49
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v10, "exo_bottom_bar"

    invoke-virtual {v5, v10, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 50
    :cond_4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    :goto_2
    if-eqz v2, :cond_7

    .line 51
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_5

    goto :goto_3

    .line 52
    :cond_5
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 53
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/FrameLayout;

    if-nez v2, :cond_6

    goto :goto_3

    .line 54
    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 55
    invoke-static {p0, v1, v3}, Lcom/mcp2p/media/PlayerTitle;->makeTitle(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p0

    .line 56
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v9, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    mul-float/2addr v7, v3

    float-to-int v4, v7

    .line 59
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    mul-float/2addr v3, v6

    float-to-int v3, v3

    .line 60
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 61
    invoke-virtual {v2, p0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 63
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/media/PlayerTitle$1;

    invoke-direct {v2, p0, v0}, Lcom/mcp2p/media/PlayerTitle$1;-><init>(Landroid/widget/TextView;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    :goto_3
    return-void
.end method

.method static synthetic lambda$attach$0(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$attach$1(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static makeTitle(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 72
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x42200000    # 40.0f

    .line 73
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, -0x1

    .line 74
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x1

    .line 75
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 76
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const p0, 0x800015

    .line 77
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p0, 0x6

    .line 78
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/4 p0, 0x0

    .line 79
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutDirection(I)V

    const/high16 p1, 0x41800000    # 16.0f

    mul-float/2addr p2, p1

    float-to-int p1, p2

    .line 80
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method
