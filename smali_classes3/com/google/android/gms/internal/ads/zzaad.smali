.class public final Lcom/google/android/gms/internal/ads/zzaad;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzdp;

.field private zzb:Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method public constructor <init>(IIIF)V
    .locals 0

    sget-object p1, Lcom/google/android/gms/internal/ads/zzdp;->zza:Lcom/google/android/gms/internal/ads/zzdp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaad;->zza:Lcom/google/android/gms/internal/ads/zzdp;

    sget-object p1, Lcom/google/android/gms/internal/ads/zzaag;->zza:Ljava/util/Comparator;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaad;->zzb:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method protected final zza(Lcom/google/android/gms/internal/ads/zzbg;[IILcom/google/android/gms/internal/ads/zzaca;Lcom/google/android/gms/internal/ads/zzgzb;)Lcom/google/android/gms/internal/ads/zzaae;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v16, p5

    .line 1
    new-instance v19, Lcom/google/android/gms/internal/ads/zzaae;

    move-object/from16 v1, v19

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzaad;->zza:Lcom/google/android/gms/internal/ads/zzdp;

    move-object/from16 v17, v4

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzaad;->zzb:Ljava/util/Comparator;

    move-object/from16 v18, v4

    const/4 v4, 0x0

    const-wide/16 v6, 0x2710

    const-wide/16 v8, 0x61a8

    move-wide v10, v8

    const/16 v12, 0x4ff

    const/16 v13, 0x2cf

    const v14, 0x3f333333    # 0.7f

    const/high16 v15, 0x3f400000    # 0.75f

    invoke-direct/range {v1 .. v18}, Lcom/google/android/gms/internal/ads/zzaae;-><init>(Lcom/google/android/gms/internal/ads/zzbg;[IILcom/google/android/gms/internal/ads/zzaca;JJJIIFFLjava/util/List;Lcom/google/android/gms/internal/ads/zzdp;Ljava/util/Comparator;)V

    return-object v19
.end method
