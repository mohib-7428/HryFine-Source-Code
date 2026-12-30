.class public final Lcom/five_corp/ad/internal/layouter/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/layouter/c;


# instance fields
.field public final a:Landroid/widget/FrameLayout;

.field public final b:Landroid/app/Activity;

.field public final c:Lcom/five_corp/ad/internal/layouter/e;

.field public final d:Lcom/five_corp/ad/internal/y;

.field public final e:Lcom/five_corp/ad/internal/cache/f;

.field public final f:Ljava/util/HashSet;

.field public final g:Lcom/five_corp/ad/internal/view/l;

.field public h:Landroid/widget/ImageView;

.field public final i:Lcom/five_corp/ad/internal/fullscreen/c;

.field public final j:Lcom/five_corp/ad/internal/hub/ad_instance/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/five_corp/ad/internal/layouter/f;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/five_corp/ad/internal/view/m;Landroid/app/Activity;Lcom/five_corp/ad/internal/y;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/layouter/e;Lcom/five_corp/ad/internal/fullscreen/c;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/layouter/i;)V
    .locals 16

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p4

    move-object/from16 v14, p6

    move-object/from16 v0, p7

    .line 1
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, v10, Lcom/five_corp/ad/internal/layouter/f;->f:Ljava/util/HashSet;

    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v12}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v15, v10, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    iput-object v12, v10, Lcom/five_corp/ad/internal/layouter/f;->b:Landroid/app/Activity;

    iput-object v0, v10, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    move-object/from16 v1, p3

    iput-object v1, v10, Lcom/five_corp/ad/internal/layouter/f;->d:Lcom/five_corp/ad/internal/y;

    move-object/from16 v1, p8

    iput-object v1, v10, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    new-instance v9, Lcom/five_corp/ad/internal/view/l;

    iget-object v8, v0, Lcom/five_corp/ad/internal/layouter/e;->d:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    const/4 v6, 0x0

    move-object v0, v9

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p0

    move-object/from16 v5, p6

    move-object/from16 v7, p9

    move-object v11, v9

    move-object/from16 v9, p10

    invoke-direct/range {v0 .. v9}, Lcom/five_corp/ad/internal/view/l;-><init>(Landroid/content/Context;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/layouter/c;Lcom/five_corp/ad/internal/context/h;Ljava/lang/String;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/layouter/i;)V

    iput-object v11, v10, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v10, Lcom/five_corp/ad/internal/layouter/f;->h:Landroid/widget/ImageView;

    iget-object v0, v14, Lcom/five_corp/ad/internal/context/h;->g:Lcom/five_corp/ad/internal/cache/f;

    iput-object v0, v10, Lcom/five_corp/ad/internal/layouter/f;->e:Lcom/five_corp/ad/internal/cache/f;

    iput-object v13, v10, Lcom/five_corp/ad/internal/layouter/f;->j:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v1, v14, Lcom/five_corp/ad/internal/context/h;->b:Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v1, v2, v13}, Lcom/five_corp/ad/internal/layouter/k;->a(Ljava/lang/String;Landroid/content/res/Resources;Lcom/five_corp/ad/internal/hub/ad_instance/e;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v12}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(II)Landroid/widget/FrameLayout$LayoutParams;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->g:Lcom/five_corp/ad/internal/view/l;

    invoke-virtual {v0}, Lcom/five_corp/ad/internal/view/l;->getCustomLayoutConfig()Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object p1

    :cond_0
    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->b:I

    mul-int/2addr v1, p1

    iget v2, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->a:I

    mul-int/2addr v2, p2

    const/16 v3, 0x11

    if-ge v1, v2, :cond_1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->b:I

    mul-int/2addr v1, p1

    iget v0, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->a:I

    div-int/2addr v1, v0

    invoke-direct {p2, p1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    return-object p2

    :cond_1
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->a:I

    mul-int/2addr v1, p2

    iget v0, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->b:I

    div-int/2addr v1, v0

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    return-object p1
.end method

.method public final a()V
    .locals 3

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    iget-object v1, p0, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object v1, v1, Lcom/five_corp/ad/internal/layouter/e;->a:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 3
    iget-object v2, v0, Lcom/five_corp/ad/internal/fullscreen/c;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v0, v0, Lcom/five_corp/ad/internal/fullscreen/c;->i:Lcom/five_corp/ad/f;

    .line 5
    iget-object v2, v0, Lcom/five_corp/ad/f;->w:Lcom/five_corp/ad/internal/fullscreen/c;

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {v0}, Lcom/five_corp/ad/f;->m()V

    if-eqz v1, :cond_0

    .line 7
    iget-object v1, v0, Lcom/five_corp/ad/f;->d:Landroid/os/Handler;

    new-instance v2, Lcom/five_corp/ad/c;

    invoke-direct {v2, v0}, Lcom/five_corp/ad/c;-><init>(Lcom/five_corp/ad/f;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final a(I)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->f:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lcom/five_corp/ad/internal/view/H;->a(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->f:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object v0, v0, Lcom/five_corp/ad/internal/layouter/e;->b:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lcom/five_corp/ad/internal/layouter/f;->b:Landroid/app/Activity;

    iget-object v2, p0, Lcom/five_corp/ad/internal/layouter/f;->e:Lcom/five_corp/ad/internal/cache/f;

    iget-object v3, v0, Lcom/five_corp/ad/internal/ad/fullscreen/e;->c:Lcom/five_corp/ad/internal/ad/fullscreen/a;

    .line 12
    iget v4, v3, Lcom/five_corp/ad/internal/ad/fullscreen/a;->a:I

    invoke-static {v4}, Lcom/five_corp/ad/e;->a(I)I

    move-result v4

    const/16 v5, 0x11

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v6, :cond_1

    goto :goto_1

    :cond_1
    iget-object v3, v3, Lcom/five_corp/ad/internal/ad/fullscreen/a;->c:Lcom/five_corp/ad/internal/ad/h;

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2, v1, v3}, Lcom/five_corp/ad/internal/cache/f;->a(Landroid/content/Context;Lcom/five_corp/ad/internal/ad/h;)Lcom/five_corp/ad/internal/cache/b;

    move-result-object v1

    goto :goto_2

    :cond_3
    iget-object v2, v3, Lcom/five_corp/ad/internal/ad/fullscreen/a;->b:Lcom/five_corp/ad/internal/ad/fullscreen/d;

    if-nez v2, :cond_4

    :goto_1
    const/4 v1, 0x0

    goto :goto_2

    .line 13
    :cond_4
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v1, v2, Lcom/five_corp/ad/internal/ad/fullscreen/d;->b:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v2, Lcom/five_corp/ad/internal/ad/fullscreen/d;->c:Ljava/lang/String;

    invoke-static {v1}, Lcom/five_corp/ad/internal/view/H;->a(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v4, v2, Lcom/five_corp/ad/internal/ad/fullscreen/d;->a:Ljava/lang/String;

    invoke-static {v4}, Lcom/five_corp/ad/internal/view/H;->a(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v2, v2, Lcom/five_corp/ad/internal/ad/fullscreen/d;->c:Ljava/lang/String;

    invoke-static {v2}, Lcom/five_corp/ad/internal/view/H;->a(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-static {v3, v1}, Lcom/five_corp/ad/internal/view/H;->a(Landroid/widget/TextView;Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    move-object v1, v3

    :goto_2
    if-eqz v1, :cond_6

    .line 14
    new-instance v2, Lcom/five_corp/ad/internal/layouter/f$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/five_corp/ad/internal/layouter/f$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/internal/layouter/f;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lcom/five_corp/ad/internal/ad/fullscreen/e;->b:Lcom/five_corp/ad/internal/ad/fullscreen/c;

    iget v0, v0, Lcom/five_corp/ad/internal/ad/fullscreen/e;->a:I

    .line 15
    iget-object v3, p0, Lcom/five_corp/ad/internal/layouter/f;->d:Lcom/five_corp/ad/internal/y;

    .line 16
    iget-object v3, v3, Lcom/five_corp/ad/internal/y;->a:Landroid/content/Context;

    .line 17
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v6, :cond_5

    int-to-double v3, p1

    .line 18
    iget-wide v6, v2, Lcom/five_corp/ad/internal/ad/fullscreen/c;->a:D

    mul-double/2addr v3, v6

    double-to-int p1, v3

    int-to-double v3, p1

    iget-wide v6, v2, Lcom/five_corp/ad/internal/ad/fullscreen/c;->b:D

    goto :goto_3

    :cond_5
    int-to-double v3, p1

    iget-wide v6, v2, Lcom/five_corp/ad/internal/ad/fullscreen/c;->c:D

    mul-double/2addr v3, v6

    double-to-int p1, v3

    int-to-double v3, p1

    iget-wide v6, v2, Lcom/five_corp/ad/internal/ad/fullscreen/c;->d:D

    :goto_3
    mul-double/2addr v3, v6

    double-to-int v2, v3

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, p1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 19
    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_5

    :pswitch_0
    const/16 p1, 0x51

    goto :goto_4

    :pswitch_1
    const/16 p1, 0x15

    goto :goto_4

    :pswitch_2
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_5

    :pswitch_3
    const/16 p1, 0x13

    goto :goto_4

    :pswitch_4
    const/16 p1, 0x31

    goto :goto_4

    :pswitch_5
    const/16 p1, 0x55

    goto :goto_4

    :pswitch_6
    const/16 p1, 0x53

    goto :goto_4

    :pswitch_7
    const/16 p1, 0x35

    goto :goto_4

    :pswitch_8
    const/16 p1, 0x33

    :goto_4
    iput p1, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 20
    :goto_5
    iget-object p1, p0, Lcom/five_corp/ad/internal/layouter/f;->f:Ljava/util/HashSet;

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/five_corp/ad/internal/layouter/f;->a:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final synthetic a(Landroid/view/View;)V
    .locals 1

    .line 2
    :try_start_0
    iget-object p1, p0, Lcom/five_corp/ad/internal/layouter/f;->j:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-virtual {p1}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->j:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-static {p1}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/Throwable;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/l;)V
    .locals 2

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    .line 8
    iget-object v0, v0, Lcom/five_corp/ad/internal/fullscreen/c;->i:Lcom/five_corp/ad/f;

    .line 9
    iget-object v1, v0, Lcom/five_corp/ad/f;->h:Lcom/five_corp/ad/internal/view/u;

    .line 10
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/view/u;->getCurrentPositionMs()I

    move-result v1

    .line 11
    invoke-virtual {v0, v1, p1}, Lcom/five_corp/ad/f;->a(ILcom/five_corp/ad/internal/l;)V

    return-void
.end method

.method public final c()V
    .locals 1

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/fullscreen/c;->i:Lcom/five_corp/ad/f;

    .line 2
    invoke-virtual {v0}, Lcom/five_corp/ad/f;->i()V

    return-void
.end method

.method public final d()V
    .locals 5

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    .line 1
    iget-object v1, v0, Lcom/five_corp/ad/internal/fullscreen/c;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, v0, Lcom/five_corp/ad/internal/fullscreen/c;->i:Lcom/five_corp/ad/f;

    .line 3
    iget-object v1, v0, Lcom/five_corp/ad/f;->w:Lcom/five_corp/ad/internal/fullscreen/c;

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/fullscreen/c;->c()V

    .line 5
    iget-object v1, v0, Lcom/five_corp/ad/f;->h:Lcom/five_corp/ad/internal/view/u;

    invoke-virtual {v1}, Lcom/five_corp/ad/internal/view/u;->getCurrentPositionMs()I

    move-result v1

    .line 6
    iget-object v2, v0, Lcom/five_corp/ad/f;->h:Lcom/five_corp/ad/internal/view/u;

    invoke-virtual {v2}, Lcom/five_corp/ad/internal/view/u;->e()V

    iget-object v2, v0, Lcom/five_corp/ad/f;->o:Lcom/five_corp/ad/internal/q;

    int-to-long v3, v1

    iget-wide v0, v0, Lcom/five_corp/ad/f;->u:D

    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/five_corp/ad/internal/q;->p(JD)V

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 4

    iget-object v0, p0, Lcom/five_corp/ad/internal/layouter/f;->i:Lcom/five_corp/ad/internal/fullscreen/c;

    iget-object v1, p0, Lcom/five_corp/ad/internal/layouter/f;->c:Lcom/five_corp/ad/internal/layouter/e;

    iget-object v1, v1, Lcom/five_corp/ad/internal/layouter/e;->a:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 1
    iget-object v2, v0, Lcom/five_corp/ad/internal/fullscreen/c;->f:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    .line 2
    const-string v3, "PLAY_IN_FULLSCREEN feature is currently not supported (ResizableFullScreen)."

    invoke-static {v3}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/String;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    iget-object v2, v0, Lcom/five_corp/ad/internal/fullscreen/c;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v0, v0, Lcom/five_corp/ad/internal/fullscreen/c;->i:Lcom/five_corp/ad/f;

    .line 3
    iget-object v2, v0, Lcom/five_corp/ad/f;->w:Lcom/five_corp/ad/internal/fullscreen/c;

    if-eqz v2, :cond_0

    .line 4
    invoke-virtual {v0}, Lcom/five_corp/ad/f;->m()V

    if-eqz v1, :cond_0

    .line 5
    iget-object v1, v0, Lcom/five_corp/ad/f;->d:Landroid/os/Handler;

    new-instance v2, Lcom/five_corp/ad/c;

    invoke-direct {v2, v0}, Lcom/five_corp/ad/c;-><init>(Lcom/five_corp/ad/f;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
