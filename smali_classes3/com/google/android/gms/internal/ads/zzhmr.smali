.class public final Lcom/google/android/gms/internal/ads/zzhmr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# direct methods
.method public static zza([B[B)[B
    .locals 65

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x3ffffff

    and-long/2addr v3, v5

    const/4 v7, 0x3

    .line 2
    invoke-static {v0, v7}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v8

    const/4 v10, 0x2

    shr-long/2addr v8, v10

    const/4 v11, 0x6

    .line 3
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v12

    const/4 v14, 0x4

    shr-long/2addr v12, v14

    const/16 v15, 0x9

    .line 4
    invoke-static {v0, v15}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v16

    shr-long v16, v16, v11

    const/16 v15, 0xc

    .line 5
    invoke-static {v0, v15}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v19

    const/16 v15, 0x8

    shr-long v19, v19, v15

    const/16 v15, 0x11

    new-array v14, v15, [B

    const-wide/16 v22, 0x0

    move v11, v2

    move-wide/from16 v24, v22

    move-wide/from16 v26, v24

    move-wide/from16 v28, v26

    move-wide/from16 v30, v28

    .line 6
    :goto_0
    array-length v10, v1

    const/16 v7, 0x10

    const-wide/16 v33, 0x5

    const/16 v35, 0x1a

    if-ge v11, v10, :cond_1

    sub-int/2addr v10, v11

    .line 7
    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 8
    invoke-static {v1, v11, v14, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v36, 0x1

    .line 9
    aput-byte v36, v14, v10

    if-eq v10, v7, :cond_0

    add-int/lit8 v10, v10, 0x1

    .line 10
    invoke-static {v14, v10, v15, v2}, Ljava/util/Arrays;->fill([BIIB)V

    :cond_0
    const-wide/32 v36, 0xfffff

    and-long v36, v19, v36

    const-wide/32 v38, 0x3f03fff

    and-long v38, v16, v38

    const-wide/32 v40, 0x3ffc0ff

    and-long v40, v12, v40

    const-wide/32 v42, 0x3ffff03

    and-long v42, v8, v42

    mul-long v44, v36, v33

    mul-long v46, v38, v33

    mul-long v48, v40, v33

    mul-long v50, v42, v33

    .line 11
    invoke-static {v14, v2}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v52

    and-long v52, v52, v5

    add-long v30, v30, v52

    const/4 v10, 0x3

    .line 12
    invoke-static {v14, v10}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v52

    const/16 v32, 0x2

    shr-long v52, v52, v32

    and-long v52, v52, v5

    add-long v24, v24, v52

    const/4 v10, 0x6

    .line 13
    invoke-static {v14, v10}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v52

    const/16 v21, 0x4

    shr-long v52, v52, v21

    and-long v52, v52, v5

    add-long v22, v22, v52

    const/16 v15, 0x9

    .line 14
    invoke-static {v14, v15}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v53

    shr-long v53, v53, v10

    add-long v26, v26, v53

    const/16 v10, 0xc

    .line 15
    invoke-static {v14, v10}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v53

    const/16 v10, 0x8

    shr-long v53, v53, v10

    aget-byte v7, v14, v7

    const/16 v10, 0x18

    shl-int/2addr v7, v10

    int-to-long v5, v7

    or-long v5, v53, v5

    add-long v28, v28, v5

    mul-long v5, v30, v3

    mul-long v53, v24, v3

    mul-long v57, v22, v3

    mul-long v59, v26, v3

    mul-long v61, v28, v3

    mul-long v63, v24, v44

    add-long v5, v5, v63

    mul-long v63, v22, v46

    add-long v5, v5, v63

    mul-long v63, v26, v48

    add-long v5, v5, v63

    mul-long v50, v50, v28

    add-long v5, v5, v50

    shr-long v50, v5, v35

    const-wide/32 v55, 0x3ffffff

    and-long v5, v5, v55

    mul-long v63, v30, v42

    add-long v63, v63, v53

    mul-long v53, v22, v44

    add-long v63, v63, v53

    mul-long v53, v26, v46

    add-long v63, v63, v53

    mul-long v48, v48, v28

    add-long v63, v63, v48

    add-long v63, v63, v50

    shr-long v48, v63, v35

    and-long v50, v63, v55

    mul-long v53, v30, v40

    mul-long v63, v24, v42

    add-long v53, v53, v63

    add-long v53, v53, v57

    mul-long v57, v26, v44

    add-long v53, v53, v57

    mul-long v46, v46, v28

    add-long v53, v53, v46

    add-long v53, v53, v48

    shr-long v46, v53, v35

    and-long v48, v53, v55

    mul-long v53, v30, v38

    mul-long v57, v24, v40

    add-long v53, v53, v57

    mul-long v57, v22, v42

    add-long v53, v53, v57

    add-long v53, v53, v59

    mul-long v28, v28, v44

    add-long v53, v53, v28

    add-long v53, v53, v46

    shr-long v28, v53, v35

    and-long v44, v53, v55

    mul-long v30, v30, v36

    mul-long v24, v24, v38

    add-long v30, v30, v24

    mul-long v22, v22, v40

    add-long v30, v30, v22

    mul-long v26, v26, v42

    add-long v30, v30, v26

    add-long v30, v30, v61

    add-long v30, v30, v28

    shr-long v22, v30, v35

    and-long v28, v30, v55

    mul-long v22, v22, v33

    add-long v5, v5, v22

    shr-long v22, v5, v35

    and-long v30, v5, v55

    add-long v24, v50, v22

    add-int/lit8 v11, v11, 0x10

    move-wide/from16 v26, v44

    move-wide/from16 v22, v48

    move-wide/from16 v5, v55

    const/4 v7, 0x3

    const/16 v15, 0x11

    goto/16 :goto_0

    :cond_1
    move-wide/from16 v55, v5

    shr-long v3, v24, v35

    and-long v5, v24, v55

    add-long v22, v22, v3

    shr-long v3, v22, v35

    and-long v8, v22, v55

    add-long v26, v26, v3

    shr-long v3, v26, v35

    and-long v10, v26, v55

    add-long v28, v28, v3

    shr-long v3, v28, v35

    and-long v12, v28, v55

    mul-long v3, v3, v33

    add-long v30, v30, v3

    shr-long v3, v30, v35

    and-long v14, v30, v55

    add-long v33, v14, v33

    shr-long v16, v33, v35

    and-long v18, v33, v55

    add-long/2addr v5, v3

    add-long v16, v5, v16

    shr-long v3, v16, v35

    and-long v16, v16, v55

    add-long/2addr v3, v8

    shr-long v22, v3, v35

    and-long v3, v3, v55

    add-long v22, v10, v22

    shr-long v24, v22, v35

    and-long v22, v22, v55

    add-long v24, v12, v24

    const-wide/32 v26, -0x4000000

    add-long v24, v24, v26

    const/16 v1, 0x3f

    move-wide/from16 v26, v3

    shr-long v2, v24, v1

    and-long v4, v5, v2

    move-wide/from16 v28, v8

    not-long v7, v2

    and-long v16, v16, v7

    or-long v4, v4, v16

    shl-long v16, v4, v35

    const/4 v6, 0x6

    shr-long/2addr v4, v6

    and-long v28, v28, v2

    and-long v26, v26, v7

    or-long v26, v28, v26

    const/16 v6, 0xc

    shr-long v28, v26, v6

    and-long v9, v10, v2

    and-long v22, v22, v7

    or-long v9, v9, v22

    and-long v11, v12, v2

    and-long v22, v24, v7

    or-long v11, v11, v22

    const/16 v6, 0x12

    shr-long v22, v9, v6

    const/16 v6, 0x8

    shl-long/2addr v11, v6

    and-long/2addr v2, v14

    and-long v6, v18, v7

    or-long/2addr v2, v6

    or-long v2, v2, v16

    const-wide v6, 0xffffffffL

    and-long/2addr v2, v6

    const/16 v1, 0x10

    .line 16
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v13

    add-long/2addr v2, v13

    const/16 v8, 0x14

    shl-long v13, v26, v8

    or-long/2addr v4, v13

    and-long/2addr v4, v6

    .line 17
    invoke-static {v0, v8}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v13

    add-long/2addr v4, v13

    const/16 v8, 0xe

    shl-long v8, v9, v8

    or-long v8, v28, v8

    and-long/2addr v8, v6

    const/16 v10, 0x18

    .line 18
    invoke-static {v0, v10}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v13

    add-long/2addr v8, v13

    or-long v10, v22, v11

    and-long/2addr v10, v6

    const/16 v12, 0x1c

    .line 19
    invoke-static {v0, v12}, Lcom/google/android/gms/internal/ads/zzhmr;->zzb([BI)J

    move-result-wide v12

    add-long/2addr v10, v12

    const/16 v0, 0x10

    new-array v0, v0, [B

    and-long v12, v2, v6

    const/4 v1, 0x0

    .line 20
    invoke-static {v0, v12, v13, v1}, Lcom/google/android/gms/internal/ads/zzhmr;->zzc([BJI)V

    const/16 v1, 0x20

    shr-long/2addr v2, v1

    add-long/2addr v4, v2

    and-long v2, v4, v6

    const/4 v12, 0x4

    .line 21
    invoke-static {v0, v2, v3, v12}, Lcom/google/android/gms/internal/ads/zzhmr;->zzc([BJI)V

    shr-long v2, v4, v1

    add-long/2addr v8, v2

    and-long v2, v8, v6

    const/16 v4, 0x8

    .line 22
    invoke-static {v0, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzhmr;->zzc([BJI)V

    shr-long v1, v8, v1

    add-long/2addr v10, v1

    and-long v1, v10, v6

    const/16 v3, 0xc

    .line 23
    invoke-static {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzhmr;->zzc([BJI)V

    return-object v0
.end method

.method private static zzb([BI)J
    .locals 3

    .line 1
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p1, v1, 0x8

    or-int/2addr p1, v0

    shl-int/lit8 v0, v2, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, p1

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static zzc([BJI)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p3, v0

    const-wide/16 v2, 0xff

    and-long/2addr v2, p1

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 1
    aput-byte v2, p0, v1

    const/16 v1, 0x8

    shr-long/2addr p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
