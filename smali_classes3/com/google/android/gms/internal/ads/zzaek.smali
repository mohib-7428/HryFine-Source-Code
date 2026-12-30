.class public final Lcom/google/android/gms/internal/ads/zzaek;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private zza:J

.field private final zzb:Lcom/google/android/gms/internal/ads/zzaej;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzaer;

.field private zzd:Z

.field private zze:I

.field private zzf:J

.field private zzg:J

.field private zzh:J

.field private zzi:Z

.field private zzj:F

.field private zzk:Lcom/google/android/gms/internal/ads/zzdp;

.field private zzl:Z

.field private zzm:Z

.field private zzn:J

.field private zzo:J

.field private zzp:J

.field private zzq:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/ads/zzaej;JZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzb:Lcom/google/android/gms/internal/ads/zzaej;

    new-instance p2, Lcom/google/android/gms/internal/ads/zzaer;

    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/ads/zzaer;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:F

    sget-object p1, Lcom/google/android/gms/internal/ads/zzdp;->zza:Lcom/google/android/gms/internal/ads/zzdp;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    const-wide/32 p1, 0xc350

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zza:J

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzaek;->zzr()V

    return-void
.end method

.method private final zzq(I)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    return-void
.end method

.method private final zzr()V
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzn:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzo:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzp:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzq:J

    return-void
.end method

.method private final zzs(JJ)V
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzn:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzo:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzn:J

    iget-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzp:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzq:J

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzp:J

    return-void
.end method


# virtual methods
.method public final zza(J)V
    .locals 0

    const-wide/32 p1, 0xc350

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zza:J

    return-void
.end method

.method public final zzb(I)V
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x2

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzaek;->zzq(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    goto :goto_0

    :cond_1
    iput v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    .line 1
    :goto_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzaer;->zzd()V

    return-void
.end method

.method public final zzc()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdp;->zzb()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzfq;->zzt(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzg:J

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzaer;->zzb()V

    return-void
.end method

.method public final zzd()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzaer;->zzg()V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzaek;->zzr()V

    return-void
.end method

.method public final zze(Landroid/view/Surface;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1
    :goto_0
    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzl:Z

    iput-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzm:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/ads/zzaer;->zzc(Landroid/view/Surface;)V

    .line 2
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zzaek;->zzq(I)V

    return-void
.end method

.method public final zzf(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzaer;->zzf(F)V

    return-void
.end method

.method public final zzg()Z
    .locals 4

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    const/4 v1, 0x3

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzdp;->zzb()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/ads/zzfq;->zzt(J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzg:J

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzh(Lcom/google/android/gms/internal/ads/zzdp;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    return-void
.end method

.method public final zzi()V
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    :cond_0
    return-void
.end method

.method public final zzj(Z)Z
    .locals 8

    const/4 v0, 0x1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz p1, :cond_1

    .line 1
    iget p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    const/4 v3, 0x3

    if-eq p1, v3, :cond_0

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzm:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzl:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iput-wide v1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    return v0

    :cond_1
    :goto_0
    iget-wide v3, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    cmp-long p1, v3, v1

    const/4 v3, 0x0

    if-nez p1, :cond_2

    return v3

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzdp;->zzb()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    cmp-long p1, v4, v6

    if-gez p1, :cond_3

    return v0

    :cond_3
    iput-wide v1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    return v3
.end method

.method public final zzk(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzi:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    return-void
.end method

.method public final zzl()Z
    .locals 4

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzm(JJJJZZJJLcom/google/android/gms/internal/ads/zzaei;)I
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjr;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v10, p1

    move-wide/from16 v12, p3

    move-object/from16 v14, p15

    .line 1
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzc()V

    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_0

    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    cmp-long v2, v2, v15

    if-nez v2, :cond_0

    iput-wide v12, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    :cond_0
    sub-long v2, v10, v12

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:F

    float-to-double v4, v4

    long-to-double v2, v2

    div-double/2addr v2, v4

    double-to-long v2, v2

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    .line 2
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzdp;->zzb()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/android/gms/internal/ads/zzfq;->zzt(J)J

    move-result-wide v4

    sub-long v4, v4, p5

    sub-long/2addr v2, v4

    .line 3
    :cond_1
    invoke-virtual {v14, v2, v3}, Lcom/google/android/gms/internal/ads/zzaei;->zze(J)V

    const/4 v9, 0x3

    if-eqz p9, :cond_3

    if-eqz p10, :cond_2

    goto :goto_0

    :cond_2
    return v9

    :cond_3
    :goto_0
    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzl:Z

    const/16 v17, 0x4

    const/16 v18, 0x5

    const/4 v8, 0x1

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzb:Lcom/google/android/gms/internal/ads/zzaej;

    .line 4
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v2

    const/4 v10, 0x1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move v11, v8

    move/from16 v8, p10

    move v12, v9

    move v9, v10

    invoke-interface/range {v1 .. v9}, Lcom/google/android/gms/internal/ads/zzaej;->zzar(JJJZZ)Z

    move-result v1

    if-eqz v1, :cond_4

    return v17

    :cond_4
    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    if-eqz v1, :cond_5

    .line 5
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    cmp-long v1, v1, v3

    if-gez v1, :cond_5

    return v12

    :cond_5
    iput-boolean v11, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzm:Z

    return v18

    .line 6
    :cond_6
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    cmp-long v3, v3, v15

    const-wide/16 v19, -0x7530

    const/16 v21, 0x0

    const/4 v6, 0x2

    if-eqz v3, :cond_7

    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzi:Z

    if-nez v3, :cond_7

    goto :goto_2

    .line 18
    :cond_7
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    if-eqz v3, :cond_a

    if-eq v3, v8, :cond_b

    if-eq v3, v6, :cond_9

    if-ne v3, v9, :cond_8

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    .line 7
    invoke-interface {v3}, Lcom/google/android/gms/internal/ads/zzdp;->zzb()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfq;->zzt(J)J

    move-result-wide v3

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzg:J

    sub-long/2addr v3, v6

    iget-boolean v5, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    if-eqz v5, :cond_c

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    cmp-long v7, v5, v15

    if-eqz v7, :cond_c

    cmp-long v5, v5, v12

    if-eqz v5, :cond_c

    cmp-long v1, v1, v19

    if-gez v1, :cond_c

    const-wide/32 v1, 0x186a0

    cmp-long v1, v3, v1

    if-lez v1, :cond_c

    goto :goto_1

    .line 8
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 19
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_9
    cmp-long v1, v12, p7

    if-ltz v1, :cond_c

    goto :goto_1

    .line 8
    :cond_a
    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    if-eqz v1, :cond_c

    .line 7
    :cond_b
    :goto_1
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    .line 8
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzdp;->zzc()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v10, v11}, Lcom/google/android/gms/internal/ads/zzaek;->zzs(JJ)V

    return v21

    .line 6
    :cond_c
    :goto_2
    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzd:Z

    if-eqz v1, :cond_16

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    cmp-long v1, v12, v1

    if-nez v1, :cond_d

    goto/16 :goto_4

    :cond_d
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:Lcom/google/android/gms/internal/ads/zzdp;

    .line 9
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzdp;->zzc()J

    move-result-wide v22

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    .line 10
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v1

    const-wide/16 v24, 0x3e8

    mul-long v1, v1, v24

    add-long v2, v22, v1

    move-object v1, v6

    move-wide/from16 v4, p1

    move-object/from16 v26, v6

    const/16 v27, 0x2

    move-wide/from16 v6, p11

    move/from16 v28, v8

    move/from16 v29, v9

    move-wide/from16 v8, p13

    .line 11
    invoke-virtual/range {v1 .. v9}, Lcom/google/android/gms/internal/ads/zzaer;->zzh(JJJJ)J

    move-result-wide v1

    invoke-virtual {v14, v1, v2}, Lcom/google/android/gms/internal/ads/zzaei;->zzg(J)V

    .line 12
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzf()J

    move-result-wide v1

    sub-long v1, v1, v22

    div-long v1, v1, v24

    invoke-virtual {v14, v1, v2}, Lcom/google/android/gms/internal/ads/zzaei;->zze(J)V

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    cmp-long v1, v1, v15

    if-eqz v1, :cond_e

    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzi:Z

    if-nez v1, :cond_e

    move/from16 v21, v28

    :cond_e
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzb:Lcom/google/android/gms/internal/ads/zzaej;

    .line 13
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v2

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p10

    move/from16 v9, v21

    invoke-interface/range {v1 .. v9}, Lcom/google/android/gms/internal/ads/zzaej;->zzar(JJJZZ)Z

    move-result v1

    if-eqz v1, :cond_f

    return v17

    .line 14
    :cond_f
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v1

    cmp-long v1, v1, v19

    if-gez v1, :cond_11

    if-nez p10, :cond_11

    if-eqz v21, :cond_10

    return v29

    :cond_10
    return v27

    .line 15
    :cond_11
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzd()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zza:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_12

    return v18

    .line 16
    :cond_12
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzf()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzn:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_15

    .line 17
    invoke-virtual/range {v26 .. v26}, Lcom/google/android/gms/internal/ads/zzaer;->zzi()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzn:J

    cmp-long v5, v3, v15

    if-eqz v5, :cond_14

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzo:J

    cmp-long v7, v5, v15

    if-eqz v7, :cond_14

    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzp:J

    cmp-long v9, v7, v15

    if-eqz v9, :cond_14

    iget-wide v9, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzq:J

    cmp-long v11, v9, v15

    if-eqz v11, :cond_14

    cmp-long v11, v1, v15

    if-nez v11, :cond_13

    goto :goto_3

    :cond_13
    sub-long/2addr v3, v5

    sub-long/2addr v7, v9

    mul-long v7, v7, v24

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:F

    float-to-double v5, v5

    long-to-float v1, v1

    long-to-double v7, v7

    div-double/2addr v7, v5

    double-to-long v5, v7

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v2

    float-to-long v1, v1

    add-long/2addr v5, v1

    cmp-long v1, v3, v5

    if-gez v1, :cond_14

    return v29

    :cond_14
    :goto_3
    return v27

    .line 18
    :cond_15
    invoke-virtual/range {p15 .. p15}, Lcom/google/android/gms/internal/ads/zzaei;->zzf()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v10, v11}, Lcom/google/android/gms/internal/ads/zzaek;->zzs(JJ)V

    return v28

    :cond_16
    :goto_4
    return v18
.end method

.method public final zzn()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzaer;->zzd()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:J

    const/4 v2, 0x1

    .line 2
    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/ads/zzaek;->zzq(I)V

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzm:Z

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzaek;->zzr()V

    return-void
.end method

.method public final zzo(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzaer;->zza(I)V

    return-void
.end method

.method public final zzp(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1
    :goto_0
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgvz;->zza(Z)V

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:F

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaek;->zzc:Lcom/google/android/gms/internal/ads/zzaer;

    .line 2
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzaer;->zze(F)V

    return-void
.end method
