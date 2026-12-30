.class public Lcom/lhzl/sportmodule/utils/PathSmoothTool;
.super Ljava/lang/Object;
.source "PathSmoothTool.java"


# instance fields
.field private currentLocation_x:D

.field private currentLocation_y:D

.field private estimate_x:D

.field private estimate_y:D

.field private gauss_x:D

.field private gauss_y:D

.field private kalmanGain_x:D

.field private kalmanGain_y:D

.field private lastLocation_x:D

.field private lastLocation_y:D

.field private mIntensity:I

.field private mNoiseThreshhold:F

.field private mThreshhold:F

.field private m_Q:D

.field private m_R:D

.field private mdelt_x:D

.field private mdelt_y:D

.field private pdelt_x:D

.field private pdelt_y:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 20
    iput v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 21
    iput v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mThreshhold:F

    const/high16 v0, 0x41200000    # 10.0f

    .line 22
    iput v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mNoiseThreshhold:F

    const-wide/16 v0, 0x0

    .line 178
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_R:D

    .line 179
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_Q:D

    return-void
.end method

.method private static calculateDistanceFromPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)D
    .locals 10

    .line 258
    iget-wide v0, p0, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    iget-wide v2, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    sub-double/2addr v0, v2

    .line 259
    iget-wide v2, p0, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v4, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    sub-double/2addr v2, v4

    .line 260
    iget-wide v4, p2, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    iget-wide v6, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    sub-double/2addr v4, v6

    .line 261
    iget-wide v6, p2, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v8, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    sub-double/2addr v6, v8

    mul-double/2addr v0, v4

    mul-double/2addr v2, v6

    add-double/2addr v0, v2

    mul-double v2, v4, v4

    mul-double v8, v6, v6

    add-double/2addr v2, v8

    div-double/2addr v0, v2

    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-ltz v2, :cond_2

    .line 269
    iget-wide v2, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    iget-wide v8, p2, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    cmpl-double v2, v2, v8

    if-nez v2, :cond_0

    iget-wide v2, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v8, p2, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    cmpl-double v2, v2, v8

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_1

    .line 275
    iget-wide v0, p2, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    .line 276
    iget-wide p1, p2, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    goto :goto_1

    .line 279
    :cond_1
    iget-wide v2, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    mul-double/2addr v4, v0

    add-double/2addr v2, v4

    .line 280
    iget-wide p1, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    mul-double/2addr v0, v6

    add-double/2addr p1, v0

    move-wide v0, v2

    goto :goto_1

    .line 271
    :cond_2
    :goto_0
    iget-wide v0, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    .line 272
    iget-wide p1, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    .line 282
    :goto_1
    new-instance v2, Lcom/google/android/gms/maps/model/LatLng;

    invoke-direct {v2, p1, p2, v0, v1}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    invoke-static {p0, v2}, Lcom/lhzl/sportmodule/utils/SportUtils;->calculateDistance(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)F

    move-result p0

    float-to-double p0, p0

    return-wide p0
.end method

.method private static getLastLocation(Ljava/util/List;)Lcom/google/android/gms/maps/model/LatLng;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Lcom/google/android/gms/maps/model/LatLng;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 241
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 245
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/maps/model/LatLng;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private initial()V
    .locals 2

    const-wide v0, 0x3f50624dd2f1a9fcL    # 0.001

    .line 183
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_x:D

    .line 184
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_y:D

    const-wide v0, 0x3f42ac2ab4f6bc38L    # 5.698402909980532E-4

    .line 187
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_x:D

    .line 188
    iput-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_y:D

    return-void
.end method

.method private kalmanFilter(DDDD)Lcom/google/android/gms/maps/model/LatLng;
    .locals 2

    .line 192
    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->lastLocation_x:D

    .line 193
    iput-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->currentLocation_x:D

    .line 194
    iget-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_x:D

    mul-double/2addr p1, p1

    iget-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_x:D

    mul-double/2addr p3, p3

    add-double/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_Q:D

    add-double/2addr p1, p3

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->gauss_x:D

    mul-double p3, p1, p1

    mul-double/2addr p1, p1

    .line 195
    iget-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_x:D

    mul-double/2addr v0, v0

    add-double/2addr p1, v0

    div-double/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_R:D

    add-double/2addr p1, p3

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanGain_x:D

    .line 196
    iget-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->currentLocation_x:D

    iget-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->lastLocation_x:D

    sub-double/2addr p3, v0

    mul-double/2addr p3, p1

    add-double/2addr p3, v0

    iput-wide p3, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->estimate_x:D

    const-wide/high16 p3, 0x3ff0000000000000L    # 1.0

    sub-double p1, p3, p1

    .line 197
    iget-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->gauss_x:D

    mul-double/2addr p1, v0

    mul-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_x:D

    .line 199
    iput-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->lastLocation_y:D

    .line 200
    iput-wide p7, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->currentLocation_y:D

    .line 201
    iget-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_y:D

    mul-double/2addr p1, p1

    iget-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_y:D

    mul-double/2addr p5, p5

    add-double/2addr p1, p5

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_Q:D

    add-double/2addr p1, p5

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->gauss_y:D

    mul-double p5, p1, p1

    mul-double/2addr p1, p1

    .line 202
    iget-wide p7, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_y:D

    mul-double/2addr p7, p7

    add-double/2addr p1, p7

    div-double/2addr p5, p1

    invoke-static {p5, p6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->m_R:D

    add-double/2addr p1, p5

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanGain_y:D

    .line 203
    iget-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->currentLocation_y:D

    iget-wide p7, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->lastLocation_y:D

    sub-double/2addr p5, p7

    mul-double/2addr p5, p1

    add-double/2addr p5, p7

    iput-wide p5, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->estimate_y:D

    sub-double/2addr p3, p1

    .line 204
    iget-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->gauss_y:D

    mul-double/2addr p3, p1

    mul-double/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mdelt_y:D

    .line 206
    new-instance p1, Lcom/google/android/gms/maps/model/LatLng;

    iget-wide p2, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->estimate_y:D

    iget-wide p4, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->estimate_x:D

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    return-object p1
.end method

.method private kalmanFilterPath(Ljava/util/List;I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 113
    monitor-enter p0

    .line 114
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_3

    .line 115
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-gt v1, v2, :cond_0

    goto :goto_1

    .line 117
    :cond_0
    invoke-direct {p0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->initial()V

    const/4 v1, 0x0

    .line 119
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/maps/model/LatLng;

    .line 120
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    .line 121
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 122
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/maps/model/LatLng;

    .line 123
    invoke-direct {p0, v1, v3, p2}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanFilterPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;I)Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 125
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_2
    monitor-exit p0

    return-object v0

    .line 116
    :cond_3
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 130
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private kalmanFilterPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;I)Lcom/google/android/gms/maps/model/LatLng;
    .locals 11

    .line 142
    iget-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_x:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->pdelt_y:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1

    .line 143
    :cond_0
    invoke-direct {p0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->initial()V

    :cond_1
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-nez p2, :cond_2

    goto :goto_3

    :cond_2
    const/4 v1, 0x1

    if-ge p3, v1, :cond_3

    :goto_0
    move p3, v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x5

    if-le p3, v1, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    const/4 v1, 0x0

    :goto_2
    if-ge v1, p3, :cond_5

    .line 155
    iget-wide v3, p1, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    iget-wide v5, p2, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    iget-wide v7, p1, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    iget-wide v9, p2, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    move-object v2, p0

    invoke-direct/range {v2 .. v10}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanFilter(DDDD)Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    move-object p2, v0

    goto :goto_2

    :cond_5
    :goto_3
    return-object v0
.end method

.method private reduceNoisePoint(Ljava/util/List;F)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;F)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 288
    monitor-enter p0

    if-nez p1, :cond_0

    .line 290
    :try_start_0
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 292
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1

    .line 293
    monitor-exit p0

    return-object p1

    .line 295
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 296
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 297
    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->getLastLocation(Ljava/util/List;)Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v2

    .line 298
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/maps/model/LatLng;

    if-eqz v2, :cond_3

    .line 299
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v1, v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v1, 0x1

    .line 303
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/maps/model/LatLng;

    .line 304
    invoke-static {v3, v2, v4}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->calculateDistanceFromPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)D

    move-result-wide v4

    float-to-double v6, p2

    cmpg-double v2, v4, v6

    if-gez v2, :cond_4

    .line 306
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 300
    :cond_3
    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 309
    :cond_5
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 310
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private reducerVerticalThreshold(Ljava/util/List;F)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;F)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 215
    monitor-enter p0

    if-nez p1, :cond_0

    .line 217
    :try_start_0
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 219
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1

    .line 220
    monitor-exit p0

    return-object p1

    .line 222
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 223
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 224
    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->getLastLocation(Ljava/util/List;)Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v2

    .line 225
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/maps/model/LatLng;

    if-eqz v2, :cond_3

    .line 226
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v1, v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v1, 0x1

    .line 230
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/maps/model/LatLng;

    .line 231
    invoke-static {v3, v2, v4}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->calculateDistanceFromPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)D

    move-result-wide v4

    float-to-double v6, p2

    cmpl-double v2, v4, v6

    if-lez v2, :cond_4

    .line 233
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 227
    :cond_3
    :goto_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 236
    :cond_5
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 237
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public getIntensity()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    return v0
.end method

.method public getThreshhold()F
    .locals 1

    .line 37
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mThreshhold:F

    return v0
.end method

.method public kalmanFilterPath(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 69
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanFilterPath(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public kalmanFilterPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/LatLng;
    .locals 1

    .line 91
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    invoke-direct {p0, p1, p2, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanFilterPoint(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;I)Lcom/google/android/gms/maps/model/LatLng;

    move-result-object p1

    return-object p1
.end method

.method public pathOptimize(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 55
    monitor-enter p0

    .line 56
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->removeNoisePoint(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 57
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->kalmanFilterPath(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    .line 58
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mThreshhold:F

    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->reducerVerticalThreshold(Ljava/util/List;F)Ljava/util/List;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 59
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public reducerVerticalThreshold(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 101
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mThreshhold:F

    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->reducerVerticalThreshold(Ljava/util/List;F)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public removeNoisePoint(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 80
    iget v0, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mNoiseThreshhold:F

    invoke-direct {p0, p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->reduceNoisePoint(Ljava/util/List;F)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public setIntensity(I)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mIntensity:I

    return-void
.end method

.method public setNoiseThreshhold(F)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mNoiseThreshhold:F

    return-void
.end method

.method public setThreshhold(F)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->mThreshhold:F

    return-void
.end method
