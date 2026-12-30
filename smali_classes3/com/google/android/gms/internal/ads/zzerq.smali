.class public final Lcom/google/android/gms/internal/ads/zzerq;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzend;


# instance fields
.field private final zza:Landroid/content/Context;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzdxt;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzdxc;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzfmj;

.field private final zze:Ljava/util/concurrent/Executor;

.field private final zzf:Lcom/google/android/gms/ads/internal/util/client/VersionInfoParcel;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzbqv;

.field private final zzh:Z

.field private final zzi:Lcom/google/android/gms/internal/ads/zzemc;

.field private final zzj:Lcom/google/android/gms/internal/ads/zzear;

.field private final zzk:Lcom/google/android/gms/internal/ads/zzeaw;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/ads/internal/util/client/VersionInfoParcel;Lcom/google/android/gms/internal/ads/zzfmj;Ljava/util/concurrent/Executor;Lcom/google/android/gms/internal/ads/zzdxc;Lcom/google/android/gms/internal/ads/zzdxt;Lcom/google/android/gms/internal/ads/zzbqv;Lcom/google/android/gms/internal/ads/zzemc;Lcom/google/android/gms/internal/ads/zzear;Lcom/google/android/gms/internal/ads/zzeaw;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzerq;->zza:Landroid/content/Context;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzd:Lcom/google/android/gms/internal/ads/zzfmj;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzc:Lcom/google/android/gms/internal/ads/zzdxc;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzerq;->zze:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzf:Lcom/google/android/gms/ads/internal/util/client/VersionInfoParcel;

    iput-object p6, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzb:Lcom/google/android/gms/internal/ads/zzdxt;

    iput-object p7, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzg:Lcom/google/android/gms/internal/ads/zzbqv;

    sget-object p1, Lcom/google/android/gms/internal/ads/zzbjr;->zzkB:Lcom/google/android/gms/internal/ads/zzbji;

    .line 2
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbjp;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzbjp;->zzd(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object p1

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzh:Z

    iput-object p8, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzi:Lcom/google/android/gms/internal/ads/zzemc;

    iput-object p9, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzj:Lcom/google/android/gms/internal/ads/zzear;

    iput-object p10, p0, Lcom/google/android/gms/internal/ads/zzerq;->zzk:Lcom/google/android/gms/internal/ads/zzeaw;

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzfmb;Lcom/google/android/gms/internal/ads/zzflq;)Z
    .locals 0

    .line 1
    iget-object p1, p2, Lcom/google/android/gms/internal/ads/zzflq;->zzs:Lcom/google/android/gms/internal/ads/zzflv;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzflv;->zza:Ljava/lang/String;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final zzb(Lcom/google/android/gms/internal/ads/zzfmb;Lcom/google/android/gms/internal/ads/zzflq;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 3

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzdxx;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzdxx;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzheh;->zza(Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/internal/ads/zzerp;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/google/android/gms/internal/ads/zzerp;-><init>(Lcom/google/android/gms/internal/ads/zzerq;Lcom/google/android/gms/internal/ads/zzflq;Lcom/google/android/gms/internal/ads/zzfmb;Lcom/google/android/gms/internal/ads/zzdxx;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzerq;->zze:Ljava/util/concurrent/Executor;

    .line 2
    invoke-static {v1, v2, p1}, Lcom/google/android/gms/internal/ads/zzheh;->zzj(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzhdo;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p2

    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzerj;

    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/ads/zzerj;-><init>(Lcom/google/android/gms/internal/ads/zzdxx;)V

    invoke-interface {p2, v1, p1}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-object p2
.end method

.method final synthetic zzc(Lcom/google/android/gms/internal/ads/zzflq;Lcom/google/android/gms/internal/ads/zzfmb;Lcom/google/android/gms/internal/ads/zzdxx;Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    move-object/from16 v1, p2

    .line 1
    sget-object v15, Lcom/google/android/gms/internal/ads/zzbjr;->zzcY:Lcom/google/android/gms/internal/ads/zzbji;

    .line 2
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbjp;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzbjp;->zzd(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object v2

    .line 1
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzj:Lcom/google/android/gms/internal/ads/zzear;

    .line 3
    sget-object v3, Lcom/google/android/gms/internal/ads/zzeaf;->zzB:Lcom/google/android/gms/internal/ads/zzeaf;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzeaf;->zza()Ljava/lang/String;

    move-result-object v3

    .line 4
    invoke-static {}, Lcom/google/android/gms/ads/internal/zzt;->zzk()Lcom/google/android/gms/common/util/Clock;

    move-result-object v4

    invoke-interface {v4}, Lcom/google/android/gms/common/util/Clock;->currentTimeMillis()J

    move-result-wide v4

    .line 3
    invoke-virtual {v2, v3, v4, v5}, Lcom/google/android/gms/internal/ads/zzear;->zzf(Ljava/lang/String;J)V

    :cond_0
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzb:Lcom/google/android/gms/internal/ads/zzdxt;

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzd:Lcom/google/android/gms/internal/ads/zzfmj;

    .line 5
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzfmb;->zzb:Lcom/google/android/gms/internal/ads/zzfma;

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzfma;->zzb:Lcom/google/android/gms/internal/ads/zzflt;

    iget-object v5, v4, Lcom/google/android/gms/internal/ads/zzfmj;->zzf:Lcom/google/android/gms/ads/internal/client/zzr;

    .line 6
    invoke-virtual {v3, v5, v14, v2}, Lcom/google/android/gms/internal/ads/zzdxt;->zza(Lcom/google/android/gms/ads/internal/client/zzr;Lcom/google/android/gms/internal/ads/zzflq;Lcom/google/android/gms/internal/ads/zzflt;)Lcom/google/android/gms/internal/ads/zzcly;

    move-result-object v13

    .line 7
    iget-boolean v2, v14, Lcom/google/android/gms/internal/ads/zzflq;->zzW:Z

    invoke-interface {v13, v2}, Lcom/google/android/gms/internal/ads/zzcly;->zzaw(Z)V

    .line 8
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbjp;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzbjp;->zzd(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object v2

    .line 9
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzj:Lcom/google/android/gms/internal/ads/zzear;

    .line 10
    sget-object v5, Lcom/google/android/gms/internal/ads/zzeaf;->zzC:Lcom/google/android/gms/internal/ads/zzeaf;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzeaf;->zza()Ljava/lang/String;

    move-result-object v5

    .line 11
    invoke-static {}, Lcom/google/android/gms/ads/internal/zzt;->zzk()Lcom/google/android/gms/common/util/Clock;

    move-result-object v6

    invoke-interface {v6}, Lcom/google/android/gms/common/util/Clock;->currentTimeMillis()J

    move-result-wide v6

    .line 10
    invoke-virtual {v2, v5, v6, v7}, Lcom/google/android/gms/internal/ads/zzear;->zzf(Ljava/lang/String;J)V

    .line 12
    :cond_1
    new-instance v12, Lcom/google/android/gms/internal/ads/zzcha;

    .line 13
    invoke-direct {v12}, Lcom/google/android/gms/internal/ads/zzcha;-><init>()V

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzc:Lcom/google/android/gms/internal/ads/zzdxc;

    new-instance v10, Lcom/google/android/gms/internal/ads/zzczo;

    const/4 v9, 0x0

    invoke-direct {v10, v1, v14, v9}, Lcom/google/android/gms/internal/ads/zzczo;-><init>(Lcom/google/android/gms/internal/ads/zzfmb;Lcom/google/android/gms/internal/ads/zzflq;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzerq;->zza:Landroid/content/Context;

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzf:Lcom/google/android/gms/ads/internal/util/client/VersionInfoParcel;

    iget-object v8, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzg:Lcom/google/android/gms/internal/ads/zzbqv;

    iget-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzh:Z

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzi:Lcom/google/android/gms/internal/ads/zzemc;

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzj:Lcom/google/android/gms/internal/ads/zzear;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzerq;->zzk:Lcom/google/android/gms/internal/ads/zzeaw;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzdwz;

    move-object/from16 p3, v15

    new-instance v15, Lcom/google/android/gms/internal/ads/zzerm;

    move-object/from16 p2, v1

    move-object v1, v15

    move-object/from16 v16, v6

    move-object/from16 v6, p1

    move/from16 p4, v7

    move-object v7, v12

    move-object/from16 v17, v8

    move-object v8, v13

    move-object/from16 v18, v9

    move-object/from16 v9, v17

    move-object/from16 v19, v10

    move/from16 v10, p4

    move-object/from16 v20, v11

    move-object/from16 v11, v16

    move-object/from16 v21, v12

    move-object/from16 v12, p2

    move-object/from16 v22, v13

    move-object v13, v14

    .line 14
    invoke-direct/range {v1 .. v13}, Lcom/google/android/gms/internal/ads/zzerm;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/ads/zzdxt;Lcom/google/android/gms/internal/ads/zzfmj;Lcom/google/android/gms/ads/internal/util/client/VersionInfoParcel;Lcom/google/android/gms/internal/ads/zzflq;Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzcly;Lcom/google/android/gms/internal/ads/zzbqv;ZLcom/google/android/gms/internal/ads/zzemc;Lcom/google/android/gms/internal/ads/zzear;Lcom/google/android/gms/internal/ads/zzeaw;)V

    move-object/from16 v1, v22

    invoke-direct {v0, v15, v1}, Lcom/google/android/gms/internal/ads/zzdwz;-><init>(Lcom/google/android/gms/internal/ads/zzdoz;Lcom/google/android/gms/internal/ads/zzcly;)V

    move-object/from16 v3, v19

    move-object/from16 v2, v20

    .line 15
    invoke-virtual {v2, v3, v0}, Lcom/google/android/gms/internal/ads/zzdxc;->zzf(Lcom/google/android/gms/internal/ads/zzczo;Lcom/google/android/gms/internal/ads/zzdwz;)Lcom/google/android/gms/internal/ads/zzdwy;

    move-result-object v0

    move-object/from16 v3, v21

    .line 16
    invoke-virtual {v3, v0}, Lcom/google/android/gms/internal/ads/zzcha;->zzc(Ljava/lang/Object;)Z

    .line 17
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbjp;

    move-result-object v3

    move-object/from16 v4, p3

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzbjp;->zzd(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object v3

    .line 18
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 19
    sget-object v3, Lcom/google/android/gms/internal/ads/zzeaf;->zzD:Lcom/google/android/gms/internal/ads/zzeaf;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzeaf;->zza()Ljava/lang/String;

    move-result-object v3

    .line 20
    invoke-static {}, Lcom/google/android/gms/ads/internal/zzt;->zzk()Lcom/google/android/gms/common/util/Clock;

    move-result-object v4

    invoke-interface {v4}, Lcom/google/android/gms/common/util/Clock;->currentTimeMillis()J

    move-result-wide v4

    move-object/from16 v6, p2

    .line 19
    invoke-virtual {v6, v3, v4, v5}, Lcom/google/android/gms/internal/ads/zzear;->zzf(Ljava/lang/String;J)V

    goto :goto_0

    :cond_2
    move-object/from16 v6, p2

    .line 21
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdwy;->zzk()Lcom/google/android/gms/internal/ads/zzdms;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/ads/zzbrn;->zzb(Lcom/google/android/gms/internal/ads/zzcly;Lcom/google/android/gms/internal/ads/zzbrm;)V

    .line 22
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdwy;->zzd()Lcom/google/android/gms/internal/ads/zzdeu;

    move-result-object v3

    new-instance v4, Lcom/google/android/gms/internal/ads/zzern;

    invoke-direct {v4, v1}, Lcom/google/android/gms/internal/ads/zzern;-><init>(Lcom/google/android/gms/internal/ads/zzcly;)V

    .line 23
    sget-object v5, Lcom/google/android/gms/internal/ads/zzcgv;->zzh:Lcom/google/android/gms/internal/ads/zzher;

    .line 24
    invoke-virtual {v3, v4, v5}, Lcom/google/android/gms/internal/ads/zzdka;->zzq(Ljava/lang/Object;Ljava/util/concurrent/Executor;)V

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdwy;->zzl()Lcom/google/android/gms/internal/ads/zzdxs;

    move-result-object v3

    const/4 v4, 0x1

    move/from16 v5, p4

    if-eq v4, v5, :cond_3

    move-object/from16 v9, v18

    goto :goto_1

    :cond_3
    move-object/from16 v9, v17

    .line 26
    :goto_1
    invoke-virtual {v3, v1, v4, v9, v6}, Lcom/google/android/gms/internal/ads/zzdxs;->zzi(Lcom/google/android/gms/internal/ads/zzcly;ZLcom/google/android/gms/internal/ads/zzbqv;Lcom/google/android/gms/internal/ads/zzear;)V

    move-object/from16 v3, p1

    .line 27
    iget-object v5, v3, Lcom/google/android/gms/internal/ads/zzflq;->zzs:Lcom/google/android/gms/internal/ads/zzflv;

    iget-object v7, v5, Lcom/google/android/gms/internal/ads/zzflv;->zza:Ljava/lang/String;

    sget-object v8, Lcom/google/android/gms/internal/ads/zzbjr;->zzgA:Lcom/google/android/gms/internal/ads/zzbji;

    .line 28
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbjp;

    move-result-object v9

    invoke-virtual {v9, v8}, Lcom/google/android/gms/internal/ads/zzbjp;->zzd(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object v8

    .line 29
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdwy;->zzo()Lcom/google/android/gms/internal/ads/zzemw;

    move-result-object v8

    .line 31
    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/ads/zzemw;->zza(Z)Z

    move-result v8

    if-eqz v8, :cond_4

    new-array v4, v4, [Ljava/lang/String;

    const/4 v8, 0x0

    .line 32
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzcnq;->zzb(Lcom/google/android/gms/internal/ads/zzflq;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v4, v8

    .line 33
    invoke-static {v7, v4}, Lcom/google/android/gms/internal/ads/zzcnq;->zza(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 34
    :cond_4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdwy;->zzl()Lcom/google/android/gms/internal/ads/zzdxs;

    iget-object v4, v5, Lcom/google/android/gms/internal/ads/zzflv;->zzb:Ljava/lang/String;

    .line 35
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzdxc;->zzd()Lcom/google/android/gms/internal/ads/zzfrt;

    move-result-object v2

    .line 36
    invoke-static {v1, v4, v7, v6, v2}, Lcom/google/android/gms/internal/ads/zzdxs;->zzj(Lcom/google/android/gms/internal/ads/zzcly;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzear;Lcom/google/android/gms/internal/ads/zzfrt;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v2

    new-instance v4, Lcom/google/android/gms/internal/ads/zzero;

    move-object/from16 v5, p0

    invoke-direct {v4, v5, v1, v3, v0}, Lcom/google/android/gms/internal/ads/zzero;-><init>(Lcom/google/android/gms/internal/ads/zzerq;Lcom/google/android/gms/internal/ads/zzcly;Lcom/google/android/gms/internal/ads/zzflq;Lcom/google/android/gms/internal/ads/zzdwy;)V

    iget-object v0, v5, Lcom/google/android/gms/internal/ads/zzerq;->zze:Ljava/util/concurrent/Executor;

    .line 37
    invoke-static {v2, v4, v0}, Lcom/google/android/gms/internal/ads/zzheh;->zzk(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzgvq;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method
