.class public abstract Lcom/five_corp/ad/internal/parser/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/a;
    .locals 54

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    const-string v1, "ots"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v1, "ts"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "mpt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v5, :cond_4

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 1
    invoke-static {v7}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v5

    .line 2
    array-length v11, v5

    move v12, v9

    :goto_0
    if-ge v12, v11, :cond_3

    aget v13, v5, v12

    if-eq v13, v10, :cond_1

    if-ne v13, v7, :cond_0

    const/4 v14, 0x3

    goto :goto_1

    :cond_0
    throw v8

    :cond_1
    move v14, v10

    :goto_1
    if-ne v14, v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_3
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->b1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v3}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_4
    move v13, v10

    .line 3
    :goto_2
    const-string v3, "main"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v3

    move-object v11, v3

    goto :goto_4

    :cond_5
    if-ne v13, v10, :cond_6

    move v3, v10

    goto :goto_3

    :cond_6
    move v3, v9

    :goto_3
    new-instance v5, Lcom/five_corp/ad/internal/ad/h;

    const-string v11, "m"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v5, v11, v8, v3}, Lcom/five_corp/ad/internal/ad/h;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v11, v5

    :goto_4
    const-string v3, "mpc"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 4
    const-string v5, "sto"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_5

    :cond_7
    move-object v3, v8

    :goto_5
    new-instance v5, Lcom/five_corp/ad/internal/ad/d;

    invoke-direct {v5, v3}, Lcom/five_corp/ad/internal/ad/d;-><init>(Ljava/lang/Long;)V

    move-object v12, v5

    goto :goto_6

    :cond_8
    move-object v12, v8

    .line 5
    :goto_6
    const-string v3, "maltms"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v14, v3

    goto :goto_7

    :cond_9
    move-object v14, v8

    :goto_7
    const-string v3, "pi"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    new-instance v5, Lcom/five_corp/ad/internal/ad/h;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3, v8, v9}, Lcom/five_corp/ad/internal/ad/h;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v15, v5

    goto :goto_8

    :cond_a
    move-object v15, v8

    :goto_8
    const-string v3, "ic"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v3

    move-object v5, v3

    goto :goto_9

    :cond_b
    move-object v5, v8

    :goto_9
    const-string v3, "iic"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_c

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v3

    goto :goto_a

    :cond_c
    move-object v3, v8

    :goto_a
    const-string v9, "rt"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_f

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const/16 v17, 0x5

    .line 6
    invoke-static/range {v17 .. v17}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v6

    .line 7
    array-length v10, v6

    const/4 v7, 0x0

    :goto_b
    if-ge v7, v10, :cond_e

    aget v20, v6, v7

    invoke-static/range {v20 .. v20}, Lcom/five_corp/ad/e;->a(I)I

    move-result v8

    if-ne v8, v9, :cond_d

    move/from16 v6, v20

    goto :goto_c

    :cond_d
    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    goto :goto_b

    :cond_e
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->C0:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v9}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_f
    const/4 v6, 0x1

    .line 8
    :goto_c
    const-string v7, "ru"

    const/4 v8, 0x0

    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "fbu"

    invoke-virtual {v0, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v8, Lcom/five_corp/ad/internal/ad/g;

    invoke-direct {v8, v6, v7, v9}, Lcom/five_corp/ad/internal/ad/g;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const-string v6, "iu"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v9, v6

    goto :goto_d

    :cond_10
    const/4 v9, 0x0

    :goto_d
    const-string v6, "info_icon"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_26

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 9
    const-string v7, "ca"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 10
    const-string v10, "at"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    move-object/from16 v22, v14

    const/16 v20, 0x2

    .line 11
    invoke-static/range {v20 .. v20}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v14

    move-object/from16 v23, v8

    .line 12
    array-length v8, v14

    move-object/from16 v24, v12

    const/4 v12, 0x0

    :goto_e
    if-ge v12, v8, :cond_25

    move/from16 v25, v8

    aget v8, v14, v12

    move-object/from16 v26, v14

    const/4 v14, 0x1

    if-eq v8, v14, :cond_12

    move/from16 v14, v20

    if-ne v8, v14, :cond_11

    goto :goto_f

    :cond_11
    const/4 v14, 0x0

    throw v14

    :cond_12
    const/4 v14, 0x1

    :goto_f
    if-ne v14, v10, :cond_24

    .line 13
    const-string v10, "chs"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v10, 0x2

    if-ne v10, v8, :cond_14

    if-eqz v7, :cond_13

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-eqz v10, :cond_13

    goto :goto_10

    :cond_13
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "chs is required when informationIconClickActionType is SHOW_CHOICES"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    :goto_10
    if-eqz v7, :cond_1d

    .line 14
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x0

    :goto_11
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_1c

    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    move-object/from16 v20, v7

    .line 15
    const-string v7, "t"

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move/from16 v27, v13

    const-string v13, "cht"

    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v18, v4

    const/16 v28, 0x3

    .line 16
    invoke-static/range {v28 .. v28}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v4

    move-object/from16 v29, v3

    .line 17
    array-length v3, v4

    move-object/from16 v30, v5

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v3, :cond_1b

    move/from16 v25, v3

    aget v3, v4, v5

    move-object/from16 v26, v4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_17

    const/4 v4, 0x2

    if-eq v3, v4, :cond_16

    move/from16 v4, v28

    if-ne v3, v4, :cond_15

    move-object/from16 v28, v15

    move v15, v4

    goto :goto_13

    :cond_15
    const/4 v4, 0x0

    throw v4

    :cond_16
    move/from16 v4, v28

    move-object/from16 v28, v15

    const/4 v15, 0x2

    goto :goto_13

    :cond_17
    move/from16 v4, v28

    move-object/from16 v28, v15

    const/4 v15, 0x1

    :goto_13
    if-ne v15, v13, :cond_1a

    if-ne v4, v3, :cond_19

    .line 18
    const-string v5, "url"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_18

    const-string v5, "url"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_14

    :cond_18
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "url is required when informationIconClickChoiceType is OPEN_URL_OF_SPECIFIED"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    const/4 v5, 0x0

    :goto_14
    new-instance v13, Lcom/five_corp/ad/internal/ad/information_icon/c;

    invoke-direct {v13, v3, v7, v5}, Lcom/five_corp/ad/internal/ad/information_icon/c;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 19
    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v18

    move-object/from16 v7, v20

    move/from16 v13, v27

    move-object/from16 v15, v28

    move-object/from16 v3, v29

    move-object/from16 v5, v30

    goto :goto_11

    :cond_1a
    add-int/lit8 v5, v5, 0x1

    move/from16 v3, v25

    move-object/from16 v15, v28

    move/from16 v28, v4

    move-object/from16 v4, v26

    goto :goto_12

    .line 20
    :cond_1b
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->E1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v13}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_1c
    move-object/from16 v29, v3

    move-object/from16 v18, v4

    move-object/from16 v30, v5

    move/from16 v27, v13

    move-object/from16 v28, v15

    goto :goto_15

    :cond_1d
    move-object/from16 v29, v3

    move-object/from16 v18, v4

    move-object/from16 v30, v5

    move/from16 v27, v13

    move-object/from16 v28, v15

    const/4 v10, 0x0

    .line 21
    :goto_15
    new-instance v3, Lcom/five_corp/ad/internal/ad/information_icon/a;

    invoke-direct {v3, v8, v10}, Lcom/five_corp/ad/internal/ad/information_icon/a;-><init>(ILjava/util/ArrayList;)V

    .line 22
    const-string v4, "rf"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 23
    const-string v5, "mes"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e

    const-string v5, "mes"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_16

    :cond_1e
    const/4 v4, 0x0

    :goto_16
    new-instance v5, Lcom/five_corp/ad/internal/ad/information_icon/f;

    invoke-direct {v5, v4}, Lcom/five_corp/ad/internal/ad/information_icon/f;-><init>(Ljava/lang/String;)V

    .line 24
    new-instance v4, Lcom/five_corp/ad/internal/ad/information_icon/e;

    invoke-direct {v4, v3, v5}, Lcom/five_corp/ad/internal/ad/information_icon/e;-><init>(Lcom/five_corp/ad/internal/ad/information_icon/a;Lcom/five_corp/ad/internal/ad/information_icon/f;)V

    const/4 v3, 0x1

    if-ne v3, v8, :cond_20

    if-eqz v9, :cond_1f

    goto :goto_17

    .line 25
    :cond_1f
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "iu is required when informationIconClickActionType is OPEN_URL_OF_INFORMATION"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    :goto_17
    if-eqz v10, :cond_23

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_21
    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/five_corp/ad/internal/ad/information_icon/c;

    iget v5, v5, Lcom/five_corp/ad/internal/ad/information_icon/c;->b:I

    const/4 v8, 0x1

    if-ne v8, v5, :cond_21

    if-eqz v9, :cond_22

    goto :goto_18

    :cond_22
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "iu is required when informationIconClickChoiceType is OPEN_URL_OF_INFORMATION"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
    move-object v15, v4

    goto :goto_19

    :cond_24
    move-object/from16 v29, v3

    move-object/from16 v18, v4

    move-object/from16 v30, v5

    move/from16 v27, v13

    move-object/from16 v28, v15

    const/4 v4, 0x3

    const/4 v8, 0x1

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v18

    move/from16 v8, v25

    move-object/from16 v14, v26

    const/16 v20, 0x2

    goto/16 :goto_e

    .line 26
    :cond_25
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->D1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v10}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_26
    move-object/from16 v29, v3

    move-object/from16 v18, v4

    move-object/from16 v30, v5

    move-object/from16 v23, v8

    move-object/from16 v24, v12

    move/from16 v27, v13

    move-object/from16 v22, v14

    move-object/from16 v28, v15

    const/4 v15, 0x0

    .line 27
    :goto_19
    const-string v3, "an"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_27

    const-string v3, "an"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_1a

    :cond_27
    const/16 v17, 0x0

    :goto_1a
    const-string v3, "ti"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    const-string v3, "ti"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v3

    goto :goto_1b

    :cond_28
    const/16 v20, 0x0

    :goto_1b
    const-string v3, "bt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_29

    const-string v3, "bt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v25, v3

    goto :goto_1c

    :cond_29
    const/16 v25, 0x0

    :goto_1c
    const-string v3, "dt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    const-string v3, "dt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v26, v3

    goto :goto_1d

    :cond_2a
    const/16 v26, 0x0

    :goto_1d
    const-string v3, "ldt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    const-string v3, "ldt"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v31, v3

    goto :goto_1e

    :cond_2b
    const/16 v31, 0x0

    :goto_1e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "tr"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "c"

    if-eqz v4, :cond_30

    const-string v3, "tr"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 28
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    :goto_1f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2f

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 29
    const-string v8, "ev"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 30
    invoke-static {}, Lcom/five_corp/ad/internal/ad/beacon/e;->values()[Lcom/five_corp/ad/internal/ad/beacon/e;

    move-result-object v10

    array-length v12, v10

    const/4 v13, 0x0

    :goto_20
    if-ge v13, v12, :cond_2e

    aget-object v14, v10, v13

    move-object/from16 v32, v3

    iget v3, v14, Lcom/five_corp/ad/internal/ad/beacon/e;->a:I

    if-ne v3, v8, :cond_2d

    .line 31
    const-string v3, "u"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2c

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-static {v8}, Lcom/five_corp/ad/internal/parser/d;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/beacon/a;

    move-result-object v8

    goto :goto_21

    :cond_2c
    const/4 v8, 0x0

    :goto_21
    const-string v10, "ua"

    const/4 v12, 0x0

    invoke-virtual {v7, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/five_corp/ad/internal/ad/beacon/d;

    invoke-direct {v10, v14, v3, v8, v7}, Lcom/five_corp/ad/internal/ad/beacon/d;-><init>(Lcom/five_corp/ad/internal/ad/beacon/e;Ljava/lang/String;Lcom/five_corp/ad/internal/ad/beacon/a;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v32

    goto :goto_1f

    :cond_2d
    const/4 v14, 0x0

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v32

    goto :goto_20

    .line 33
    :cond_2e
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->V0:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v8}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    :cond_2f
    const/4 v14, 0x0

    move-object/from16 v32, v4

    goto :goto_22

    :cond_30
    const/4 v14, 0x0

    move-object/from16 v32, v3

    .line 34
    :goto_22
    const-string v3, "scfg"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 35
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    :goto_23
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_31

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "s"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    new-instance v8, Lcom/five_corp/ad/internal/ad/i;

    invoke-direct {v8, v6, v7}, Lcom/five_corp/ad/internal/ad/i;-><init>(ILjava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 36
    :cond_31
    const-string v3, "cfgs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 37
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    :goto_24
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_41

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 38
    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "lo"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_32

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {v10}, Lcom/five_corp/ad/internal/parser/f;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v10

    goto :goto_25

    :cond_32
    move-object v10, v14

    :goto_25
    const-string v14, "fs"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_40

    const-string v14, "fs"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 39
    const-string v14, "ori"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_33

    const-string v14, "ori"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-static {v14}, Lcom/five_corp/ad/internal/ad/fullscreen/i;->a(I)I

    move-result v14

    move-object/from16 v33, v3

    goto :goto_26

    :cond_33
    move-object/from16 v33, v3

    const/4 v14, 0x0

    :goto_26
    const-string v3, "fmid"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    move-object/from16 v34, v13

    .line 40
    const-string v13, "cf"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 41
    const-string v13, "o"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    invoke-static {v13}, Lcom/five_corp/ad/internal/ad/fullscreen/i;->a(I)I

    move-result v36

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_34

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    move/from16 v37, v13

    goto :goto_27

    :cond_34
    const/16 v37, 0x0

    :goto_27
    const-string v13, "ex"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v35

    if-eqz v35, :cond_35

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v35

    invoke-static/range {v35 .. v35}, Lcom/five_corp/ad/internal/parser/g;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/fullscreen/e;

    move-result-object v35

    move-object/from16 v43, v15

    move-object/from16 v38, v35

    goto :goto_28

    :cond_35
    move-object/from16 v43, v15

    const/16 v38, 0x0

    :goto_28
    const-string v15, "bg"

    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v35

    if-eqz v35, :cond_36

    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v35

    invoke-static/range {v35 .. v35}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v35

    move-object/from16 v39, v35

    goto :goto_29

    :cond_36
    const/16 v39, 0x0

    :goto_29
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v35

    invoke-static/range {v35 .. v35}, Lcom/five_corp/ad/internal/parser/f;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v40

    move-object/from16 v44, v9

    const-string v9, "lbg"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v35

    if-eqz v35, :cond_37

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v35

    invoke-static/range {v35 .. v35}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v35

    move-object/from16 v45, v11

    move-object/from16 v41, v35

    goto :goto_2a

    :cond_37
    move-object/from16 v45, v11

    const/16 v41, 0x0

    :goto_2a
    const-string v11, "llo"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v35

    if-eqz v35, :cond_38

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/f;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v3

    move-object/from16 v42, v3

    goto :goto_2b

    :cond_38
    const/16 v42, 0x0

    :goto_2b
    new-instance v3, Lcom/five_corp/ad/internal/ad/fullscreen/g;

    move-object/from16 v35, v3

    invoke-direct/range {v35 .. v42}, Lcom/five_corp/ad/internal/ad/fullscreen/g;-><init>(IZLcom/five_corp/ad/internal/ad/fullscreen/e;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/c;)V

    move-wide/from16 v35, v1

    .line 42
    new-instance v1, Lcom/five_corp/ad/internal/ad/fullscreen/f;

    invoke-direct {v1, v3}, Lcom/five_corp/ad/internal/ad/fullscreen/f;-><init>(Lcom/five_corp/ad/internal/ad/fullscreen/g;)V

    .line 43
    const-string v2, "fpost"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 44
    const-string v3, "cf"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 45
    const-string v3, "o"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/ad/fullscreen/i;->a(I)I

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    move/from16 v47, v3

    goto :goto_2c

    :cond_39
    const/16 v47, 0x0

    :goto_2c
    const-string v3, "i"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3a

    const-string v3, "i"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v3

    move-object/from16 v48, v3

    goto :goto_2d

    :cond_3a
    const/16 v48, 0x0

    :goto_2d
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/g;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/fullscreen/e;

    move-result-object v3

    move-object/from16 v49, v3

    goto :goto_2e

    :cond_3b
    const/16 v49, 0x0

    :goto_2e
    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v3

    move-object/from16 v50, v3

    goto :goto_2f

    :cond_3c
    const/16 v50, 0x0

    :goto_2f
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/f;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v51

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/five_corp/ad/internal/parser/i;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/h;

    move-result-object v8

    move-object/from16 v52, v8

    goto :goto_30

    :cond_3d
    const/16 v52, 0x0

    :goto_30
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3e

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/five_corp/ad/internal/parser/f;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/custom_layout/c;

    move-result-object v8

    move-object/from16 v53, v8

    goto :goto_31

    :cond_3e
    const/16 v53, 0x0

    :goto_31
    new-instance v2, Lcom/five_corp/ad/internal/ad/fullscreen/k;

    move-object/from16 v46, v2

    invoke-direct/range {v46 .. v53}, Lcom/five_corp/ad/internal/ad/fullscreen/k;-><init>(ZLcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/fullscreen/e;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/custom_layout/c;)V

    .line 46
    new-instance v3, Lcom/five_corp/ad/internal/ad/fullscreen/j;

    invoke-direct {v3, v2}, Lcom/five_corp/ad/internal/ad/fullscreen/j;-><init>(Lcom/five_corp/ad/internal/ad/fullscreen/k;)V

    .line 47
    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_32

    :cond_3f
    const-string v2, "FF000000"

    :goto_32
    new-instance v8, Lcom/five_corp/ad/internal/ad/fullscreen/h;

    invoke-direct {v8, v14, v1, v3, v2}, Lcom/five_corp/ad/internal/ad/fullscreen/h;-><init>(ILcom/five_corp/ad/internal/ad/fullscreen/f;Lcom/five_corp/ad/internal/ad/fullscreen/j;Ljava/lang/String;)V

    goto :goto_33

    :cond_40
    move-wide/from16 v35, v1

    move-object/from16 v33, v3

    move-object/from16 v44, v9

    move-object/from16 v45, v11

    move-object/from16 v34, v13

    move-object/from16 v43, v15

    const/4 v8, 0x0

    .line 48
    :goto_33
    new-instance v1, Lcom/five_corp/ad/internal/ad/format_config/a;

    invoke-direct {v1, v7, v10, v8}, Lcom/five_corp/ad/internal/ad/format_config/a;-><init>(ILcom/five_corp/ad/internal/ad/custom_layout/c;Lcom/five_corp/ad/internal/ad/fullscreen/h;)V

    .line 49
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-wide/from16 v1, v35

    move-object/from16 v15, v43

    move-object/from16 v9, v44

    move-object/from16 v11, v45

    const/4 v14, 0x0

    goto/16 :goto_24

    :cond_41
    move-wide/from16 v35, v1

    move-object/from16 v44, v9

    move-object/from16 v45, v11

    move-object/from16 v34, v13

    move-object/from16 v43, v15

    .line 50
    sget-object v1, Lcom/five_corp/ad/internal/ad/beacon/j;->e:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-object v2, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->a:Lcom/five_corp/ad/internal/ad/beacon/k;

    const-string v3, "vvty"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_44

    const-string v2, "vvty"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 51
    invoke-static {}, Lcom/five_corp/ad/internal/ad/beacon/k;->values()[Lcom/five_corp/ad/internal/ad/beacon/k;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_34
    if-ge v5, v4, :cond_43

    aget-object v6, v3, v5

    iget v7, v6, Lcom/five_corp/ad/internal/ad/beacon/k;->a:I

    if-ne v7, v2, :cond_42

    move-object v2, v6

    goto :goto_35

    :cond_42
    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    :cond_43
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v1, Lcom/five_corp/ad/internal/m;->G1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v1, v2}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    .line 52
    :cond_44
    :goto_35
    iget-wide v3, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->c:D

    const-string v5, "vtar"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_45

    const-string v3, "vtar"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    :cond_45
    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->b:Lcom/five_corp/ad/internal/ad/beacon/i;

    const-string v5, "vvct"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_48

    const-string v1, "vvct"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 53
    invoke-static {}, Lcom/five_corp/ad/internal/ad/beacon/i;->values()[Lcom/five_corp/ad/internal/ad/beacon/i;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_36
    if-ge v7, v6, :cond_47

    aget-object v8, v5, v7

    iget v9, v8, Lcom/five_corp/ad/internal/ad/beacon/i;->a:I

    if-ne v9, v1, :cond_46

    move-object v1, v8

    goto :goto_37

    :cond_46
    add-int/lit8 v7, v7, 0x1

    goto :goto_36

    :cond_47
    new-instance v0, Lcom/five_corp/ad/internal/exception/a;

    sget-object v2, Lcom/five_corp/ad/internal/m;->B1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v0, v2, v1}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v0

    .line 54
    :cond_48
    :goto_37
    new-instance v15, Lcom/five_corp/ad/internal/ad/beacon/j;

    invoke-direct {v15, v2, v1, v3, v4}, Lcom/five_corp/ad/internal/ad/beacon/j;-><init>(Lcom/five_corp/ad/internal/ad/beacon/k;Lcom/five_corp/ad/internal/ad/beacon/i;D)V

    const-string v1, "imp"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lcom/five_corp/ad/internal/parser/d;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/beacon/f;

    move-result-object v1

    const-string v2, "vimp"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/five_corp/ad/internal/parser/d;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/beacon/f;

    move-result-object v33

    const-string v2, "bcns"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    const-string v2, "bcns"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 55
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    :goto_38
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_49

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Lcom/five_corp/ad/internal/parser/d;->b(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/ad/beacon/f;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    :cond_49
    move-object/from16 v37, v3

    goto :goto_39

    :cond_4a
    const/16 v37, 0x0

    .line 56
    :goto_39
    const-string v2, "vc"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    const-string v2, "vc"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 57
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "vlms"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b

    const-string v4, "vlms"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v4, 0x0

    :goto_3a
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4b

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3a

    :cond_4b
    new-instance v2, Lcom/five_corp/ad/internal/ad/j;

    invoke-direct {v2, v3}, Lcom/five_corp/ad/internal/ad/j;-><init>(Ljava/util/ArrayList;)V

    move-object/from16 v38, v2

    goto :goto_3b

    :cond_4c
    const/16 v38, 0x0

    .line 58
    :goto_3b
    const-string v2, "ext"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4d

    const-string v2, "ext"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v39, v2

    goto :goto_3c

    :cond_4d
    const/16 v39, 0x0

    :goto_3c
    sget-object v2, Lcom/five_corp/ad/CreativeType;->MOVIE:Lcom/five_corp/ad/CreativeType;

    const-string v3, "ct"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4e

    const-string v2, "ct"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lcom/five_corp/ad/CreativeType;->get(I)Lcom/five_corp/ad/CreativeType;

    move-result-object v2

    :cond_4e
    move-object v3, v2

    const-string v2, "dmc"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_52

    const-string v2, "dmc"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    const-string v2, "vdm"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_51

    const-string v2, "vdm"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x2

    .line 60
    invoke-static {v2}, Lcom/five_corp/ad/e;->b(I)[I

    move-result-object v2

    .line 61
    array-length v4, v2

    const/4 v9, 0x0

    :goto_3d
    if-ge v9, v4, :cond_50

    aget v5, v2, v9

    invoke-static {v5}, Lcom/five_corp/ad/e;->a(I)I

    move-result v6

    if-ne v6, v0, :cond_4f

    move v9, v5

    goto :goto_3e

    :cond_4f
    add-int/lit8 v9, v9, 0x1

    goto :goto_3d

    :cond_50
    new-instance v1, Lcom/five_corp/ad/internal/exception/a;

    sget-object v2, Lcom/five_corp/ad/internal/m;->C1:Lcom/five_corp/ad/internal/m;

    invoke-direct {v1, v2, v0}, Lcom/five_corp/ad/internal/exception/a;-><init>(Lcom/five_corp/ad/internal/m;I)V

    throw v1

    :cond_51
    const/4 v9, 0x0

    .line 62
    :goto_3e
    new-instance v0, Lcom/five_corp/ad/internal/ad/c;

    invoke-direct {v0, v9}, Lcom/five_corp/ad/internal/ad/c;-><init>(I)V

    goto :goto_3f

    :cond_52
    const/4 v0, 0x0

    .line 63
    :goto_3f
    invoke-static/range {v35 .. v36}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 64
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v10, v45

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v13, v28

    if-eqz v28, :cond_53

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_53
    move-object/from16 v8, v30

    if-eqz v30, :cond_54

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_54
    move-object/from16 v4, v29

    if-eqz v29, :cond_55

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_55
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_66

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/five_corp/ad/internal/ad/format_config/a;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/format_config/a;->b:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v9, :cond_57

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_57
    iget-object v6, v6, Lcom/five_corp/ad/internal/ad/format_config/a;->c:Lcom/five_corp/ad/internal/ad/fullscreen/h;

    if-eqz v6, :cond_60

    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->b:Lcom/five_corp/ad/internal/ad/fullscreen/f;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/f;->a:Lcom/five_corp/ad/internal/ad/fullscreen/g;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/g;->c:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    if-eqz v9, :cond_58

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/e;->c:Lcom/five_corp/ad/internal/ad/fullscreen/a;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/a;->c:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_58

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_58
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->b:Lcom/five_corp/ad/internal/ad/fullscreen/f;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/f;->a:Lcom/five_corp/ad/internal/ad/fullscreen/g;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/g;->d:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_59

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_59
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->b:Lcom/five_corp/ad/internal/ad/fullscreen/f;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/f;->a:Lcom/five_corp/ad/internal/ad/fullscreen/g;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/g;->f:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_5a

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5a
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->b:Lcom/five_corp/ad/internal/ad/fullscreen/f;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/f;->a:Lcom/five_corp/ad/internal/ad/fullscreen/g;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/g;->e:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->b:Lcom/five_corp/ad/internal/ad/fullscreen/f;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/f;->a:Lcom/five_corp/ad/internal/ad/fullscreen/g;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/g;->g:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v9, :cond_5b

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5b
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/k;->c:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    if-eqz v9, :cond_5c

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/e;->c:Lcom/five_corp/ad/internal/ad/fullscreen/a;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/a;->c:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_5c

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5c
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/k;->b:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_5d

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/k;->d:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_5e

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5e
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/k;->f:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v9, :cond_5f

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5f
    iget-object v9, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/fullscreen/k;->e:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v6, Lcom/five_corp/ad/internal/ad/fullscreen/h;->c:Lcom/five_corp/ad/internal/ad/fullscreen/j;

    iget-object v6, v6, Lcom/five_corp/ad/internal/ad/fullscreen/j;->a:Lcom/five_corp/ad/internal/ad/fullscreen/k;

    iget-object v6, v6, Lcom/five_corp/ad/internal/ad/fullscreen/k;->g:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v6, :cond_60

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_60
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_61
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_56

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iget-object v7, v7, Lcom/five_corp/ad/internal/ad/custom_layout/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_62
    :goto_40
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_61

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/five_corp/ad/internal/ad/custom_layout/e;

    iget-object v11, v9, Lcom/five_corp/ad/internal/ad/custom_layout/e;->a:Lcom/five_corp/ad/internal/ad/custom_layout/d;

    iget-object v11, v11, Lcom/five_corp/ad/internal/ad/custom_layout/d;->c:Lcom/five_corp/ad/internal/ad/h;

    if-eqz v11, :cond_63

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_63
    iget-object v11, v9, Lcom/five_corp/ad/internal/ad/custom_layout/e;->a:Lcom/five_corp/ad/internal/ad/custom_layout/d;

    iget-object v11, v11, Lcom/five_corp/ad/internal/ad/custom_layout/d;->d:Lcom/five_corp/ad/internal/ad/custom_layout/j;

    if-eqz v11, :cond_64

    iget-object v11, v11, Lcom/five_corp/ad/internal/ad/custom_layout/j;->b:Ljava/util/ArrayList;

    if-eqz v11, :cond_64

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_64
    iget-object v11, v9, Lcom/five_corp/ad/internal/ad/custom_layout/e;->a:Lcom/five_corp/ad/internal/ad/custom_layout/d;

    iget-object v11, v11, Lcom/five_corp/ad/internal/ad/custom_layout/d;->e:Lcom/five_corp/ad/internal/ad/custom_layout/g;

    if-eqz v11, :cond_65

    iget-object v11, v11, Lcom/five_corp/ad/internal/ad/custom_layout/g;->a:Lcom/five_corp/ad/internal/ad/h;

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_65
    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/custom_layout/e;->a:Lcom/five_corp/ad/internal/ad/custom_layout/d;

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/custom_layout/d;->e:Lcom/five_corp/ad/internal/ad/custom_layout/g;

    if-eqz v9, :cond_62

    iget-object v9, v9, Lcom/five_corp/ad/internal/ad/custom_layout/g;->b:Lcom/five_corp/ad/internal/ad/h;

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_66
    new-instance v35, Lcom/five_corp/ad/internal/ad/a;

    move-object/from16 v2, v35

    move-object/from16 v16, v4

    move-object/from16 v4, v18

    move-object/from16 v18, v8

    move/from16 v6, v27

    move-object/from16 v7, v24

    move-object/from16 v8, v23

    move-object/from16 v9, v44

    move-object/from16 v11, v22

    move-object/from16 v22, v12

    move-object v12, v13

    move-object/from16 v21, v34

    move-object/from16 v13, v18

    move-object/from16 v30, v14

    move-object/from16 v14, v16

    move-object/from16 v24, v15

    move-object/from16 v15, v43

    move-object/from16 v16, v17

    move-object/from16 v17, v20

    move-object/from16 v18, v25

    move-object/from16 v19, v26

    move-object/from16 v20, v31

    move-object/from16 v23, v32

    move-object/from16 v25, v1

    move-object/from16 v26, v33

    move-object/from16 v27, v37

    move-object/from16 v28, v38

    move-object/from16 v29, v39

    move-object/from16 v31, v0

    invoke-direct/range {v2 .. v31}, Lcom/five_corp/ad/internal/ad/a;-><init>(Lcom/five_corp/ad/CreativeType;Ljava/lang/String;Ljava/lang/Long;ILcom/five_corp/ad/internal/ad/d;Lcom/five_corp/ad/internal/ad/g;Ljava/lang/String;Lcom/five_corp/ad/internal/ad/h;Ljava/lang/Long;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/h;Lcom/five_corp/ad/internal/ad/information_icon/e;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/five_corp/ad/internal/ad/beacon/j;Lcom/five_corp/ad/internal/ad/beacon/f;Lcom/five_corp/ad/internal/ad/beacon/f;Ljava/util/ArrayList;Lcom/five_corp/ad/internal/ad/j;Ljava/lang/String;Ljava/util/ArrayList;Lcom/five_corp/ad/internal/ad/c;)V

    return-object v35
.end method
