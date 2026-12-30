.class final Lcom/google/android/gms/internal/ads/zzalo;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaln;


# instance fields
.field private final zza:[J

.field private final zzb:[J

.field private final zzc:J

.field private final zzd:J

.field private final zze:I


# direct methods
.method private constructor <init>([J[JJJJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalo;->zza:[J

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzb:[J

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzc:J

    iput-wide p7, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzd:J

    sub-long/2addr p7, p5

    invoke-static {p7, p8, p3, p4}, Lcom/google/android/gms/internal/ads/zzall;->zza(JJ)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzalo;->zze:I

    return-void
.end method

.method public static zze(JJLcom/google/android/gms/internal/ads/zzahl;Lcom/google/android/gms/internal/ads/zzey;)Lcom/google/android/gms/internal/ads/zzalo;
    .locals 23

    move-wide/from16 v0, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const/4 v4, 0x6

    .line 1
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    .line 2
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v4

    iget v5, v2, Lcom/google/android/gms/internal/ads/zzahl;->zzc:I

    int-to-long v5, v5

    int-to-long v7, v4

    .line 3
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v4

    if-gtz v4, :cond_0

    goto :goto_1

    :cond_0
    iget v9, v2, Lcom/google/android/gms/internal/ads/zzahl;->zzd:I

    iget v10, v2, Lcom/google/android/gms/internal/ads/zzahl;->zzg:I

    int-to-long v10, v10

    int-to-long v12, v4

    mul-long/2addr v12, v10

    const-wide/16 v10, -0x1

    add-long/2addr v12, v10

    .line 4
    invoke-static {v12, v13, v9}, Lcom/google/android/gms/internal/ads/zzfq;->zzu(JI)J

    move-result-wide v17

    .line 5
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v4

    .line 6
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v9

    .line 7
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v12

    const/4 v13, 0x2

    .line 8
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzahl;->zzc:I

    int-to-long v14, v2

    add-long v14, p2, v14

    new-array v2, v4, [J

    new-array v10, v4, [J

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v4, :cond_5

    move-wide/from16 v21, v14

    int-to-long v13, v11

    mul-long v13, v13, v17

    int-to-long v0, v4

    .line 9
    div-long/2addr v13, v0

    aput-wide v13, v2, v11

    .line 10
    aput-wide v21, v10, v11

    const/4 v0, 0x1

    if-eq v12, v0, :cond_4

    const/4 v0, 0x2

    if-eq v12, v0, :cond_3

    const/4 v1, 0x3

    if-eq v12, v1, :cond_2

    const/4 v1, 0x4

    if-eq v12, v1, :cond_1

    :goto_1
    const/4 v0, 0x0

    return-object v0

    .line 11
    :cond_1
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzH()I

    move-result v1

    goto :goto_2

    .line 12
    :cond_2
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzx()I

    move-result v1

    goto :goto_2

    .line 13
    :cond_3
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v1

    goto :goto_2

    :cond_4
    const/4 v0, 0x2

    .line 14
    invoke-virtual/range {p5 .. p5}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v1

    :goto_2
    int-to-long v13, v9

    int-to-long v0, v1

    mul-long/2addr v0, v13

    add-long v14, v21, v0

    add-int/lit8 v11, v11, 0x1

    const/4 v13, 0x2

    move-wide/from16 v0, p0

    goto :goto_0

    :cond_5
    move-wide/from16 v21, v14

    add-long v0, p2, v5

    add-long/2addr v7, v0

    const-wide/16 v5, -0x1

    move-wide/from16 v3, p0

    cmp-long v5, v3, v5

    const-string v6, "VbriSeeker"

    const-string v9, ", "

    if-eqz v5, :cond_6

    cmp-long v5, v3, v7

    if-eqz v5, :cond_6

    .line 15
    invoke-static/range {p0 .. p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v5, v5, 0x1b

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    add-int/2addr v5, v11

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v5, "VBRI data size mismatch: "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    cmp-long v3, v7, v21

    if-eqz v3, :cond_7

    .line 16
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static/range {v21 .. v22}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0x2b

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1c

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "VBRI bytes and ToC mismatch (using max): "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v14, v21

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "\nSeeking will be inaccurate."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    move-wide/from16 v21, v3

    goto :goto_3

    :cond_7
    move-wide/from16 v21, v7

    :goto_3
    new-instance v3, Lcom/google/android/gms/internal/ads/zzalo;

    move-object v14, v3

    move-object v15, v2

    move-object/from16 v16, v10

    move-wide/from16 v19, v0

    .line 18
    invoke-direct/range {v14 .. v22}, Lcom/google/android/gms/internal/ads/zzalo;-><init>([J[JJJJ)V

    return-object v3
.end method


# virtual methods
.method public final zza()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzc:J

    return-wide v0
.end method

.method public final zzb()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final zzc(J)Lcom/google/android/gms/internal/ads/zzahp;
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalo;->zza:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1, v1}, Lcom/google/android/gms/internal/ads/zzfq;->zzo([JJZZ)I

    move-result v2

    new-instance v3, Lcom/google/android/gms/internal/ads/zzahs;

    .line 2
    aget-wide v4, v0, v2

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzb:[J

    aget-wide v7, v6, v2

    invoke-direct {v3, v4, v5, v7, v8}, Lcom/google/android/gms/internal/ads/zzahs;-><init>(JJ)V

    iget-wide v4, v3, Lcom/google/android/gms/internal/ads/zzahs;->zzb:J

    cmp-long p1, v4, p1

    if-gez p1, :cond_1

    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    if-ne v2, p1, :cond_0

    goto :goto_0

    :cond_0
    add-int/2addr v2, v1

    .line 3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzahs;

    .line 4
    aget-wide v4, v0, v2

    aget-wide v0, v6, v2

    invoke-direct {p1, v4, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzahs;-><init>(JJ)V

    new-instance p2, Lcom/google/android/gms/internal/ads/zzahp;

    .line 5
    invoke-direct {p2, v3, p1}, Lcom/google/android/gms/internal/ads/zzahp;-><init>(Lcom/google/android/gms/internal/ads/zzahs;Lcom/google/android/gms/internal/ads/zzahs;)V

    return-object p2

    .line 2
    :cond_1
    :goto_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zzahp;

    .line 3
    invoke-direct {p1, v3, v3}, Lcom/google/android/gms/internal/ads/zzahp;-><init>(Lcom/google/android/gms/internal/ads/zzahs;Lcom/google/android/gms/internal/ads/zzahs;)V

    return-object p1
.end method

.method public final zzi(J)J
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzb:[J

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzalo;->zza:[J

    const/4 v2, 0x1

    invoke-static {v0, p1, p2, v2, v2}, Lcom/google/android/gms/internal/ads/zzfq;->zzo([JJZZ)I

    move-result p1

    aget-wide p1, v1, p1

    return-wide p1
.end method

.method public final zzj()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzalo;->zzd:J

    return-wide v0
.end method

.method public final zzk()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzalo;->zze:I

    return v0
.end method
