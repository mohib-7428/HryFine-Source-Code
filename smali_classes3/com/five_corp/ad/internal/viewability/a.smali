.class public final Lcom/five_corp/ad/internal/viewability/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final j:[Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:D

.field public final c:Z

.field public final d:Lcom/five_corp/ad/internal/view/u;

.field public e:Landroid/view/View;

.field public final f:Ljava/util/ArrayList;

.field public final g:Ljava/lang/Object;

.field public h:Z

.field public final i:Lcom/five_corp/ad/internal/util/d;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Lcom/five_corp/ad/internal/viewability/a;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "androidx.core.view.insets.ProtectionLayout"

    aput-object v2, v0, v1

    sput-object v0, Lcom/five_corp/ad/internal/viewability/a;->j:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/view/u;)V
    .locals 3

    iget-object p2, p2, Lcom/five_corp/ad/internal/context/h;->c:Lcom/five_corp/ad/internal/context/s;

    iget-object v0, p2, Lcom/five_corp/ad/internal/context/s;->c:Lcom/five_corp/ad/internal/media_config/c;

    iget-wide v0, v0, Lcom/five_corp/ad/internal/media_config/c;->e:D

    iget-object p2, p2, Lcom/five_corp/ad/internal/context/s;->b:Lcom/five_corp/ad/internal/media_config/a;

    iget-boolean p2, p2, Lcom/five_corp/ad/internal/media_config/a;->d:Z

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/five_corp/ad/internal/viewability/a;->h:Z

    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/a;->a:Landroid/content/Context;

    iput-wide v0, p0, Lcom/five_corp/ad/internal/viewability/a;->b:D

    iput-boolean p2, p0, Lcom/five_corp/ad/internal/viewability/a;->c:Z

    .line 2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sget-object p2, Lcom/five_corp/ad/internal/viewability/a;->j:[Ljava/lang/String;

    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    :try_start_0
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3
    :cond_0
    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/a;->f:Ljava/util/ArrayList;

    new-instance p1, Lcom/five_corp/ad/internal/util/d;

    invoke-direct {p1}, Lcom/five_corp/ad/internal/util/d;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    iput-object p3, p0, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/five_corp/ad/internal/viewability/a;->e:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)Landroid/util/Pair;
    .locals 20

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v0, v1, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0, v3}, Lcom/five_corp/ad/internal/util/d;->a(Ljava/util/AbstractCollection;)V

    .line 2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v6

    if-nez v6, :cond_0

    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, v0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3

    :cond_0
    iget-object v6, v1, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    monitor-enter v6

    :try_start_1
    iget-object v7, v1, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v7, v8}, Lcom/five_corp/ad/internal/util/d;->a(Ljava/util/AbstractCollection;)V

    .line 4
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    const/4 v6, 0x0

    :goto_1
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v10, v9, Landroid/view/ViewGroup;

    if-nez v10, :cond_1

    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, v0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3

    :cond_1
    if-eqz v6, :cond_2

    move-object v5, v9

    check-cast v5, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object v10, v9

    check-cast v10, Landroid/view/View;

    invoke-virtual {v8, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    move-object v5, v10

    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    check-cast v9, Landroid/view/ViewGroup;

    const/4 v11, 0x0

    const/4 v13, 0x1

    :goto_2
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v14

    if-ge v11, v14, :cond_12

    invoke-virtual {v9, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    if-ne v14, v5, :cond_4

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto/16 :goto_8

    :cond_4
    if-eqz v13, :cond_5

    goto/16 :goto_7

    :cond_5
    invoke-virtual {v14}, Landroid/view/View;->isShown()Z

    move-result v15

    if-eqz v15, :cond_10

    invoke-virtual {v14}, Landroid/view/View;->getAlpha()F

    move-result v15

    const/16 v16, 0x0

    cmpg-float v15, v15, v16

    if-lez v15, :cond_10

    instance-of v15, v14, Landroid/view/ViewGroup;

    if-eqz v15, :cond_6

    move-object v15, v14

    check-cast v15, Landroid/view/ViewGroup;

    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v15

    if-eqz v15, :cond_10

    .line 5
    :cond_6
    invoke-virtual {v5}, Landroid/view/View;->getZ()F

    move-result v15

    invoke-virtual {v14}, Landroid/view/View;->getZ()F

    move-result v17

    cmpl-float v15, v15, v17

    if-lez v15, :cond_7

    goto/16 :goto_7

    .line 6
    :cond_7
    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v14, v15}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v17

    if-nez v17, :cond_8

    goto/16 :goto_7

    :cond_8
    invoke-static {v4, v15}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v17

    if-nez v17, :cond_9

    goto/16 :goto_7

    .line 7
    :cond_9
    new-instance v7, Lcom/five_corp/ad/internal/beacon/i;

    iget v12, v15, Landroid/graphics/Rect;->left:I

    move-object/from16 v18, v4

    iget v4, v15, Landroid/graphics/Rect;->top:I

    move-object/from16 v19, v5

    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v15

    invoke-direct {v7, v12, v4, v5, v15}, Lcom/five_corp/ad/internal/beacon/i;-><init>(IIII)V

    .line 8
    new-instance v4, Lcom/five_corp/ad/internal/beacon/j;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v7}, Lcom/five_corp/ad/internal/beacon/j;-><init>(Ljava/lang/String;Lcom/five_corp/ad/internal/beacon/i;)V

    .line 9
    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/4 v7, 0x2

    if-eqz v5, :cond_a

    goto :goto_4

    .line 10
    :cond_a
    iget-object v5, v1, Lcom/five_corp/ad/internal/viewability/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Class;

    invoke-virtual {v12, v14}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b

    goto :goto_3

    .line 11
    :cond_c
    invoke-virtual {v3, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    :goto_3
    move v5, v7

    goto :goto_5

    :cond_d
    invoke-virtual {v14}, Landroid/view/View;->getAlpha()F

    move-result v5

    cmpl-float v5, v5, v16

    if-nez v5, :cond_e

    :goto_4
    const/4 v5, 0x3

    :goto_5
    const/4 v12, 0x1

    goto :goto_6

    :cond_e
    const/4 v5, 0x1

    goto :goto_5

    :goto_6
    if-ne v5, v12, :cond_f

    .line 12
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_f
    if-ne v5, v7, :cond_11

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_10
    :goto_7
    move-object/from16 v18, v4

    move-object/from16 v19, v5

    const/4 v12, 0x1

    :cond_11
    :goto_8
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    goto/16 :goto_2

    :cond_12
    move-object v5, v10

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public final a(Landroid/view/View;Ljava/util/HashSet;)Landroid/util/Pair;
    .locals 18

    move-object/from16 v0, p2

    invoke-virtual/range {p0 .. p1}, Lcom/five_corp/ad/internal/viewability/a;->b(Landroid/view/View;)Z

    move-result v1

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    if-nez v1, :cond_0

    invoke-static {v4, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v5

    mul-int/2addr v5, v1

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v6, p1

    invoke-virtual {v6, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-static {v4, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 13
    :cond_1
    iget v7, v1, Landroid/graphics/Rect;->bottom:I

    iget v8, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v7, v8

    iget v8, v1, Landroid/graphics/Rect;->right:I

    iget v9, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v8, v9

    mul-int/2addr v8, v7

    int-to-double v7, v8

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    :goto_0
    if-eqz v6, :cond_12

    .line 14
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    if-eqz v11, :cond_10

    instance-of v12, v11, Landroid/view/ViewGroup;

    if-eqz v12, :cond_10

    invoke-virtual {v0, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    goto/16 :goto_3

    :cond_2
    check-cast v11, Landroid/view/ViewGroup;

    const/4 v12, 0x1

    const/4 v14, 0x0

    :goto_1
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v15

    if-ge v14, v15, :cond_10

    invoke-virtual {v11, v14}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    if-ne v15, v6, :cond_3

    move-wide/from16 v16, v7

    const/4 v12, 0x0

    goto/16 :goto_2

    :cond_3
    invoke-virtual {v15}, Landroid/view/View;->isShown()Z

    move-result v16

    if-eqz v16, :cond_e

    invoke-virtual {v15}, Landroid/view/View;->getAlpha()F

    move-result v13

    move-wide/from16 v16, v7

    float-to-double v7, v13

    cmpg-double v7, v7, v2

    if-lez v7, :cond_f

    instance-of v7, v15, Landroid/view/ViewGroup;

    if-eqz v7, :cond_4

    move-object v7, v15

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-eqz v7, :cond_f

    .line 15
    :cond_4
    invoke-virtual {v6}, Landroid/view/View;->getZ()F

    move-result v7

    invoke-virtual {v15}, Landroid/view/View;->getZ()F

    move-result v8

    cmpl-float v7, v7, v8

    if-gtz v7, :cond_f

    invoke-virtual {v6}, Landroid/view/View;->getZ()F

    move-result v7

    invoke-virtual {v15}, Landroid/view/View;->getZ()F

    move-result v8

    cmpl-float v7, v7, v8

    if-nez v7, :cond_5

    if-nez v12, :cond_f

    .line 16
    :cond_5
    invoke-virtual {v0, v15}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f

    move-object/from16 v7, p0

    .line 17
    iget-object v8, v7, Lcom/five_corp/ad/internal/viewability/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Class;

    invoke-virtual {v13, v15}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto/16 :goto_2

    .line 18
    :cond_7
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v15, v8}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v13

    if-nez v13, :cond_8

    goto/16 :goto_2

    .line 19
    :cond_8
    iget v13, v1, Landroid/graphics/Rect;->right:I

    iget v15, v8, Landroid/graphics/Rect;->left:I

    if-le v13, v15, :cond_f

    iget v13, v1, Landroid/graphics/Rect;->bottom:I

    iget v15, v8, Landroid/graphics/Rect;->top:I

    if-le v13, v15, :cond_f

    iget v13, v8, Landroid/graphics/Rect;->right:I

    iget v15, v1, Landroid/graphics/Rect;->left:I

    if-le v13, v15, :cond_f

    iget v13, v8, Landroid/graphics/Rect;->bottom:I

    iget v15, v1, Landroid/graphics/Rect;->top:I

    if-gt v13, v15, :cond_9

    goto/16 :goto_2

    :cond_9
    new-instance v13, Landroid/graphics/Rect;

    const/4 v15, 0x0

    invoke-direct {v13, v15, v15, v15, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v15, v1, Landroid/graphics/Rect;->left:I

    iget v2, v8, Landroid/graphics/Rect;->left:I

    if-ge v15, v2, :cond_a

    new-instance v13, Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v15, v8, Landroid/graphics/Rect;->left:I

    iget v0, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v13, v2, v3, v15, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    :cond_a
    iget v0, v8, Landroid/graphics/Rect;->right:I

    iget v2, v1, Landroid/graphics/Rect;->right:I

    if-ge v0, v2, :cond_b

    new-instance v0, Landroid/graphics/Rect;

    iget v2, v8, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v15, v1, Landroid/graphics/Rect;->right:I

    iget v7, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v2, v3, v15, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 20
    iget v2, v13, Landroid/graphics/Rect;->bottom:I

    iget v3, v13, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget v3, v13, Landroid/graphics/Rect;->right:I

    iget v7, v13, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v7

    mul-int/2addr v3, v2

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v7, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v7

    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v15, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v15

    mul-int/2addr v7, v2

    if-ge v3, v7, :cond_b

    move-object v13, v0

    .line 21
    :cond_b
    iget v0, v8, Landroid/graphics/Rect;->bottom:I

    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v2, :cond_c

    new-instance v0, Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v8, Landroid/graphics/Rect;->bottom:I

    iget v7, v1, Landroid/graphics/Rect;->right:I

    iget v15, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v2, v3, v7, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 22
    iget v2, v13, Landroid/graphics/Rect;->bottom:I

    iget v3, v13, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget v3, v13, Landroid/graphics/Rect;->right:I

    iget v7, v13, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v7

    mul-int/2addr v3, v2

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v7, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v7

    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v15, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v15

    mul-int/2addr v7, v2

    if-ge v3, v7, :cond_c

    move-object v13, v0

    .line 23
    :cond_c
    iget v0, v1, Landroid/graphics/Rect;->top:I

    iget v2, v8, Landroid/graphics/Rect;->top:I

    if-ge v0, v2, :cond_d

    new-instance v0, Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget v7, v8, Landroid/graphics/Rect;->top:I

    invoke-direct {v0, v2, v3, v1, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 24
    iget v1, v13, Landroid/graphics/Rect;->bottom:I

    iget v2, v13, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    iget v2, v13, Landroid/graphics/Rect;->right:I

    iget v3, v13, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    mul-int/2addr v2, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v7, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v7

    mul-int/2addr v3, v1

    if-ge v2, v3, :cond_d

    move-object v1, v0

    goto :goto_2

    :cond_d
    move-object v1, v13

    goto :goto_2

    :cond_e
    move-wide/from16 v16, v7

    :cond_f
    :goto_2
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p2

    move-wide/from16 v7, v16

    const-wide/16 v2, 0x0

    goto/16 :goto_1

    :cond_10
    :goto_3
    move-wide/from16 v16, v7

    .line 25
    invoke-virtual {v6}, Landroid/view/View;->getScaleX()F

    move-result v0

    invoke-virtual {v6}, Landroid/view/View;->getScaleY()F

    move-result v2

    mul-float/2addr v2, v0

    float-to-double v2, v2

    mul-double/2addr v9, v2

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/View;

    if-nez v2, :cond_11

    goto :goto_4

    :cond_11
    move-object v6, v0

    check-cast v6, Landroid/view/View;

    move-object/from16 v0, p2

    move-wide/from16 v7, v16

    const-wide/16 v2, 0x0

    goto/16 :goto_0

    :cond_12
    move-wide/from16 v16, v7

    :goto_4
    int-to-double v2, v5

    mul-double/2addr v2, v9

    const-wide/16 v5, 0x0

    cmpg-double v0, v2, v5

    if-gtz v0, :cond_13

    invoke-static {v4, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :cond_13
    div-double v7, v16, v2

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 26
    iget v4, v1, Landroid/graphics/Rect;->bottom:I

    iget v5, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v5

    iget v5, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v5, v1

    mul-int/2addr v5, v4

    int-to-double v4, v5

    div-double/2addr v4, v2

    .line 27
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public final a()Lcom/five_corp/ad/internal/viewability/c;
    .locals 23

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-boolean v0, v1, Lcom/five_corp/ad/internal/viewability/a;->h:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/five_corp/ad/internal/viewability/c;

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/five_corp/ad/internal/viewability/c;-><init>(DDDD)V

    monitor-exit v2

    return-object v0

    :cond_0
    iget-object v0, v1, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0, v3}, Lcom/five_corp/ad/internal/util/d;->a(Ljava/util/AbstractCollection;)V

    .line 29
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lcom/five_corp/ad/internal/viewability/a;->e:Landroid/view/View;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v1, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    :goto_0
    iget-object v2, v1, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    invoke-virtual {v1, v2, v3}, Lcom/five_corp/ad/internal/viewability/a;->a(Landroid/view/View;Ljava/util/HashSet;)Landroid/util/Pair;

    move-result-object v2

    invoke-virtual {v1, v0, v3}, Lcom/five_corp/ad/internal/viewability/a;->a(Landroid/view/View;Ljava/util/HashSet;)Landroid/util/Pair;

    move-result-object v0

    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 30
    iget-wide v5, v1, Lcom/five_corp/ad/internal/viewability/a;->b:D

    add-double/2addr v5, v3

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, v5, v7

    if-ltz v5, :cond_2

    move-wide v10, v7

    goto :goto_1

    :cond_2
    move-wide v10, v3

    .line 31
    :goto_1
    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 32
    iget-wide v5, v1, Lcom/five_corp/ad/internal/viewability/a;->b:D

    add-double/2addr v5, v3

    cmpl-double v5, v5, v7

    if-ltz v5, :cond_3

    move-wide v12, v7

    goto :goto_2

    :cond_3
    move-wide v12, v3

    .line 33
    :goto_2
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 34
    iget-wide v4, v1, Lcom/five_corp/ad/internal/viewability/a;->b:D

    add-double/2addr v4, v2

    cmpl-double v4, v4, v7

    if-ltz v4, :cond_4

    move-wide/from16 v19, v7

    goto :goto_3

    :cond_4
    move-wide/from16 v19, v2

    .line 35
    :goto_3
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 36
    iget-wide v4, v1, Lcom/five_corp/ad/internal/viewability/a;->b:D

    add-double/2addr v4, v2

    cmpl-double v0, v4, v7

    if-ltz v0, :cond_5

    move-wide/from16 v21, v7

    goto :goto_4

    :cond_5
    move-wide/from16 v21, v2

    .line 37
    :goto_4
    iget-boolean v0, v1, Lcom/five_corp/ad/internal/viewability/a;->c:Z

    if-nez v0, :cond_6

    new-instance v0, Lcom/five_corp/ad/internal/viewability/c;

    move-object v9, v0

    move-wide/from16 v14, v19

    move-wide/from16 v16, v21

    invoke-direct/range {v9 .. v17}, Lcom/five_corp/ad/internal/viewability/c;-><init>(DDDD)V

    return-object v0

    :cond_6
    new-instance v0, Lcom/five_corp/ad/internal/viewability/c;

    move-object v14, v0

    move-wide/from16 v15, v19

    move-wide/from16 v17, v21

    invoke-direct/range {v14 .. v22}, Lcom/five_corp/ad/internal/viewability/c;-><init>(DDDD)V

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final b()Lcom/five_corp/ad/internal/beacon/k;
    .locals 11

    iget-object v0, p0, Lcom/five_corp/ad/internal/viewability/a;->e:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    :goto_0
    iget-object v1, p0, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1
    new-instance v4, Lcom/five_corp/ad/internal/beacon/i;

    iget v1, v2, Landroid/graphics/Rect;->left:I

    iget v3, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {v4, v1, v3, v5, v2}, Lcom/five_corp/ad/internal/beacon/i;-><init>(IIII)V

    .line 2
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 3
    new-instance v5, Lcom/five_corp/ad/internal/beacon/i;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {v5, v2, v3, v6, v1}, Lcom/five_corp/ad/internal/beacon/i;-><init>(IIII)V

    .line 4
    iget-object v1, p0, Lcom/five_corp/ad/internal/viewability/a;->d:Lcom/five_corp/ad/internal/view/u;

    invoke-virtual {p0, v1}, Lcom/five_corp/ad/internal/viewability/a;->a(Landroid/view/View;)Landroid/util/Pair;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/five_corp/ad/internal/viewability/a;->a(Landroid/view/View;)Landroid/util/Pair;

    move-result-object v0

    new-instance v2, Lcom/five_corp/ad/internal/beacon/k;

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v6, v3

    check-cast v6, Ljava/util/List;

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v3

    check-cast v7, Ljava/util/List;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Ljava/util/List;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/util/List;

    const/4 v10, 0x1

    move-object v3, v2

    invoke-direct/range {v3 .. v10}, Lcom/five_corp/ad/internal/beacon/k;-><init>(Lcom/five_corp/ad/internal/beacon/i;Lcom/five_corp/ad/internal/beacon/i;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V

    return-object v2
.end method

.method public final b(Landroid/view/View;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/viewability/a;->a:Landroid/content/Context;

    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroid/os/PowerManager;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    xor-int/2addr v0, v3

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_5

    .line 6
    iget-object v0, p0, Lcom/five_corp/ad/internal/viewability/a;->a:Landroid/content/Context;

    const-string v2, "keyguard"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroid/app/KeyguardManager;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    if-nez v0, :cond_5

    .line 7
    invoke-virtual {p1}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    if-eqz p1, :cond_4

    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_4

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_3

    return v1

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_2

    :cond_4
    return v3

    :cond_5
    :goto_3
    return v1
.end method

.method public final c(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/five_corp/ad/internal/viewability/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1, v2}, Lcom/five_corp/ad/internal/util/d;->a(Ljava/util/AbstractCollection;)V

    .line 2
    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/five_corp/ad/internal/viewability/a;->i:Lcom/five_corp/ad/internal/util/d;

    .line 3
    iget-object v1, v1, Lcom/five_corp/ad/internal/util/d;->a:Ljava/util/ArrayList;

    .line 4
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
