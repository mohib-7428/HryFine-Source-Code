.class public Lcom/bytedance/sdk/openadsdk/core/gf/noq;
.super Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected kgy(FFFFLandroid/util/SparseArray;JJLandroid/view/View;Ljava/lang/String;FIFILorg/json/JSONObject;Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/at;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFF",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;JJ",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            "FIFI",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            ")",
            "Lcom/bytedance/sdk/openadsdk/core/model/at;"
        }
    .end annotation

    move-object v0, p0

    .line 39
    invoke-static/range {p10 .. p10}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;)[I

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_0

    .line 40
    array-length v5, v1

    if-ne v5, v4, :cond_0

    .line 41
    aget v5, v1, v3

    .line 42
    aget v6, v1, v2

    .line 44
    iget v7, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->fpp:I

    if-nez v7, :cond_0

    .line 45
    iget-object v7, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->uq:Landroid/content/Context;

    move v8, p1

    invoke-static {v7, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v7

    add-int/2addr v7, v5

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    sub-float/2addr v7, v8

    .line 46
    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->uq:Landroid/content/Context;

    move/from16 v10, p2

    invoke-static {v9, v10}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v9

    add-int/2addr v9, v6

    int-to-float v9, v9

    sub-float/2addr v9, v8

    .line 47
    iget-object v10, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->uq:Landroid/content/Context;

    move/from16 v11, p3

    invoke-static {v10, v11}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v10

    add-int/2addr v10, v5

    int-to-float v5, v10

    sub-float/2addr v5, v8

    .line 48
    iget-object v10, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->uq:Landroid/content/Context;

    move/from16 v12, p4

    invoke-static {v10, v12}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v10

    add-int/2addr v10, v6

    int-to-float v6, v10

    sub-float/2addr v6, v8

    goto :goto_0

    :cond_0
    move v8, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v12, p4

    move v7, v8

    move v9, v10

    move v5, v11

    move v6, v12

    .line 51
    :goto_0
    iget-object v8, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/dg;

    if-eqz v8, :cond_1

    .line 52
    iget-object v8, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/dg;

    iget-wide v10, v8, Lcom/bytedance/sdk/openadsdk/core/model/dg;->ct:J

    .line 53
    iget-object v8, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/dg;

    iget-wide v12, v8, Lcom/bytedance/sdk/openadsdk/core/model/dg;->noq:J

    goto :goto_1

    :cond_1
    move-wide/from16 v10, p6

    move-wide/from16 v12, p8

    .line 57
    :goto_1
    iput v3, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->fpp:I

    .line 59
    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    invoke-direct {v3}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;-><init>()V

    .line 60
    invoke-virtual {v3, v7}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->noq(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 61
    invoke-virtual {v3, v9}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ct(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 62
    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->uq(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 63
    invoke-virtual {v3, v6}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->rz(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 64
    invoke-virtual {v3, v10, v11}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ahm(J)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 65
    invoke-virtual {v3, v12, v13}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(J)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v3

    .line 66
    invoke-virtual {v3, v1}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy([I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    .line 67
    invoke-static/range {p10 .. p10}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/view/View;)[I

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ahm([I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    iget v3, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->jpc:I

    .line 68
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->uq(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    iget v3, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ft:I

    .line 69
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ct(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    iget v3, v0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->wy:I

    .line 70
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->noq(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    .line 71
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/ra;->kgy()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move-object/from16 v2, p5

    .line 72
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(Landroid/util/SparseArray;)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move-object/from16 v2, p11

    .line 73
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move/from16 v2, p12

    .line 74
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move/from16 v2, p13

    .line 75
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->rz(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move/from16 v2, p14

    .line 76
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ahm(F)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move/from16 v2, p15

    .line 77
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move-object/from16 v2, p16

    .line 78
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    move-object/from16 v2, p17

    .line 79
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/at$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/at;

    move-result-object v1

    return-object v1
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/dg;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/dg;

    return-void
.end method
