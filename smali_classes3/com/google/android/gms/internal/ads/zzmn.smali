.class final Lcom/google/android/gms/internal/ads/zzmn;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzbd;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzbe;

.field private final zzc:Lcom/google/android/gms/internal/ads/zznu;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzea;

.field private zze:J

.field private zzf:I

.field private zzg:Z

.field private zzh:Lcom/google/android/gms/internal/ads/zzkb;

.field private zzi:Lcom/google/android/gms/internal/ads/zzmk;

.field private final zzj:[Lcom/google/android/gms/internal/ads/zzmk;

.field private final zzk:[Lcom/google/android/gms/internal/ads/zzmk;

.field private zzl:Lcom/google/android/gms/internal/ads/zzmk;

.field private zzm:Lcom/google/android/gms/internal/ads/zzmk;

.field private zzn:I

.field private zzo:Ljava/lang/Object;

.field private zzp:J

.field private zzq:Ljava/util/List;

.field private final zzr:Lcom/google/android/gms/internal/ads/zzlv;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/ads/zznu;Lcom/google/android/gms/internal/ads/zzea;Lcom/google/android/gms/internal/ads/zzlv;Lcom/google/android/gms/internal/ads/zzkb;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzc:Lcom/google/android/gms/internal/ads/zznu;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzd:Lcom/google/android/gms/internal/ads/zzea;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzr:Lcom/google/android/gms/internal/ads/zzlv;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzh:Lcom/google/android/gms/internal/ads/zzkb;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzbd;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzbd;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    .line 2
    new-instance p1, Lcom/google/android/gms/internal/ads/zzbe;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzbe;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    new-instance p1, Ljava/util/ArrayList;

    .line 3
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    const/4 p1, 0x2

    new-array p2, p1, [Lcom/google/android/gms/internal/ads/zzmk;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    new-array p1, p1, [Lcom/google/android/gms/internal/ads/zzmk;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    return-void
.end method

.method private static zzD(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJLcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzxt;
    .locals 9

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object/from16 v4, p7

    .line 1
    invoke-virtual {p0, p1, v4}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    iget v5, v4, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    const-wide/16 v6, 0x0

    move-object v8, p6

    .line 2
    invoke-virtual {p0, v5, p6, v6, v7}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    .line 3
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    .line 4
    invoke-virtual/range {p7 .. p7}, Lcom/google/android/gms/internal/ads/zzbd;->zzb()I

    .line 5
    invoke-virtual {p0, p1, v4}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    .line 6
    invoke-virtual {v4, p2, p3}, Lcom/google/android/gms/internal/ads/zzbd;->zze(J)I

    move-result v5

    const/4 v0, -0x1

    if-ne v5, v0, :cond_0

    .line 7
    invoke-virtual {v4, p2, p3}, Lcom/google/android/gms/internal/ads/zzbd;->zzf(J)I

    move-result v0

    new-instance v2, Lcom/google/android/gms/internal/ads/zzxt;

    move-wide v6, p4

    invoke-direct {v2, p1, p4, p5, v0}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;JI)V

    return-object v2

    :cond_0
    move-wide v6, p4

    .line 8
    invoke-virtual {v4, v5}, Lcom/google/android/gms/internal/ads/zzbd;->zzd(I)I

    move-result v3

    new-instance v8, Lcom/google/android/gms/internal/ads/zzxt;

    move-object v0, v8

    move-object v1, p1

    move v2, v5

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;IIJ)V

    return-object v8
.end method

.method private final zzE()V
    .locals 4

    .line 1
    sget v0, Lcom/google/android/gms/internal/ads/zzgzb;->zzd:I

    new-instance v0, Lcom/google/android/gms/internal/ads/zzgyy;

    .line 2
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyy;-><init>()V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    :goto_0
    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 3
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgyy;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgyy;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 5
    :cond_1
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 4
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    .line 3
    :goto_1
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzd:Lcom/google/android/gms/internal/ads/zzea;

    new-instance v3, Lcom/google/android/gms/internal/ads/zzmm;

    invoke-direct {v3, p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzmm;-><init>(Lcom/google/android/gms/internal/ads/zzmn;Lcom/google/android/gms/internal/ads/zzgyy;Lcom/google/android/gms/internal/ads/zzxt;)V

    .line 5
    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zzea;->zzm(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private final zzF(Ljava/lang/Object;)J
    .locals 3

    const/4 v0, 0x0

    .line 1
    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 2
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    .line 3
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    iget-object p1, v1, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v0, p1, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    return-wide v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private final zzG(Lcom/google/android/gms/internal/ads/zzbf;)I
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v1

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    iget v5, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzf:I

    iget-boolean v6, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzg:Z

    move-object v1, p1

    .line 2
    invoke-virtual/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzbf;->zzl(ILcom/google/android/gms/internal/ads/zzbd;Lcom/google/android/gms/internal/ads/zzbe;IZ)I

    move-result v2

    .line 7
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    iget-boolean v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zzg:Z

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v1

    const/4 v3, -0x1

    if-eq v2, v3, :cond_4

    if-nez v1, :cond_2

    goto :goto_2

    .line 6
    :cond_2
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    .line 4
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v3

    if-eq v3, v2, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v1

    goto :goto_0

    .line 5
    :cond_4
    :goto_2
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzmn;->zzv(Lcom/google/android/gms/internal/ads/zzmk;)I

    move-result v1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 6
    invoke-virtual {p0, p1, v2}, Lcom/google/android/gms/internal/ads/zzmn;->zzA(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzml;)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object p1

    iput-object p1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    return v1
.end method

.method private final zzH(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzmk;J)Lcom/google/android/gms/internal/ads/zzml;
    .locals 23

    move-object/from16 v11, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    .line 1
    iget-object v10, v9, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/ads/zzmk;->zza()J

    move-result-wide v0

    iget-wide v12, v10, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    add-long/2addr v0, v12

    .line 2
    iget-boolean v2, v10, Lcom/google/android/gms/internal/ads/zzml;->zzg:Z

    sub-long v6, v0, p3

    const/4 v15, -0x1

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_7

    .line 3
    iget-object v12, v10, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-object v13, v12, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    invoke-virtual {v8, v13}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v1

    iget-object v3, v11, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    iget-object v2, v11, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    iget v0, v11, Lcom/google/android/gms/internal/ads/zzmn;->zzf:I

    iget-boolean v5, v11, Lcom/google/android/gms/internal/ads/zzmn;->zzg:Z

    move v4, v0

    move-object/from16 v0, p1

    move-object/from16 v18, v2

    move-object v2, v3

    move-object v14, v3

    move-object/from16 v3, v18

    move-object/from16 v20, v10

    const-wide/16 v9, 0x0

    .line 4
    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzbf;->zzl(ILcom/google/android/gms/internal/ads/zzbd;Lcom/google/android/gms/internal/ads/zzbe;IZ)I

    move-result v0

    if-ne v0, v15, :cond_0

    :goto_0
    const/4 v14, 0x0

    goto/16 :goto_7

    :cond_0
    const/4 v1, 0x1

    .line 5
    invoke-virtual {v8, v0, v14, v1}, Lcom/google/android/gms/internal/ads/zzbf;->zzd(ILcom/google/android/gms/internal/ads/zzbd;Z)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v1

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-object v1, v14, Lcom/google/android/gms/internal/ads/zzbd;->zzb:Ljava/lang/Object;

    .line 21
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    iget-wide v4, v12, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object/from16 v12, v18

    .line 6
    invoke-virtual {v8, v3, v12, v9, v10}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    move-result-object v2

    .line 7
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzbe;->zzn:I

    if-ne v2, v0, :cond_5

    iget v0, v14, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-wide v1, v14, Lcom/google/android/gms/internal/ads/zzbd;->zzd:J

    .line 8
    invoke-static {v8, v0, v1, v2, v12}, Lcom/google/android/gms/internal/ads/zzmn;->zzP(Lcom/google/android/gms/internal/ads/zzbf;IJLcom/google/android/gms/internal/ads/zzbe;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9
    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    move-wide v9, v0

    goto :goto_1

    :cond_1
    move-wide/from16 v9, v16

    :goto_1
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p1

    move-object v1, v12

    move-object v2, v14

    move-wide v6, v9

    .line 10
    invoke-virtual/range {v0 .. v7}, Lcom/google/android/gms/internal/ads/zzbf;->zzn(Lcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;IJJ)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 11
    :cond_2
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 12
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    .line 13
    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 14
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    goto :goto_2

    .line 15
    :cond_3
    invoke-direct {v11, v1}, Lcom/google/android/gms/internal/ads/zzmn;->zzF(Ljava/lang/Object;)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_4

    iget-wide v4, v11, Lcom/google/android/gms/internal/ads/zzmn;->zze:J

    const-wide/16 v6, 0x1

    add-long/2addr v6, v4

    iput-wide v6, v11, Lcom/google/android/gms/internal/ads/zzmn;->zze:J

    :cond_4
    :goto_2
    move-wide/from16 v18, v2

    move-wide/from16 v21, v9

    move-wide/from16 v9, v16

    goto :goto_3

    :cond_5
    move-wide/from16 v18, v9

    move-wide/from16 v21, v16

    :goto_3
    move-object/from16 v0, p1

    move-wide/from16 v2, v18

    move-object v6, v12

    move-object v7, v14

    .line 16
    invoke-static/range {v0 .. v7}, Lcom/google/android/gms/internal/ads/zzmn;->zzD(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJLcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzxt;

    move-result-object v2

    cmp-long v0, v9, v16

    if-eqz v0, :cond_6

    move-object/from16 v0, v20

    .line 17
    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzml;->zzd:J

    cmp-long v0, v0, v16

    if-eqz v0, :cond_6

    .line 18
    invoke-virtual {v8, v13, v14}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzbd;->zzb()I

    iget-object v0, v14, Lcom/google/android/gms/internal/ads/zzbd;->zzg:Lcom/google/android/gms/internal/ads/zzc;

    .line 19
    iget v0, v0, Lcom/google/android/gms/internal/ads/zzc;->zzd:I

    :cond_6
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v3, v9

    move-wide/from16 v5, v18

    move-wide/from16 v7, v21

    .line 20
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzI(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;JJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v14

    goto/16 :goto_7

    :cond_7
    move-object v0, v10

    const-wide/16 v9, 0x0

    .line 22
    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-object v4, v14, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    iget-object v2, v11, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    .line 23
    invoke-virtual {v8, v4, v2}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result v1

    if-eqz v1, :cond_d

    iget v12, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    .line 24
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzbd;->zzg(I)I

    move-result v1

    if-ne v1, v15, :cond_8

    goto/16 :goto_0

    :cond_8
    iget v1, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzc:I

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzg:Lcom/google/android/gms/internal/ads/zzc;

    .line 25
    invoke-virtual {v3, v12}, Lcom/google/android/gms/internal/ads/zzc;->zza(I)Lcom/google/android/gms/internal/ads/zza;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zza;->zza(I)I

    move-result v5

    if-gez v5, :cond_9

    .line 26
    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzml;->zzd:J

    iget-wide v9, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move v3, v12

    move v4, v5

    move-wide v5, v6

    move-wide v7, v9

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzJ(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;IIJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v14

    goto/16 :goto_7

    .line 27
    :cond_9
    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzml;->zzd:J

    cmp-long v3, v0, v16

    if-nez v3, :cond_c

    iget-object v1, v11, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    iget v0, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-wide v9, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzd:J

    .line 28
    invoke-static {v8, v0, v9, v10, v1}, Lcom/google/android/gms/internal/ads/zzmn;->zzP(Lcom/google/android/gms/internal/ads/zzbf;IJLcom/google/android/gms/internal/ads/zzbe;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-wide/16 v9, 0x0

    .line 29
    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    move-wide v9, v5

    goto :goto_4

    :cond_a
    move-wide/from16 v9, v16

    :goto_4
    iget v3, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p1

    move-object v13, v4

    move-wide v4, v5

    move-wide v6, v9

    .line 30
    invoke-virtual/range {v0 .. v7}, Lcom/google/android/gms/internal/ads/zzbf;->zzn(Lcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;IJJ)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    .line 31
    :cond_b
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    move-wide v5, v9

    goto :goto_5

    :cond_c
    move-object v13, v4

    move-wide/from16 v5, v16

    move-wide/from16 v16, v0

    .line 32
    :goto_5
    invoke-direct {v11, v8, v13, v12}, Lcom/google/android/gms/internal/ads/zzmn;->zzO(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;I)J

    const-wide/16 v2, 0x0

    .line 33
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iget-wide v9, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v13

    move-wide/from16 v7, v16

    .line 34
    invoke-direct/range {v0 .. v10}, Lcom/google/android/gms/internal/ads/zzmn;->zzK(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v14

    goto :goto_7

    :cond_d
    move-object v3, v4

    iget v0, v14, Lcom/google/android/gms/internal/ads/zzxt;->zze:I

    if-eq v0, v15, :cond_e

    .line 35
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzbd;->zzb()I

    if-ne v0, v15, :cond_e

    iget-object v0, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzg:Lcom/google/android/gms/internal/ads/zzc;

    .line 36
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzc;->zza(I)Lcom/google/android/gms/internal/ads/zza;

    goto :goto_6

    :cond_e
    move v15, v0

    .line 37
    :goto_6
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzbd;->zzd(I)I

    move-result v4

    .line 38
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    .line 39
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzbd;->zzg(I)I

    move-result v0

    if-eq v4, v0, :cond_f

    iget-wide v9, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v15

    move-wide v5, v12

    move-wide v7, v9

    .line 42
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzJ(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;IIJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v14

    goto :goto_7

    .line 40
    :cond_f
    invoke-direct {v11, v8, v3, v15}, Lcom/google/android/gms/internal/ads/zzmn;->zzO(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;I)J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v9, v14, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    const-wide/16 v14, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move-wide v3, v14

    move-wide v7, v12

    .line 41
    invoke-direct/range {v0 .. v10}, Lcom/google/android/gms/internal/ads/zzmn;->zzK(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v14

    :goto_7
    return-object v14
.end method

.method private final zzI(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;JJJ)Lcom/google/android/gms/internal/ads/zzml;
    .locals 12

    move-object v0, p2

    .line 1
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    move-object v11, p0

    iget-object v1, v11, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    move-object v3, p1

    invoke-virtual {p1, v2, v1}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    .line 2
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    iget v4, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzc:I

    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object v0, p0

    move-object v1, p1

    move v3, v4

    move v4, v5

    move-wide v5, p3

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzJ(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;IIJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v0

    return-object v0

    .line 4
    :cond_0
    iget-wide v9, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-wide v7, p3

    invoke-direct/range {v0 .. v10}, Lcom/google/android/gms/internal/ads/zzmn;->zzK(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v0

    return-object v0
.end method

.method private final zzJ(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;IIJJ)Lcom/google/android/gms/internal/ads/zzml;
    .locals 16

    .line 1
    new-instance v6, Lcom/google/android/gms/internal/ads/zzxt;

    move-object v0, v6

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-wide/from16 v4, p7

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;IIJ)V

    iget-object v0, v6, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    iget v1, v6, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    iget v2, v6, Lcom/google/android/gms/internal/ads/zzxt;->zzc:I

    move-object/from16 v14, p0

    iget-object v3, v14, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    move-object/from16 v4, p1

    .line 2
    invoke-virtual {v4, v0, v3}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v0

    .line 3
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzbd;->zzh(II)J

    move-result-wide v8

    move/from16 v0, p3

    .line 4
    invoke-virtual {v3, v0}, Lcom/google/android/gms/internal/ads/zzbd;->zzd(I)I

    move-result v0

    move/from16 v2, p4

    if-ne v2, v0, :cond_0

    .line 5
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzbd;->zzi()J

    .line 6
    :cond_0
    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v8, v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    cmp-long v0, v8, v1

    if-gtz v0, :cond_1

    const-wide/16 v3, -0x1

    add-long/2addr v3, v8

    .line 7
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    move-wide v2, v0

    goto :goto_0

    :cond_1
    move-wide v2, v1

    :goto_0
    new-instance v15, Lcom/google/android/gms/internal/ads/zzml;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, v15

    move-object v1, v6

    move-wide/from16 v6, p5

    .line 8
    invoke-direct/range {v0 .. v13}, Lcom/google/android/gms/internal/ads/zzml;-><init>(Lcom/google/android/gms/internal/ads/zzxt;JJJJZZZZ)V

    return-object v15
.end method

.method private final zzK(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJJJ)Lcom/google/android/gms/internal/ads/zzml;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    .line 1
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {v1, v2, v5}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    .line 2
    invoke-virtual {v5, v3, v4}, Lcom/google/android/gms/internal/ads/zzbd;->zzf(J)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    .line 3
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    :cond_0
    if-eq v6, v7, :cond_1

    .line 4
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    :cond_1
    new-instance v9, Lcom/google/android/gms/internal/ads/zzxt;

    move-wide/from16 v7, p9

    .line 5
    invoke-direct {v9, v2, v7, v8, v6}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;JI)V

    invoke-static {v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzR(Lcom/google/android/gms/internal/ads/zzxt;)Z

    move-result v2

    .line 6
    invoke-direct {v0, v1, v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzL(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)Z

    move-result v20

    .line 7
    invoke-direct {v0, v1, v9, v2}, Lcom/google/android/gms/internal/ads/zzmn;->zzM(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;Z)Z

    move-result v21

    .line 8
    invoke-direct {v0, v1, v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzN(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)J

    move-result-wide v16

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v16, v5

    if-eqz v1, :cond_2

    cmp-long v1, v3, v16

    if-ltz v1, :cond_2

    const-wide/16 v3, -0x1

    add-long v3, v16, v3

    const-wide/16 v5, 0x0

    .line 9
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :cond_2
    move-wide v10, v3

    new-instance v1, Lcom/google/android/gms/internal/ads/zzml;

    const/16 v18, 0x0

    move-object v8, v1

    move-wide/from16 v12, p5

    move-wide/from16 v14, p7

    move/from16 v19, v2

    .line 10
    invoke-direct/range {v8 .. v21}, Lcom/google/android/gms/internal/ads/zzml;-><init>(Lcom/google/android/gms/internal/ads/zzxt;JJJJZZZZ)V

    return-object v1
.end method

.method private final zzL(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)Z
    .locals 5

    .line 1
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zzmn;->zzR(Lcom/google/android/gms/internal/ads/zzxt;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object p2, p2, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v0

    iget v0, v0, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    .line 2
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result p2

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    const-wide/16 v3, 0x0

    .line 3
    invoke-virtual {p1, v0, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    move-result-object p1

    .line 4
    iget p1, p1, Lcom/google/android/gms/internal/ads/zzbe;->zzo:I

    if-ne p1, p2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method private final zzM(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;Z)Z
    .locals 6

    .line 1
    iget-object p2, p2, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    const/4 p2, 0x0

    .line 2
    invoke-virtual {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzbf;->zzd(ILcom/google/android/gms/internal/ads/zzbd;Z)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v0

    .line 3
    iget v0, v0, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    const-wide/16 v4, 0x0

    .line 4
    invoke-virtual {p1, v0, v3, v4, v5}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    move-result-object v0

    .line 5
    iget-boolean v0, v0, Lcom/google/android/gms/internal/ads/zzbe;->zzi:Z

    if-nez v0, :cond_0

    iget v4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzf:I

    iget-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzg:Z

    move-object v0, p1

    .line 6
    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzbf;->zzl(ILcom/google/android/gms/internal/ads/zzbd;Lcom/google/android/gms/internal/ads/zzbe;IZ)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return p2
.end method

.method private final zzN(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)J
    .locals 2

    .line 1
    iget-object v0, p2, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p2, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    iget p2, p2, Lcom/google/android/gms/internal/ads/zzxt;->zzc:I

    .line 2
    invoke-virtual {v1, p1, p2}, Lcom/google/android/gms/internal/ads/zzbd;->zzh(II)J

    move-result-wide p1

    return-wide p1

    :cond_0
    iget p1, p2, Lcom/google/android/gms/internal/ads/zzxt;->zze:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1

    .line 3
    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/ads/zzbd;->zzc(I)J

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_1
    iget-wide p1, v1, Lcom/google/android/gms/internal/ads/zzbd;->zzd:J

    return-wide p1
.end method

.method private final zzO(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;I)J
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    .line 2
    invoke-virtual {v0, p3}, Lcom/google/android/gms/internal/ads/zzbd;->zzc(I)J

    iget-object p1, v0, Lcom/google/android/gms/internal/ads/zzbd;->zzg:Lcom/google/android/gms/internal/ads/zzc;

    .line 3
    invoke-virtual {p1, p3}, Lcom/google/android/gms/internal/ads/zzc;->zza(I)Lcom/google/android/gms/internal/ads/zza;

    move-result-object p1

    iget-wide p1, p1, Lcom/google/android/gms/internal/ads/zza;->zzi:J

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method private static zzP(Lcom/google/android/gms/internal/ads/zzbf;IJLcom/google/android/gms/internal/ads/zzbe;)Z
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p2, p2, v0

    const/4 p3, 0x0

    if-nez p2, :cond_0

    const-wide/16 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, p4, v0, v1}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    iget-boolean p0, p4, Lcom/google/android/gms/internal/ads/zzbe;->zzi:Z

    if-eqz p0, :cond_0

    iget-boolean p0, p4, Lcom/google/android/gms/internal/ads/zzbe;->zzk:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return p3
.end method

.method private static final zzQ([Lcom/google/android/gms/internal/ads/zzmk;[JLcom/google/android/gms/internal/ads/zzmk;J)Z
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_5

    .line 1
    aget-object v2, p0, v1

    if-nez v2, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v3

    :goto_1
    if-eqz v3, :cond_2

    .line 2
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v3

    goto :goto_1

    .line 3
    :cond_2
    invoke-virtual {v2, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    aget-wide v2, p1, v1

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v4, v2, v4

    if-eqz v4, :cond_3

    cmp-long v2, v2, p3

    if-ltz v2, :cond_4

    :cond_3
    :goto_2
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method private static final zzR(Lcom/google/android/gms/internal/ads/zzxt;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result v0

    if-nez v0, :cond_0

    iget p0, p0, Lcom/google/android/gms/internal/ads/zzxt;->zze:I

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final zzA(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzml;)Lcom/google/android/gms/internal/ads/zzml;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzmn;->zzR(Lcom/google/android/gms/internal/ads/zzxt;)Z

    move-result v12

    .line 2
    invoke-direct {v0, v1, v3}, Lcom/google/android/gms/internal/ads/zzmn;->zzL(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)Z

    move-result v13

    .line 3
    invoke-direct {v0, v1, v3, v12}, Lcom/google/android/gms/internal/ads/zzmn;->zzM(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;Z)Z

    move-result v14

    .line 4
    invoke-direct {v0, v1, v3}, Lcom/google/android/gms/internal/ads/zzmn;->zzN(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;)J

    move-result-wide v9

    iget-object v4, v3, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    .line 5
    invoke-virtual {v1, v4, v5}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v3, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    .line 6
    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    goto :goto_0

    .line 8
    :cond_0
    iget v1, v3, Lcom/google/android/gms/internal/ads/zzxt;->zze:I

    const/4 v4, -0x1

    if-eq v1, v4, :cond_1

    .line 7
    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzbd;->zzj(I)Z

    .line 6
    :cond_1
    :goto_0
    new-instance v15, Lcom/google/android/gms/internal/ads/zzml;

    .line 8
    iget-wide v4, v2, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    iget-wide v6, v2, Lcom/google/android/gms/internal/ads/zzml;->zzc:J

    iget-wide v1, v2, Lcom/google/android/gms/internal/ads/zzml;->zzd:J

    const/4 v11, 0x0

    move-wide/from16 v16, v1

    move-object v1, v15

    move-object v2, v3

    move-wide v3, v4

    move-wide v5, v6

    move-wide/from16 v7, v16

    invoke-direct/range {v1 .. v14}, Lcom/google/android/gms/internal/ads/zzml;-><init>(Lcom/google/android/gms/internal/ads/zzxt;JJJJZZZZ)V

    return-object v15
.end method

.method public final zzB(Lcom/google/android/gms/internal/ads/zzna;Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JZZ)Lcom/google/android/gms/internal/ads/zzxt;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-wide/from16 v11, p4

    .line 1
    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmn;->zza:Lcom/google/android/gms/internal/ads/zzbd;

    invoke-virtual {v9, v10, v13}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v1

    iget v1, v1, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzo:Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v14, -0x1

    if-eqz v2, :cond_1

    .line 2
    invoke-virtual {v9, v2}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v2

    if-eq v2, v14, :cond_1

    .line 3
    invoke-virtual {v9, v2, v13, v3}, Lcom/google/android/gms/internal/ads/zzbf;->zzd(ILcom/google/android/gms/internal/ads/zzbd;Z)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v2

    .line 4
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    if-ne v2, v1, :cond_1

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzp:J

    :cond_0
    :goto_0
    move-wide v7, v1

    goto :goto_3

    .line 26
    :cond_1
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    :goto_1
    if-eqz v2, :cond_3

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    .line 5
    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v1, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 6
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v1, v1, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v2

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    :goto_2
    if-eqz v2, :cond_5

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    .line 7
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v4

    if-eq v4, v14, :cond_4

    .line 8
    invoke-virtual {v9, v4, v13, v3}, Lcom/google/android/gms/internal/ads/zzbf;->zzd(ILcom/google/android/gms/internal/ads/zzbd;Z)Lcom/google/android/gms/internal/ads/zzbd;

    move-result-object v4

    .line 9
    iget v4, v4, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    if-ne v4, v1, :cond_4

    iget-object v1, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 10
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v1, v1, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v2

    goto :goto_2

    .line 11
    :cond_5
    invoke-direct {v0, v10}, Lcom/google/android/gms/internal/ads/zzmn;->zzF(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-eqz v3, :cond_6

    goto :goto_0

    :cond_6
    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmn;->zze:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, v0, Lcom/google/android/gms/internal/ads/zzmn;->zze:J

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    if-nez v3, :cond_0

    iput-object v10, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzo:Ljava/lang/Object;

    iput-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzp:J

    goto :goto_0

    :goto_3
    if-nez p6, :cond_8

    if-nez p7, :cond_8

    move-object/from16 v1, p1

    .line 12
    iget-object v14, v1, Lcom/google/android/gms/internal/ads/zzna;->zzb:Lcom/google/android/gms/internal/ads/zzxt;

    iget-object v15, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-wide/from16 v3, p4

    move-wide v5, v7

    move-wide/from16 v16, v7

    move-object v7, v15

    move-object v8, v13

    .line 13
    invoke-static/range {v1 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzD(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJLcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzxt;

    move-result-object v1

    .line 14
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzxt;->zzb()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v14, v1}, Lcom/google/android/gms/internal/ads/zzxt;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-object v14

    .line 15
    :cond_7
    invoke-virtual {v9, v10, v13}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    .line 16
    invoke-virtual {v13, v11, v12}, Lcom/google/android/gms/internal/ads/zzbd;->zzf(J)I

    move-result v1

    new-instance v2, Lcom/google/android/gms/internal/ads/zzxt;

    move-wide/from16 v5, v16

    invoke-direct {v2, v10, v5, v6, v1}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;JI)V

    return-object v2

    :cond_8
    move-wide v5, v7

    .line 17
    invoke-virtual {v9, v10, v13}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    iget v1, v13, Lcom/google/android/gms/internal/ads/zzbd;->zzc:I

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzb:Lcom/google/android/gms/internal/ads/zzbe;

    const-wide/16 v3, 0x0

    .line 18
    invoke-virtual {v9, v1, v7, v3, v4}, Lcom/google/android/gms/internal/ads/zzbf;->zzb(ILcom/google/android/gms/internal/ads/zzbe;J)Lcom/google/android/gms/internal/ads/zzbe;

    .line 19
    invoke-virtual/range {p2 .. p3}, Lcom/google/android/gms/internal/ads/zzbf;->zze(Ljava/lang/Object;)I

    move-result v1

    move-object v2, v10

    :goto_4
    iget v8, v7, Lcom/google/android/gms/internal/ads/zzbe;->zzn:I

    if-lt v1, v8, :cond_a

    const/4 v8, 0x1

    .line 20
    invoke-virtual {v9, v1, v13, v8}, Lcom/google/android/gms/internal/ads/zzbf;->zzd(ILcom/google/android/gms/internal/ads/zzbd;Z)Lcom/google/android/gms/internal/ads/zzbd;

    .line 21
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzbd;->zzb()I

    iget-wide v3, v13, Lcom/google/android/gms/internal/ads/zzbd;->zzd:J

    .line 22
    invoke-virtual {v13, v3, v4}, Lcom/google/android/gms/internal/ads/zzbd;->zze(J)I

    move-result v3

    if-eq v3, v14, :cond_9

    iget-object v2, v13, Lcom/google/android/gms/internal/ads/zzbd;->zzb:Ljava/lang/Object;

    .line 27
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_9
    add-int/lit8 v1, v1, -0x1

    const-wide/16 v3, 0x0

    goto :goto_4

    :cond_a
    move-object/from16 v1, p2

    const-wide/16 v15, 0x0

    move-wide/from16 v3, p4

    move-object v8, v13

    .line 23
    invoke-static/range {v1 .. v8}, Lcom/google/android/gms/internal/ads/zzmn;->zzD(Lcom/google/android/gms/internal/ads/zzbf;Ljava/lang/Object;JJLcom/google/android/gms/internal/ads/zzbe;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzxt;

    move-result-object v1

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzxt;->zzb:I

    if-eq v2, v14, :cond_b

    if-nez p6, :cond_b

    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzxt;->zza:Ljava/lang/Object;

    .line 24
    invoke-virtual {v9, v3, v13}, Lcom/google/android/gms/internal/ads/zzbf;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzbd;)Lcom/google/android/gms/internal/ads/zzbd;

    iget-object v4, v13, Lcom/google/android/gms/internal/ads/zzbd;->zzg:Lcom/google/android/gms/internal/ads/zzc;

    .line 25
    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzc;->zza(I)Lcom/google/android/gms/internal/ads/zza;

    move-result-object v2

    iget-wide v4, v2, Lcom/google/android/gms/internal/ads/zza;->zza:J

    cmp-long v2, v11, v15

    if-eqz v2, :cond_b

    .line 26
    invoke-virtual {v13, v11, v12}, Lcom/google/android/gms/internal/ads/zzbd;->zzf(J)I

    move-result v2

    iget-wide v4, v1, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    new-instance v1, Lcom/google/android/gms/internal/ads/zzxt;

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/google/android/gms/internal/ads/zzxt;-><init>(Ljava/lang/Object;JI)V

    :cond_b
    return-object v1
.end method

.method final synthetic zzC(Lcom/google/android/gms/internal/ads/zzgyy;Lcom/google/android/gms/internal/ads/zzxt;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzc:Lcom/google/android/gms/internal/ads/zznu;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgyy;->zzi()Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zznu;->zzz(Ljava/util/List;Lcom/google/android/gms/internal/ads/zzxt;)V

    return-void
.end method

.method public final zza(Lcom/google/android/gms/internal/ads/zzbf;I)I
    .locals 0

    .line 1
    iput p2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzf:I

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzmn;->zzG(Lcom/google/android/gms/internal/ads/zzbf;)I

    move-result p1

    return p1
.end method

.method public final zzb(Lcom/google/android/gms/internal/ads/zzbf;Z)I
    .locals 0

    .line 1
    iput-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzg:Z

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzmn;->zzG(Lcom/google/android/gms/internal/ads/zzbf;)I

    move-result p1

    return p1
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzkb;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzh:Lcom/google/android/gms/internal/ads/zzkb;

    iget-wide p1, p2, Lcom/google/android/gms/internal/ads/zzkb;->zzb:J

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzj()V

    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzxr;)Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zza:Lcom/google/android/gms/internal/ads/zzxr;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final zze(Lcom/google/android/gms/internal/ads/zzxr;)Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zza:Lcom/google/android/gms/internal/ads/zzxr;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final zzf(J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzmk;->zzi(J)V

    :cond_0
    return-void
.end method

.method public final zzg()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    iget-boolean v2, v2, Lcom/google/android/gms/internal/ads/zzml;->zzi:Z

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzd()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v4, v6

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    const/16 v2, 0x64

    if-ge v0, v2, :cond_0

    goto :goto_0

    :cond_0
    return v3

    :cond_1
    move v1, v3

    :cond_2
    :goto_0
    return v1
.end method

.method public final zzh(JLcom/google/android/gms/internal/ads/zzna;)Lcom/google/android/gms/internal/ads/zzml;
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    if-nez v0, :cond_0

    iget-object v2, p3, Lcom/google/android/gms/internal/ads/zzna;->zza:Lcom/google/android/gms/internal/ads/zzbf;

    iget-object v3, p3, Lcom/google/android/gms/internal/ads/zzna;->zzb:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v4, p3, Lcom/google/android/gms/internal/ads/zzna;->zzc:J

    iget-wide v6, p3, Lcom/google/android/gms/internal/ads/zzna;->zzt:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzI(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzxt;JJJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object p1

    goto :goto_0

    .line 2
    :cond_0
    iget-object p3, p3, Lcom/google/android/gms/internal/ads/zzna;->zza:Lcom/google/android/gms/internal/ads/zzbf;

    invoke-direct {p0, p3, v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzmn;->zzH(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzmk;J)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final zzi(Lcom/google/android/gms/internal/ads/zzml;)Lcom/google/android/gms/internal/ads/zzmk;
    .locals 11

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    if-nez v0, :cond_0

    const-wide v0, 0xe8d4a51000L

    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zza()J

    move-result-wide v1

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 1
    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    add-long/2addr v1, v3

    iget-wide v3, p1, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    sub-long v0, v1, v3

    :goto_0
    const/4 v2, 0x0

    .line 2
    :goto_1
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 3
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 4
    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    iget-wide v7, p1, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v9, v5, v9

    if-eqz v9, :cond_1

    cmp-long v5, v5, v7

    if-nez v5, :cond_2

    :cond_1
    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    iget-wide v7, p1, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    cmp-long v5, v5, v7

    if-nez v5, :cond_2

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-object v5, p1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    .line 5
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzxt;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 6
    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzmk;

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move-object v2, v4

    :goto_2
    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzr:Lcom/google/android/gms/internal/ads/zzlv;

    .line 7
    invoke-virtual {v2, p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzlv;->zza(Lcom/google/android/gms/internal/ads/zzml;J)Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v2

    goto :goto_3

    .line 11
    :cond_4
    iput-object p1, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 8
    invoke-virtual {v2, v0, v1}, Lcom/google/android/gms/internal/ads/zzmk;->zzb(J)V

    .line 7
    :goto_3
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    if-eqz p1, :cond_5

    .line 9
    invoke-virtual {p1, v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzo(Lcom/google/android/gms/internal/ads/zzmk;)V

    goto :goto_4

    .line 12
    :cond_5
    iput-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    .line 10
    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    .line 11
    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 9
    :goto_4
    iput-object v4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzo:Ljava/lang/Object;

    iput-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    .line 12
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    return-object v2
.end method

.method public final zzj()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    .line 2
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 4
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzn()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzw()V

    :cond_1
    return-void
.end method

.method public final zzk()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    return-object v0
.end method

.method public final zzl()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    return-object v0
.end method

.method public final zzm()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    return-object v0
.end method

.method public final zzn(I)Lcom/google/android/gms/internal/ads/zzmk;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final zzo()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    :goto_0
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    aget-object v3, v1, v2

    .line 2
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public final zzp()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 6

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    :goto_0
    if-eqz v1, :cond_2

    move v4, v2

    :goto_1
    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 1
    aget-object v5, v0, v4

    .line 2
    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v3, v1

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v1

    goto :goto_0

    :cond_2
    return-object v3
.end method

.method public final zzq(I)Lcom/google/android/gms/internal/ads/zzmk;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final zzr()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    :goto_0
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    aget-object v3, v1, v2

    .line 2
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public final zzs()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    aget-object v4, v3, v1

    aget-object v5, v2, v1

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2
    aget-object v4, v2, v1

    .line 6
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    move-object v5, v4

    check-cast v5, Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v4

    aput-object v4, v3, v1

    .line 3
    :cond_0
    aget-object v3, v2, v1

    .line 8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v3

    aput-object v3, v2, v1

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    .line 5
    aget-object v2, v2, v1

    .line 7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    check-cast v2, Lcom/google/android/gms/internal/ads/zzmk;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    aget-object v0, v2, v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    return-object v0
.end method

.method public final zzt()V
    .locals 4

    const/4 v0, 0x0

    .line 1
    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    aget-object v2, v1, v0

    .line 3
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v2

    aput-object v2, v1, v0

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final zzu()Lcom/google/android/gms/internal/ads/zzmk;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 12
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    move v2, v0

    .line 1
    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v4, 0x2

    if-ge v2, v4, :cond_1

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 2
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v4

    aput-object v4, v3, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    :goto_1
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    if-ge v0, v4, :cond_3

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 3
    aget-object v5, v2, v0

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 4
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v3

    aput-object v3, v2, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzn()V

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    if-nez v0, :cond_4

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 6
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzo:Ljava/lang/Object;

    .line 7
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzp:J

    :cond_4
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 9
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    return-object v0

    :cond_5
    return-object v1
.end method

.method public final zzv(Lcom/google/android/gms/internal/ads/zzmk;)I
    .locals 7

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    move v0, v1

    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object p1

    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzmk;

    move v2, v1

    :goto_1
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v4, 0x2

    if-ge v2, v4, :cond_2

    .line 3
    aget-object v4, v3, v2

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 4
    aput-object v0, v3, v2

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    .line 5
    aput-object v0, v3, v2

    const/4 v0, 0x3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_2
    iget-object v5, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    if-ge v2, v4, :cond_4

    .line 6
    aget-object v6, v5, v2

    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 7
    aget-object v6, v3, v2

    aput-object v6, v5, v2

    or-int/lit8 v0, v0, 0x2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 8
    :cond_4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzmk;->zzn()V

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzmk;->zzo(Lcom/google/android/gms/internal/ads/zzmk;)V

    .line 11
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    return v0
.end method

.method public final zzw()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zze()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 3
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    .line 4
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzmk;->zze()Z

    move-result v2

    if-nez v2, :cond_1

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzm:Lcom/google/android/gms/internal/ads/zzmk;

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public final zzx(Lcom/google/android/gms/internal/ads/zzxr;)Lcom/google/android/gms/internal/ads/zzmk;
    .locals 3

    const/4 v0, 0x0

    .line 1
    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzq:Ljava/util/List;

    .line 2
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    .line 3
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzmk;->zza:Lcom/google/android/gms/internal/ads/zzxr;

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final zzy()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzb:Ljava/lang/Object;

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzo:Ljava/lang/Object;

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 2
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-wide v1, v1, Lcom/google/android/gms/internal/ads/zzxt;->zzd:J

    iput-wide v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzp:J

    :goto_0
    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzn()V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzl:Lcom/google/android/gms/internal/ads/zzmk;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    .line 4
    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    .line 5
    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzmn;->zzn:I

    .line 6
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzmn;->zzE()V

    return-void
.end method

.method public final zzz(Lcom/google/android/gms/internal/ads/zzbf;J[J[J)I
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzi:Lcom/google/android/gms/internal/ads/zzmk;

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_b

    iget-object v5, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v3, :cond_0

    invoke-virtual {v0, v1, v5}, Lcom/google/android/gms/internal/ads/zzmn;->zzA(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzml;)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v3

    move-object v10, v3

    move-object v3, v5

    goto :goto_2

    :cond_0
    move-wide/from16 v8, p2

    .line 2
    invoke-direct {v0, v1, v3, v8, v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzH(Lcom/google/android/gms/internal/ads/zzbf;Lcom/google/android/gms/internal/ads/zzmk;J)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v10

    if-eqz v10, :cond_a

    .line 3
    iget-object v11, v5, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget-object v12, v10, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    invoke-virtual {v11, v12}, Lcom/google/android/gms/internal/ads/zzxt;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    goto/16 :goto_5

    .line 4
    :cond_1
    iget-wide v11, v5, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    iget-wide v13, v10, Lcom/google/android/gms/internal/ads/zzml;->zzb:J

    cmp-long v15, v11, v13

    if-nez v15, :cond_2

    move-object/from16 v17, v5

    goto :goto_1

    .line 5
    :cond_2
    iget-wide v8, v5, Lcom/google/android/gms/internal/ads/zzml;->zzc:J

    cmp-long v16, v8, v6

    if-eqz v16, :cond_a

    move-object/from16 v17, v5

    iget-wide v4, v10, Lcom/google/android/gms/internal/ads/zzml;->zzc:J

    cmp-long v18, v4, v6

    if-eqz v18, :cond_a

    sub-long v8, v11, v8

    sub-long/2addr v13, v4

    sub-long/2addr v13, v8

    .line 6
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v8, 0x4c4b40

    cmp-long v4, v4, v8

    if-gez v4, :cond_a

    :goto_1
    if-eqz v15, :cond_3

    move-object/from16 v3, v17

    .line 7
    iget-wide v4, v3, Lcom/google/android/gms/internal/ads/zzml;->zzc:J

    .line 8
    invoke-virtual {v10, v11, v12, v4, v5}, Lcom/google/android/gms/internal/ads/zzml;->zza(JJ)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v4

    move-object v10, v4

    goto :goto_2

    :cond_3
    move-object/from16 v3, v17

    .line 9
    :goto_2
    iget-wide v4, v3, Lcom/google/android/gms/internal/ads/zzml;->zzd:J

    .line 10
    invoke-virtual {v10, v4, v5}, Lcom/google/android/gms/internal/ads/zzml;->zzb(J)Lcom/google/android/gms/internal/ads/zzml;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 11
    iget-wide v4, v3, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    iget-wide v8, v10, Lcom/google/android/gms/internal/ads/zzml;->zze:J

    cmp-long v10, v4, v8

    if-eqz v10, :cond_9

    cmp-long v1, v8, v6

    if-nez v1, :cond_4

    const-wide v8, 0x7fffffffffffffffL

    goto :goto_3

    .line 16
    :cond_4
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zza()J

    move-result-wide v10

    add-long/2addr v8, v10

    .line 11
    :goto_3
    iget-object v1, v2, Lcom/google/android/gms/internal/ads/zzmk;->zzg:Lcom/google/android/gms/internal/ads/zzml;

    .line 12
    iget-boolean v1, v1, Lcom/google/android/gms/internal/ads/zzml;->zzf:Z

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzj:[Lcom/google/android/gms/internal/ads/zzmk;

    move-object/from16 v10, p4

    .line 13
    invoke-static {v1, v10, v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzQ([Lcom/google/android/gms/internal/ads/zzmk;[JLcom/google/android/gms/internal/ads/zzmk;J)Z

    move-result v1

    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzmn;->zzk:[Lcom/google/android/gms/internal/ads/zzmk;

    move-object/from16 v11, p5

    .line 14
    invoke-static {v10, v11, v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzmn;->zzQ([Lcom/google/android/gms/internal/ads/zzmk;[JLcom/google/android/gms/internal/ads/zzmk;J)Z

    move-result v8

    .line 15
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzmn;->zzv(Lcom/google/android/gms/internal/ads/zzmk;)I

    move-result v2

    if-eqz v2, :cond_5

    return v2

    :cond_5
    if-eqz v1, :cond_7

    cmp-long v1, v4, v6

    const/4 v2, 0x1

    if-nez v1, :cond_6

    .line 16
    iget-object v1, v3, Lcom/google/android/gms/internal/ads/zzml;->zza:Lcom/google/android/gms/internal/ads/zzxt;

    iget v1, v1, Lcom/google/android/gms/internal/ads/zzxt;->zze:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_7

    :cond_6
    move v4, v2

    goto :goto_4

    :cond_7
    const/4 v4, 0x0

    :goto_4
    if-eqz v8, :cond_8

    or-int/lit8 v1, v4, 0x2

    return v1

    :cond_8
    return v4

    :cond_9
    move-object/from16 v10, p4

    move-object/from16 v11, p5

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzmk;->zzp()Lcom/google/android/gms/internal/ads/zzmk;

    move-result-object v3

    move-object/from16 v19, v3

    move-object v3, v2

    move-object/from16 v2, v19

    goto/16 :goto_0

    .line 17
    :cond_a
    :goto_5
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzmn;->zzv(Lcom/google/android/gms/internal/ads/zzmk;)I

    move-result v1

    return v1

    :cond_b
    const/4 v1, 0x0

    return v1
.end method
