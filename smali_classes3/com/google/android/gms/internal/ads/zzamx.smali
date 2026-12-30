.class public final Lcom/google/android/gms/internal/ads/zzamx;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzago;


# static fields
.field public static final synthetic zza:I


# instance fields
.field private zzA:Z

.field private zzB:I

.field private zzC:I

.field private zzD:J

.field private zzE:Lcom/google/android/gms/internal/ads/zzagr;

.field private zzF:[Lcom/google/android/gms/internal/ads/zzamw;

.field private zzG:[[J

.field private zzH:I

.field private final zzb:Lcom/google/android/gms/internal/ads/zzaof;

.field private final zzc:I

.field private final zzd:Lcom/google/android/gms/internal/ads/zzey;

.field private final zze:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzh:Ljava/util/ArrayDeque;

.field private final zzi:Lcom/google/android/gms/internal/ads/zzanb;

.field private final zzj:Ljava/util/List;

.field private final zzk:Ljava/util/List;

.field private final zzl:Ljava/util/List;

.field private zzm:Lcom/google/android/gms/internal/ads/zzgzb;

.field private zzn:I

.field private zzo:I

.field private zzp:J

.field private zzq:I

.field private zzr:Lcom/google/android/gms/internal/ads/zzey;

.field private zzs:I

.field private zzt:I

.field private zzu:I

.field private zzv:I

.field private zzw:Z

.field private zzx:Z

.field private zzy:Z

.field private zzz:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget v0, Lcom/google/android/gms/internal/ads/zzamt;->zza:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzaof;->zza:Lcom/google/android/gms/internal/ads/zzaof;

    const/16 v1, 0x10

    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzamx;-><init>(Lcom/google/android/gms/internal/ads/zzaof;I)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzaof;I)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzb:Lcom/google/android/gms/internal/ads/zzaof;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgzb;->zzi()Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzm:Lcom/google/android/gms/internal/ads/zzgzb;

    and-int/lit8 p1, p2, 0x4

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    .line 3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzanb;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzanb;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzi:Lcom/google/android/gms/internal/ads/zzanb;

    new-instance p1, Ljava/util/ArrayList;

    .line 4
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzj:Ljava/util/List;

    .line 5
    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzg:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Ljava/util/ArrayDeque;

    .line 6
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 7
    sget-object v0, Lcom/google/android/gms/internal/ads/zzgv;->zza:[B

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzey;-><init>([B)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzd:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    const/4 v0, 0x6

    .line 8
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zze:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 9
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzey;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzf:Lcom/google/android/gms/internal/ads/zzey;

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzs:I

    sget-object p1, Lcom/google/android/gms/internal/ads/zzagr;->zza:Lcom/google/android/gms/internal/ads/zzagr;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzE:Lcom/google/android/gms/internal/ads/zzagr;

    new-array p1, p2, [Lcom/google/android/gms/internal/ads/zzamw;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    new-instance p1, Ljava/util/ArrayList;

    .line 10
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzk:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    .line 11
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzl:Ljava/util/List;

    return-void
.end method

.method static synthetic zzh(Lcom/google/android/gms/internal/ads/zzanh;JJ)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzamx;->zzl(Lcom/google/android/gms/internal/ads/zzanh;J)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return-wide p3

    .line 2
    :cond_0
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzanh;->zzc:[J

    aget-wide p1, p0, p1

    .line 3
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic zzi(Lcom/google/android/gms/internal/ads/zzanh;J)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzamx;->zzl(Lcom/google/android/gms/internal/ads/zzanh;J)I

    move-result p0

    return p0
.end method

.method private final zzj()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    return-void
.end method

.method private final zzk(J)V
    .locals 44
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    :cond_0
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    const/4 v4, 0x2

    if-nez v2, :cond_39

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzgd;

    iget-wide v5, v2, Lcom/google/android/gms/internal/ads/zzgd;->zza:J

    cmp-long v2, v5, p1

    if-nez v2, :cond_39

    .line 2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/google/android/gms/internal/ads/zzgd;

    .line 3
    iget v2, v5, Lcom/google/android/gms/internal/ads/zzgd;->zzd:I

    const v6, 0x6d6f6f76

    if-ne v2, v6, :cond_38

    const v2, 0x6d657461

    .line 4
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzgd;->zzd(I)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object v2

    new-instance v6, Ljava/util/ArrayList;

    .line 5
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x3

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v12, 0x1

    if-eqz v2, :cond_c

    .line 6
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzamd;->zzd(Lcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v2

    iget-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzA:Z

    if-eqz v7, :cond_7

    .line 100
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    const-class v6, Lcom/google/android/gms/internal/ads/zzgb;

    sget-object v7, Lcom/google/android/gms/internal/ads/zzamq;->zza:Lcom/google/android/gms/internal/ads/zzamq;

    .line 9
    invoke-virtual {v2, v6, v7}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgwa;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/ads/zzgb;

    if-eqz v6, :cond_1

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzgb;->zzb:[B

    .line 10
    aget-byte v6, v6, v13

    if-nez v6, :cond_1

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzz:J

    const-wide/16 v8, 0x10

    add-long/2addr v6, v8

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzD:J

    :cond_1
    const-class v6, Lcom/google/android/gms/internal/ads/zzgb;

    sget-object v7, Lcom/google/android/gms/internal/ads/zzamr;->zza:Lcom/google/android/gms/internal/ads/zzamr;

    .line 11
    invoke-virtual {v2, v6, v7}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgwa;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/ads/zzgb;

    .line 99
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    move-object v7, v6

    check-cast v7, Lcom/google/android/gms/internal/ads/zzgb;

    .line 13
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzgb;->zzb()Ljava/util/List;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    .line 14
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    move v8, v13

    .line 15
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_6

    .line 16
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eqz v9, :cond_5

    if-eq v9, v12, :cond_4

    if-eq v9, v4, :cond_3

    if-eq v9, v14, :cond_2

    move v9, v13

    goto :goto_2

    :cond_2
    const/4 v9, 0x4

    goto :goto_2

    :cond_3
    move v9, v14

    goto :goto_2

    :cond_4
    move v9, v4

    goto :goto_2

    :cond_5
    move v9, v12

    .line 17
    :goto_2
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    move-object v11, v7

    goto :goto_4

    :cond_7
    if-eqz v2, :cond_b

    .line 95
    iget v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    and-int/lit8 v7, v7, 0x40

    if-nez v7, :cond_8

    goto :goto_3

    :cond_8
    const-class v7, Lcom/google/android/gms/internal/ads/zzgb;

    sget-object v8, Lcom/google/android/gms/internal/ads/zzamp;->zza:Lcom/google/android/gms/internal/ads/zzamp;

    .line 7
    invoke-virtual {v2, v7, v8}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgwa;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v7

    check-cast v7, Lcom/google/android/gms/internal/ads/zzgb;

    if-nez v7, :cond_9

    goto :goto_3

    .line 8
    :cond_9
    new-instance v8, Lcom/google/android/gms/internal/ads/zzey;

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzgb;->zzb:[B

    invoke-direct {v8, v7}, Lcom/google/android/gms/internal/ads/zzey;-><init>([B)V

    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzey;->zzJ()J

    move-result-wide v7

    cmp-long v9, v7, v15

    if-gtz v9, :cond_a

    goto :goto_3

    :cond_a
    iput-wide v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzz:J

    iput-boolean v12, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzy:Z

    move-object/from16 v32, v1

    goto/16 :goto_26

    :cond_b
    :goto_3
    move-object v11, v6

    goto :goto_4

    :cond_c
    move-object v11, v6

    move-object/from16 v2, v17

    .line 17
    :goto_4
    new-instance v10, Ljava/util/ArrayList;

    .line 18
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzH:I

    new-instance v9, Lcom/google/android/gms/internal/ads/zzahh;

    invoke-direct {v9}, Lcom/google/android/gms/internal/ads/zzahh;-><init>()V

    const v7, 0x75647461

    .line 19
    invoke-virtual {v5, v7}, Lcom/google/android/gms/internal/ads/zzgd;->zzc(I)Lcom/google/android/gms/internal/ads/zzge;

    move-result-object v7

    if-eqz v7, :cond_d

    .line 20
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzamd;->zzb(Lcom/google/android/gms/internal/ads/zzge;Z)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v7

    .line 21
    invoke-virtual {v9, v7}, Lcom/google/android/gms/internal/ads/zzahh;->zza(Lcom/google/android/gms/internal/ads/zzap;)Z

    move-object/from16 v18, v7

    goto :goto_5

    :cond_d
    move-object/from16 v18, v17

    :goto_5
    new-instance v7, Lcom/google/android/gms/internal/ads/zzap;

    new-array v8, v12, [Lcom/google/android/gms/internal/ads/zzao;

    const v14, 0x6d766864

    .line 22
    invoke-virtual {v5, v14}, Lcom/google/android/gms/internal/ads/zzgd;->zzc(I)Lcom/google/android/gms/internal/ads/zzge;

    move-result-object v14

    .line 98
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v12, v6, :cond_e

    move/from16 v20, v13

    goto :goto_6

    :cond_e
    move/from16 v20, v12

    .line 22
    :goto_6
    move-object v6, v14

    check-cast v6, Lcom/google/android/gms/internal/ads/zzge;

    iget-object v6, v14, Lcom/google/android/gms/internal/ads/zzge;->zza:Lcom/google/android/gms/internal/ads/zzey;

    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzamd;->zzc(Lcom/google/android/gms/internal/ads/zzey;)Lcom/google/android/gms/internal/ads/zzgh;

    move-result-object v6

    aput-object v6, v8, v13

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v7, v3, v4, v8}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    and-int/lit8 v6, v8, 0x1

    if-eq v12, v6, :cond_f

    move/from16 v21, v13

    goto :goto_7

    :cond_f
    move/from16 v21, v12

    :goto_7
    new-instance v6, Lcom/google/android/gms/internal/ads/zzamu;

    invoke-direct {v6, v0}, Lcom/google/android/gms/internal/ads/zzamu;-><init>(Lcom/google/android/gms/internal/ads/zzamx;)V

    const/16 v22, 0x0

    const-wide v23, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v25, 0x0

    move-object/from16 v26, v6

    move-object v6, v9

    move-object/from16 v27, v7

    move/from16 v28, v8

    move-wide/from16 v7, v23

    move-object v14, v9

    move-object/from16 v9, v25

    move-object/from16 v24, v10

    move/from16 v10, v21

    move-object/from16 v21, v11

    move/from16 v11, v20

    move-object/from16 v12, v26

    move/from16 v13, v22

    .line 23
    invoke-static/range {v5 .. v13}, Lcom/google/android/gms/internal/ads/zzamd;->zza(Lcom/google/android/gms/internal/ads/zzgd;Lcom/google/android/gms/internal/ads/zzahh;JLcom/google/android/gms/internal/ads/zzq;ZZLcom/google/android/gms/internal/ads/zzgvq;Z)Ljava/util/List;

    move-result-object v5

    iget-boolean v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzA:Z

    if-eqz v6, :cond_11

    .line 24
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ne v6, v7, :cond_10

    const/4 v13, 0x1

    goto :goto_8

    :cond_10
    const/4 v13, 0x0

    :goto_8
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 25
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 26
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "The number of auxiliary track types from metadata (%d) is not same as the number of auxiliary tracks (%d)"

    .line 27
    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 28
    invoke-static {v13, v6}, Lcom/google/android/gms/internal/ads/zzgvz;->zzi(ZLjava/lang/Object;)V

    :cond_11
    new-instance v6, Ljava/util/ArrayList;

    .line 29
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 30
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_12
    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, -0x1

    if-eqz v8, :cond_13

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzanh;

    .line 31
    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzanh;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v8, v8, Lcom/google/android/gms/internal/ads/zzane;->zzl:I

    if-eq v8, v9, :cond_12

    .line 32
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    .line 33
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_13
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzk:Ljava/util/List;

    .line 34
    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 35
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_14
    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/ads/zzanh;

    .line 36
    iget-object v11, v10, Lcom/google/android/gms/internal/ads/zzanh;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v11, v11, Lcom/google/android/gms/internal/ads/zzane;->zza:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v6, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 37
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 38
    :cond_15
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzamo;->zza(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    move-wide v10, v3

    move v12, v9

    const/4 v8, 0x0

    const/4 v13, 0x0

    .line 39
    :goto_b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v15

    if-ge v13, v15, :cond_31

    .line 40
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/google/android/gms/internal/ads/zzanh;

    .line 41
    iget v9, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzb:I

    if-nez v9, :cond_16

    goto :goto_c

    .line 42
    :cond_16
    iget-object v3, v15, Lcom/google/android/gms/internal/ads/zzanh;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget-boolean v4, v3, Lcom/google/android/gms/internal/ads/zzane;->zzm:Z

    if-nez v4, :cond_17

    :goto_c
    move-object/from16 v32, v1

    move-object/from16 v20, v5

    move-object v4, v6

    move-object/from16 v31, v7

    move v1, v12

    move/from16 v37, v13

    move-object/from16 v6, v24

    const/4 v5, 0x0

    const/4 v7, 0x3

    const/4 v9, -0x1

    const/4 v12, 0x1

    const-wide/16 v25, 0x0

    goto/16 :goto_21

    :cond_17
    new-instance v4, Lcom/google/android/gms/internal/ads/zzamw;

    move-object/from16 v20, v5

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzE:Lcom/google/android/gms/internal/ads/zzagr;

    add-int/lit8 v22, v8, 0x1

    move/from16 v31, v9

    iget v9, v3, Lcom/google/android/gms/internal/ads/zzane;->zzb:I

    .line 43
    invoke-interface {v5, v8, v9}, Lcom/google/android/gms/internal/ads/zzagr;->zzt(II)Lcom/google/android/gms/internal/ads/zzaia;

    move-result-object v5

    invoke-direct {v4, v3, v15, v5}, Lcom/google/android/gms/internal/ads/zzamw;-><init>(Lcom/google/android/gms/internal/ads/zzane;Lcom/google/android/gms/internal/ads/zzanh;Lcom/google/android/gms/internal/ads/zzaia;)V

    move-object v5, v7

    iget-wide v7, v3, Lcom/google/android/gms/internal/ads/zzane;->zze:J

    const-wide v29, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v32, v7, v29

    if-nez v32, :cond_18

    .line 44
    iget-wide v7, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzi:J

    :cond_18
    move-object/from16 v32, v1

    iget-object v1, v4, Lcom/google/android/gms/internal/ads/zzamw;->zzc:Lcom/google/android/gms/internal/ads/zzaia;

    .line 45
    invoke-interface {v1, v7, v8}, Lcom/google/android/gms/internal/ads/zzaia;->zzU(J)V

    .line 46
    invoke-static {v10, v11, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    move-wide/from16 v33, v10

    iget-object v10, v3, Lcom/google/android/gms/internal/ads/zzane;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v11, v10, Lcom/google/android/gms/internal/ads/zzv;->zzp:Ljava/lang/String;

    move-object/from16 v35, v4

    const-string v4, "audio/true-hd"

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 47
    iget v4, v15, Lcom/google/android/gms/internal/ads/zzanh;->zze:I

    mul-int/lit8 v4, v4, 0x10

    goto :goto_d

    .line 48
    :cond_19
    iget v4, v15, Lcom/google/android/gms/internal/ads/zzanh;->zze:I

    add-int/lit8 v4, v4, 0x1e

    :goto_d
    move-object/from16 v36, v1

    .line 47
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v1

    .line 49
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzp(I)Lcom/google/android/gms/internal/ads/zzt;

    const/4 v4, 0x2

    if-ne v9, v4, :cond_1d

    iget v4, v10, Lcom/google/android/gms/internal/ads/zzv;->zzf:I

    and-int/lit8 v9, v28, 0x8

    if-eqz v9, :cond_1b

    const/4 v9, -0x1

    if-ne v12, v9, :cond_1a

    const/4 v9, 0x1

    goto :goto_e

    :cond_1a
    const/4 v9, 0x2

    :goto_e
    or-int/2addr v4, v9

    :cond_1b
    iget-boolean v9, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzA:Z

    if-eqz v9, :cond_1c

    const v9, 0x8000

    or-int/2addr v4, v9

    move-object/from16 v9, v21

    .line 50
    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Integer;

    move/from16 v37, v4

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzh(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v4, v37

    goto :goto_f

    :cond_1c
    move-object/from16 v9, v21

    .line 51
    :goto_f
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzg(I)Lcom/google/android/gms/internal/ads/zzt;

    move-object v4, v9

    const/4 v9, 0x2

    goto :goto_10

    :cond_1d
    move-object/from16 v4, v21

    .line 52
    :goto_10
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzas;->zzb(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_26

    .line 53
    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzanh;->zza()Z

    move-result v21

    if-nez v21, :cond_1e

    move-object/from16 v21, v4

    move-object/from16 v31, v5

    move-object/from16 v39, v6

    move/from16 v38, v12

    move/from16 v37, v13

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v25, 0x0

    goto/16 :goto_18

    :cond_1e
    move-object/from16 v21, v4

    .line 54
    iget-boolean v4, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzj:Z

    move/from16 v37, v13

    if-nez v4, :cond_1f

    .line 55
    iget-object v13, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzh:[I

    array-length v13, v13

    goto :goto_11

    :cond_1f
    move/from16 v13, v31

    :goto_11
    const-wide v29, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v31, v7, v29

    move/from16 v38, v12

    const/16 v12, 0x14

    .line 56
    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-eqz v31, :cond_20

    const/4 v13, 0x1

    goto :goto_12

    :cond_20
    const/4 v13, 0x0

    .line 57
    :goto_12
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzgvz;->zzh(Z)V

    move-object/from16 v31, v5

    move-object v13, v6

    const-wide/32 v5, 0x989680

    .line 58
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    move-object/from16 v39, v13

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v13, -0x1

    :goto_13
    if-ge v7, v12, :cond_24

    if-eqz v4, :cond_21

    move/from16 v40, v4

    move v4, v7

    goto :goto_14

    :cond_21
    move/from16 v40, v4

    .line 59
    iget-object v4, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzh:[I

    aget v4, v4, v7

    :goto_14
    move/from16 v41, v12

    .line 60
    iget-object v12, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v42, v12, v4

    cmp-long v12, v42, v5

    if-lez v12, :cond_22

    const/4 v4, -0x1

    const-wide/16 v25, 0x0

    goto :goto_15

    :cond_22
    const-wide/16 v25, 0x0

    cmp-long v12, v42, v25

    if-ltz v12, :cond_23

    .line 61
    iget-object v12, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzd:[I

    aget v12, v12, v4

    if-le v12, v8, :cond_23

    move v13, v4

    move v8, v12

    :cond_23
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v40

    move/from16 v12, v41

    goto :goto_13

    :cond_24
    const-wide/16 v25, 0x0

    const/4 v4, -0x1

    :goto_15
    if-ne v13, v4, :cond_25

    goto :goto_16

    .line 62
    :cond_25
    iget-object v4, v15, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v5, v4, v13

    goto :goto_17

    :cond_26
    move-object/from16 v21, v4

    move-object/from16 v31, v5

    move-object/from16 v39, v6

    move/from16 v38, v12

    move/from16 v37, v13

    const-wide/16 v25, 0x0

    :goto_16
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    :goto_17
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    :goto_18
    cmp-long v4, v5, v7

    if-eqz v4, :cond_27

    .line 53
    new-instance v4, Lcom/google/android/gms/internal/ads/zzap;

    const/4 v12, 0x1

    new-array v13, v12, [Lcom/google/android/gms/internal/ads/zzao;

    new-instance v15, Lcom/google/android/gms/internal/ads/zzajr;

    invoke-direct {v15, v5, v6}, Lcom/google/android/gms/internal/ads/zzajr;-><init>(J)V

    const/4 v5, 0x0

    aput-object v15, v13, v5

    .line 63
    invoke-direct {v4, v7, v8, v13}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    goto :goto_19

    :cond_27
    const/4 v5, 0x0

    const/4 v12, 0x1

    move-object/from16 v4, v17

    .line 64
    :goto_19
    invoke-static {v9, v14, v1}, Lcom/google/android/gms/internal/ads/zzamn;->zzb(ILcom/google/android/gms/internal/ads/zzahh;Lcom/google/android/gms/internal/ads/zzt;)V

    iget-object v6, v10, Lcom/google/android/gms/internal/ads/zzv;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    const/4 v10, 0x4

    new-array v13, v10, [Lcom/google/android/gms/internal/ads/zzap;

    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzj:Ljava/util/List;

    .line 65
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v23

    if-eqz v23, :cond_28

    move-object/from16 v7, v17

    goto :goto_1a

    .line 73
    :cond_28
    new-instance v7, Lcom/google/android/gms/internal/ads/zzap;

    .line 65
    invoke-direct {v7, v10}, Lcom/google/android/gms/internal/ads/zzap;-><init>(Ljava/util/List;)V

    :goto_1a
    aput-object v7, v13, v5

    aput-object v18, v13, v12

    const/4 v7, 0x2

    aput-object v27, v13, v7

    const/4 v7, 0x3

    aput-object v4, v13, v7

    .line 66
    invoke-static {v9, v2, v1, v6, v13}, Lcom/google/android/gms/internal/ads/zzamn;->zza(ILcom/google/android/gms/internal/ads/zzap;Lcom/google/android/gms/internal/ads/zzt;Lcom/google/android/gms/internal/ads/zzap;[Lcom/google/android/gms/internal/ads/zzap;)V

    move-object/from16 v4, v39

    .line 67
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 68
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzt;->zzQ()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    const-string v6, "audio/mpeg"

    .line 69
    invoke-static {v11, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2a

    .line 70
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzagn;->zza(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_29

    goto :goto_1b

    :cond_29
    move v13, v5

    goto :goto_1c

    :cond_2a
    :goto_1b
    move v13, v12

    :goto_1c
    iget v3, v3, Lcom/google/android/gms/internal/ads/zzane;->zzl:I

    const/4 v6, -0x1

    if-eq v3, v6, :cond_2c

    .line 71
    invoke-interface/range {v31 .. v31}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzanh;

    .line 72
    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzanh;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v8, v8, Lcom/google/android/gms/internal/ads/zzane;->zza:I

    if-ne v8, v3, :cond_2b

    move v3, v12

    goto :goto_1d

    :cond_2c
    move v3, v5

    :goto_1d
    if-nez v13, :cond_2e

    if-eqz v3, :cond_2d

    goto :goto_1e

    :cond_2d
    move-object/from16 v3, v36

    .line 73
    invoke-interface {v3, v1}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    move-object/from16 v3, v35

    goto :goto_1f

    :cond_2e
    :goto_1e
    move-object/from16 v3, v35

    .line 74
    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zzamw;->zzd(Lcom/google/android/gms/internal/ads/zzv;)V

    :goto_1f
    const/4 v1, 0x2

    if-ne v9, v1, :cond_2f

    move/from16 v1, v38

    const/4 v9, -0x1

    if-ne v1, v9, :cond_30

    .line 75
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_20

    :cond_2f
    move/from16 v1, v38

    const/4 v9, -0x1

    :cond_30
    :goto_20
    move-object/from16 v6, v24

    .line 76
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v8, v22

    move-wide/from16 v10, v33

    :goto_21
    add-int/lit8 v13, v37, 0x1

    move v12, v1

    move-object/from16 v24, v6

    move-object/from16 v5, v20

    move-object/from16 v7, v31

    move-object/from16 v1, v32

    move-object v6, v4

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_b

    :cond_31
    move-object/from16 v32, v1

    move v1, v12

    move-object/from16 v6, v24

    const/4 v5, 0x0

    const/4 v12, 0x1

    const-wide/16 v25, 0x0

    .line 48
    new-array v2, v5, [Lcom/google/android/gms/internal/ads/zzamw;

    .line 77
    invoke-interface {v6, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/google/android/gms/internal/ads/zzamw;

    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    .line 78
    array-length v3, v2

    new-array v4, v3, [[J

    new-array v6, v3, [I

    new-array v7, v3, [J

    new-array v3, v3, [Z

    move v13, v5

    .line 79
    :goto_22
    array-length v8, v2

    if-ge v13, v8, :cond_32

    .line 80
    aget-object v8, v2, v13

    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    iget v8, v8, Lcom/google/android/gms/internal/ads/zzanh;->zzb:I

    new-array v8, v8, [J

    aput-object v8, v4, v13

    .line 81
    aget-object v8, v2, v13

    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v16, v8, v5

    aput-wide v16, v7, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_22

    :cond_32
    move v13, v5

    .line 82
    :goto_23
    array-length v8, v2

    if-ge v13, v8, :cond_36

    const-wide v16, 0x7fffffffffffffffL

    move v14, v5

    move v8, v9

    .line 83
    :goto_24
    array-length v5, v2

    if-ge v14, v5, :cond_34

    .line 84
    aget-boolean v5, v3, v14

    if-nez v5, :cond_33

    aget-wide v18, v7, v14

    cmp-long v5, v18, v16

    if-gtz v5, :cond_33

    move v8, v14

    move-wide/from16 v16, v18

    :cond_33
    add-int/lit8 v14, v14, 0x1

    goto :goto_24

    .line 85
    :cond_34
    aget v5, v6, v8

    .line 86
    aget-object v14, v4, v8

    aput-wide v25, v14, v5

    .line 87
    aget-object v9, v2, v8

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    iget-object v15, v9, Lcom/google/android/gms/internal/ads/zzanh;->zzd:[I

    aget v15, v15, v5

    move/from16 v38, v1

    move-object/from16 v17, v2

    int-to-long v1, v15

    add-long v25, v25, v1

    add-int/2addr v5, v12

    .line 88
    aput v5, v6, v8

    .line 89
    array-length v1, v14

    if-ge v5, v1, :cond_35

    .line 90
    iget-object v1, v9, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v14, v1, v5

    aput-wide v14, v7, v8

    goto :goto_25

    .line 91
    :cond_35
    aput-boolean v12, v3, v8

    add-int/lit8 v13, v13, 0x1

    :goto_25
    move-object/from16 v2, v17

    move/from16 v1, v38

    const/4 v5, 0x0

    const/4 v9, -0x1

    goto :goto_23

    :cond_36
    move/from16 v38, v1

    iput-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzG:[[J

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzE:Lcom/google/android/gms/internal/ads/zzagr;

    .line 92
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzagr;->zzw()V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzE:Lcom/google/android/gms/internal/ads/zzagr;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzamv;

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    move/from16 v9, v38

    invoke-direct {v2, v10, v11, v3, v9}, Lcom/google/android/gms/internal/ads/zzamv;-><init>(J[Lcom/google/android/gms/internal/ads/zzamw;I)V

    .line 93
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzagr;->zzx(Lcom/google/android/gms/internal/ads/zzahr;)V

    .line 94
    :goto_26
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->clear()V

    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzy:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzk:Ljava/util/List;

    .line 95
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eq v12, v1, :cond_37

    const/4 v3, 0x4

    goto :goto_27

    :cond_37
    const/4 v3, 0x2

    :goto_27
    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    goto/16 :goto_0

    :cond_38
    move-object/from16 v32, v1

    .line 96
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzgd;

    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzgd;->zzb(Lcom/google/android/gms/internal/ads/zzgd;)V

    goto/16 :goto_0

    :cond_39
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3a

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3a

    .line 101
    invoke-direct/range {p0 .. p0}, Lcom/google/android/gms/internal/ads/zzamx;->zzj()V

    :cond_3a
    return-void
.end method

.method private static zzl(Lcom/google/android/gms/internal/ads/zzanh;J)I
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzanh;->zzb(J)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzanh;->zzc(J)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private static zzm(I)I
    .locals 1

    const v0, 0x71742020

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzagp;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzanc;->zzb(Lcom/google/android/gms/internal/ads/zzagp;)Lcom/google/android/gms/internal/ads/zzahv;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgzb;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgzb;->zzi()Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzm:Lcom/google/android/gms/internal/ads/zzgzb;

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final synthetic zzb()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzm:Lcom/google/android/gms/internal/ads/zzgzb;

    return-object v0
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzagr;)V
    .locals 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzb:Lcom/google/android/gms/internal/ads/zzaof;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzaoi;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/ads/zzaoi;-><init>(Lcom/google/android/gms/internal/ads/zzagr;Lcom/google/android/gms/internal/ads/zzaof;)V

    move-object p1, v1

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzE:Lcom/google/android/gms/internal/ads/zzagr;

    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaho;)I
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 101
    :cond_0
    :goto_0
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    const v4, 0x66747970

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/16 v9, 0x8

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v3, :cond_3a

    const/4 v14, 0x2

    if-eq v3, v10, :cond_2f

    const-string v4, "audio/mpeg"

    if-eq v3, v14, :cond_c

    const/4 v8, 0x3

    if-eq v3, v8, :cond_a

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzk:Ljava/util/List;

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzB:I

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzanh;

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    .line 102
    iget v8, v5, Lcom/google/android/gms/internal/ads/zzanh;->zzb:I

    if-ge v6, v8, :cond_3

    .line 103
    iget-object v3, v5, Lcom/google/android/gms/internal/ads/zzanh;->zzc:[J

    aget-wide v12, v3, v6

    .line 104
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v3

    cmp-long v3, v3, v12

    if-eqz v3, :cond_1

    iput-wide v12, v2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    goto/16 :goto_6

    .line 105
    :cond_1
    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzanh;->zzd:[I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    aget v2, v2, v3

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzf:Lcom/google/android/gms/internal/ads/zzey;

    .line 106
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v4

    .line 107
    invoke-interface {v1, v4, v11, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    .line 108
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v1

    .line 109
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 110
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzey;->zzK(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    .line 111
    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    aget-wide v3, v2, v3

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfq;->zzs(J)J

    move-result-wide v3

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    add-int/2addr v6, v10

    if-ge v6, v8, :cond_2

    .line 112
    aget-wide v5, v2, v6

    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzfq;->zzs(J)J

    move-result-wide v5

    goto :goto_1

    .line 113
    :cond_2
    iget-wide v5, v5, Lcom/google/android/gms/internal/ads/zzanh;->zzi:J

    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzfq;->zzs(J)J

    move-result-wide v5

    .line 112
    :goto_1
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzl:Ljava/util/List;

    new-instance v8, Lcom/google/android/gms/internal/ads/zzajm;

    invoke-direct {v8}, Lcom/google/android/gms/internal/ads/zzajm;-><init>()V

    .line 114
    invoke-virtual {v8, v3, v4}, Lcom/google/android/gms/internal/ads/zzajm;->zza(J)Lcom/google/android/gms/internal/ads/zzajm;

    .line 115
    invoke-virtual {v8, v5, v6}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(J)Lcom/google/android/gms/internal/ads/zzajm;

    new-instance v3, Lcom/google/android/gms/internal/ads/zzx;

    invoke-direct {v3, v7, v1}, Lcom/google/android/gms/internal/ads/zzx;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zzd(Lcom/google/android/gms/internal/ads/zzx;)Lcom/google/android/gms/internal/ads/zzajm;

    .line 117
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzajm;->zze()Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v1

    .line 118
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    add-int/2addr v1, v10

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    goto/16 :goto_5

    .line 113
    :cond_3
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    .line 119
    array-length v2, v1

    move v6, v11

    :goto_2
    if-ge v6, v2, :cond_8

    aget-object v8, v1, v6

    .line 120
    iget-object v9, v8, Lcom/google/android/gms/internal/ads/zzamw;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v9, v9, Lcom/google/android/gms/internal/ads/zzane;->zzl:I

    iget-object v12, v5, Lcom/google/android/gms/internal/ads/zzanh;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v12, v12, Lcom/google/android/gms/internal/ads/zzane;->zza:I

    if-ne v9, v12, :cond_7

    .line 121
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzamw;->zzc()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v9

    .line 132
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    move-object v12, v9

    check-cast v12, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v12, v9, Lcom/google/android/gms/internal/ads/zzv;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    new-instance v13, Ljava/util/ArrayList;

    .line 122
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-eqz v12, :cond_4

    const-class v15, Lcom/google/android/gms/internal/ads/zzao;

    sget-object v14, Lcom/google/android/gms/internal/ads/zzams;->zza:Lcom/google/android/gms/internal/ads/zzams;

    .line 123
    invoke-virtual {v12, v15, v14}, Lcom/google/android/gms/internal/ads/zzap;->zze(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgwa;)Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object v12

    .line 124
    invoke-interface {v13, v12}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_4
    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzl:Ljava/util/List;

    .line 125
    invoke-interface {v13, v12}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v9

    new-instance v12, Lcom/google/android/gms/internal/ads/zzap;

    .line 126
    invoke-direct {v12, v13}, Lcom/google/android/gms/internal/ads/zzap;-><init>(Ljava/util/List;)V

    invoke-virtual {v9, v12}, Lcom/google/android/gms/internal/ads/zzt;->zzl(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzt;->zzQ()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v9

    iget-object v12, v9, Lcom/google/android/gms/internal/ads/zzv;->zzp:Ljava/lang/String;

    .line 127
    invoke-static {v12, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 128
    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzagn;->zza(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_3

    .line 129
    :cond_5
    iget-object v12, v8, Lcom/google/android/gms/internal/ads/zzamw;->zzc:Lcom/google/android/gms/internal/ads/zzaia;

    invoke-interface {v12, v9}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    .line 130
    invoke-virtual {v8, v7}, Lcom/google/android/gms/internal/ads/zzamw;->zzd(Lcom/google/android/gms/internal/ads/zzv;)V

    goto :goto_4

    .line 131
    :cond_6
    :goto_3
    invoke-virtual {v8, v9}, Lcom/google/android/gms/internal/ads/zzamw;->zzd(Lcom/google/android/gms/internal/ads/zzv;)V

    :cond_7
    :goto_4
    add-int/lit8 v6, v6, 0x1

    const/4 v14, 0x2

    goto :goto_2

    .line 130
    :cond_8
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzB:I

    add-int/2addr v1, v10

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzB:I

    iput v11, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzl:Ljava/util/List;

    .line 133
    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzB:I

    .line 134
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_9

    :goto_5
    move v8, v11

    goto/16 :goto_1e

    :cond_9
    const/4 v1, 0x2

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    return v11

    .line 57
    :cond_a
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzi:Lcom/google/android/gms/internal/ads/zzanb;

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzj:Ljava/util/List;

    .line 99
    invoke-virtual {v3, v1, v2, v4}, Lcom/google/android/gms/internal/ads/zzanb;->zzb(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaho;Ljava/util/List;)I

    iget-wide v1, v2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    cmp-long v1, v1, v5

    if-eqz v1, :cond_b

    :goto_6
    move v8, v10

    goto/16 :goto_1e

    .line 100
    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/google/android/gms/internal/ads/zzamx;->zzj()V

    return v10

    .line 35
    :cond_c
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v17

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzs:I

    if-ne v3, v8, :cond_19

    const-wide v19, 0x7fffffffffffffffL

    move v14, v8

    move/from16 v30, v14

    move/from16 v31, v30

    move v9, v10

    move/from16 v21, v9

    move v3, v11

    move-wide/from16 v10, v19

    move-wide/from16 v22, v10

    move-wide/from16 v24, v22

    move-wide/from16 v26, v24

    move-wide/from16 v28, v26

    :goto_7
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    .line 36
    array-length v15, v7

    if-ge v3, v15, :cond_16

    .line 37
    aget-object v7, v7, v3

    .line 38
    iget v15, v7, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    .line 39
    iget-object v8, v7, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    iget v12, v8, Lcom/google/android/gms/internal/ads/zzanh;->zzb:I

    if-ne v15, v12, :cond_d

    goto/16 :goto_c

    .line 40
    :cond_d
    iget-object v12, v8, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v5, v12, v15

    .line 41
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzamw;->zza()Z

    move-result v12

    if-eqz v12, :cond_e

    .line 42
    invoke-static {v10, v11, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    goto :goto_8

    .line 43
    :cond_e
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzamw;->zzb()Z

    move-result v7

    if-eqz v7, :cond_f

    cmp-long v7, v5, v24

    if-gez v7, :cond_f

    move v14, v3

    move-wide/from16 v24, v5

    .line 44
    :cond_f
    :goto_8
    iget-object v5, v8, Lcom/google/android/gms/internal/ads/zzanh;->zzc:[J

    aget-wide v6, v5, v15

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzG:[[J

    .line 46
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    check-cast v5, [[J

    aget-object v5, v5, v3

    aget-wide v12, v5, v15

    sub-long v6, v6, v17

    const-wide/16 v34, 0x0

    cmp-long v5, v6, v34

    if-ltz v5, :cond_11

    const-wide/32 v32, 0x40000

    cmp-long v5, v6, v32

    if-ltz v5, :cond_10

    goto :goto_9

    :cond_10
    const/4 v5, 0x0

    goto :goto_a

    :cond_11
    :goto_9
    const/4 v5, 0x1

    :goto_a
    if-nez v5, :cond_12

    if-nez v21, :cond_13

    const/4 v8, 0x0

    goto :goto_b

    :cond_12
    move/from16 v8, v21

    :goto_b
    if-ne v5, v8, :cond_14

    cmp-long v15, v6, v28

    if-gez v15, :cond_14

    :cond_13
    move/from16 v31, v3

    move v8, v5

    move-wide/from16 v28, v6

    move-wide/from16 v26, v12

    :cond_14
    cmp-long v6, v12, v22

    if-gez v6, :cond_15

    move/from16 v30, v3

    move v9, v5

    move/from16 v21, v8

    move-wide/from16 v22, v12

    goto :goto_c

    :cond_15
    move/from16 v21, v8

    :goto_c
    add-int/lit8 v3, v3, 0x1

    const-wide/16 v5, 0x0

    const/4 v8, -0x1

    goto :goto_7

    :cond_16
    cmp-long v3, v10, v19

    if-eqz v3, :cond_17

    const/4 v3, -0x1

    if-eq v14, v3, :cond_17

    cmp-long v3, v24, v10

    if-gtz v3, :cond_17

    move v3, v14

    goto :goto_d

    :cond_17
    cmp-long v3, v22, v19

    if-eqz v3, :cond_18

    if-eqz v9, :cond_18

    const-wide/32 v5, 0xa00000

    add-long v22, v22, v5

    cmp-long v3, v26, v22

    if-ltz v3, :cond_18

    move/from16 v3, v30

    goto :goto_d

    :cond_18
    move/from16 v3, v31

    .line 43
    :goto_d
    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzs:I

    const/4 v5, -0x1

    if-ne v3, v5, :cond_19

    const/4 v8, -0x1

    goto/16 :goto_1e

    :cond_19
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    .line 47
    aget-object v3, v5, v3

    .line 48
    iget-object v13, v3, Lcom/google/android/gms/internal/ads/zzamw;->zzc:Lcom/google/android/gms/internal/ads/zzaia;

    .line 49
    iget v15, v3, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    .line 50
    iget-object v12, v3, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    iget-object v5, v12, Lcom/google/android/gms/internal/ads/zzanh;->zzc:[J

    aget-wide v6, v5, v15

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzD:J

    add-long/2addr v6, v8

    .line 51
    iget-object v5, v12, Lcom/google/android/gms/internal/ads/zzanh;->zzd:[I

    aget v8, v5, v15

    .line 52
    iget-object v11, v3, Lcom/google/android/gms/internal/ads/zzamw;->zzd:Lcom/google/android/gms/internal/ads/zzaib;

    sub-long v9, v6, v17

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    move-wide/from16 v17, v6

    int-to-long v6, v14

    add-long/2addr v9, v6

    const-wide/16 v6, 0x0

    cmp-long v6, v9, v6

    if-ltz v6, :cond_2e

    const-wide/32 v6, 0x40000

    cmp-long v6, v9, v6

    if-ltz v6, :cond_1a

    goto/16 :goto_17

    .line 53
    :cond_1a
    iget-object v2, v3, Lcom/google/android/gms/internal/ads/zzamw;->zza:Lcom/google/android/gms/internal/ads/zzane;

    iget v6, v2, Lcom/google/android/gms/internal/ads/zzane;->zzh:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_1b

    const-wide/16 v6, 0x8

    add-long/2addr v9, v6

    add-int/lit8 v8, v8, -0x8

    :cond_1b
    long-to-int v6, v9

    .line 54
    invoke-interface {v1, v6}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    iget-object v6, v2, Lcom/google/android/gms/internal/ads/zzane;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v7, v6, Lcom/google/android/gms/internal/ads/zzv;->zzp:Ljava/lang/String;

    const-string v9, "video/avc"

    .line 55
    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1d

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    and-int/lit8 v9, v9, 0x20

    if-nez v9, :cond_1c

    :goto_e
    const/4 v9, 0x1

    goto :goto_f

    :cond_1c
    const/4 v9, 0x1

    goto :goto_10

    .line 90
    :cond_1d
    const-string v9, "video/hevc"

    .line 56
    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1e

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzc:I

    and-int/lit16 v9, v9, 0x80

    if-nez v9, :cond_1c

    goto :goto_e

    :cond_1e
    const-string v9, "video/apv"

    .line 57
    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1c

    goto :goto_e

    .line 55
    :goto_f
    iput-boolean v9, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    :goto_10
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzane;->zzk:I

    if-eqz v2, :cond_24

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zze:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    const/4 v10, 0x0

    .line 58
    aput-byte v10, v7, v10

    .line 59
    aput-byte v10, v7, v9

    const/4 v9, 0x2

    .line 60
    aput-byte v10, v7, v9

    rsub-int/lit8 v9, v2, 0x4

    add-int/2addr v8, v9

    :goto_11
    iget v10, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    if-ge v10, v8, :cond_23

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    if-nez v10, :cond_21

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    if-nez v10, :cond_1f

    .line 61
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzgv;->zzc(Lcom/google/android/gms/internal/ads/zzv;)I

    move-result v10

    add-int/2addr v10, v2

    aget v16, v5, v15

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    sub-int v14, v16, v14

    if-gt v10, v14, :cond_1f

    .line 62
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzgv;->zzc(Lcom/google/android/gms/internal/ads/zzv;)I

    move-result v10

    add-int v14, v2, v10

    goto :goto_12

    :cond_1f
    move v14, v2

    const/4 v10, 0x0

    .line 63
    :goto_12
    invoke-interface {v1, v7, v9, v14}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    move/from16 v16, v2

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    add-int/2addr v2, v14

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    const/4 v2, 0x0

    .line 64
    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 65
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v14

    if-ltz v14, :cond_20

    sub-int/2addr v14, v10

    .line 71
    iput v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzd:Lcom/google/android/gms/internal/ads/zzey;

    .line 66
    invoke-virtual {v14, v2}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    const/4 v2, 0x4

    .line 67
    invoke-interface {v13, v14, v2}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    add-int/2addr v14, v2

    iput v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    if-lez v10, :cond_22

    .line 68
    invoke-interface {v13, v4, v10}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    add-int/2addr v14, v10

    iput v14, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    .line 69
    invoke-static {v7, v2, v10, v6}, Lcom/google/android/gms/internal/ads/zzgv;->zzd([BIILcom/google/android/gms/internal/ads/zzv;)Z

    move-result v10

    if-eqz v10, :cond_22

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    goto :goto_13

    .line 65
    :cond_20
    const-string v1, "Invalid NAL length"

    const/4 v2, 0x0

    .line 71
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_21
    move/from16 v16, v2

    const/4 v2, 0x0

    .line 70
    invoke-interface {v13, v1, v10, v2}, Lcom/google/android/gms/internal/ads/zzaia;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v10

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    add-int/2addr v2, v10

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    add-int/2addr v2, v10

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    sub-int/2addr v2, v10

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    :cond_22
    :goto_13
    move/from16 v2, v16

    goto :goto_11

    :cond_23
    move v1, v8

    goto/16 :goto_15

    .line 72
    :cond_24
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzamw;->zzc()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    const-string v5, "audio/ac4"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    if-nez v2, :cond_25

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzf:Lcom/google/android/gms/internal/ads/zzey;

    .line 73
    invoke-static {v8, v2}, Lcom/google/android/gms/internal/ads/zzafr;->zzc(ILcom/google/android/gms/internal/ads/zzey;)V

    const/4 v4, 0x7

    .line 74
    invoke-interface {v13, v2, v4}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    add-int/2addr v2, v4

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    :cond_25
    add-int/lit8 v8, v8, 0x7

    goto :goto_14

    :cond_26
    if-eqz v2, :cond_28

    .line 75
    invoke-static {v7, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzf:Lcom/google/android/gms/internal/ads/zzey;

    const/4 v5, 0x4

    .line 76
    invoke-virtual {v4, v5}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    const/4 v7, 0x0

    .line 77
    invoke-interface {v1, v6, v7, v5}, Lcom/google/android/gms/internal/ads/zzagp;->zzi([BII)V

    .line 78
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzl()V

    new-instance v5, Lcom/google/android/gms/internal/ads/zzahl;

    invoke-direct {v5}, Lcom/google/android/gms/internal/ads/zzahl;-><init>()V

    .line 79
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v4

    invoke-virtual {v5, v4}, Lcom/google/android/gms/internal/ads/zzahl;->zza(I)Z

    move-result v4

    if-eqz v4, :cond_27

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzv;->zzp:Ljava/lang/String;

    iget-object v6, v5, Lcom/google/android/gms/internal/ads/zzahl;->zzb:Ljava/lang/String;

    .line 80
    invoke-static {v4, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_27

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    iget-object v4, v5, Lcom/google/android/gms/internal/ads/zzahl;->zzb:Ljava/lang/String;

    .line 85
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzo(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 82
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzt;->zzQ()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    .line 83
    :cond_27
    invoke-interface {v13, v2}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    const/4 v4, 0x0

    .line 84
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzamw;->zzd(Lcom/google/android/gms/internal/ads/zzv;)V

    goto :goto_14

    :cond_28
    const/4 v4, 0x0

    if-eqz v2, :cond_29

    .line 86
    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzagn;->zza(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 87
    invoke-static {v1, v8, v2}, Lcom/google/android/gms/internal/ads/zzagn;->zzi(Lcom/google/android/gms/internal/ads/zzagp;ILcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    .line 88
    invoke-interface {v13, v2}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    .line 89
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzamw;->zzd(Lcom/google/android/gms/internal/ads/zzv;)V

    goto :goto_14

    :cond_29
    if-eqz v11, :cond_2a

    .line 90
    invoke-virtual {v11, v1}, Lcom/google/android/gms/internal/ads/zzaib;->zzb(Lcom/google/android/gms/internal/ads/zzagp;)V

    .line 74
    :cond_2a
    :goto_14
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    if-ge v2, v8, :cond_23

    sub-int v2, v8, v2

    const/4 v4, 0x0

    .line 91
    invoke-interface {v13, v1, v2, v4}, Lcom/google/android/gms/internal/ads/zzaia;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v2

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    add-int/2addr v4, v2

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    add-int/2addr v4, v2

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    sub-int/2addr v4, v2

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    goto :goto_14

    .line 92
    :goto_15
    iget-object v2, v12, Lcom/google/android/gms/internal/ads/zzanh;->zzf:[J

    aget-wide v7, v2, v15

    .line 93
    iget-object v2, v12, Lcom/google/android/gms/internal/ads/zzanh;->zzg:[I

    aget v2, v2, v15

    iget-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    if-nez v4, :cond_2b

    const/high16 v4, 0x4000000

    or-int/2addr v2, v4

    :cond_2b
    if-eqz v11, :cond_2c

    const/4 v4, 0x0

    const/16 v16, 0x0

    move-object v5, v11

    move-object v6, v13

    move v9, v2

    move v10, v1

    move-object v1, v11

    move v11, v4

    move-object v2, v12

    move-object/from16 v12, v16

    .line 94
    invoke-virtual/range {v5 .. v12}, Lcom/google/android/gms/internal/ads/zzaib;->zzc(Lcom/google/android/gms/internal/ads/zzaia;JIIILcom/google/android/gms/internal/ads/zzahz;)V

    const/4 v4, 0x1

    add-int/2addr v15, v4

    .line 95
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzanh;->zzb:I

    if-ne v15, v2, :cond_2d

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v1, v13, v2}, Lcom/google/android/gms/internal/ads/zzaib;->zzd(Lcom/google/android/gms/internal/ads/zzaia;Lcom/google/android/gms/internal/ads/zzahz;)V

    goto :goto_16

    :cond_2c
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v5, v13

    move-wide v6, v7

    move v8, v2

    move v9, v1

    .line 97
    invoke-interface/range {v5 .. v11}, Lcom/google/android/gms/internal/ads/zzaia;->zze(JIIILcom/google/android/gms/internal/ads/zzahz;)V

    .line 98
    :cond_2d
    :goto_16
    iget v1, v3, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v3, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    const/4 v3, -0x1

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzs:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    iput-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    const/4 v8, 0x0

    goto/16 :goto_1e

    :cond_2e
    :goto_17
    move-wide/from16 v6, v17

    .line 52
    iput-wide v6, v2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    :goto_18
    const/4 v8, 0x1

    goto/16 :goto_1e

    .line 100
    :cond_2f
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    int-to-long v7, v3

    sub-long/2addr v5, v7

    .line 23
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v7

    add-long/2addr v7, v5

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzr:Lcom/google/android/gms/internal/ads/zzey;

    if-eqz v3, :cond_34

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v10

    iget v11, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    long-to-int v5, v5

    .line 24
    invoke-interface {v1, v10, v11, v5}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    if-ne v5, v4, :cond_33

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzx:Z

    .line 25
    invoke-virtual {v3, v9}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 26
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzamx;->zzm(I)I

    move-result v4

    if-eqz v4, :cond_30

    :goto_19
    const/4 v3, 0x1

    goto :goto_1a

    :cond_30
    const/4 v4, 0x4

    .line 27
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    .line 28
    :cond_31
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzd()I

    move-result v4

    if-lez v4, :cond_32

    .line 29
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzamx;->zzm(I)I

    move-result v4

    if-eqz v4, :cond_31

    goto :goto_19

    :cond_32
    const/4 v3, 0x0

    .line 26
    :goto_1a
    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzH:I

    goto :goto_1b

    .line 29
    :cond_33
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    .line 30
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_36

    .line 31
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzgd;

    new-instance v5, Lcom/google/android/gms/internal/ads/zzge;

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    invoke-direct {v5, v6, v3}, Lcom/google/android/gms/internal/ads/zzge;-><init>(ILcom/google/android/gms/internal/ads/zzey;)V

    invoke-virtual {v4, v5}, Lcom/google/android/gms/internal/ads/zzgd;->zza(Lcom/google/android/gms/internal/ads/zzge;)V

    goto :goto_1b

    :cond_34
    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzx:Z

    if-nez v3, :cond_35

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    const v4, 0x6d646174

    if-ne v3, v4, :cond_35

    const/4 v3, 0x1

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzH:I

    :cond_35
    const-wide/32 v3, 0x40000

    cmp-long v3, v5, v3

    if-gez v3, :cond_37

    long-to-int v3, v5

    .line 32
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    :cond_36
    :goto_1b
    const/4 v3, 0x0

    goto :goto_1c

    .line 33
    :cond_37
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v3

    add-long/2addr v3, v5

    iput-wide v3, v2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    const/4 v3, 0x1

    .line 34
    :goto_1c
    invoke-direct {v0, v7, v8}, Lcom/google/android/gms/internal/ads/zzamx;->zzk(J)V

    iget-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzy:Z

    if-eqz v4, :cond_38

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzA:Z

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzz:J

    iput-wide v3, v2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzy:Z

    goto :goto_1d

    :cond_38
    if-nez v3, :cond_39

    goto/16 :goto_0

    :cond_39
    :goto_1d
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    goto/16 :goto_18

    :cond_3a
    move v3, v8

    .line 33
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    if-nez v5, :cond_3c

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzg:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 1
    invoke-interface {v1, v6, v8, v9, v7}, Lcom/google/android/gms/internal/ads/zzagp;->zzb([BIIZ)Z

    move-result v6

    if-nez v6, :cond_3b

    move v8, v3

    :goto_1e
    return v8

    :cond_3b
    iput v9, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    .line 2
    invoke-virtual {v5, v8}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 3
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzey;->zzz()J

    move-result-wide v6

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    .line 4
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    :cond_3c
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    const-wide/16 v7, 0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_3d

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzg:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v5

    .line 5
    invoke-interface {v1, v5, v9, v9}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    add-int/2addr v5, v9

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    .line 6
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzJ()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    goto :goto_20

    :cond_3d
    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-nez v3, :cond_40

    .line 7
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzo()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_3f

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    .line 8
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzgd;

    if-eqz v3, :cond_3e

    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzgd;->zza:J

    goto :goto_1f

    :cond_3e
    move-wide v5, v7

    :cond_3f
    :goto_1f
    cmp-long v3, v5, v7

    if-eqz v3, :cond_40

    .line 9
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    int-to-long v7, v3

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    .line 6
    :cond_40
    :goto_20
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    int-to-long v7, v3

    cmp-long v5, v5, v7

    if-gez v5, :cond_42

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    const v6, 0x66726565

    if-ne v5, v6, :cond_41

    if-ne v3, v9, :cond_41

    iput-wide v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    move v3, v9

    goto :goto_21

    .line 9
    :cond_41
    const-string v1, "Atom size less than header length (unsupported)."

    .line 135
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 6
    :cond_42
    :goto_21
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    const v6, 0x6d6f6f76

    const v7, 0x6d657461

    if-eq v5, v6, :cond_48

    const v6, 0x7472616b

    if-eq v5, v6, :cond_48

    const v6, 0x6d646961

    if-eq v5, v6, :cond_48

    const v6, 0x6d696e66

    if-eq v5, v6, :cond_48

    const v6, 0x7374626c

    if-eq v5, v6, :cond_48

    const v6, 0x65647473

    if-eq v5, v6, :cond_48

    if-eq v5, v7, :cond_48

    const v6, 0x61787465

    if-eq v5, v6, :cond_48

    const v6, 0x74726566

    if-ne v5, v6, :cond_43

    goto/16 :goto_26

    :cond_43
    const v6, 0x6d646864

    if-eq v5, v6, :cond_45

    const v6, 0x6d766864

    if-eq v5, v6, :cond_45

    const v6, 0x68646c72    # 4.3148E24f

    if-eq v5, v6, :cond_45

    const v6, 0x73747364

    if-eq v5, v6, :cond_45

    const v6, 0x73747473

    if-eq v5, v6, :cond_45

    const v6, 0x73747373

    if-eq v5, v6, :cond_45

    const v6, 0x63747473

    if-eq v5, v6, :cond_45

    const v6, 0x656c7374

    if-eq v5, v6, :cond_45

    const v6, 0x73747363

    if-eq v5, v6, :cond_45

    const v6, 0x7374737a

    if-eq v5, v6, :cond_45

    const v6, 0x73747a32

    if-eq v5, v6, :cond_45

    const v6, 0x7374636f

    if-eq v5, v6, :cond_45

    const v6, 0x636f3634

    if-eq v5, v6, :cond_45

    const v6, 0x746b6864

    if-eq v5, v6, :cond_45

    if-eq v5, v4, :cond_45

    const v4, 0x75647461

    if-eq v5, v4, :cond_45

    const v4, 0x6b657973

    if-eq v5, v4, :cond_45

    const v4, 0x696c7374

    if-eq v5, v4, :cond_45

    const v4, 0x63686170

    if-ne v5, v4, :cond_44

    goto :goto_22

    :cond_44
    const/4 v4, 0x0

    .line 22
    iput-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzr:Lcom/google/android/gms/internal/ads/zzey;

    goto :goto_25

    :cond_45
    :goto_22
    if-ne v3, v9, :cond_46

    const/4 v3, 0x1

    goto :goto_23

    :cond_46
    const/4 v3, 0x0

    .line 19
    :goto_23
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgvz;->zzh(Z)V

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_47

    const/4 v3, 0x1

    goto :goto_24

    :cond_47
    const/4 v3, 0x0

    .line 20
    :goto_24
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgvz;->zzh(Z)V

    .line 21
    new-instance v3, Lcom/google/android/gms/internal/ads/zzey;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    long-to-int v4, v4

    invoke-direct {v3, v4}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzg:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v5

    const/4 v6, 0x0

    .line 22
    invoke-static {v4, v6, v5, v6, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzr:Lcom/google/android/gms/internal/ads/zzey;

    :goto_25
    const/4 v3, 0x1

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    goto/16 :goto_0

    .line 10
    :cond_48
    :goto_26
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    add-long/2addr v3, v5

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    int-to-long v10, v8

    cmp-long v5, v5, v10

    if-eqz v5, :cond_49

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    if-ne v5, v7, :cond_49

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzf:Lcom/google/android/gms/internal/ads/zzey;

    .line 11
    invoke-virtual {v5, v9}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    const/4 v7, 0x0

    .line 12
    invoke-interface {v1, v6, v7, v9}, Lcom/google/android/gms/internal/ads/zzagp;->zzi([BII)V

    .line 13
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzamd;->zze(Lcom/google/android/gms/internal/ads/zzey;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzey;->zzg()I

    move-result v5

    .line 14
    invoke-interface {v1, v5}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    .line 15
    invoke-interface/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzl()V

    :cond_49
    sub-long/2addr v3, v10

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzgd;

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzo:I

    .line 16
    invoke-direct {v6, v7, v3, v4}, Lcom/google/android/gms/internal/ads/zzgd;-><init>(IJ)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzp:J

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-nez v5, :cond_4a

    .line 17
    invoke-direct {v0, v3, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zzk(J)V

    goto/16 :goto_0

    .line 18
    :cond_4a
    invoke-direct/range {p0 .. p0}, Lcom/google/android/gms/internal/ads/zzamx;->zzj()V

    goto/16 :goto_0
.end method

.method public final zze(JJ)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzq:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzs:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzt:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzu:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzv:I

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzw:Z

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzB:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzC:I

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzk:Ljava/util/List;

    .line 2
    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzl:Ljava/util/List;

    .line 3
    invoke-interface {v2}, Ljava/util/List;->clear()V

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-nez p1, :cond_1

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzn:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzamx;->zzj()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzi:Lcom/google/android/gms/internal/ads/zzanb;

    .line 5
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzanb;->zza()V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzj:Ljava/util/List;

    .line 6
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzamx;->zzF:[Lcom/google/android/gms/internal/ads/zzamw;

    .line 7
    array-length p2, p1

    :goto_0
    if-ge v0, p2, :cond_4

    aget-object v2, p1, v0

    .line 8
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzamw;->zzb:Lcom/google/android/gms/internal/ads/zzanh;

    .line 9
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzanh;->zzb(J)I

    move-result v4

    if-ne v4, v1, :cond_2

    .line 10
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzanh;->zzc(J)I

    move-result v4

    .line 11
    :cond_2
    iput v4, v2, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    .line 12
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzamw;->zzd:Lcom/google/android/gms/internal/ads/zzaib;

    if-eqz v2, :cond_3

    .line 13
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzaib;->zza()V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final zzf()V
    .locals 0

    return-void
.end method
