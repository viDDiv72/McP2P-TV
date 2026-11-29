.class final Lcom/mcp2p/tv/HomeScreen$Home;
.super Ljava/lang/Object;
.source "HomeScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mcp2p/tv/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Home"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field content:Landroid/widget/LinearLayout;

.field final d:F

.field data:Lcom/mcp2p/tv/HomeScreen$Data;

.field favsHeader:Landroid/widget/TextView;

.field favsRow:Landroid/widget/LinearLayout;

.field generation:I

.field greet:Landroid/widget/TextView;

.field final io:Ljava/util/concurrent/ExecutorService;

.field listsHeader:Landroid/widget/TextView;

.field listsRow:Landroid/widget/LinearLayout;

.field openRow:Landroid/widget/LinearLayout;

.field pendingFocus:Ljava/lang/String;

.field root:Landroid/widget/FrameLayout;

.field tvLoop:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 809
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 801
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    .line 807
    const-string v0, "id"

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 810
    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    .line 811
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->d:F

    return-void
.end method

.method static synthetic lambda$favCard$24(Landroid/widget/ImageView;Landroid/graphics/drawable/GradientDrawable;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1309
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    const p0, -0xe4e1cf

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$nav$13(Landroid/widget/ImageView;ZLandroid/widget/TextView;Landroid/view/View;Z)V
    .locals 2

    const p3, -0xa29d86

    const v0, -0x110f08

    if-nez p4, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v0

    .line 997
    :goto_1
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    if-nez p4, :cond_2

    if-eqz p1, :cond_3

    :cond_2
    move p3, v0

    .line 998
    :cond_3
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method static synthetic lambda$ownFocus$48(FLandroid/view/View;Z)V
    .locals 2

    .line 1694
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    move v1, p0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move p0, v0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0x78

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static synthetic lambda$showIdDialog$41(Landroid/widget/EditText;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1566
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1567
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method static synthetic lambda$showIdDialog$43(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 p1, 0x2

    const/4 v0, 0x1

    if-eq p2, p1, :cond_1

    const/4 p1, 0x6

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 1600
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 1601
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v0
.end method

.method static synthetic lambda$showIdDialog$44(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1606
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showIdDialog$45(Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p2, -0x1

    .line 1606
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    new-instance p2, Lcom/mcp2p/tv/HomeScreen$Home$1;

    invoke-direct {p2, p1}, Lcom/mcp2p/tv/HomeScreen$Home$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$showPickDialog$30([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    .line 1456
    aput-boolean p3, p0, p2

    return-void
.end method


# virtual methods
.method action(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    const/16 v3, 0x42

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p4

    .line 1155
    invoke-virtual/range {v0 .. v5}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    const/4 p1, 0x0

    .line 1156
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p4, 0x10

    .line 1157
    invoke-virtual {p0, p4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 p4, 0x41800000    # 16.0f

    .line 1158
    invoke-virtual {v0, p4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p4

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    invoke-virtual {p0, p4, p1, v2, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1159
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const/high16 p4, 0x41880000    # 17.0f

    const v2, -0x56431a

    .line 1160
    invoke-virtual {v0, p2, p4, v2, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/16 p4, 0x11

    .line 1161
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1162
    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0x247d6bff

    .line 1163
    invoke-virtual {p4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1164
    invoke-virtual {v0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1165
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1166
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-virtual {v0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    invoke-direct {p4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1167
    invoke-virtual {v0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    iput v2, p4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1168
    invoke-virtual {p0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p2, -0x110f08

    const/4 p4, 0x1

    .line 1169
    invoke-virtual {v0, p3, v1, p2, p4}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 1170
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1171
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1172
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p3, p1, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method addList(I)V
    .locals 2

    .line 1350
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 1351
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "Ya tienes 4 listas en el Inicio: quita una (MEN\u00da sobre la lista) para a\u00f1adir otra"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1354
    :cond_0
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p0, p1}, Lcom/mcp2p/tv/HomeScreen;->importList(Landroid/app/Activity;I)V

    return-void
.end method

.method buildHint()Landroid/view/View;
    .locals 9

    .line 1038
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1039
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1040
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 1041
    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1042
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0xf4f3ec

    .line 1043
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1044
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x42080000    # 34.0f

    .line 1045
    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1046
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1047
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 1048
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v7, -0xdbd7c1

    .line 1049
    invoke-virtual {v4, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1050
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3f333333    # 0.7f

    invoke-virtual {p0, v8}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1051
    const-string v4, "OK"

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->key(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1052
    const-string v4, "Abrir"

    const/high16 v6, 0x41380000    # 11.5f

    const v7, -0xa29d86

    invoke-virtual {p0, v4, v6, v7, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1053
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->gap(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1054
    const-string v4, "MEN\u00da"

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->key(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1055
    const-string v4, "Opciones"

    invoke-virtual {p0, v4, v6, v7, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1056
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->gap(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1057
    const-string v2, "ATR\u00c1S"

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->key(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1058
    const-string v2, "Salir"

    invoke-virtual {p0, v2, v6, v7, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1059
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    invoke-direct {v1, v8, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method buildRail()Landroid/view/View;
    .locals 9

    .line 943
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 944
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 945
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xf4f3ec

    .line 946
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 947
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 948
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 949
    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v6, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "ic_mcp2p_logo"

    const-string v8, "drawable"

    invoke-virtual {v4, v7, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    .line 950
    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 951
    :cond_0
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 952
    const-string v4, "McP2P"

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 953
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 954
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42200000    # 40.0f

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 955
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 956
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$6;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$6;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "\u2302"

    const-string v4, "Inicio"

    invoke-virtual {p0, v3, v4, v1, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 958
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$7;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$7;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "\u2630"

    const-string v4, "Listas"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 959
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$8;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$8;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "\u2661"

    const-string v4, "Favoritos"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 960
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$9;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$9;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "\u25b6"

    const-string v4, "Mediateca"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 961
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$10;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$10;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "\u2708"

    const-string v4, "Telegram"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 962
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 963
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$11;

    invoke-direct {v1, p0}, Lcom/mcp2p/tv/HomeScreen$Home$11;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v2, "\u2699"

    const-string v3, "Ajustes"

    invoke-virtual {p0, v2, v3, v5, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method buildTop()Landroid/view/View;
    .locals 8

    .line 1016
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1017
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1018
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 1019
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {p0, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1020
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1021
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1022
    invoke-static {}, Lcom/mcp2p/tv/HomeScreen;->greeting()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41a80000    # 21.0f

    const v7, -0x110f08

    invoke-virtual {p0, v5, v6, v7, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->greet:Landroid/widget/TextView;

    .line 1023
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    const-string v4, "\u00bfQu\u00e9 quieres ver?"

    const/high16 v5, 0x41480000    # 12.5f

    const v6, -0x726d56

    invoke-virtual {p0, v4, v5, v6, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x40400000    # 3.0f

    .line 1025
    invoke-virtual {p0, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {v4, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1026
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1027
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1028
    new-instance v1, Landroid/widget/TextClock;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v1, p0}, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V

    .line 1029
    const-string p0, "HH:mm"

    invoke-virtual {v1, p0}, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    .line 1030
    invoke-virtual {v1, p0}, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    .line 1031
    invoke-virtual {v1, v6}, Landroid/widget/TextClock;->setTextColor(I)V

    .line 1032
    invoke-virtual {v1, v2}, Landroid/widget/TextClock;->setTextSize(F)V

    .line 1033
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;
    .locals 6

    .line 1110
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1111
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1112
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1113
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1114
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    const p1, -0xebe9db

    const v1, -0xe4e1cf

    const/16 v2, 0xe

    const/4 v3, 0x0

    .line 1115
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->states(IIIZ)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 1116
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p1

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v4, p1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1117
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p5, :cond_0

    .line 1118
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_0
    const/16 p1, 0x17c

    const/high16 p4, 0x3f800000    # 1.0f

    if-lt p2, p1, :cond_1

    move p1, p4

    goto :goto_0

    :cond_1
    const p1, 0x3f851eb8    # 1.04f

    .line 1119
    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->ownFocus(Landroid/view/View;F)V

    if-lez p2, :cond_2

    .line 1120
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p2

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_1

    .line 1121
    :cond_2
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p3

    invoke-virtual {p0, p2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p2

    invoke-direct {p1, v3, p2, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1122
    :goto_1
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1123
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method clipboard()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 1612
    :try_start_0
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v2, "clipboard"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_4

    .line 1613
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1614
    :cond_0
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1615
    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 1616
    invoke-virtual {v1, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v1, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    if-nez p0, :cond_2

    .line 1617
    const-string p0, ""

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1618
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    return-object v0

    :cond_3
    return-object p0

    :catchall_0
    :cond_4
    :goto_1
    return-object v0
.end method

.method colorFor(Ljava/lang/String;)I
    .locals 1

    const/16 p0, 0xc

    .line 1342
    new-array v0, p0, [I

    fill-array-data v0, :array_0

    if-nez p1, :cond_0

    .line 1344
    const-string p1, ""

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->floorMod(II)I

    move-result p0

    aget p0, v0, p0

    return p0

    :array_0
    .array-data 4
        -0xa4b42a
        -0x3dbef4
        -0xf08992
        -0xe2b128
        -0x62e8b3
        -0xb283f1
        -0x83c513
        -0x4bacf7
        -0xfc965f
        -0x41edc4
        -0xea7fc3
        -0x92d727
    .end array-data
.end method

.method confirmDelete(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 3

    .line 1469
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Quitar \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1470
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Se borrar\u00e1 la lista y sus "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " enlaces de este dispositivo. Los favoritos de esta lista tambi\u00e9n desaparecer\u00e1n. Puedes volver a importarla cuando quieras."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1471
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancelar"

    const/4 v2, 0x0

    .line 1473
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$48;

    invoke-direct {v1, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$48;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    .line 1474
    const-string p0, "Quitar"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1490
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method dashed()Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 1322
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1323
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 1324
    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v1, 0x3fa66666    # 1.3f

    .line 1325
    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    int-to-float p0, p0

    const v3, -0xdbd7c1

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    return-object v0
.end method

.method dashedStates()Landroid/graphics/drawable/StateListDrawable;
    .locals 4

    .line 1330
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1331
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1332
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 1333
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const v3, -0x90702a

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1334
    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v3, 0x101009c

    .line 1335
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v3, 0x10100a7

    .line 1336
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 1337
    new-array v0, v1, [I

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->dashed()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method dp(F)I
    .locals 0

    .line 815
    iget p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->d:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method favCard(Lcom/mcp2p/tv/HomeScreen$FavItem;)Landroid/view/View;
    .locals 13

    .line 1285
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fav:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->playlistId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/mcp2p/tv/HomeScreen$Home$42;

    invoke-direct {v6, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$42;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    new-instance v7, Lcom/mcp2p/tv/HomeScreen$Home$43;

    invoke-direct {v7, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$43;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    const/4 v4, 0x0

    const/16 v5, 0x64

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    const/high16 v0, 0x41000000    # 8.0f

    .line 1290
    invoke-virtual {v2, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {v2, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v1, 0x1

    .line 1291
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1292
    iget-object v3, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1293
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, v2, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1294
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1295
    iget-object v5, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->colorFor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 1296
    invoke-virtual {v2, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1297
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1298
    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 1299
    iget-object v5, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    invoke-static {v5}, Lcom/mcp2p/tv/HomeScreen;->initials(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v7, -0x1

    invoke-virtual {v2, v5, v6, v7, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x11

    .line 1300
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1301
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1302
    new-instance v8, Landroid/widget/ImageView;

    iget-object v9, v2, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v8, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1303
    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v9, 0x40800000    # 4.0f

    .line 1304
    invoke-virtual {v2, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v11

    invoke-virtual {v2, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v12

    invoke-virtual {v2, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v9

    invoke-virtual {v8, v10, v11, v12, v9}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1305
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1306
    iget-object v9, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->logo:Ljava/lang/String;

    invoke-static {v8, v9, v5}, Lcom/mcp2p/tv/HomeScreen;->loadLogo(Landroid/widget/ImageView;Ljava/lang/String;Landroid/view/View;)V

    .line 1308
    new-instance v5, Lcom/mcp2p/tv/HomeScreen$Home$44;

    invoke-direct {v5, v8, v4}, Lcom/mcp2p/tv/HomeScreen$Home$44;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v8, v5}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1311
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-virtual {v2, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1312
    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    const/high16 v3, 0x41380000    # 11.5f

    const v4, -0x110f08

    invoke-virtual {v2, p1, v3, v4, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1313
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1314
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1315
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    .line 1316
    invoke-virtual {v2, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1317
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method favOptions(Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 3

    .line 1509
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    .line 1510
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Reproducir"

    const-string v2, "Quitar de favoritos"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$49;

    invoke-direct {v2, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$49;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    .line 1511
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancelar"

    const/4 v0, 0x0

    .line 1528
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1529
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method fillOpenRow()V
    .locals 7

    .line 1128
    new-instance v4, Lcom/mcp2p/tv/HomeScreen$Home$29;

    invoke-direct {v4, p0}, Lcom/mcp2p/tv/HomeScreen$Home$29;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const/4 v5, 0x0

    const-string v1, "id"

    const/16 v2, 0x190

    const/16 v3, 0x42

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    const/4 v1, 0x0

    .line 1129
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1130
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 1131
    invoke-virtual {v0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {p0, v2, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1132
    const-string v2, "Reproducir ID o enlace"

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1133
    const-string v2, "Reproducir"

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x110f08

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xa29d86

    .line 1134
    const-string v4, "ID AceStream, magnet o enlace\u2026"

    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1135
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1136
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 1137
    invoke-virtual {v0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3, v1, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1138
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41700000    # 15.0f

    const/4 v3, -0x1

    .line 1139
    const-string v5, "\u25b6"

    invoke-virtual {v0, v5, v2, v3, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    .line 1140
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1141
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0x90702a

    .line 1142
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1143
    invoke-virtual {v0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1144
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1145
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42280000    # 42.0f

    invoke-virtual {v0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1146
    iget-object v2, v0, Lcom/mcp2p/tv/HomeScreen$Home;->openRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1148
    iget-object p0, v0, Lcom/mcp2p/tv/HomeScreen$Home;->openRow:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$30;

    invoke-direct {v2, v0}, Lcom/mcp2p/tv/HomeScreen$Home$30;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v3, "qr"

    const-string v4, "\u2317"

    const-string v5, "Lista por QR"

    invoke-virtual {v0, v3, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->action(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1149
    new-instance p0, Lcom/mcp2p/tv/HomeScreen$Home$31;

    invoke-direct {p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home$31;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-string v2, "usb"

    const-string v3, "\u21ea"

    const-string v4, "Desde USB"

    invoke-virtual {v0, v2, v3, v4, p0}, Lcom/mcp2p/tv/HomeScreen$Home;->action(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p0

    .line 1150
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1151
    iget-object v0, v0, Lcom/mcp2p/tv/HomeScreen$Home;->openRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method focusKey(Ljava/lang/String;)V
    .locals 3

    .line 1650
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1651
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1652
    const-string v1, "list:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    const-string v1, "addlist"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    :cond_1
    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 1653
    const-string v2, "fav:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    move-object v0, p1

    goto :goto_0

    :cond_2
    move-object v0, v1

    :cond_3
    :goto_0
    if-nez v0, :cond_4

    .line 1654
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    :cond_4
    if-eqz v0, :cond_5

    .line 1656
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 1657
    iput-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    :cond_5
    :goto_1
    return-void
.end method

.method gap(I)Landroid/view/View;
    .locals 2

    .line 1077
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1078
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-direct {v1, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method header(Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;
    .locals 5

    .line 1083
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1084
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x50

    .line 1085
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1086
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0x110f08

    const/4 v3, 0x1

    const/high16 v4, 0x41700000    # 15.0f

    .line 1087
    invoke-virtual {p0, p1, v4, v2, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41380000    # 11.5f

    .line 1089
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0xa29d86

    .line 1090
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1091
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 1092
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    invoke-virtual {p2, p1, v1, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1093
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-object v0
.end method

.method isShown()Z
    .locals 0

    .line 819
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method key(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    const v0, -0x726d56

    const/4 v1, 0x0

    const/high16 v2, 0x41180000    # 9.5f

    .line 1064
    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40a00000    # 5.0f

    .line 1065
    invoke-virtual {p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1066
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0x3f4ccccd    # 0.8f

    .line 1067
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v3, -0xdbd7c1

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1068
    invoke-virtual {p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1069
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1070
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 1071
    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1072
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method synthetic lambda$buildRail$10$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 960
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "MediaLibraryActivity"

    invoke-static {p0, p1}, Lcom/mcp2p/tv/HomeScreen;->openActivity(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildRail$11$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 961
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p0}, Lcom/mcp2p/tv/HomeScreen;->openTelegram(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$buildRail$12$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 964
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "SettingsActivity"

    invoke-static {p0, p1}, Lcom/mcp2p/tv/HomeScreen;->openActivity(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildRail$7$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 957
    const-string p1, "id"

    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->focusKey(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildRail$8$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 958
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p0}, Lcom/mcp2p/tv/HomeScreen;->openListManager(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$buildRail$9$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 959
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "FavoritesActivity"

    invoke-static {p0, p1}, Lcom/mcp2p/tv/HomeScreen;->openActivity(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$confirmDelete$32$com-mcp2p-tv-HomeScreen$Home(Ljava/lang/String;)V
    .locals 2

    .line 1485
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1486
    const-string p1, "addlist"

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 1487
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method synthetic lambda$confirmDelete$33$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 3

    .line 1477
    :try_start_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v0, v1, v2}, Lcom/mcp2p/tv/HomeScreen;->deletePlaylist(Landroid/content/Context;J)V

    .line 1478
    const-string p1, "Lista quitada: ya puedes a\u00f1adir otra"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1480
    const-string v0, "Mcp2pHome"

    const-string v1, "No se pudo quitar la lista"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1481
    const-string p1, "No se ha podido quitar la lista"

    .line 1484
    :goto_0
    sget-object v0, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$32;

    invoke-direct {v1, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$32;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$confirmDelete$34$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1474
    iget-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/mcp2p/tv/HomeScreen$Home$41;

    invoke-direct {p3, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$41;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$favCard$22$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;Landroid/view/View;)V
    .locals 1

    .line 1286
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-object p2, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p2, p1, v0}, Lcom/mcp2p/tv/HomeScreen;->play(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method

.method synthetic lambda$favCard$23$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;Landroid/view/View;)Z
    .locals 0

    .line 1287
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->removeFav(Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$favOptions$37$com-mcp2p-tv-HomeScreen$Home()V
    .locals 3

    .line 1523
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v1, "Quitado de favoritos"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1524
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method synthetic lambda$favOptions$38$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 4

    .line 1518
    :try_start_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mcp2p/tv/HomeScreen;->db(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->playlistId:J

    iget-object v3, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/mcp2p/tv/HomeScreen;->isFavorite(Landroid/database/sqlite/SQLiteDatabase;JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->playlistId:J

    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/mcp2p/tv/HomeScreen;->toggleFavoriteRaw(Landroid/content/Context;JLjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1520
    const-string v0, "Mcp2pHome"

    const-string v1, "No se pudo quitar el favorito"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1522
    :cond_0
    :goto_0
    sget-object p1, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/mcp2p/tv/HomeScreen$Home$40;

    invoke-direct {v0, p0}, Lcom/mcp2p/tv/HomeScreen$Home$40;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$favOptions$39$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-nez p3, :cond_0

    .line 1513
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-object p2, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->title:Ljava/lang/String;

    const/4 p3, 0x0

    invoke-static {p0, p2, p1, p3}, Lcom/mcp2p/tv/HomeScreen;->play(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void

    .line 1516
    :cond_0
    iget-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/mcp2p/tv/HomeScreen$Home$35;

    invoke-direct {p3, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$35;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fillOpenRow$14$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 1128
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->showIdDialog()V

    return-void
.end method

.method synthetic lambda$fillOpenRow$15$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x2

    .line 1148
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->addList(I)V

    return-void
.end method

.method synthetic lambda$fillOpenRow$16$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 1149
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->addList(I)V

    return-void
.end method

.method synthetic lambda$listCard$20$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/view/View;)V
    .locals 1

    .line 1258
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide p1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/mcp2p/tv/HomeScreen;->openPlaylistFromHome(Landroid/app/Activity;JZ)V

    return-void
.end method

.method synthetic lambda$listCard$21$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/view/View;)Z
    .locals 0

    .line 1260
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->listOptions(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$listOptions$26$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    const/4 p2, 0x1

    if-nez p3, :cond_0

    .line 1376
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide v0, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {p0, v0, v1, p2}, Lcom/mcp2p/tv/HomeScreen;->openPlaylistFromHome(Landroid/app/Activity;JZ)V

    return-void

    :cond_0
    if-ne p3, p2, :cond_1

    .line 1377
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide p1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/mcp2p/tv/HomeScreen;->openPlaylistFromHome(Landroid/app/Activity;JZ)V

    return-void

    :cond_1
    const/4 p2, 0x2

    if-ne p3, p2, :cond_2

    .line 1378
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->renameList(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    return-void

    :cond_2
    const/4 p2, 0x3

    if-ne p3, p2, :cond_3

    .line 1379
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->toggleHome(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    return-void

    .line 1380
    :cond_3
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->confirmDelete(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    return-void
.end method

.method synthetic lambda$reload$46$com-mcp2p-tv-HomeScreen$Home(ILcom/mcp2p/tv/HomeScreen$Data;)V
    .locals 1

    .line 1638
    iget v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->generation:I

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1639
    :cond_0
    iput-object p2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    .line 1641
    :try_start_0
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->render()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 1643
    const-string p1, "Mcp2pHome"

    const-string p2, "Fallo al pintar el Inicio (ignorado)"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$reload$47$com-mcp2p-tv-HomeScreen$Home(I)V
    .locals 3

    .line 1632
    :try_start_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mcp2p/tv/HomeScreen;->load(Landroid/content/Context;)Lcom/mcp2p/tv/HomeScreen$Data;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1634
    const-string v1, "Mcp2pHome"

    const-string v2, "No se pudieron leer listas/favoritos"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 1637
    :goto_0
    sget-object v1, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$28;

    invoke-direct {v2, p0, p1, v0}, Lcom/mcp2p/tv/HomeScreen$Home$28;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;ILcom/mcp2p/tv/HomeScreen$Data;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$removeFav$35$com-mcp2p-tv-HomeScreen$Home()V
    .locals 3

    .line 1502
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v1, "Quitado de favoritos"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1503
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method synthetic lambda$removeFav$36$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 4

    .line 1497
    :try_start_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mcp2p/tv/HomeScreen;->db(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->playlistId:J

    iget-object v3, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/mcp2p/tv/HomeScreen;->isFavorite(Landroid/database/sqlite/SQLiteDatabase;JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->playlistId:J

    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$FavItem;->input:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/mcp2p/tv/HomeScreen;->toggleFavoriteRaw(Landroid/content/Context;JLjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1499
    const-string v0, "Mcp2pHome"

    const-string v1, "No se pudo quitar el favorito"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1501
    :cond_0
    :goto_0
    sget-object p1, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/mcp2p/tv/HomeScreen$Home$45;

    invoke-direct {v0, p0}, Lcom/mcp2p/tv/HomeScreen$Home$45;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$renameList$27$com-mcp2p-tv-HomeScreen$Home(Z)V
    .locals 2

    .line 1417
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    if-eqz p1, :cond_0

    const-string p1, "Lista renombrada"

    goto :goto_0

    :cond_0
    const-string p1, "No se ha podido renombrar"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1418
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1419
    const-string p1, "pick"

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 1420
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method synthetic lambda$renameList$28$com-mcp2p-tv-HomeScreen$Home(Ljava/lang/String;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 4

    .line 1410
    :try_start_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mcp2p/tv/HomeScreen;->db(Landroid/content/Context;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "UPDATE playlists SET name=? WHERE _id=?"

    iget-wide v2, p2, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1413
    const-string p2, "Mcp2pHome"

    const-string v0, "No se pudo renombrar la lista"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 1416
    :goto_0
    sget-object p2, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/mcp2p/tv/HomeScreen$Home$2;

    invoke-direct {v0, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$2;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$renameList$29$com-mcp2p-tv-HomeScreen$Home(Landroid/widget/EditText;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1401
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1402
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_0

    .line 1403
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "El nombre no puede estar vac\u00edo"

    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1406
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x3c

    if-le p3, v0, :cond_1

    invoke-virtual {p1, p4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1407
    :cond_1
    iget-object p3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lcom/mcp2p/tv/HomeScreen$Home$24;

    invoke-direct {p4, p0, p1, p2}, Lcom/mcp2p/tv/HomeScreen$Home$24;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Ljava/lang/String;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$render$17$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 1189
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->showAddDialog()V

    return-void
.end method

.method synthetic lambda$render$18$com-mcp2p-tv-HomeScreen$Home(Lcom/mcp2p/tv/HomeScreen$Data;Landroid/view/View;)V
    .locals 2

    .line 1211
    iget-object p2, p1, Lcom/mcp2p/tv/HomeScreen$Data;->lists:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-object p1, p1, Lcom/mcp2p/tv/HomeScreen$Data;->lists:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    iget-wide v0, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {p0, v0, v1, p2}, Lcom/mcp2p/tv/HomeScreen;->openPlaylistFromHome(Landroid/app/Activity;JZ)V

    return-void

    .line 1212
    :cond_0
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->showAddDialog()V

    return-void
.end method

.method synthetic lambda$render$19$com-mcp2p-tv-HomeScreen$Home(Ljava/lang/String;)V
    .locals 0

    .line 1250
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->focusKey(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$show$1$com-mcp2p-tv-HomeScreen$Home()V
    .locals 1

    .line 838
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    :cond_0
    return-void
.end method

.method synthetic lambda$show$2$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 0

    .line 879
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->showPickDialog()V

    return-void
.end method

.method synthetic lambda$show$3$com-mcp2p-tv-HomeScreen$Home(Z)V
    .locals 2

    .line 911
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    if-eqz p1, :cond_0

    const-string p1, "Listas actualizadas"

    goto :goto_0

    :cond_0
    const-string p1, "No se han podido actualizar las listas"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 912
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 913
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    :cond_1
    return-void
.end method

.method synthetic lambda$show$4$com-mcp2p-tv-HomeScreen$Home()V
    .locals 4

    .line 893
    const-string v0, "Mcp2pHome"

    const/4 v1, 0x1

    .line 895
    :try_start_0
    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lcom/mcp2p/tv/HomeScreen$TvOnline;->ensure(Landroid/content/Context;ZLjava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 897
    const-string v3, "No se pudo actualizar tvonline"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 900
    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/mcp2p/tv/HomeScreen$UrlLists;->run(Landroid/content/Context;Z)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 902
    const-string v3, "No se pudieron actualizar listas por URL"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x0

    .line 905
    :goto_1
    :try_start_2
    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v3, v1}, Lcom/mcp2p/tv/HomeScreen$AgendaSync;->check(Landroid/content/Context;Z)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    move v1, v2

    :goto_2
    move v2, v1

    goto :goto_3

    :catchall_2
    move-exception v1

    .line 907
    const-string v3, "No se pudo actualizar agenda"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 910
    :goto_3
    sget-object v0, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$25;

    invoke-direct {v1, p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home$25;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$show$5$com-mcp2p-tv-HomeScreen$Home(Landroid/view/View;)V
    .locals 2

    .line 891
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v0, "Actualizando todas las listas\u2026"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 892
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/mcp2p/tv/HomeScreen$Home$12;

    invoke-direct {v0, p0}, Lcom/mcp2p/tv/HomeScreen$Home$12;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$show$6$com-mcp2p-tv-HomeScreen$Home(Z)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 934
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showAddDialog$25$com-mcp2p-tv-HomeScreen$Home(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1365
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    if-nez p2, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    :goto_0
    invoke-static {p0, p1}, Lcom/mcp2p/tv/HomeScreen;->importList(Landroid/app/Activity;I)V

    return-void
.end method

.method synthetic lambda$showIdDialog$40$com-mcp2p-tv-HomeScreen$Home(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 1550
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->clipboard()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    .line 1551
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string p1, "El portapapeles est\u00e1 vac\u00edo"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1553
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1554
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method synthetic lambda$showIdDialog$42$com-mcp2p-tv-HomeScreen$Home(Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .locals 2

    .line 1589
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1590
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1591
    const-string p0, "Introduce una ID o URL"

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 1594
    :cond_1
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 1595
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/mcp2p/tv/HomeScreen;->remember(Landroid/content/Context;Ljava/lang/String;)V

    .line 1596
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-static {p0, v0, p1, p2}, Lcom/mcp2p/tv/HomeScreen;->play(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method

.method synthetic lambda$showPickDialog$31$com-mcp2p-tv-HomeScreen$Home(Ljava/util/List;[ZLandroid/content/DialogInterface;I)V
    .locals 2

    .line 1459
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    const/4 p4, 0x0

    .line 1460
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p4, v0, :cond_1

    aget-boolean v0, p2, p4

    if-nez v0, :cond_0

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    iget-wide v0, v0, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 1461
    :cond_1
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p1, p3}, Lcom/mcp2p/tv/HomeScreen;->saveHidden(Landroid/content/Context;Ljava/util/Set;)V

    .line 1462
    const-string p1, "pick"

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 1463
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method synthetic lambda$tvTick$0$com-mcp2p-tv-HomeScreen$Home()V
    .locals 1

    .line 833
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    :cond_0
    return-void
.end method

.method listCard(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)Landroid/view/View;
    .locals 9

    .line 1256
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "list:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lcom/mcp2p/tv/HomeScreen$Home$33;

    invoke-direct {v7, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$33;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    new-instance v8, Lcom/mcp2p/tv/HomeScreen$Home$34;

    invoke-direct {v8, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$34;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    const/4 v5, 0x0

    const/16 v6, 0x58

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 1263
    iget-object v0, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1265
    new-instance v0, Landroid/view/View;

    iget-object v1, v3, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1266
    sget-object v1, Lcom/mcp2p/tv/HomeScreen;->LIST_COLORS:[I

    iget-wide v4, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    sget-object v2, Lcom/mcp2p/tv/HomeScreen;->LIST_COLORS:[I

    array-length v2, v2

    int-to-long v6, v2

    rem-long/2addr v4, v6

    long-to-int v2, v4

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1267
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v3, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1268
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, v3, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1269
    iget-object v1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->source:Ljava/lang/String;

    invoke-static {v1}, Lcom/mcp2p/tv/HomeScreen;->sourceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1270
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/high16 v5, 0x41180000    # 9.5f

    const v6, -0xa29d86

    invoke-virtual {v3, v1, v5, v6, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1271
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800035

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1272
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1273
    iget-object v0, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    const/high16 v1, 0x41680000    # 14.5f

    const v4, -0x110f08

    const/4 v5, 0x1

    invoke-virtual {v3, v0, v1, v4, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1274
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1275
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1276
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "es-ES"

    invoke-static {v1}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    iget v4, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->count:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%,d"

    invoke-static {v1, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->count:I

    if-ne p1, v5, :cond_1

    const-string p1, " enlace"

    goto :goto_1

    :cond_1
    const-string p1, " enlaces"

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41380000    # 11.5f

    const v1, -0x726d56

    invoke-virtual {v3, p1, v0, v1, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40400000    # 3.0f

    .line 1279
    invoke-virtual {v3, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v0

    invoke-virtual {p1, v2, v0, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1280
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p0
.end method

.method listOptions(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 6

    .line 1371
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    .line 1372
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1374
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mcp2p/tv/HomeScreen;->hiddenLists(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    iget-wide v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Mostrar en el Inicio"

    goto :goto_0

    :cond_0
    const-string v1, "Ocultar del Inicio"

    :goto_0
    const-string v2, "Quitar lista"

    const-string v3, "Ver todos los enlaces"

    const-string v4, "Ver por categor\u00edas"

    const-string v5, "Renombrar"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$36;

    invoke-direct {v2, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$36;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    .line 1373
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancelar"

    const/4 v0, 0x0

    .line 1382
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1383
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method nav(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .line 969
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 970
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 971
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    .line 972
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 973
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 974
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 975
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 976
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0xe4e1cf

    .line 977
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 978
    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 979
    new-instance v4, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v5, 0x101009c

    .line 980
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v5, 0x10100a7

    .line 981
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    .line 982
    new-array v5, v2, [I

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 983
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 984
    invoke-virtual {v1, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 985
    invoke-static {v1}, Lcom/mcp2p/tv/TvFocus;->markOwnStyle(Landroid/view/View;)V

    .line 986
    const-string p4, "\u2302"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    const-string p1, "ic_nav_home"

    goto :goto_0

    :cond_0
    const-string p4, "\u2630"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const-string p1, "ic_nav_list"

    goto :goto_0

    .line 987
    :cond_1
    const-string p4, "\u2661"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    const-string p1, "ic_nav_heart"

    goto :goto_0

    :cond_2
    const-string p4, "\u25b6"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_3

    const-string p1, "ic_nav_play"

    goto :goto_0

    :cond_3
    const-string p4, "\u2708"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "ic_nav_telegram"

    goto :goto_0

    :cond_4
    const-string p1, "ic_nav_settings"

    .line 988
    :goto_0
    new-instance p4, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {p4, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 989
    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "drawable"

    invoke-virtual {v4, p1, v6, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p4, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, -0x110f08

    const v4, -0xa29d86

    if-eqz p3, :cond_5

    move v5, p1

    goto :goto_1

    :cond_5
    move v5, v4

    .line 990
    :goto_1
    invoke-virtual {p4, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 991
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_6

    goto :goto_2

    :cond_6
    move p1, v4

    :goto_2
    const/high16 v4, 0x41200000    # 10.0f

    .line 992
    invoke-virtual {p0, p2, v4, p1, p3}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 993
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 994
    invoke-virtual {p0, p2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p1, v2, v4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 995
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 996
    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$22;

    invoke-direct {v2, p4, p3, p1}, Lcom/mcp2p/tv/HomeScreen$Home$22;-><init>(Landroid/widget/ImageView;ZLandroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1000
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p4, 0x42400000    # 48.0f

    invoke-virtual {p0, p4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p4

    const/high16 v2, 0x42500000    # 52.0f

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    invoke-direct {p1, p4, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x40000000    # 2.0f

    if-eqz p3, :cond_7

    .line 1002
    new-instance p3, Landroid/view/View;

    iget-object p4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1003
    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x90702a

    .line 1004
    invoke-virtual {p4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1005
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p4, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1006
    invoke-virtual {p3, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1007
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, p2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p2

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const v2, 0x800013

    invoke-direct {p4, p2, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1009
    :cond_7
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42600000    # 56.0f

    invoke-virtual {p0, p3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p3

    const/4 p4, -0x1

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1010
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1011
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method ownFocus(Landroid/view/View;F)V
    .locals 0

    .line 1691
    invoke-static {p1}, Lcom/mcp2p/tv/TvFocus;->markOwnStyle(Landroid/view/View;)V

    .line 1692
    invoke-static {}, Lcom/mcp2p/tv/AppInfo;->isLowMemory()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 1693
    :cond_0
    new-instance p0, Lcom/mcp2p/tv/HomeScreen$Home$26;

    invoke-direct {p0, p2}, Lcom/mcp2p/tv/HomeScreen$Home$26;-><init>(F)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method reload()V
    .locals 3

    .line 1627
    iget v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->generation:I

    .line 1628
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->greet:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/mcp2p/tv/HomeScreen;->greeting()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1629
    :cond_0
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$46;

    invoke-direct {v2, p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home$46;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method removeFav(Lcom/mcp2p/tv/HomeScreen$FavItem;)V
    .locals 2

    .line 1495
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$3;

    invoke-direct {v1, p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$3;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$FavItem;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method renameList(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 6

    .line 1387
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1388
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1389
    iget-object v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1390
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1391
    const-string v2, "Nombre de la lista"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1392
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1393
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41b00000    # 22.0f

    .line 1394
    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1395
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1396
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-direct {v1, v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v3, "Renombrar lista"

    .line 1397
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1398
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancelar"

    const/4 v3, 0x0

    .line 1399
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$47;

    invoke-direct {v2, p0, v0, p1}, Lcom/mcp2p/tv/HomeScreen$Home$47;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Landroid/widget/EditText;Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V

    .line 1400
    const-string p0, "Guardar"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1424
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method render()V
    .locals 14

    .line 1177
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 1179
    :cond_0
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1180
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 1183
    :cond_1
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1184
    iget v1, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    const/4 v2, 0x4

    if-le v1, v2, :cond_2

    .line 1185
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    sub-int/2addr v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " m\u00e1s en Listas"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v1, ""

    .line 1186
    :goto_0
    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->listsHeader:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " de 4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1187
    iget-object v1, v0, Lcom/mcp2p/tv/HomeScreen$Data;->lists:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    iget-object v4, p0, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->listCard(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 1188
    :cond_3
    iget v1, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    const v3, -0x726d56

    const/4 v4, 0x0

    if-ge v1, v2, :cond_4

    .line 1189
    new-instance v9, Lcom/mcp2p/tv/HomeScreen$Home$37;

    invoke-direct {v9, p0}, Lcom/mcp2p/tv/HomeScreen$Home$37;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const/4 v10, 0x0

    const-string v6, "addlist"

    const/4 v7, 0x0

    const/16 v8, 0x58

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 1190
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 1191
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1192
    invoke-virtual {v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dashedStates()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1193
    const-string v1, "A\u00f1adir lista"

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1194
    const-string v1, "\uff0b  A\u00f1adir lista"

    const/high16 v6, 0x41580000    # 13.5f

    invoke-virtual {v5, v1, v6, v3, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1195
    iget-object v1, v5, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_4
    move-object v5, p0

    .line 1197
    :goto_2
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v11, 0x41400000    # 12.0f

    if-ge p0, v2, :cond_5

    .line 1198
    new-instance p0, Landroid/view/View;

    iget-object v6, v5, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {p0, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1199
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42b00000    # 88.0f

    invoke-virtual {v5, v7}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v7

    invoke-direct {v6, v4, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1200
    invoke-virtual {v5, v11}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1201
    iget-object v1, v5, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 1203
    :cond_5
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v12, 0x1

    sub-int/2addr v2, v12

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 1204
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    iput v4, p0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1207
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1208
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsHeader:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalFavs:I

    const/16 v7, 0xc

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " de 12"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1209
    iget-object p0, v0, Lcom/mcp2p/tv/HomeScreen$Data;->favs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v2, -0x2

    const/4 v13, -0x1

    if-eqz p0, :cond_6

    .line 1210
    new-instance v9, Lcom/mcp2p/tv/HomeScreen$Home$38;

    invoke-direct {v9, v5, v0}, Lcom/mcp2p/tv/HomeScreen$Home$38;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Lcom/mcp2p/tv/HomeScreen$Data;)V

    const/4 v10, 0x0

    const-string v6, "nofavs"

    const/4 v7, 0x0

    const/16 v8, 0x58

    invoke-virtual/range {v5 .. v10}, Lcom/mcp2p/tv/HomeScreen$Home;->card(Ljava/lang/String;IILandroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 1214
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v6, 0x10

    .line 1215
    invoke-virtual {p0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1216
    const-string v6, "Sin favoritos"

    invoke-virtual {p0, v6}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41600000    # 14.0f

    const v7, -0x110f08

    .line 1217
    const-string v8, "\u2661  A\u00fan no tienes favoritos"

    invoke-virtual {v5, v8, v6, v7, v12}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1218
    const-string v6, "Abre una lista y pulsa \u2661 junto a un canal para tenerlo aqu\u00ed."

    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v5, v6, v7, v3, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x40a00000    # 5.0f

    .line 1219
    invoke-virtual {v5, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v6

    invoke-virtual {v3, v4, v6, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1220
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1221
    invoke-virtual {v5}, Lcom/mcp2p/tv/HomeScreen$Home;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1222
    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1223
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    const/4 p0, 0x0

    move v3, v4

    .line 1226
    :goto_3
    iget-object v6, v0, Lcom/mcp2p/tv/HomeScreen$Data;->favs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_9

    .line 1227
    rem-int/lit8 v6, v3, 0x6

    if-nez v6, :cond_8

    .line 1228
    invoke-virtual {v5}, Lcom/mcp2p/tv/HomeScreen$Home;->row()Landroid/widget/LinearLayout;

    move-result-object p0

    .line 1229
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v3, :cond_7

    .line 1230
    invoke-virtual {v5, v11}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1231
    :cond_7
    iget-object v7, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7, p0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1233
    :cond_8
    iget-object v6, v0, Lcom/mcp2p/tv/HomeScreen$Data;->favs:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mcp2p/tv/HomeScreen$FavItem;

    invoke-virtual {v5, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->favCard(Lcom/mcp2p/tv/HomeScreen$FavItem;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_9
    if-eqz p0, :cond_b

    .line 1236
    :goto_4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v2, 0x6

    if-ge v0, v2, :cond_a

    .line 1237
    new-instance v0, Landroid/view/View;

    iget-object v2, v5, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1238
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-virtual {v5, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1239
    invoke-virtual {v5, v11}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1240
    invoke-virtual {p0, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_a
    move p0, v4

    .line 1242
    :goto_5
    iget-object v0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p0, v0, :cond_b

    .line 1243
    iget-object v0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1244
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v12

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    add-int/lit8 p0, p0, 0x1

    goto :goto_5

    .line 1248
    :cond_b
    iget-object p0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    if-eqz p0, :cond_c

    .line 1250
    iget-object v0, v5, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$39;

    invoke-direct {v1, v5, p0}, Lcom/mcp2p/tv/HomeScreen$Home$39;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_c
    :goto_6
    return-void
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 1

    .line 1099
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 1100
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1101
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1102
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    return-object v0
.end method

.method scheduleTvOnline()V
    .locals 4

    .line 826
    iget-boolean v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->tvLoop:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 827
    iput-boolean v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->tvLoop:Z

    .line 828
    sget-object v0, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$0;

    invoke-direct {v1, p0}, Lcom/mcp2p/tv/HomeScreen$Home$0;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-wide/32 v2, 0x1b7740

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method show()V
    .locals 14

    .line 838
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$13;

    invoke-direct {v1, p0}, Lcom/mcp2p/tv/HomeScreen$Home$13;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/mcp2p/tv/HomeScreen$TvOnline;->ensure(Landroid/content/Context;ZLjava/lang/Runnable;)V

    .line 839
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->scheduleTvOnline()V

    .line 840
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    const v1, -0xf4f3ec

    .line 841
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 842
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 843
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 844
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 845
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->buildRail()Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {p0, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 847
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 848
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 849
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 850
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->buildTop()Landroid/view/View;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 853
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 854
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 855
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 856
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    .line 857
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 859
    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    const/high16 v8, 0x41f00000    # 30.0f

    invoke-virtual {p0, v8}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-virtual {p0, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v9

    const/high16 v10, 0x41c00000    # 24.0f

    invoke-virtual {p0, v10}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v10

    const/high16 v11, 0x41b00000    # 22.0f

    invoke-virtual {p0, v11}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v11

    invoke-virtual {v5, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 860
    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 861
    iget-object v5, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 862
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 863
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->buildHint()Landroid/view/View;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    const-string v1, "Abrir contenido"

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->header(Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 866
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->openRow:Landroid/widget/LinearLayout;

    .line 867
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 868
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->fillOpenRow()V

    .line 870
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->listsHeader:Landroid/widget/TextView;

    .line 871
    const-string v1, "Mis listas"

    invoke-virtual {p0, v1, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->header(Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 872
    const-string v1, "\u2699 Elegir"

    const/high16 v4, 0x41380000    # 11.5f

    const v5, -0x110f08

    invoke-virtual {p0, v1, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 873
    const-string v6, "pick"

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 874
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 875
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 876
    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-virtual {p0, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v10

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v11

    invoke-virtual {p0, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v12

    invoke-virtual {v1, v8, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const v8, -0xebe9db

    const v10, -0xe4e1cf

    const/16 v11, 0xa

    .line 877
    invoke-virtual {p0, v8, v10, v11, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->states(IIIZ)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v12

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 878
    const-string v12, "Elegir qu\u00e9 listas ver en el Inicio"

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 879
    new-instance v12, Lcom/mcp2p/tv/HomeScreen$Home$14;

    invoke-direct {v12, p0}, Lcom/mcp2p/tv/HomeScreen$Home$14;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 880
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 881
    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 882
    invoke-virtual {v0, v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    const-string v1, "\u27f3 Actualizar"

    invoke-virtual {p0, v1, v4, v5, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 884
    const-string v4, "upd"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 885
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 886
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 887
    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p0, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {p0, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v6

    invoke-virtual {p0, v9}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v9

    invoke-virtual {v1, v4, v5, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 888
    invoke-virtual {p0, v8, v10, v11, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->states(IIIZ)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 889
    const-string v4, "Actualizar todas las listas"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 890
    new-instance v4, Lcom/mcp2p/tv/HomeScreen$Home$15;

    invoke-direct {v4, p0}, Lcom/mcp2p/tv/HomeScreen$Home$15;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 917
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 918
    invoke-virtual {p0, v5}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 919
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 920
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 921
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->listsRow:Landroid/widget/LinearLayout;

    .line 922
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 924
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsHeader:Landroid/widget/TextView;

    .line 925
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    const-string v4, "Favoritos"

    invoke-virtual {p0, v4, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->header(Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 926
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    .line 927
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 928
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 929
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->favsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 931
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 933
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$16;

    invoke-direct {v1, p0}, Lcom/mcp2p/tv/HomeScreen$Home$16;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 936
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    .line 937
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lcom/mcp2p/tv/HomeScreen$Home;->focusKey(Ljava/lang/String;)V

    return-void
.end method

.method showAddDialog()V
    .locals 4

    .line 1358
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/mcp2p/tv/HomeScreen$Data;->totalLists:I

    if-lt v0, v1, :cond_0

    .line 1359
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v0, "Ya tienes 4 listas en el Inicio: quita una (MEN\u00da sobre la lista) para a\u00f1adir otra"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1362
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "A\u00f1adir lista"

    .line 1363
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Desde USB o archivo M3U"

    const-string v2, "Desde una URL"

    const-string v3, "Por QR desde el m\u00f3vil"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$27;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$27;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    .line 1364
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancelar"

    const/4 v1, 0x0

    .line 1366
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1367
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method showIdDialog()V
    .locals 12

    .line 1533
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1534
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41b00000    # 22.0f

    .line 1535
    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1536
    new-instance v2, Landroid/widget/EditText;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1537
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1538
    const-string v3, "ID AceStream, magnet o URL"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 1539
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v3, 0x2

    .line 1540
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    const/16 v3, 0x11

    .line 1541
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 1542
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1544
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1545
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1546
    new-instance v8, Landroid/widget/Button;

    iget-object v9, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v8, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1547
    const-string v9, "Pegar"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1548
    invoke-virtual {v8, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1549
    new-instance v9, Lcom/mcp2p/tv/HomeScreen$Home$17;

    invoke-direct {v9, p0, v2}, Lcom/mcp2p/tv/HomeScreen$Home$17;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Landroid/widget/EditText;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1557
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1558
    iget-object v8, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v8}, Lcom/mcp2p/tv/HomeScreen;->history(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 1559
    new-instance v10, Landroid/widget/Button;

    iget-object v11, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v10, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1560
    invoke-virtual {v10, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1561
    invoke-virtual {v10, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    .line 1562
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v11, 0x435c0000    # 220.0f

    .line 1563
    invoke-virtual {p0, v11}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setMaxWidth(I)V

    .line 1564
    invoke-virtual {v10, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1565
    new-instance v11, Lcom/mcp2p/tv/HomeScreen$Home$18;

    invoke-direct {v11, v2, v9}, Lcom/mcp2p/tv/HomeScreen$Home$18;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1569
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 1571
    :cond_0
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v8, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v1, v8}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1572
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1573
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1574
    invoke-virtual {p0, v4}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1575
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1576
    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mcp2p/tv/HomeScreen;->history(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/high16 v1, 0x41400000    # 12.0f

    const v3, -0xa29d86

    .line 1577
    const-string v4, "Recientes: elige uno para rellenar la casilla"

    invoke-virtual {p0, v4, v1, v3, v6}, Lcom/mcp2p/tv/HomeScreen$Home;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v3, 0x40800000    # 4.0f

    .line 1578
    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result v3

    invoke-virtual {v1, v4, v3, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1579
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1582
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v4, 0x4

    invoke-direct {v1, v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v3, "Reproducir ID o enlace"

    .line 1583
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1584
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancelar"

    const/4 v3, 0x0

    .line 1585
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Reproducir"

    .line 1586
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1587
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1588
    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$19;

    invoke-direct {v1, p0, v2, v0}, Lcom/mcp2p/tv/HomeScreen$Home$19;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    .line 1598
    new-instance p0, Lcom/mcp2p/tv/HomeScreen$Home$20;

    invoke-direct {p0, v1}, Lcom/mcp2p/tv/HomeScreen$Home$20;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1606
    new-instance p0, Lcom/mcp2p/tv/HomeScreen$Home$21;

    invoke-direct {p0, v0, v1}, Lcom/mcp2p/tv/HomeScreen$Home$21;-><init>(Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1607
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method showPickDialog()V
    .locals 7

    .line 1442
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/mcp2p/tv/HomeScreen$Data;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1446
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->data:Lcom/mcp2p/tv/HomeScreen$Data;

    iget-object v2, v2, Lcom/mcp2p/tv/HomeScreen$Data;->all:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1447
    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/mcp2p/tv/HomeScreen;->hiddenLists(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v2

    .line 1448
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    .line 1449
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    .line 1450
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_1

    .line 1451
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    iget-object v5, v5, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->name:Ljava/lang/String;

    aput-object v5, v3, v1

    .line 1452
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;

    iget-wide v5, v5, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    aput-boolean v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1454
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const/4 v5, 0x4

    invoke-direct {v1, v2, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "Listas en el Inicio (se ven 4)"

    .line 1455
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$4;

    invoke-direct {v2, v4}, Lcom/mcp2p/tv/HomeScreen$Home$4;-><init>([Z)V

    .line 1456
    invoke-virtual {v1, v3, v4, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancelar"

    const/4 v3, 0x0

    .line 1457
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$5;

    invoke-direct {v2, p0, v0, v4}, Lcom/mcp2p/tv/HomeScreen$Home$5;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;Ljava/util/List;[Z)V

    .line 1458
    const-string p0, "Guardar"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1465
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1443
    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    const-string v0, "A\u00fan no tienes listas"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method states(IIIZ)Landroid/graphics/drawable/StateListDrawable;
    .locals 1

    .line 1675
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1676
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    .line 1677
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p4, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    .line 1678
    invoke-virtual {p0, p3}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p3

    const p4, -0xdbd7c1

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1679
    :cond_0
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-nez p2, :cond_1

    const p2, -0xe4e1cf

    .line 1680
    :cond_1
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1681
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 p1, 0x40200000    # 2.5f

    .line 1682
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    const p1, -0x90702a

    invoke-virtual {p3, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1683
    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p1, 0x101009c

    .line 1684
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const p1, 0x10100a7

    .line 1685
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 1686
    new-array p1, p1, [I

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1664
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1665
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1666
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1667
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1668
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    const/4 p1, 0x0

    .line 1669
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 1670
    invoke-virtual {p0, p1}, Lcom/mcp2p/tv/HomeScreen$Home;->dp(F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method toggleHome(Lcom/mcp2p/tv/HomeScreen$PlaylistItem;)V
    .locals 4

    .line 1429
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mcp2p/tv/HomeScreen;->hiddenLists(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 1430
    iget-wide v1, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1431
    iget-wide v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1432
    :cond_0
    iget-wide v2, p1, Lcom/mcp2p/tv/HomeScreen$PlaylistItem;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1433
    :goto_0
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/mcp2p/tv/HomeScreen;->saveHidden(Landroid/content/Context;Ljava/util/Set;)V

    .line 1434
    iget-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    if-nez v1, :cond_1

    const-string v0, "Oculta del Inicio (sigue en Listas)"

    goto :goto_1

    :cond_1
    const-string v0, "Visible en el Inicio"

    :goto_1
    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1435
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1436
    const-string p1, "pick"

    iput-object p1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->pendingFocus:Ljava/lang/String;

    .line 1437
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->reload()V

    return-void
.end method

.method tvTick()V
    .locals 4

    .line 832
    invoke-virtual {p0}, Lcom/mcp2p/tv/HomeScreen$Home;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/mcp2p/tv/HomeScreen$Home;->tvLoop:Z

    return-void

    .line 833
    :cond_0
    iget-object v0, p0, Lcom/mcp2p/tv/HomeScreen$Home;->a:Landroid/app/Activity;

    new-instance v2, Lcom/mcp2p/tv/HomeScreen$Home$23;

    invoke-direct {v2, p0}, Lcom/mcp2p/tv/HomeScreen$Home$23;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    invoke-static {v0, v1, v2}, Lcom/mcp2p/tv/HomeScreen$TvOnline;->ensure(Landroid/content/Context;ZLjava/lang/Runnable;)V

    .line 834
    sget-object v0, Lcom/mcp2p/tv/HomeScreen;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mcp2p/tv/HomeScreen$Home$0;

    invoke-direct {v1, p0}, Lcom/mcp2p/tv/HomeScreen$Home$0;-><init>(Lcom/mcp2p/tv/HomeScreen$Home;)V

    const-wide/32 v2, 0x1b7740

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
