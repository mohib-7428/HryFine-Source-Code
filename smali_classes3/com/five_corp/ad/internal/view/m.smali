.class public final Lcom/five_corp/ad/internal/view/m;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/layouter/f;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/five_corp/ad/internal/view/m;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/five_corp/ad/internal/y;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/layouter/e;Lcom/five_corp/ad/internal/fullscreen/c;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/layouter/i;)V
    .locals 12

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v11, Lcom/five_corp/ad/internal/layouter/f;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/five_corp/ad/internal/layouter/f;-><init>(Lcom/five_corp/ad/internal/view/m;Landroid/app/Activity;Lcom/five_corp/ad/internal/y;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/layouter/e;Lcom/five_corp/ad/internal/fullscreen/c;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/layouter/i;)V

    move-object v0, p0

    iput-object v11, v0, Lcom/five_corp/ad/internal/view/m;->a:Lcom/five_corp/ad/internal/layouter/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/m;->a:Lcom/five_corp/ad/internal/layouter/f;

    .line 1
    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    .line 2
    iget-object v1, v1, Lcom/five_corp/ad/internal/view/l;->b:Lcom/five_corp/ad/internal/layouter/d;

    .line 3
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/layouter/d;->a()V

    .line 4
    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, v0, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object v1, v1, Lcom/five_corp/ad/internal/layouter/e;->f:Lcom/five_corp/ad/internal/ad/h;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object v1, v1, Lcom/five_corp/ad/internal/layouter/e;->e:Lcom/five_corp/ad/internal/ad/h;

    :goto_0
    const/16 v2, 0x11

    if-eqz v1, :cond_1

    iget-object v3, v0, Lcom/five_corp/ad/internal/layouter/f;->e:Lcom/five_corp/ad/internal/cache/f;

    iget-object v4, v0, Lcom/five_corp/ad/internal/layouter/f;->b:Landroid/app/Activity;

    invoke-virtual {v3, v4, v1}, Lcom/five_corp/ad/internal/cache/f;->a(Landroid/content/Context;Lcom/five_corp/ad/internal/ad/h;)Lcom/five_corp/ad/internal/cache/b;

    move-result-object v1

    iput-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->h:Landroid/widget/ImageView;

    iget-object v3, v0, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->h:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_1
    iget-object v1, v0, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    iget-object v0, v0, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/five_corp/ad/internal/view/m;->a:Lcom/five_corp/ad/internal/layouter/f;

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    :try_start_0
    iget-object p2, p1, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    invoke-virtual {p2}, Lcom/five_corp/ad/internal/view/l;->getCustomLayoutConfig()Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object p2

    if-le p4, p5, :cond_0

    .line 2
    iget-object p3, p1, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object p3, p3, Lcom/five_corp/ad/internal/layouter/e;->d:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    goto :goto_0

    :cond_0
    iget-object p3, p1, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object p3, p3, Lcom/five_corp/ad/internal/layouter/e;->c:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    :goto_0
    if-eq p2, p3, :cond_1

    .line 3
    iget-object p2, p1, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    .line 4
    iget-object p2, p2, Lcom/five_corp/ad/internal/view/l;->b:Lcom/five_corp/ad/internal/layouter/d;

    .line 5
    invoke-virtual {p2, p3}, Lcom/five_corp/ad/internal/layouter/d;->a(Lcom/five_corp/ad/internal/ad/custom_layout/c;)V

    .line 6
    :cond_1
    iget-object p2, p1, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    invoke-virtual {p1, p4, p5}, Lcom/five_corp/ad/internal/layouter/f;->a(II)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, p4}, Lcom/five_corp/ad/internal/layouter/f;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p2

    iget-object p1, p1, Lcom/five_corp/ad/internal/layouter/f;->j:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-static {p2}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/Throwable;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    :cond_2
    return-void
.end method
