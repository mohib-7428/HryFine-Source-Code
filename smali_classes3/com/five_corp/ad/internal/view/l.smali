.class public final Lcom/five_corp/ad/internal/view/l;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/viewability/a;

.field public final b:Lcom/five_corp/ad/internal/layouter/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/layouter/c;Lcom/five_corp/ad/internal/context/h;Ljava/lang/String;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/layouter/i;)V
    .locals 13

    move-object v11, p0

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, p7

    iput-object v8, v11, Lcom/five_corp/ad/internal/view/l;->a:Lcom/five_corp/ad/internal/viewability/a;

    new-instance v12, Lcom/five_corp/ad/internal/layouter/d;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/five_corp/ad/internal/layouter/d;-><init>(Lcom/five_corp/ad/internal/view/l;Landroid/content/Context;Lcom/five_corp/ad/internal/hub/ad_instance/e;Lcom/five_corp/ad/internal/view/u;Lcom/five_corp/ad/internal/layouter/c;Lcom/five_corp/ad/internal/context/h;Ljava/lang/String;Lcom/five_corp/ad/internal/viewability/a;Lcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/layouter/i;)V

    iput-object v12, v11, Lcom/five_corp/ad/internal/view/l;->b:Lcom/five_corp/ad/internal/layouter/d;

    return-void
.end method


# virtual methods
.method public getCustomLayoutConfig()Lcom/five_corp/ad/internal/ad/custom_layout/c;
    .locals 1

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/l;->b:Lcom/five_corp/ad/internal/layouter/d;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/layouter/d;->f:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    return-object v0
.end method

.method public final onMeasure(II)V
    .locals 3

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/l;->b:Lcom/five_corp/ad/internal/layouter/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    :try_start_0
    iget v1, v0, Lcom/five_corp/ad/internal/layouter/d;->h:I

    if-ne v1, p1, :cond_0

    iget v1, v0, Lcom/five_corp/ad/internal/layouter/d;->i:I

    if-eq v1, p2, :cond_1

    :cond_0
    iput p1, v0, Lcom/five_corp/ad/internal/layouter/d;->h:I

    iput p2, v0, Lcom/five_corp/ad/internal/layouter/d;->i:I

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/five_corp/ad/internal/layouter/d;->a(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v0, v0, Lcom/five_corp/ad/internal/layouter/d;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-static {v1}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/Throwable;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    .line 2
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 2

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/l;->a:Lcom/five_corp/ad/internal/viewability/a;

    .line 1
    iget-object v1, v0, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    .line 2
    monitor-enter v1

    :try_start_0
    iput-boolean p1, v0, Lcom/five_corp/ad/internal/viewability/a;->h:Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
