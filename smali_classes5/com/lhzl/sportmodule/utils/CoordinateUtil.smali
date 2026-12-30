.class public Lcom/lhzl/sportmodule/utils/CoordinateUtil;
.super Ljava/lang/Object;
.source "CoordinateUtil.java"


# static fields
.field private static a:D = 6378245.0

.field private static ee:D = 0.006693421622965943


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static outOfChina(DD)Z
    .locals 4

    const-wide v0, 0x4052004189374bc7L    # 72.004

    cmpg-double v0, p2, v0

    const/4 v1, 0x1

    if-ltz v0, :cond_2

    const-wide v2, 0x40613ab5dcc63f14L    # 137.8347

    cmpl-double p2, p2, v2

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    const-wide p2, 0x3fea89a027525461L    # 0.8293

    cmpg-double p2, p0, p2

    if-ltz p2, :cond_2

    const-wide p2, 0x404be9de69ad42c4L    # 55.8271

    cmpl-double p0, p0, p2

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public static transformFromWGSToGCJ(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/LatLng;
    .locals 21

    move-object/from16 v0, p0

    .line 23
    iget-wide v1, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v3, v0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-static {v1, v2, v3, v4}, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->outOfChina(DD)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 24
    new-instance v1, Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v2, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v4, v0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    return-object v1

    .line 26
    :cond_0
    iget-wide v1, v0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    const-wide v3, 0x405a400000000000L    # 105.0

    sub-double/2addr v1, v3

    iget-wide v5, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    const-wide v7, 0x4041800000000000L    # 35.0

    sub-double/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->transformLat(DD)D

    move-result-wide v1

    .line 28
    iget-wide v5, v0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    sub-double/2addr v5, v3

    iget-wide v3, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    sub-double/2addr v3, v7

    invoke-static {v5, v6, v3, v4}, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->transformLon(DD)D

    move-result-wide v3

    .line 30
    iget-wide v5, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    const-wide v7, 0x4066800000000000L    # 180.0

    div-double/2addr v5, v7

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v9

    .line 31
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    .line 32
    sget-wide v13, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->ee:D

    mul-double/2addr v13, v11

    mul-double/2addr v13, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double v13, v11, v13

    .line 33
    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    mul-double/2addr v1, v7

    .line 34
    sget-wide v17, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->a:D

    sget-wide v19, Lcom/lhzl/sportmodule/utils/CoordinateUtil;->ee:D

    sub-double v11, v11, v19

    mul-double v11, v11, v17

    mul-double/2addr v13, v15

    div-double/2addr v11, v13

    mul-double/2addr v11, v9

    div-double/2addr v1, v11

    mul-double/2addr v3, v7

    div-double v17, v17, v15

    .line 35
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double v17, v17, v5

    mul-double v17, v17, v9

    div-double v3, v3, v17

    .line 37
    new-instance v5, Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v6, v0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    add-double/2addr v6, v1

    iget-wide v0, v0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    add-double/2addr v0, v3

    invoke-direct {v5, v6, v7, v0, v1}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    return-object v5
.end method

.method public static transformLat(DD)D
    .locals 16

    move-wide/from16 v0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v4, v0, v2

    const-wide/high16 v6, -0x3fa7000000000000L    # -100.0

    add-double/2addr v6, v4

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    mul-double v10, p2, v8

    add-double/2addr v6, v10

    const-wide v10, 0x3fc999999999999aL    # 0.2

    mul-double v12, p2, v10

    mul-double v12, v12, p2

    add-double/2addr v6, v12

    const-wide v12, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v12, v0

    mul-double v12, v12, p2

    add-double/2addr v6, v12

    const-wide/16 v12, 0x0

    cmpl-double v12, v0, v12

    if-lez v12, :cond_0

    move-wide v12, v0

    goto :goto_0

    :cond_0
    neg-double v12, v0

    .line 42
    :goto_0
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    mul-double/2addr v12, v10

    add-double/2addr v6, v12

    const-wide/high16 v10, 0x4018000000000000L    # 6.0

    mul-double/2addr v0, v10

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v10

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v12, 0x4034000000000000L    # 20.0

    mul-double/2addr v0, v12

    mul-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v4, v12

    add-double/2addr v0, v4

    mul-double/2addr v0, v2

    div-double/2addr v0, v8

    add-double/2addr v6, v0

    mul-double v0, p2, v10

    .line 45
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v4, v12

    div-double v12, p2, v8

    mul-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x4044000000000000L    # 40.0

    mul-double/2addr v12, v14

    add-double/2addr v4, v12

    mul-double/2addr v4, v2

    div-double/2addr v4, v8

    add-double/2addr v6, v4

    const-wide/high16 v4, 0x4028000000000000L    # 12.0

    div-double v4, p2, v4

    mul-double/2addr v4, v10

    .line 47
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide/high16 v10, 0x4064000000000000L    # 160.0

    mul-double/2addr v4, v10

    const-wide/high16 v10, 0x403e000000000000L    # 30.0

    div-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v10, 0x4074000000000000L    # 320.0

    mul-double/2addr v0, v10

    add-double/2addr v4, v0

    mul-double/2addr v4, v2

    div-double/2addr v4, v8

    add-double/2addr v6, v4

    return-wide v6
.end method

.method public static transformLon(DD)D
    .locals 18

    move-wide/from16 v0, p0

    const-wide v2, 0x4072c00000000000L    # 300.0

    add-double v4, v0, v2

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double v8, p2, v6

    add-double/2addr v4, v8

    const-wide v8, 0x3fb999999999999aL    # 0.1

    mul-double v10, v0, v8

    mul-double v12, v10, v0

    add-double/2addr v4, v12

    mul-double v10, v10, p2

    add-double/2addr v4, v10

    const-wide/16 v10, 0x0

    cmpl-double v10, v0, v10

    if-lez v10, :cond_0

    move-wide v10, v0

    goto :goto_0

    :cond_0
    neg-double v10, v0

    .line 54
    :goto_0
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    mul-double/2addr v10, v8

    add-double/2addr v4, v10

    const-wide/high16 v8, 0x4018000000000000L    # 6.0

    mul-double/2addr v8, v0

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    .line 55
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v12, 0x4034000000000000L    # 20.0

    mul-double/2addr v8, v12

    mul-double v14, v0, v6

    mul-double/2addr v14, v10

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v12

    add-double/2addr v8, v14

    mul-double/2addr v8, v6

    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    div-double/2addr v8, v14

    add-double/2addr v4, v8

    mul-double v8, v0, v10

    .line 57
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v12

    div-double v12, v0, v14

    mul-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide/high16 v16, 0x4044000000000000L    # 40.0

    mul-double v12, v12, v16

    add-double/2addr v8, v12

    mul-double/2addr v8, v6

    div-double/2addr v8, v14

    add-double/2addr v4, v8

    const-wide/high16 v8, 0x4028000000000000L    # 12.0

    div-double v8, v0, v8

    mul-double/2addr v8, v10

    .line 59
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide v12, 0x4062c00000000000L    # 150.0

    mul-double/2addr v8, v12

    const-wide/high16 v12, 0x403e000000000000L    # 30.0

    div-double/2addr v0, v12

    mul-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v0, v2

    add-double/2addr v8, v0

    mul-double/2addr v8, v6

    div-double/2addr v8, v14

    add-double/2addr v4, v8

    return-wide v4
.end method
