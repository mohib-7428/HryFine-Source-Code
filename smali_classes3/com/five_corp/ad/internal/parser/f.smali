.class public abstract Lcom/five_corp/ad/internal/parser/f;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/b;
    .locals 12

    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/l;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/five_corp/ad/internal/ad/custom_layout/l;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;)V

    const-string v3, "tr"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-eqz v4, :cond_8

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1
    const-string v3, "t"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x5

    .line 2
    invoke-static {v4}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v7

    .line 3
    array-length v8, v7

    move v9, v5

    :goto_0
    if-ge v9, v8, :cond_7

    aget v10, v7, v9

    if-eq v10, v1, :cond_2

    const/4 v11, 0x2

    if-eq v10, v11, :cond_3

    if-eq v10, v6, :cond_1

    const/4 v11, 0x4

    if-eq v10, v11, :cond_3

    if-ne v10, v4, :cond_0

    move v11, v4

    goto :goto_1

    :cond_0
    throw v2

    :cond_1
    move v11, v6

    goto :goto_1

    :cond_2
    move v11, v1

    :cond_3
    :goto_1
    if-ne v11, v3, :cond_6

    .line 4
    const-string v3, "s"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v2

    :goto_2
    const-string v4, "e"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_5
    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/l;

    invoke-direct {v0, v10, v3, v2}, Lcom/five_corp/ad/internal/ad/custom_layout/l;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_3

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 5
    :cond_7
    new-instance p0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v0, Lcom/five_corp/ad/internal/m;->h1:Lcom/five_corp/ad/internal/m;

    invoke-direct {p0, v0, v3}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw p0

    .line 6
    :cond_8
    :goto_3
    const-string v2, "sn"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 7
    invoke-static {v6}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v3

    .line 8
    array-length v4, v3

    move v7, v5

    :goto_4
    if-ge v7, v4, :cond_a

    aget v8, v3, v7

    invoke-static {v8}, Lcom/five_corp/ad/e;->a(I)I

    move-result v9

    if-ne v9, v2, :cond_9

    goto :goto_5

    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_a
    new-instance p0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v0, Lcom/five_corp/ad/internal/m;->e1:Lcom/five_corp/ad/internal/m;

    invoke-direct {p0, v0, v2}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw p0

    :cond_b
    move v8, v1

    .line 9
    :goto_5
    const-string v2, "ps"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 10
    invoke-static {v6}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v1

    .line 11
    array-length v2, v1

    :goto_6
    if-ge v5, v2, :cond_d

    aget v3, v1, v5

    invoke-static {v3}, Lcom/five_corp/ad/e;->a(I)I

    move-result v4

    if-ne v4, p0, :cond_c

    move v1, v3

    goto :goto_7

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_d
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->f1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, p0}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    .line 12
    :cond_e
    :goto_7
    new-instance p0, Lcom/five_corp/ad/internal/ad/custom_layout/b;

    invoke-direct {p0, v0, v8, v1}, Lcom/five_corp/ad/internal/ad/custom_layout/b;-><init>(Lcom/five_corp/ad/internal/ad/custom_layout/l;II)V

    return-object p0
.end method

.method public static b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;
    .locals 41

    move-object/from16 v0, p0

    const-string v1, "w"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "h"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "ls"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    const-string v10, "z"

    const-string v11, "y"

    const-string v12, "x"

    const-string v14, "t"

    const-string v15, "cn"

    if-ge v8, v9, :cond_e

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 2
    const-string v13, "o"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 3
    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const/16 v17, 0x7

    move-object/from16 v18, v5

    .line 4
    invoke-static/range {v17 .. v17}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v5

    move/from16 v19, v2

    .line 5
    array-length v2, v5

    move/from16 v20, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_d

    aget v21, v5, v4

    move/from16 v22, v2

    packed-switch v21, :pswitch_data_0

    const/4 v2, 0x0

    throw v2

    :pswitch_0
    const/16 v2, 0x9

    goto :goto_3

    :pswitch_1
    move/from16 v2, v17

    goto :goto_3

    :pswitch_2
    const/16 v25, 0x6

    goto :goto_2

    :pswitch_3
    const/16 v25, 0x4

    :goto_2
    move/from16 v2, v25

    goto :goto_3

    :pswitch_4
    const/4 v2, 0x3

    goto :goto_3

    :pswitch_5
    const/4 v2, 0x2

    goto :goto_3

    :pswitch_6
    const/4 v2, 0x1

    :goto_3
    if-ne v2, v13, :cond_c

    .line 6
    invoke-static/range {v21 .. v21}, Lcom/five_corp/ad/e;->a(I)I

    move-result v2

    const-string v4, "c"

    const-string v5, "s"

    const-string v13, "f"

    packed-switch v2, :pswitch_data_1

    new-instance v0, Lcom/five_corp/ad/internal/exception/b;

    sget-object v1, Lcom/five_corp/ad/internal/m;->A3:Lcom/five_corp/ad/internal/m;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/five_corp/ad/internal/exception/b;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;)V

    throw v0

    .line 7
    :pswitch_7
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v27, 0x7

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v26, v2

    invoke-direct/range {v26 .. v32}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    goto/16 :goto_5

    .line 8
    :pswitch_8
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 9
    const-string v4, "cc"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "pc"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "bc"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v13, "fc"

    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v13, Lcom/five_corp/ad/internal/ad/custom_layout/f;

    invoke-direct {v13, v4, v7, v5, v2}, Lcom/five_corp/ad/internal/ad/custom_layout/f;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v22, 0x6

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v21, v2

    move-object/from16 v27, v13

    invoke-direct/range {v21 .. v27}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    goto/16 :goto_5

    .line 11
    :pswitch_9
    const-string v2, "p"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 12
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v4

    const-string v5, "b"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v2

    new-instance v5, Lcom/five_corp/ad/internal/ad/custom_layout/g;

    invoke-direct {v5, v4, v2}, Lcom/five_corp/ad/internal/ad/custom_layout/g;-><init>(Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/h;)V

    .line 13
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v22, 0x5

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v21, v2

    move-object/from16 v26, v5

    invoke-direct/range {v21 .. v27}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    goto/16 :goto_5

    .line 14
    :pswitch_a
    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 15
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    const-string v7, "r"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_0

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 16
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x0

    :goto_4
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_1

    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_0
    const/4 v13, 0x0

    .line 17
    :cond_1
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/j;

    invoke-direct {v2, v4, v13, v0}, Lcom/five_corp/ad/internal/ad/custom_layout/j;-><init>(ILjava/util/ArrayList;Ljava/lang/String;)V

    .line 18
    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v22, 0x4

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v21, v0

    move-object/from16 v25, v2

    invoke-direct/range {v21 .. v27}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    move-object/from16 v22, v0

    goto/16 :goto_c

    .line 19
    :pswitch_b
    const-string v0, "m"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 20
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v22, 0x3

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v21, v2

    invoke-direct/range {v21 .. v27}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    goto :goto_5

    .line 21
    :pswitch_c
    const-string v0, "i"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v24

    .line 22
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v21, v2

    invoke-direct/range {v21 .. v27}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    :goto_5
    move-object/from16 v22, v2

    goto/16 :goto_c

    .line 23
    :pswitch_d
    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 24
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const-string v2, "bg"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-string v2, "g"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x3

    .line 25
    invoke-static {v4}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v7

    .line 26
    array-length v14, v7

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v14, :cond_6

    move/from16 v16, v14

    aget v14, v7, v4

    move-object/from16 v17, v7

    const/4 v7, 0x1

    if-eq v14, v7, :cond_4

    const/4 v7, 0x2

    if-eq v14, v7, :cond_3

    const/4 v7, 0x3

    if-ne v14, v7, :cond_2

    goto :goto_7

    :cond_2
    const/4 v7, 0x0

    throw v7

    :cond_3
    const/4 v7, 0x2

    goto :goto_7

    :cond_4
    const/4 v7, 0x1

    :goto_7
    if-ne v7, v2, :cond_5

    move/from16 v30, v14

    goto :goto_8

    :cond_5
    add-int/lit8 v4, v4, 0x1

    move/from16 v14, v16

    move-object/from16 v7, v17

    goto :goto_6

    :cond_6
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->g1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v2}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_7
    const/16 v30, 0x0

    .line 27
    :goto_8
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object/from16 v31, v2

    goto :goto_9

    :cond_8
    const/16 v31, 0x0

    :goto_9
    const-string v2, "bf"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object/from16 v32, v2

    goto :goto_a

    :cond_9
    const/16 v32, 0x0

    :goto_a
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v33, v0

    goto :goto_b

    :cond_a
    const/16 v33, 0x0

    :goto_b
    new-instance v36, Lcom/five_corp/ad/internal/ad/custom_layout/h;

    move-object/from16 v26, v36

    invoke-direct/range {v26 .. v33}, Lcom/five_corp/ad/internal/ad/custom_layout/h;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    .line 28
    new-instance v2, Lcom/five_corp/ad/internal/ad/custom_layout/d;

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v35, 0x1

    const/16 v37, 0x0

    const/16 v38, 0x0

    move-object/from16 v34, v2

    invoke-direct/range {v34 .. v40}, Lcom/five_corp/ad/internal/ad/custom_layout/d;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/j;Lcom/five_corp/ad/internal/ad/custom_layout/g;Lcom/five_corp/ad/internal/ad/custom_layout/f;)V

    goto/16 :goto_5

    .line 29
    :goto_c
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/five_corp/ad/internal/parser/f;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/b;

    move-result-object v7

    move-object/from16 v28, v7

    goto :goto_d

    :cond_b
    const/16 v28, 0x0

    :goto_d
    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/e;

    move-object/from16 v21, v0

    invoke-direct/range {v21 .. v28}, Lcom/five_corp/ad/internal/ad/custom_layout/e;-><init>(Lcom/five_corp/ad/internal/ad/custom_layout/d;IIIIILcom/five_corp/ad/internal/ad/custom_layout/b;)V

    .line 30
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    move-object/from16 v5, v18

    move/from16 v2, v19

    move/from16 v4, v20

    goto/16 :goto_0

    :cond_c
    const/4 v2, 0x0

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v22

    goto/16 :goto_1

    .line 31
    :cond_d
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->d1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v13}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_e
    move/from16 v19, v2

    move/from16 v20, v4

    const/4 v2, 0x0

    .line 32
    const-string v0, "cs"

    move-object/from16 v4, p0

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 33
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_13

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 34
    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0x9

    .line 35
    invoke-static {v9}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v13

    .line 36
    array-length v2, v13

    const/4 v9, 0x0

    :goto_f
    if-ge v9, v2, :cond_12

    aget v22, v13, v9

    move-object/from16 p0, v0

    invoke-static/range {v22 .. v22}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    if-ne v0, v8, :cond_11

    .line 37
    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/five_corp/ad/internal/parser/f;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/b;

    move-result-object v0

    move-object/from16 v28, v0

    goto :goto_10

    :cond_f
    const/16 v28, 0x0

    :goto_10
    const-string v0, "url"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v29, v7

    goto :goto_11

    :cond_10
    const/16 v29, 0x0

    :goto_11
    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/a;

    move-object/from16 v21, v0

    invoke-direct/range {v21 .. v29}, Lcom/five_corp/ad/internal/ad/custom_layout/a;-><init>(IIIIIILcom/five_corp/ad/internal/ad/custom_layout/b;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    goto :goto_e

    :cond_11
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    goto :goto_f

    .line 39
    :cond_12
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->c1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v8}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    .line 40
    :cond_13
    new-instance v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v2, v6, v4}, Lcom/five_corp/ad/internal/ad/custom_layout/c;-><init>(IILjava/util/ArrayList;Ljava/util/ArrayList;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method
