.class final Lcom/google/android/gms/internal/ads/zziil;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziiz;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/internal/ads/zziiz<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final zza:[I

.field private static final zzb:Lsun/misc/Unsafe;


# instance fields
.field private final zzc:[I

.field private final zzd:[Ljava/lang/Object;

.field private final zze:I

.field private final zzf:I

.field private final zzg:Lcom/google/android/gms/internal/ads/zziii;

.field private final zzh:Z

.field private final zzi:Z

.field private final zzj:[I

.field private final zzk:I

.field private final zzl:I

.field private final zzm:Lcom/google/android/gms/internal/ads/zzijk;

.field private final zzn:Lcom/google/android/gms/internal/ads/zzign;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/ads/zziil;->zza:[I

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijr;->zzn()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/ads/zziii;Z[IIILcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    iput p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    iput p4, p0, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    instance-of p1, p5, Lcom/google/android/gms/internal/ads/zzihc;

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzi:Z

    const/4 p1, 0x0

    if-eqz p13, :cond_0

    instance-of p2, p5, Lcom/google/android/gms/internal/ads/zzigy;

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    :cond_0
    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    iput-object p7, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    iput p8, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    iput p9, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    iput-object p12, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    iput-object p13, p0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    return-void
.end method

.method private final zzA(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    return p1
.end method

.method private final zzB(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 p1, p1, 0x2

    aget p1, v0, p1

    return p1
.end method

.method private static zzC(I)Z
    .locals 1

    const/high16 v0, 0x20000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static zzD(Ljava/lang/Object;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1
    :cond_0
    instance-of v0, p0, Lcom/google/android/gms/internal/ads/zzihc;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzihc;->zzaX()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static zzE(Ljava/lang/Object;)V
    .locals 2

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "Mutating immutable message: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static zzF(Ljava/lang/Object;J)I
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static zzG(Ljava/lang/Object;J)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private final zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p1

    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzI(Ljava/lang/Object;IIII)Z
    .locals 1

    const v0, 0xfffff

    if-ne p3, v0, :cond_0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p1

    return p1

    :cond_0
    and-int p1, p4, p5

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private final zzJ(Ljava/lang/Object;I)Z
    .locals 7

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result v0

    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    const-wide/32 v4, 0xfffff

    cmp-long v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_14

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result p2

    and-int v0, p2, v1

    ushr-int/lit8 p2, p2, 0x14

    and-int/lit16 p2, p2, 0xff

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    packed-switch p2, :pswitch_data_0

    .line 25
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzQ()Z

    move-result p1

    return p1

    .line 3
    :pswitch_0
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    return v6

    :cond_0
    return v5

    .line 4
    :pswitch_1
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_1

    return v6

    :cond_1
    return v5

    .line 5
    :pswitch_2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_2

    return v6

    :cond_2
    return v5

    .line 6
    :pswitch_3
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_3

    return v6

    :cond_3
    return v5

    .line 7
    :pswitch_4
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_4

    return v6

    :cond_4
    return v5

    .line 8
    :pswitch_5
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_5

    return v6

    :cond_5
    return v5

    .line 9
    :pswitch_6
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_6

    return v6

    :cond_6
    return v5

    .line 10
    :pswitch_7
    sget-object p2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzifx;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v6

    :cond_7
    return v5

    .line 11
    :pswitch_8
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    return v6

    :cond_8
    return v5

    .line 12
    :pswitch_9
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 13
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_a

    .line 14
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    return v6

    :cond_9
    return v5

    :cond_a
    instance-of p2, p1, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz p2, :cond_c

    .line 15
    sget-object p2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzifx;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    return v6

    :cond_b
    return v5

    .line 16
    :cond_c
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzQ()Z

    move-result p1

    return p1

    .line 17
    :pswitch_a
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result p1

    return p1

    .line 18
    :pswitch_b
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_d

    return v6

    :cond_d
    return v5

    .line 19
    :pswitch_c
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_e

    return v6

    :cond_e
    return v5

    .line 20
    :pswitch_d
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_f

    return v6

    :cond_f
    return v5

    .line 21
    :pswitch_e
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_10

    return v6

    :cond_10
    return v5

    .line 22
    :pswitch_f
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_11

    return v6

    :cond_11
    return v5

    .line 23
    :pswitch_10
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    if-eqz p1, :cond_12

    return v6

    :cond_12
    return v5

    .line 24
    :pswitch_11
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_13

    return v6

    :cond_13
    return v5

    :cond_14
    ushr-int/lit8 p2, v0, 0x14

    shl-int p2, v6, p2

    .line 26
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    and-int/2addr p1, p2

    if-eqz p1, :cond_15

    return v6

    :cond_15
    return v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final zzK(Ljava/lang/Object;I)V
    .locals 4

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p2

    const v0, 0xfffff

    and-int/2addr v0, p2

    int-to-long v0, v0

    const-wide/32 v2, 0xfffff

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    ushr-int/lit8 p2, p2, 0x14

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    const/4 v3, 0x1

    shl-int p2, v3, p2

    or-int/2addr p2, v2

    .line 3
    invoke-static {p1, v0, v1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    return-void
.end method

.method private final zzL(Ljava/lang/Object;II)Z
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    .line 3
    invoke-static {p2, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzN(Ljava/lang/Object;II)V
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    invoke-static {p1, v0, v1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    return-void
.end method

.method private final zzO(I)I
    .locals 1

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    if-gt p1, v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzP(II)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private final zzP(II)I
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    const/4 v2, -0x1

    add-int/2addr v1, v2

    :goto_0
    if-gt p2, v1, :cond_2

    add-int v3, v1, p2

    ushr-int/lit8 v3, v3, 0x1

    mul-int/lit8 v4, v3, 0x3

    aget v5, v0, v4

    if-ne p1, v5, :cond_0

    return v4

    :cond_0
    if-ge p1, v5, :cond_1

    add-int/lit8 v1, v3, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private zzQ()Z
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static final zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzijx;->zza:Lcom/google/android/gms/internal/ads/zzijx;

    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzijx;->ordinal()I

    move-result p3

    const/4 v0, 0x1

    packed-switch p3, :pswitch_data_0

    .line 22
    :pswitch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "unsupported field type."

    .line 23
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3
    :pswitch_1
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 4
    sget p3, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-long p3, p1, v0

    const-wide/16 v0, 0x1

    and-long/2addr p1, v0

    neg-long p1, p1

    xor-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto/16 :goto_2

    .line 5
    :pswitch_2
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 6
    sget p2, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 p2, p1, 0x1

    and-int/2addr p1, v0

    neg-int p1, p1

    xor-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto/16 :goto_2

    .line 20
    :pswitch_3
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    goto/16 :goto_2

    .line 7
    :pswitch_4
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object p3

    .line 8
    invoke-virtual {p3, p4}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p3

    .line 9
    invoke-static {p3, p0, p1, p2, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzi(Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    goto/16 :goto_2

    .line 2
    :pswitch_5
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzg([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    goto :goto_2

    .line 21
    :pswitch_6
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 22
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_2

    :pswitch_7
    add-int/lit8 p2, p1, 0x4

    .line 17
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_1

    :pswitch_8
    add-int/lit8 p2, p1, 0x8

    .line 16
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_1

    .line 12
    :pswitch_9
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_2

    .line 10
    :pswitch_a
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 11
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_2

    :pswitch_b
    add-int/lit8 p2, p1, 0x4

    .line 14
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 15
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_1

    :pswitch_c
    add-int/lit8 p2, p1, 0x8

    .line 18
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    .line 19
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    :goto_1
    move p0, p2

    :goto_2
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static final zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/ads/zzigi;->zzm(ILjava/lang/String;)V

    return-void

    .line 3
    :cond_0
    check-cast p1, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    return-void
.end method

.method static zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;
    .locals 2

    .line 1
    check-cast p0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijl;->zza()Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijl;->zzb()Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v0

    .line 2
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_0
    return-object v0
.end method

.method static zzm(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zziig;Lcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)Lcom/google/android/gms/internal/ads/zziil;
    .locals 34

    move-object/from16 v0, p1

    .line 1
    sget-object v1, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    if-eqz v1, :cond_37

    instance-of v2, v0, Lcom/google/android/gms/internal/ads/zziiu;

    if-eqz v2, :cond_36

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/ads/zziiu;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzd()Ljava/lang/String;

    move-result-object v2

    .line 4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    .line 5
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xd800

    if-lt v5, v6, :cond_0

    const/4 v5, 0x1

    :goto_0
    add-int/lit8 v8, v5, 0x1

    .line 6
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_1

    move v5, v8

    goto :goto_0

    :cond_0
    const/4 v8, 0x1

    :cond_1
    add-int/lit8 v5, v8, 0x1

    .line 7
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_3

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_1
    add-int/lit8 v11, v5, 0x1

    .line 8
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_2

    and-int/lit16 v5, v5, 0x1fff

    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    add-int/lit8 v10, v10, 0xd

    move v5, v11

    goto :goto_1

    :cond_2
    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    move v5, v11

    :cond_3
    if-nez v8, :cond_4

    sget-object v8, Lcom/google/android/gms/internal/ads/zziil;->zza:[I

    move v12, v4

    move v13, v12

    move v14, v13

    move/from16 v16, v14

    move/from16 v18, v16

    move-object/from16 v17, v8

    move/from16 v8, v18

    goto/16 :goto_a

    :cond_4
    add-int/lit8 v8, v5, 0x1

    .line 9
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_6

    and-int/lit16 v5, v5, 0x1fff

    const/16 v10, 0xd

    :goto_2
    add-int/lit8 v11, v8, 0x1

    .line 10
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_5

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    add-int/lit8 v10, v10, 0xd

    move v8, v11

    goto :goto_2

    :cond_5
    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    move v8, v11

    :cond_6
    add-int/lit8 v10, v8, 0x1

    .line 11
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_8

    and-int/lit16 v8, v8, 0x1fff

    const/16 v11, 0xd

    :goto_3
    add-int/lit8 v12, v10, 0x1

    .line 12
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_7

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_3

    :cond_7
    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    move v10, v12

    :cond_8
    add-int/lit8 v11, v10, 0x1

    .line 13
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_a

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_4
    add-int/lit8 v13, v11, 0x1

    .line 14
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_9

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_4

    :cond_9
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_a
    add-int/lit8 v12, v11, 0x1

    .line 15
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_c

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_5
    add-int/lit8 v14, v12, 0x1

    .line 16
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_b

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_5

    :cond_b
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_c
    add-int/lit8 v13, v12, 0x1

    .line 17
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_e

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_6
    add-int/lit8 v15, v13, 0x1

    .line 18
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_d

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_6

    :cond_d
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_e
    add-int/lit8 v14, v13, 0x1

    .line 19
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_10

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_7
    add-int/lit8 v16, v14, 0x1

    .line 20
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_f

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_7

    :cond_f
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_10
    add-int/lit8 v15, v14, 0x1

    .line 21
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_12

    :goto_8
    add-int/lit8 v14, v15, 0x1

    .line 22
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_11

    move v15, v14

    goto :goto_8

    :cond_11
    move v15, v14

    :cond_12
    add-int/lit8 v14, v15, 0x1

    .line 23
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_14

    and-int/lit16 v15, v15, 0x1fff

    const/16 v16, 0xd

    :goto_9
    add-int/lit8 v17, v14, 0x1

    .line 24
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_13

    and-int/lit16 v14, v14, 0x1fff

    shl-int v14, v14, v16

    or-int/2addr v15, v14

    add-int/lit8 v16, v16, 0xd

    move/from16 v14, v17

    goto :goto_9

    :cond_13
    shl-int v14, v14, v16

    or-int/2addr v15, v14

    move/from16 v14, v17

    :cond_14
    add-int v16, v15, v13

    add-int v4, v16, v5

    add-int v16, v5, v5

    add-int v16, v16, v8

    .line 25
    new-array v8, v4, [I

    move v4, v5

    move-object/from16 v17, v8

    move v8, v10

    move v5, v14

    move/from16 v18, v15

    move v14, v11

    .line 26
    :goto_a
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zze()[Ljava/lang/Object;

    move-result-object v10

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzb()Lcom/google/android/gms/internal/ads/zziii;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    add-int v19, v18, v13

    add-int v13, v12, v12

    mul-int/lit8 v12, v12, 0x3

    .line 28
    new-array v12, v12, [I

    .line 29
    new-array v13, v13, [Ljava/lang/Object;

    move/from16 v22, v18

    move/from16 v21, v19

    const/4 v15, 0x0

    const/16 v20, 0x0

    :goto_b
    if-ge v5, v3, :cond_35

    add-int/lit8 v23, v5, 0x1

    .line 30
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_16

    and-int/lit16 v5, v5, 0x1fff

    move/from16 v9, v23

    const/16 v23, 0xd

    :goto_c
    add-int/lit8 v24, v9, 0x1

    .line 31
    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_15

    and-int/lit16 v9, v9, 0x1fff

    shl-int v9, v9, v23

    or-int/2addr v5, v9

    add-int/lit8 v23, v23, 0xd

    move/from16 v9, v24

    goto :goto_c

    :cond_15
    shl-int v9, v9, v23

    or-int/2addr v5, v9

    move/from16 v9, v24

    goto :goto_d

    :cond_16
    move/from16 v9, v23

    :goto_d
    add-int/lit8 v23, v9, 0x1

    .line 32
    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_18

    and-int/lit16 v9, v9, 0x1fff

    move/from16 v7, v23

    const/16 v23, 0xd

    :goto_e
    add-int/lit8 v25, v7, 0x1

    .line 33
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_17

    and-int/lit16 v7, v7, 0x1fff

    shl-int v7, v7, v23

    or-int/2addr v9, v7

    add-int/lit8 v23, v23, 0xd

    move/from16 v7, v25

    goto :goto_e

    :cond_17
    shl-int v7, v7, v23

    or-int/2addr v9, v7

    move/from16 v7, v25

    goto :goto_f

    :cond_18
    move/from16 v7, v23

    :goto_f
    and-int/lit16 v6, v9, 0x400

    if-eqz v6, :cond_19

    add-int/lit8 v6, v15, 0x1

    .line 34
    aput v20, v17, v15

    move v15, v6

    :cond_19
    and-int/lit16 v6, v9, 0xff

    move/from16 v25, v3

    and-int/lit16 v3, v9, 0x800

    move/from16 v26, v15

    const/16 v15, 0x33

    if-lt v6, v15, :cond_23

    add-int/lit8 v15, v7, 0x1

    .line 35
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move/from16 v27, v15

    const v15, 0xd800

    if-lt v7, v15, :cond_1b

    and-int/lit16 v7, v7, 0x1fff

    move/from16 v15, v27

    const/16 v27, 0xd

    :goto_10
    add-int/lit8 v31, v15, 0x1

    .line 36
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    move/from16 v32, v14

    const v14, 0xd800

    if-lt v15, v14, :cond_1a

    and-int/lit16 v14, v15, 0x1fff

    shl-int v14, v14, v27

    or-int/2addr v7, v14

    add-int/lit8 v27, v27, 0xd

    move/from16 v15, v31

    move/from16 v14, v32

    goto :goto_10

    :cond_1a
    shl-int v14, v15, v27

    or-int/2addr v7, v14

    move/from16 v15, v31

    goto :goto_11

    :cond_1b
    move/from16 v32, v14

    move/from16 v15, v27

    :goto_11
    add-int/lit8 v14, v6, -0x33

    move/from16 v27, v15

    const/16 v15, 0x9

    if-eq v14, v15, :cond_1f

    const/16 v15, 0x11

    if-ne v14, v15, :cond_1c

    goto :goto_13

    :cond_1c
    const/16 v15, 0xc

    if-ne v14, v15, :cond_20

    .line 38
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzc()I

    move-result v14

    const/4 v15, 0x1

    if-eq v14, v15, :cond_1e

    if-eqz v3, :cond_1d

    goto :goto_12

    :cond_1d
    const/4 v3, 0x0

    goto :goto_15

    :cond_1e
    :goto_12
    add-int/lit8 v14, v16, 0x1

    div-int/lit8 v24, v20, 0x3

    add-int v24, v24, v24

    add-int/lit8 v24, v24, 0x1

    .line 39
    aget-object v16, v10, v16

    aput-object v16, v13, v24

    goto :goto_14

    :cond_1f
    :goto_13
    const/4 v15, 0x1

    add-int/lit8 v14, v16, 0x1

    .line 36
    div-int/lit8 v24, v20, 0x3

    add-int v24, v24, v24

    add-int/lit8 v28, v24, 0x1

    .line 37
    aget-object v15, v10, v16

    aput-object v15, v13, v28

    :goto_14
    move/from16 v16, v14

    :cond_20
    :goto_15
    add-int/2addr v7, v7

    .line 40
    aget-object v14, v10, v7

    .line 41
    instance-of v15, v14, Ljava/lang/reflect/Field;

    if-eqz v15, :cond_21

    .line 42
    check-cast v14, Ljava/lang/reflect/Field;

    goto :goto_16

    .line 43
    :cond_21
    check-cast v14, Ljava/lang/String;

    invoke-static {v11, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    .line 44
    aput-object v14, v10, v7

    add-int/lit8 v15, v21, 0x1

    .line 45
    aput v20, v17, v21

    move/from16 v21, v15

    .line 46
    :goto_16
    invoke-virtual {v1, v14}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v14

    long-to-int v14, v14

    add-int/lit8 v7, v7, 0x1

    .line 47
    aget-object v15, v10, v7

    move/from16 v28, v3

    .line 48
    instance-of v3, v15, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_22

    .line 49
    check-cast v15, Ljava/lang/reflect/Field;

    goto :goto_17

    .line 50
    :cond_22
    check-cast v15, Ljava/lang/String;

    invoke-static {v11, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v15

    .line 51
    aput-object v15, v10, v7

    :goto_17
    move v3, v14

    .line 52
    invoke-virtual {v1, v15}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v14

    long-to-int v7, v14

    move-object/from16 v29, v2

    move v14, v3

    move/from16 v3, v28

    move-object/from16 v28, v0

    const/4 v0, 0x0

    move/from16 v33, v16

    move/from16 v16, v7

    move/from16 v7, v27

    move/from16 v27, v8

    move/from16 v8, v33

    goto/16 :goto_22

    :cond_23
    move/from16 v32, v14

    add-int/lit8 v14, v16, 0x1

    .line 53
    aget-object v15, v10, v16

    check-cast v15, Ljava/lang/String;

    invoke-static {v11, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v15

    move/from16 v27, v8

    const/16 v8, 0x9

    if-eq v6, v8, :cond_2d

    const/16 v8, 0x11

    if-ne v6, v8, :cond_24

    goto/16 :goto_1d

    :cond_24
    const/16 v8, 0x1b

    if-eq v6, v8, :cond_2c

    const/16 v8, 0x31

    if-ne v6, v8, :cond_25

    add-int/lit8 v16, v16, 0x2

    move-object/from16 v28, v0

    const/4 v0, 0x1

    goto :goto_1b

    :cond_25
    const/16 v8, 0xc

    if-eq v6, v8, :cond_29

    const/16 v8, 0x1e

    if-eq v6, v8, :cond_29

    const/16 v8, 0x2c

    if-ne v6, v8, :cond_26

    goto :goto_19

    :cond_26
    const/16 v8, 0x32

    if-ne v6, v8, :cond_28

    add-int/lit8 v8, v16, 0x2

    add-int/lit8 v28, v22, 0x1

    .line 58
    aput v20, v17, v22

    div-int/lit8 v22, v20, 0x3

    .line 59
    aget-object v14, v10, v14

    add-int v22, v22, v22

    aput-object v14, v13, v22

    if-eqz v3, :cond_27

    add-int/lit8 v22, v22, 0x1

    add-int/lit8 v14, v16, 0x3

    .line 60
    aget-object v8, v10, v8

    aput-object v8, v13, v22

    move v8, v14

    move/from16 v22, v28

    goto :goto_18

    :cond_27
    move/from16 v22, v28

    const/4 v3, 0x0

    :goto_18
    move-object/from16 v28, v0

    const/4 v0, 0x1

    goto :goto_1f

    :cond_28
    move-object/from16 v28, v0

    const/4 v0, 0x1

    goto :goto_1e

    .line 56
    :cond_29
    :goto_19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzc()I

    move-result v8

    move-object/from16 v28, v0

    const/4 v0, 0x1

    if-eq v8, v0, :cond_2b

    if-eqz v3, :cond_2a

    goto :goto_1a

    :cond_2a
    move v8, v14

    const/4 v3, 0x0

    goto :goto_1f

    :cond_2b
    :goto_1a
    add-int/lit8 v16, v16, 0x2

    div-int/lit8 v8, v20, 0x3

    add-int/2addr v8, v8

    add-int/2addr v8, v0

    .line 57
    aget-object v14, v10, v14

    aput-object v14, v13, v8

    goto :goto_1c

    :cond_2c
    move-object/from16 v28, v0

    const/4 v0, 0x1

    add-int/lit8 v16, v16, 0x2

    .line 68
    :goto_1b
    div-int/lit8 v8, v20, 0x3

    add-int/2addr v8, v8

    add-int/2addr v8, v0

    .line 55
    aget-object v14, v10, v14

    aput-object v14, v13, v8

    :goto_1c
    move/from16 v8, v16

    goto :goto_1f

    :cond_2d
    :goto_1d
    move-object/from16 v28, v0

    const/4 v0, 0x1

    .line 53
    div-int/lit8 v8, v20, 0x3

    add-int/2addr v8, v8

    add-int/2addr v8, v0

    .line 54
    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v16

    aput-object v16, v13, v8

    :goto_1e
    move v8, v14

    .line 61
    :goto_1f
    invoke-virtual {v1, v15}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v14

    long-to-int v14, v14

    and-int/lit16 v15, v9, 0x1000

    const v16, 0xfffff

    if-eqz v15, :cond_31

    const/16 v15, 0x11

    if-gt v6, v15, :cond_31

    add-int/lit8 v15, v7, 0x1

    .line 62
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const v0, 0xd800

    if-lt v7, v0, :cond_2f

    and-int/lit16 v7, v7, 0x1fff

    const/16 v16, 0xd

    :goto_20
    add-int/lit8 v23, v15, 0x1

    .line 63
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v0, :cond_2e

    and-int/lit16 v15, v15, 0x1fff

    shl-int v15, v15, v16

    or-int/2addr v7, v15

    add-int/lit8 v16, v16, 0xd

    move/from16 v15, v23

    goto :goto_20

    :cond_2e
    shl-int v15, v15, v16

    or-int/2addr v7, v15

    move/from16 v15, v23

    :cond_2f
    add-int v16, v4, v4

    div-int/lit8 v23, v7, 0x20

    add-int v16, v16, v23

    .line 64
    aget-object v0, v10, v16

    move-object/from16 v29, v2

    .line 65
    instance-of v2, v0, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_30

    .line 66
    check-cast v0, Ljava/lang/reflect/Field;

    goto :goto_21

    .line 67
    :cond_30
    check-cast v0, Ljava/lang/String;

    invoke-static {v11, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 68
    aput-object v0, v10, v16

    :goto_21
    move/from16 v30, v3

    .line 69
    invoke-virtual {v1, v0}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v0, v2

    rem-int/lit8 v7, v7, 0x20

    move/from16 v16, v0

    move v0, v7

    move v7, v15

    move/from16 v3, v30

    goto :goto_22

    :cond_31
    move-object/from16 v29, v2

    move/from16 v30, v3

    const/4 v0, 0x0

    :goto_22
    add-int/lit8 v2, v20, 0x1

    .line 70
    aput v5, v12, v20

    add-int/lit8 v5, v20, 0x2

    and-int/lit16 v15, v9, 0x200

    if-eqz v15, :cond_32

    const/high16 v15, 0x20000000

    goto :goto_23

    :cond_32
    const/4 v15, 0x0

    :goto_23
    and-int/lit16 v9, v9, 0x100

    if-eqz v9, :cond_33

    const/high16 v9, 0x10000000

    goto :goto_24

    :cond_33
    const/4 v9, 0x0

    :goto_24
    if-eqz v3, :cond_34

    const/high16 v3, -0x80000000

    goto :goto_25

    :cond_34
    const/4 v3, 0x0

    :goto_25
    shl-int/lit8 v6, v6, 0x14

    or-int/2addr v9, v15

    or-int/2addr v3, v9

    or-int/2addr v3, v6

    or-int/2addr v3, v14

    .line 71
    aput v3, v12, v2

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v0, v0, 0x14

    or-int v0, v0, v16

    .line 72
    aput v0, v12, v5

    move v5, v7

    move/from16 v16, v8

    move/from16 v3, v25

    move/from16 v15, v26

    move/from16 v8, v27

    move-object/from16 v0, v28

    move-object/from16 v2, v29

    move/from16 v14, v32

    const v6, 0xd800

    goto/16 :goto_b

    :cond_35
    move-object/from16 v28, v0

    move/from16 v27, v8

    move/from16 v32, v14

    .line 60
    new-instance v0, Lcom/google/android/gms/internal/ads/zziil;

    .line 73
    invoke-virtual/range {v28 .. v28}, Lcom/google/android/gms/internal/ads/zziiu;->zzb()Lcom/google/android/gms/internal/ads/zziii;

    move-result-object v15

    const/16 v16, 0x0

    move-object v10, v0

    move-object v11, v12

    move-object v12, v13

    move/from16 v13, v27

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move-object/from16 v24, p6

    invoke-direct/range {v10 .. v24}, Lcom/google/android/gms/internal/ads/zziil;-><init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/ads/zziii;Z[IIILcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)V

    return-object v0

    .line 74
    :cond_36
    check-cast v0, Lcom/google/android/gms/internal/ads/zzijf;

    const/4 v0, 0x0

    .line 75
    throw v0

    .line 1
    :cond_37
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Lite gencode is primarily intended for Android use and uses sun.misc.Unsafe which is not available in the current environment. To run in this environment, you may need to switch to standard gencode."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 3
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 4
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/RuntimeException;

    .line 5
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 6
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0xb

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1d

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    add-int/2addr v3, v4

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Field "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final zzo(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 5

    .line 1
    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    sget-object v1, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    int-to-long v2, v0

    .line 3
    invoke-virtual {v1, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 6
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p2

    .line 7
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_2

    .line 8
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 9
    invoke-virtual {v1, p1, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 10
    :cond_1
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v4

    .line 11
    invoke-interface {p2, v4, v0}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 12
    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    :goto_0
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    return-void

    .line 14
    :cond_2
    invoke-virtual {v1, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    .line 15
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 16
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v4

    .line 17
    invoke-interface {p2, v4, p3}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p3, v4

    .line 19
    :cond_3
    invoke-interface {p2, p3, v0}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 3
    :cond_4
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 4
    aget p1, p1, p3

    .line 5
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, 0x26

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/2addr p3, v1

    invoke-direct {v2, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p3, "Source subfield "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is present but null: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final zzp(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    aget v1, v0, p3

    .line 2
    invoke-direct {p0, p2, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v2, v3

    sget-object v3, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    int-to-long v4, v2

    .line 4
    invoke-virtual {v3, p2, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 7
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p2

    .line 8
    invoke-direct {p0, p1, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-nez v0, :cond_2

    .line 9
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 10
    invoke-virtual {v3, p1, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 11
    :cond_1
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v0

    .line 12
    invoke-interface {p2, v0, v2}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    invoke-virtual {v3, p1, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 14
    :goto_0
    invoke-direct {p0, p1, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    return-void

    .line 15
    :cond_2
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    .line 16
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 17
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v0

    .line 18
    invoke-interface {p2, v0, p3}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    invoke-virtual {v3, p1, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p3, v0

    .line 20
    :cond_3
    invoke-interface {p2, p3, v2}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 5
    aget p3, v0, p3

    .line 6
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x26

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/2addr v0, v1

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Source subfield "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " is present but null: "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final zzq(I)Lcom/google/android/gms/internal/ads/zziiz;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    aget-object v1, v0, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziiz;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v1, p1, 0x1

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object v2

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 3
    aput-object v1, v0, p1

    return-object v1
.end method

.method private final zzr(I)Ljava/lang/Object;
    .locals 1

    .line 1
    div-int/lit8 p1, p1, 0x3

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    add-int/2addr p1, p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method private final zzs(I)Lcom/google/android/gms/internal/ads/zzihi;
    .locals 1

    .line 1
    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzihi;

    return-object p1
.end method

.method private final zzt(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    .line 3
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p2

    if-nez p2, :cond_0

    .line 4
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    int-to-long v1, v1

    sget-object p2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 5
    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 6
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 7
    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    .line 8
    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method private final zzu(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 2
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    return-void
.end method

.method private final zzv(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result p2

    if-nez p2, :cond_0

    .line 3
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    sget-object p2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 4
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result p3

    const v1, 0xfffff

    and-int/2addr p3, v1

    int-to-long v1, p3

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 6
    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    .line 7
    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method private final zzw(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    return-void
.end method

.method private final zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    aget p4, p4, p2

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    .line 3
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p3

    .line 4
    :cond_0
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v0

    if-nez v0, :cond_1

    return-object p3

    .line 5
    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/ads/zziid;

    .line 6
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object p2

    .line 7
    check-cast p2, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object p2

    .line 8
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 9
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 10
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p3, :cond_3

    .line 11
    invoke-static {p5}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object p3

    .line 12
    :cond_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zziic;->zzc(Lcom/google/android/gms/internal/ads/zziib;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    .line 13
    sget-object v3, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    .line 14
    new-array v3, v2, [B

    new-instance v4, Lcom/google/android/gms/internal/ads/zzigd;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 15
    invoke-direct {v4, v3, v5, v2, v6}, Lcom/google/android/gms/internal/ads/zzigd;-><init>([BIILcom/google/android/gms/internal/ads/zzige;)V

    .line 16
    :try_start_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, p2, v2, v1}, Lcom/google/android/gms/internal/ads/zziic;->zzb(Lcom/google/android/gms/internal/ads/zzigh;Lcom/google/android/gms/internal/ads/zziib;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    invoke-static {v4, v3}, Lcom/google/android/gms/internal/ads/zzift;->zza(Lcom/google/android/gms/internal/ads/zzigh;[B)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v1

    .line 18
    move-object v2, p3

    check-cast v2, Lcom/google/android/gms/internal/ads/zzijl;

    shl-int/lit8 v3, p4, 0x3

    or-int/lit8 v3, v3, 0x2

    .line 19
    invoke-virtual {v2, v3, v1}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    .line 20
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    .line 21
    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_4
    return-object p3
.end method

.method private static zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z
    .locals 2

    const v0, 0xfffff

    and-int/2addr p1, v0

    int-to-long v0, p1

    .line 1
    invoke-static {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 2
    invoke-interface {p2, p0}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v0

    const v1, 0xfffff

    and-int/2addr p2, v1

    int-to-long v1, p2

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzn()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    :cond_0
    iget-boolean p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzi:Z

    if-eqz p2, :cond_1

    .line 3
    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzm()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    .line 2
    :cond_1
    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final zza()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbg()Lcom/google/android/gms/internal/ads/zzihc;

    move-result-object v0

    return-object v0
.end method

.method public final zzb(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v2, v2

    const v3, 0xfffff

    if-ge v1, v2, :cond_3

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    ushr-int/lit8 v4, v2, 0x14

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x32

    if-le v4, v5, :cond_0

    const/16 v5, 0x45

    if-ge v4, v5, :cond_0

    goto/16 :goto_3

    :cond_0
    and-int/2addr v2, v3

    int-to-long v2, v2

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_3

    .line 2
    :pswitch_0
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 4
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 5
    :pswitch_1
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 6
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    .line 7
    :pswitch_2
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 8
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_1
    if-nez v2, :cond_2

    goto/16 :goto_2

    .line 9
    :pswitch_3
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 10
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 11
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 12
    :pswitch_4
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 13
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 14
    :pswitch_5
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 15
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 16
    :pswitch_6
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 17
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 18
    :pswitch_7
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 19
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 20
    :pswitch_8
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 21
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 22
    :pswitch_9
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 23
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 24
    :pswitch_a
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 25
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 26
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 27
    :pswitch_b
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 28
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 29
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 30
    :pswitch_c
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 31
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 32
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 33
    :pswitch_d
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 34
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 35
    :pswitch_e
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 36
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 37
    :pswitch_f
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 38
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 39
    :pswitch_10
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 40
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto :goto_3

    .line 41
    :pswitch_11
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 42
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    .line 43
    :pswitch_12
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 44
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    .line 45
    :pswitch_13
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 46
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    .line 47
    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto :goto_3

    .line 48
    :pswitch_14
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 49
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    .line 50
    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    :goto_2
    return v0

    :cond_2
    :goto_3
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_0

    .line 47
    :cond_3
    iget v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    :goto_4
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    array-length v4, v2

    if-ge v1, v4, :cond_7

    .line 51
    aget v2, v2, v1

    .line 52
    invoke-direct {p0, p1, p2, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    .line 53
    :cond_4
    invoke-direct {p0, p1, v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_5

    .line 54
    :cond_5
    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    and-int/2addr v2, v3

    int-to-long v4, v2

    .line 55
    invoke-static {p1, v4, v5}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v4, v5}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 56
    invoke-static {v2, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v0

    :cond_6
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 57
    :cond_7
    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 58
    move-object v2, p2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 59
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_9

    .line 60
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 61
    check-cast p2, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p2, p2, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 62
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzigr;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final zzc(Ljava/lang/Object;)I
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 1
    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v3, v3

    const v4, 0xfffff

    if-ge v1, v3, :cond_3

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    ushr-int/lit8 v5, v3, 0x14

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x32

    if-le v5, v6, :cond_0

    const/16 v6, 0x45

    if-lt v5, v6, :cond_2

    :cond_0
    and-int/2addr v3, v4

    int-to-long v3, v3

    const/16 v6, 0x25

    const/16 v7, 0x20

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    mul-int/lit8 v2, v2, 0x35

    .line 2
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_1
    mul-int/lit8 v2, v2, 0x35

    .line 3
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_2
    mul-int/lit8 v2, v2, 0x35

    .line 4
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 5
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    goto :goto_1

    :pswitch_3
    mul-int/lit8 v2, v2, 0x35

    .line 6
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto/16 :goto_2

    :pswitch_4
    mul-int/lit8 v2, v2, 0x35

    .line 7
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_5
    mul-int/lit8 v2, v2, 0x35

    .line 8
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto/16 :goto_2

    :pswitch_6
    mul-int/lit8 v2, v2, 0x35

    .line 9
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_7
    mul-int/lit8 v2, v2, 0x35

    .line 10
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_8
    mul-int/lit8 v2, v2, 0x35

    .line 11
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_9
    mul-int/lit8 v2, v2, 0x35

    .line 12
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_a
    mul-int/lit8 v2, v2, 0x35

    .line 13
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 14
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    :cond_1
    :goto_1
    add-int/2addr v2, v6

    goto :goto_4

    :pswitch_b
    mul-int/lit8 v2, v2, 0x35

    .line 15
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    goto :goto_3

    :pswitch_c
    mul-int/lit8 v2, v2, 0x35

    .line 16
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzihp;->zzb(Z)I

    move-result v3

    goto :goto_3

    :pswitch_d
    mul-int/lit8 v2, v2, 0x35

    .line 17
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_3

    :pswitch_e
    mul-int/lit8 v2, v2, 0x35

    .line 18
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_f
    mul-int/lit8 v2, v2, 0x35

    .line 19
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_3

    :pswitch_10
    mul-int/lit8 v2, v2, 0x35

    .line 20
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_11
    mul-int/lit8 v2, v2, 0x35

    .line 21
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_12
    mul-int/lit8 v2, v2, 0x35

    .line 22
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto :goto_3

    :pswitch_13
    mul-int/lit8 v2, v2, 0x35

    .line 23
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    .line 24
    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    :goto_2
    ushr-long v5, v3, v7

    xor-long/2addr v3, v5

    long-to-int v3, v3

    :goto_3
    add-int/2addr v2, v3

    :cond_2
    :goto_4
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_0

    .line 22
    :cond_3
    iget v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    :goto_5
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    array-length v5, v3

    if-ge v1, v5, :cond_5

    .line 25
    aget v3, v3, v1

    .line 26
    invoke-direct {p0, p1, v0, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_4

    mul-int/lit8 v2, v2, 0x35

    .line 27
    invoke-direct {p0, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    and-int/2addr v3, v4

    int-to-long v5, v3

    invoke-static {p1, v5, v6}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_5
    mul-int/lit8 v2, v2, 0x35

    .line 28
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_6

    mul-int/lit8 v2, v2, 0x35

    .line 30
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    .line 31
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzije;->hashCode()I

    move-result p1

    add-int/2addr v2, p1

    :cond_6
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzd(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v2, v1

    if-ge v0, v2, :cond_4

    .line 3
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    ushr-int/lit8 v2, v2, 0x14

    .line 4
    aget v1, v1, v0

    and-int/lit16 v2, v2, 0xff

    int-to-long v3, v3

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    .line 13
    :pswitch_0
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzp(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 14
    :pswitch_1
    invoke-direct {p0, p2, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 15
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 16
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_2

    .line 17
    :pswitch_2
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzp(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 18
    :pswitch_3
    invoke-direct {p0, p2, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 19
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 20
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_2

    .line 21
    :pswitch_4
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 22
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 23
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 24
    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    .line 5
    :pswitch_5
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziho;

    .line 6
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziho;

    .line 7
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v5

    .line 8
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v6

    if-lez v5, :cond_1

    if-lez v6, :cond_1

    .line 9
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v7

    if-nez v7, :cond_0

    add-int/2addr v6, v5

    .line 10
    invoke-interface {v1, v6}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v1

    .line 11
    :cond_0
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zziho;->addAll(Ljava/util/Collection;)Z

    :cond_1
    if-gtz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v1

    .line 12
    :goto_1
    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    .line 25
    :pswitch_6
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzo(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 26
    :pswitch_7
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 27
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 28
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 29
    :pswitch_8
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 30
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 31
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 32
    :pswitch_9
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 33
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 35
    :pswitch_a
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 36
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 38
    :pswitch_b
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 39
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 40
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 41
    :pswitch_c
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 42
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 44
    :pswitch_d
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 45
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 47
    :pswitch_e
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzo(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 48
    :pswitch_f
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 49
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 51
    :pswitch_10
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 52
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    .line 53
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 54
    :pswitch_11
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 55
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 56
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 57
    :pswitch_12
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 58
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 60
    :pswitch_13
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 61
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 62
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 63
    :pswitch_14
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 64
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 65
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 66
    :pswitch_15
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 67
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 68
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 69
    :pswitch_16
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 70
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 72
    :pswitch_17
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 73
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x3

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    .line 75
    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzija;->zzF(Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 76
    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzija;->zzE(Lcom/google/android/gms/internal/ads/zzign;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zze(Ljava/lang/Object;)I
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1
    sget-object v8, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    const/4 v9, 0x0

    const v10, 0xfffff

    move v1, v9

    move v11, v1

    move v12, v11

    move v0, v10

    :goto_0
    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v3, v2

    if-ge v11, v3, :cond_1b

    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    ushr-int/lit8 v4, v3, 0x14

    .line 2
    aget v13, v2, v11

    add-int/lit8 v5, v11, 0x2

    .line 3
    aget v2, v2, v5

    and-int v5, v2, v10

    and-int/lit16 v4, v4, 0xff

    const/16 v14, 0x11

    const/4 v15, 0x1

    if-gt v4, v14, :cond_2

    if-eq v5, v0, :cond_1

    if-ne v5, v10, :cond_0

    move v0, v9

    goto :goto_1

    :cond_0
    int-to-long v0, v5

    .line 4
    invoke-virtual {v8, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    :goto_1
    move v1, v0

    move v0, v5

    :cond_1
    ushr-int/lit8 v2, v2, 0x14

    shl-int v2, v15, v2

    move v14, v0

    move/from16 v16, v1

    move v5, v2

    goto :goto_2

    :cond_2
    move v14, v0

    move/from16 v16, v1

    move v5, v9

    :goto_2
    and-int v0, v3, v10

    .line 5
    sget-object v1, Lcom/google/android/gms/internal/ads/zzigs;->zzJ:Lcom/google/android/gms/internal/ads/zzigs;

    .line 6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzigs;->zza()I

    move-result v1

    if-lt v4, v1, :cond_3

    sget-object v1, Lcom/google/android/gms/internal/ads/zzigs;->zzW:Lcom/google/android/gms/internal/ads/zzigs;

    .line 5
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzigs;->zza()I

    :cond_3
    int-to-long v2, v0

    const/16 v17, 0x3f

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_1c

    .line 7
    :pswitch_0
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 8
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zziii;

    .line 9
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 10
    invoke-static {v13, v0, v1}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v0

    goto/16 :goto_13

    .line 11
    :pswitch_1
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 12
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 13
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-long v3, v1, v1

    shr-long v1, v1, v17

    xor-long/2addr v1, v3

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    .line 15
    :pswitch_2
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 16
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v1

    .line 17
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-int v2, v1, v1

    shr-int/lit8 v1, v1, 0x1f

    xor-int/2addr v1, v2

    .line 18
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    goto/16 :goto_14

    .line 19
    :pswitch_3
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 20
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1b

    .line 21
    :pswitch_4
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 22
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1a

    .line 23
    :pswitch_5
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 24
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v1

    .line 25
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v1, v1

    .line 26
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    .line 27
    :pswitch_6
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 28
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v1

    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    goto/16 :goto_14

    .line 31
    :pswitch_7
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 32
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzifx;

    .line 33
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 34
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v1

    .line 35
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_15

    .line 36
    :pswitch_8
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 37
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 38
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget v3, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 39
    check-cast v1, Lcom/google/android/gms/internal/ads/zzifg;

    .line 40
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 41
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v1

    .line 42
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_15

    .line 43
    :pswitch_9
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 44
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v2, :cond_4

    .line 45
    check-cast v1, Lcom/google/android/gms/internal/ads/zzifx;

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 47
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v1

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_15

    .line 49
    :cond_4
    check-cast v1, Ljava/lang/String;

    .line 50
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 51
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v1

    .line 52
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_15

    .line 53
    :pswitch_a
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_16

    .line 55
    :pswitch_b
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 56
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1a

    .line 57
    :pswitch_c
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 58
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1b

    .line 59
    :pswitch_d
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 60
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v1

    .line 61
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v1, v1

    .line 62
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    .line 63
    :pswitch_e
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 64
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 65
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 66
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    .line 67
    :pswitch_f
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 68
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 69
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 70
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    .line 71
    :pswitch_10
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 72
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1a

    .line 73
    :pswitch_11
    invoke-direct {v6, v7, v13, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 74
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1b

    .line 75
    :pswitch_12
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v1

    .line 76
    check-cast v0, Lcom/google/android/gms/internal/ads/zziid;

    .line 77
    check-cast v1, Lcom/google/android/gms/internal/ads/zziic;

    .line 78
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziid;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_11

    .line 79
    :cond_5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziid;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v9

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 80
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v13, v4, v3}, Lcom/google/android/gms/internal/ads/zziic;->zzd(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_3

    .line 81
    :pswitch_13
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 82
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 83
    sget v2, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 84
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_6

    move v4, v9

    goto :goto_5

    :cond_6
    move v3, v9

    move v4, v3

    :goto_4
    if-ge v3, v2, :cond_7

    .line 85
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zziii;

    invoke-static {v13, v5, v1}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_7
    :goto_5
    add-int/2addr v12, v4

    goto/16 :goto_1c

    .line 86
    :pswitch_14
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 87
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzu(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 90
    :pswitch_15
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 91
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzy(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 93
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 94
    :pswitch_16
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 95
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 96
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 97
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 98
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 99
    :pswitch_17
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 100
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 101
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 102
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 103
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 104
    :pswitch_18
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 105
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzv(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 106
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 107
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 108
    :pswitch_19
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 109
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzx(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 111
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 112
    :pswitch_1a
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 113
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 114
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 115
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 116
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 117
    :pswitch_1b
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 118
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 119
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 120
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 121
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 122
    :pswitch_1c
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 123
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 124
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 125
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 126
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_6

    .line 127
    :pswitch_1d
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 128
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzw(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 129
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 130
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_6

    .line 131
    :pswitch_1e
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 132
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzt(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 134
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_6

    .line 135
    :pswitch_1f
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 136
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzs(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 137
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 138
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_6

    .line 139
    :pswitch_20
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 140
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 141
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 142
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 143
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_6

    .line 144
    :pswitch_21
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 145
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 146
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    if-lez v0, :cond_1a

    shl-int/lit8 v1, v13, 0x3

    .line 147
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    .line 148
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    :goto_6
    mul-int/lit8 v2, v2, 0x9

    rsub-int v1, v1, 0x160

    ushr-int/lit8 v1, v1, 0x6

    rsub-int v2, v2, 0x160

    ushr-int/lit8 v2, v2, 0x6

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    :cond_8
    :goto_7
    add-int/2addr v12, v1

    goto/16 :goto_1c

    .line 149
    :pswitch_22
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 150
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 151
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_9

    :goto_8
    move v0, v9

    goto/16 :goto_13

    :cond_9
    shl-int/lit8 v2, v13, 0x3

    .line 152
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzu(Ljava/util/List;)I

    move-result v0

    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    :goto_9
    mul-int/lit8 v2, v2, 0x9

    rsub-int v2, v2, 0x160

    ushr-int/lit8 v2, v2, 0x6

    mul-int/2addr v1, v2

    goto/16 :goto_19

    .line 154
    :pswitch_23
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 155
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 156
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_8

    :cond_a
    shl-int/lit8 v2, v13, 0x3

    .line 157
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzy(Ljava/util/List;)I

    move-result v0

    .line 158
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_9

    .line 159
    :pswitch_24
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 160
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v0

    goto/16 :goto_13

    .line 161
    :pswitch_25
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 162
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v0

    goto/16 :goto_13

    .line 163
    :pswitch_26
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 164
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 165
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_8

    :cond_b
    shl-int/lit8 v2, v13, 0x3

    .line 166
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzv(Ljava/util/List;)I

    move-result v0

    .line 167
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_9

    .line 168
    :pswitch_27
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 169
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 170
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_8

    :cond_c
    shl-int/lit8 v2, v13, 0x3

    .line 171
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzx(Ljava/util/List;)I

    move-result v0

    .line 172
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_9

    .line 173
    :pswitch_28
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 174
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 175
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_d

    move v1, v9

    goto/16 :goto_7

    :cond_d
    shl-int/lit8 v2, v13, 0x3

    .line 176
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x9

    rsub-int v2, v2, 0x160

    ushr-int/lit8 v2, v2, 0x6

    mul-int/2addr v1, v2

    move v2, v9

    .line 177
    :goto_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_8

    .line 178
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzifx;

    .line 179
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v3

    .line 180
    invoke-static {v3}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x9

    rsub-int v4, v4, 0x160

    ushr-int/lit8 v4, v4, 0x6

    add-int/2addr v4, v3

    add-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 181
    :pswitch_29
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 182
    sget v2, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 183
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_e

    move v3, v9

    goto :goto_c

    :cond_e
    shl-int/lit8 v3, v13, 0x3

    .line 184
    invoke-static {v3}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x9

    rsub-int v3, v3, 0x160

    ushr-int/lit8 v3, v3, 0x6

    mul-int/2addr v3, v2

    move v4, v9

    :goto_b
    if-ge v4, v2, :cond_f

    .line 185
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 186
    check-cast v5, Lcom/google/android/gms/internal/ads/zzifg;

    .line 187
    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v5

    .line 188
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v13

    mul-int/lit8 v13, v13, 0x9

    rsub-int v13, v13, 0x160

    ushr-int/lit8 v13, v13, 0x6

    add-int/2addr v13, v5

    add-int/2addr v3, v13

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_f
    :goto_c
    add-int/2addr v12, v3

    goto/16 :goto_1c

    .line 189
    :pswitch_2a
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 190
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_11

    :cond_10
    shl-int/lit8 v2, v13, 0x3

    .line 191
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x9

    instance-of v3, v0, Lcom/google/android/gms/internal/ads/zzihx;

    rsub-int v2, v2, 0x160

    ushr-int/lit8 v2, v2, 0x6

    mul-int/2addr v2, v1

    if-eqz v3, :cond_12

    .line 199
    check-cast v0, Lcom/google/android/gms/internal/ads/zzihx;

    move v3, v9

    :goto_d
    if-ge v3, v1, :cond_18

    .line 200
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzihx;->zzc()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v5, :cond_11

    .line 201
    check-cast v4, Lcom/google/android/gms/internal/ads/zzifx;

    .line 202
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v4

    .line 203
    invoke-static {v4}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto :goto_e

    .line 204
    :cond_11
    check-cast v4, Ljava/lang/String;

    .line 205
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v4

    .line 206
    invoke-static {v4}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    :goto_e
    mul-int/lit8 v5, v5, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/2addr v5, v4

    add-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_12
    move v3, v9

    :goto_f
    if-ge v3, v1, :cond_18

    .line 192
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v5, :cond_13

    .line 193
    check-cast v4, Lcom/google/android/gms/internal/ads/zzifx;

    .line 194
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v4

    .line 195
    invoke-static {v4}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto :goto_10

    .line 196
    :cond_13
    check-cast v4, Ljava/lang/String;

    .line 197
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v4

    .line 198
    invoke-static {v4}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    :goto_10
    mul-int/lit8 v5, v5, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/2addr v5, v4

    add-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 207
    :pswitch_2b
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 208
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 209
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_8

    :cond_14
    shl-int/lit8 v1, v13, 0x3

    .line 210
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    rsub-int v1, v1, 0x160

    ushr-int/lit8 v1, v1, 0x6

    add-int/2addr v1, v15

    mul-int/2addr v0, v1

    goto/16 :goto_13

    .line 211
    :pswitch_2c
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 212
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v0

    goto/16 :goto_13

    .line 213
    :pswitch_2d
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 214
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v0

    goto/16 :goto_13

    .line 215
    :pswitch_2e
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 216
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 217
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_8

    :cond_15
    shl-int/lit8 v2, v13, 0x3

    .line 218
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzw(Ljava/util/List;)I

    move-result v0

    .line 219
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_9

    .line 220
    :pswitch_2f
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 221
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 222
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_16

    goto/16 :goto_8

    :cond_16
    shl-int/lit8 v2, v13, 0x3

    .line 223
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzt(Ljava/util/List;)I

    move-result v0

    .line 224
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto/16 :goto_9

    .line 225
    :pswitch_30
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 226
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 227
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_17

    :goto_11
    move v2, v9

    goto :goto_12

    :cond_17
    shl-int/lit8 v1, v13, 0x3

    .line 228
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzija;->zzs(Ljava/util/List;)I

    move-result v2

    .line 229
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 230
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    rsub-int v1, v1, 0x160

    ushr-int/lit8 v1, v1, 0x6

    mul-int/2addr v0, v1

    add-int/2addr v2, v0

    :cond_18
    :goto_12
    add-int/2addr v12, v2

    goto/16 :goto_1c

    .line 231
    :pswitch_31
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 232
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v0

    goto :goto_13

    .line 233
    :pswitch_32
    invoke-virtual {v8, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 234
    invoke-static {v13, v0, v9}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v0

    :goto_13
    add-int/2addr v12, v0

    goto/16 :goto_1c

    :pswitch_33
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v3, v2

    move v2, v11

    move-wide v9, v3

    move v3, v14

    move/from16 v4, v16

    .line 235
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 236
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zziii;

    .line 237
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 238
    invoke-static {v13, v0, v1}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v0

    goto :goto_13

    :pswitch_34
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 239
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 240
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 241
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-long v3, v1, v1

    shr-long v1, v1, v17

    xor-long/2addr v1, v3

    .line 242
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    :pswitch_35
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 243
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 244
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    .line 245
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-int v2, v1, v1

    shr-int/lit8 v1, v1, 0x1f

    xor-int/2addr v1, v2

    .line 246
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    goto/16 :goto_14

    :pswitch_36
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 247
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 248
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1b

    :pswitch_37
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 249
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 250
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1a

    :pswitch_38
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 251
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 252
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    .line 253
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v1, v1

    .line 254
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto/16 :goto_17

    :pswitch_39
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 255
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 256
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    .line 257
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 258
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    :goto_14
    mul-int/lit8 v1, v1, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    rsub-int v1, v1, 0x160

    goto/16 :goto_18

    :pswitch_3a
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 259
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 260
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzifx;

    .line 261
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 262
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v1

    .line 263
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_15

    :pswitch_3b
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 264
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 265
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 266
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget v3, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 267
    check-cast v1, Lcom/google/android/gms/internal/ads/zzifg;

    .line 268
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 269
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v1

    .line 270
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    :goto_15
    mul-int/lit8 v2, v2, 0x9

    rsub-int v2, v2, 0x160

    ushr-int/lit8 v2, v2, 0x6

    add-int/2addr v2, v1

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v2

    goto/16 :goto_13

    :pswitch_3c
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 271
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 272
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v2, :cond_19

    .line 273
    check-cast v1, Lcom/google/android/gms/internal/ads/zzifx;

    .line 274
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 275
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v1

    .line 276
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_15

    .line 277
    :cond_19
    check-cast v1, Ljava/lang/String;

    .line 278
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 279
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v1

    .line 280
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    goto :goto_15

    :pswitch_3d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 281
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 282
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    :goto_16
    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v15

    goto/16 :goto_13

    :pswitch_3e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 283
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 284
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1a

    :pswitch_3f
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 285
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 286
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1b

    :pswitch_40
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 287
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 288
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    .line 289
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v1, v1

    .line 290
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto :goto_17

    :pswitch_41
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 291
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 292
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 293
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 294
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    goto :goto_17

    :pswitch_42
    move-wide v9, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 295
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 296
    invoke-virtual {v8, v7, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v1

    .line 297
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 298
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    :goto_17
    mul-int/lit8 v1, v1, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    rsub-int v1, v1, 0x280

    :goto_18
    ushr-int/lit8 v1, v1, 0x6

    :goto_19
    add-int/2addr v0, v1

    goto/16 :goto_13

    :pswitch_43
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 299
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 300
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    :goto_1a
    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x4

    goto/16 :goto_13

    :pswitch_44
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v14

    move/from16 v4, v16

    .line 301
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_1a

    shl-int/lit8 v0, v13, 0x3

    .line 302
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    :goto_1b
    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x8

    goto/16 :goto_13

    :cond_1a
    :goto_1c
    add-int/lit8 v11, v11, 0x3

    move v0, v14

    move/from16 v1, v16

    const/4 v9, 0x0

    const v10, 0xfffff

    goto/16 :goto_0

    .line 303
    :cond_1b
    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 304
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzijl;

    .line 305
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzijl;->zzi()I

    move-result v0

    add-int/2addr v12, v0

    iget-boolean v0, v6, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_1d

    .line 306
    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    .line 307
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzije;->size()I

    move-result v1

    const/4 v9, 0x0

    const/16 v18, 0x0

    :goto_1d
    if-ge v9, v1, :cond_1c

    .line 308
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzije;->zzb(I)Ljava/util/Map$Entry;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzijb;

    .line 309
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzijb;->zza()Lcom/google/android/gms/internal/ads/zzigq;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/ads/zzigq;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/google/android/gms/internal/ads/zzigr;->zzh(Lcom/google/android/gms/internal/ads/zzigq;Ljava/lang/Object;)I

    move-result v2

    add-int v18, v18, v2

    add-int/lit8 v9, v9, 0x1

    goto :goto_1d

    :cond_1c
    add-int v12, v12, v18

    :cond_1d
    return v12

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzf(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    .line 1
    iget-boolean v0, v6, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_0

    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzije;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzigr;->zzc()Ljava/util/Iterator;

    move-result-object v0

    .line 3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    move-object v10, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_0
    iget-object v11, v6, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    sget-object v12, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    const v13, 0xfffff

    move v0, v13

    const/4 v2, 0x0

    const/4 v15, 0x0

    :goto_1
    array-length v3, v11

    if-ge v15, v3, :cond_8

    .line 4
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    ushr-int/lit8 v4, v3, 0x14

    .line 5
    aget v5, v11, v15

    and-int/lit16 v4, v4, 0xff

    const/16 v9, 0x11

    if-gt v4, v9, :cond_3

    add-int/lit8 v9, v15, 0x2

    .line 6
    aget v9, v11, v9

    and-int v14, v9, v13

    if-eq v14, v0, :cond_2

    if-ne v14, v13, :cond_1

    move-object/from16 v17, v1

    const/4 v2, 0x0

    goto :goto_2

    :cond_1
    move-object/from16 v17, v1

    int-to-long v0, v14

    .line 7
    invoke-virtual {v12, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move v2, v0

    :goto_2
    move v0, v14

    goto :goto_3

    :cond_2
    move-object/from16 v17, v1

    :goto_3
    ushr-int/lit8 v1, v9, 0x14

    const/4 v9, 0x1

    shl-int v1, v9, v1

    move v9, v0

    move/from16 v18, v1

    move-object/from16 v14, v17

    goto :goto_4

    :cond_3
    move-object/from16 v17, v1

    move v9, v0

    move-object/from16 v14, v17

    const/16 v18, 0x0

    :goto_4
    move/from16 v17, v2

    :goto_5
    if-eqz v14, :cond_5

    .line 8
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzigz;

    iget v0, v0, Lcom/google/android/gms/internal/ads/zzigz;->zza:I

    if-gt v0, v5, :cond_5

    iget-object v0, v6, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 9
    invoke-virtual {v0, v8, v14}, Lcom/google/android/gms/internal/ads/zzign;->zza(Lcom/google/android/gms/internal/ads/zzigi;Ljava/util/Map$Entry;)V

    .line 10
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/util/Map$Entry;

    goto :goto_5

    :cond_4
    const/4 v14, 0x0

    goto :goto_5

    :cond_5
    and-int v0, v3, v13

    int-to-long v2, v0

    packed-switch v4, :pswitch_data_0

    :cond_6
    :goto_6
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    goto/16 :goto_8

    .line 109
    :pswitch_0
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 110
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 111
    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzs(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto :goto_6

    .line 112
    :pswitch_1
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 113
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzq(IJ)V

    goto :goto_6

    .line 114
    :pswitch_2
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 115
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzp(II)V

    goto :goto_6

    .line 116
    :pswitch_3
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 117
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzd(IJ)V

    goto :goto_6

    .line 118
    :pswitch_4
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 119
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzb(II)V

    goto :goto_6

    .line 120
    :pswitch_5
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 121
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzg(II)V

    goto :goto_6

    .line 122
    :pswitch_6
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 123
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzo(II)V

    goto :goto_6

    .line 124
    :pswitch_7
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 125
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    goto :goto_6

    .line 126
    :pswitch_8
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 127
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 128
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzr(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_6

    .line 129
    :pswitch_9
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 130
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_6

    .line 131
    :pswitch_a
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 132
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 133
    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzl(IZ)V

    goto/16 :goto_6

    .line 134
    :pswitch_b
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 135
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzk(II)V

    goto/16 :goto_6

    .line 136
    :pswitch_c
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 137
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzj(IJ)V

    goto/16 :goto_6

    .line 138
    :pswitch_d
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 139
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzi(II)V

    goto/16 :goto_6

    .line 140
    :pswitch_e
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 141
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzh(IJ)V

    goto/16 :goto_6

    .line 142
    :pswitch_f
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 143
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzc(IJ)V

    goto/16 :goto_6

    .line 144
    :pswitch_10
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 145
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 146
    invoke-virtual {v8, v5, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zze(IF)V

    goto/16 :goto_6

    .line 147
    :pswitch_11
    invoke-direct {v6, v7, v5, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 148
    invoke-static {v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 149
    invoke-virtual {v8, v5, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzf(ID)V

    goto/16 :goto_6

    .line 150
    :pswitch_12
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 151
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v1

    .line 152
    check-cast v1, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v1

    .line 153
    check-cast v0, Lcom/google/android/gms/internal/ads/zziid;

    .line 154
    invoke-virtual {v8, v5, v1, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzM(ILcom/google/android/gms/internal/ads/zziib;Ljava/util/Map;)V

    goto/16 :goto_6

    .line 105
    :pswitch_13
    aget v0, v11, v15

    .line 106
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 107
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    .line 108
    invoke-static {v0, v1, v8, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzr(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_6

    .line 102
    :pswitch_14
    aget v0, v11, v15

    .line 103
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v4, 0x1

    .line 104
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zze(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_15
    const/4 v4, 0x1

    .line 99
    aget v0, v11, v15

    .line 100
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 101
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzj(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_16
    const/4 v4, 0x1

    .line 96
    aget v0, v11, v15

    .line 97
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 98
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzg(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_17
    const/4 v4, 0x1

    .line 93
    aget v0, v11, v15

    .line 94
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 95
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzl(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_18
    const/4 v4, 0x1

    .line 90
    aget v0, v11, v15

    .line 91
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 92
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzm(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_19
    const/4 v4, 0x1

    .line 87
    aget v0, v11, v15

    .line 88
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 89
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzi(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1a
    const/4 v4, 0x1

    .line 84
    aget v0, v11, v15

    .line 85
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 86
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzn(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1b
    const/4 v4, 0x1

    .line 81
    aget v0, v11, v15

    .line 82
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 83
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzk(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1c
    const/4 v4, 0x1

    .line 78
    aget v0, v11, v15

    .line 79
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 80
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzf(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1d
    const/4 v4, 0x1

    .line 75
    aget v0, v11, v15

    .line 76
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 77
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzh(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1e
    const/4 v4, 0x1

    .line 72
    aget v0, v11, v15

    .line 73
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 74
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzd(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_1f
    const/4 v4, 0x1

    .line 69
    aget v0, v11, v15

    .line 70
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 71
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzc(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_20
    const/4 v4, 0x1

    .line 66
    aget v0, v11, v15

    .line 67
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 68
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzb(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_21
    const/4 v4, 0x1

    .line 63
    aget v0, v11, v15

    .line 64
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 65
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zza(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    .line 60
    :pswitch_22
    aget v0, v11, v15

    .line 61
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v4, 0x0

    .line 62
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zze(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    :pswitch_23
    const/4 v4, 0x0

    .line 57
    aget v0, v11, v15

    .line 58
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 59
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzj(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    :pswitch_24
    const/4 v4, 0x0

    .line 54
    aget v0, v11, v15

    .line 55
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 56
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzg(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    :pswitch_25
    const/4 v4, 0x0

    .line 51
    aget v0, v11, v15

    .line 52
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 53
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzl(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    :pswitch_26
    const/4 v4, 0x0

    .line 48
    aget v0, v11, v15

    .line 49
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 50
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzm(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    :pswitch_27
    const/4 v4, 0x0

    .line 45
    aget v0, v11, v15

    .line 46
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 47
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzi(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_7

    .line 42
    :pswitch_28
    aget v0, v11, v15

    .line 43
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 44
    invoke-static {v0, v1, v8}, Lcom/google/android/gms/internal/ads/zzija;->zzp(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_6

    .line 38
    :pswitch_29
    aget v0, v11, v15

    .line 39
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 40
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    .line 41
    invoke-static {v0, v1, v8, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzq(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_6

    .line 35
    :pswitch_2a
    aget v0, v11, v15

    .line 36
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 37
    invoke-static {v0, v1, v8}, Lcom/google/android/gms/internal/ads/zzija;->zzo(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_6

    .line 32
    :pswitch_2b
    aget v0, v11, v15

    .line 33
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v4, 0x0

    .line 34
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzn(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_2c
    const/4 v4, 0x0

    .line 29
    aget v0, v11, v15

    .line 30
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 31
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzk(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_2d
    const/4 v4, 0x0

    .line 26
    aget v0, v11, v15

    .line 27
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 28
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzf(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_2e
    const/4 v4, 0x0

    .line 23
    aget v0, v11, v15

    .line 24
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 25
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzh(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_2f
    const/4 v4, 0x0

    .line 20
    aget v0, v11, v15

    .line 21
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 22
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzd(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_30
    const/4 v4, 0x0

    .line 17
    aget v0, v11, v15

    .line 18
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 19
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzc(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_31
    const/4 v4, 0x0

    .line 14
    aget v0, v11, v15

    .line 15
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 16
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzb(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto :goto_7

    :pswitch_32
    const/4 v4, 0x0

    .line 11
    aget v0, v11, v15

    .line 12
    invoke-virtual {v12, v7, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 13
    invoke-static {v0, v1, v8, v4}, Lcom/google/android/gms/internal/ads/zzija;->zza(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    :goto_7
    move/from16 v19, v4

    move-object/from16 v20, v11

    move-object/from16 v16, v14

    goto/16 :goto_8

    :pswitch_33
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v16, v14

    move-wide v13, v2

    move v2, v15

    move v3, v9

    move/from16 v19, v4

    move/from16 v4, v17

    move-object/from16 v20, v11

    move v11, v5

    move/from16 v5, v18

    .line 155
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 156
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 157
    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzs(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_8

    :pswitch_34
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 158
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 159
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzq(IJ)V

    goto/16 :goto_8

    :pswitch_35
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 160
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 161
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzp(II)V

    goto/16 :goto_8

    :pswitch_36
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 162
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 163
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzd(IJ)V

    goto/16 :goto_8

    :pswitch_37
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 164
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 165
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzb(II)V

    goto/16 :goto_8

    :pswitch_38
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 166
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 167
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzg(II)V

    goto/16 :goto_8

    :pswitch_39
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 168
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 169
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzo(II)V

    goto/16 :goto_8

    :pswitch_3a
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 170
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 171
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    goto/16 :goto_8

    :pswitch_3b
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 172
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 173
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 174
    invoke-direct {v6, v15}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzr(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_8

    :pswitch_3c
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 175
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 176
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_8

    :pswitch_3d
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 177
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 178
    invoke-static {v7, v13, v14}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v0

    .line 179
    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzl(IZ)V

    goto/16 :goto_8

    :pswitch_3e
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 180
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 181
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzk(II)V

    goto/16 :goto_8

    :pswitch_3f
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 182
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 183
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzj(IJ)V

    goto/16 :goto_8

    :pswitch_40
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 184
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 185
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzi(II)V

    goto/16 :goto_8

    :pswitch_41
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 186
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 187
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzh(IJ)V

    goto/16 :goto_8

    :pswitch_42
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 188
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 189
    invoke-virtual {v12, v7, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzc(IJ)V

    goto :goto_8

    :pswitch_43
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 190
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 191
    invoke-static {v7, v13, v14}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v0

    .line 192
    invoke-virtual {v8, v11, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zze(IF)V

    goto :goto_8

    :pswitch_44
    move-object/from16 v20, v11

    move-object/from16 v16, v14

    const/16 v19, 0x0

    move-wide v13, v2

    move v11, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v9

    move/from16 v4, v17

    move/from16 v5, v18

    .line 193
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 194
    invoke-static {v7, v13, v14}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v0

    .line 195
    invoke-virtual {v8, v11, v0, v1}, Lcom/google/android/gms/internal/ads/zzigi;->zzf(ID)V

    :cond_7
    :goto_8
    add-int/lit8 v15, v15, 0x3

    move v0, v9

    move-object/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v11, v20

    const v13, 0xfffff

    goto/16 :goto_1

    :cond_8
    move-object/from16 v17, v1

    :goto_9
    if-eqz v1, :cond_a

    .line 7
    iget-object v0, v6, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 196
    invoke-virtual {v0, v8, v1}, Lcom/google/android/gms/internal/ads/zzign;->zza(Lcom/google/android/gms/internal/ads/zzigi;Ljava/util/Map$Entry;)V

    .line 197
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Map$Entry;

    goto :goto_9

    :cond_9
    const/4 v1, 0x0

    goto :goto_9

    .line 198
    :cond_a
    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 199
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzijl;

    .line 200
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzijl;->zzg(Lcom/google/android/gms/internal/ads/zzigi;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzg(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;Lcom/google/android/gms/internal/ads/zzigm;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    const/4 v7, 0x0

    move-object v8, v7

    .line 3
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzb()I

    move-result v1

    .line 4
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzO(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v9, 0x0

    if-gez v0, :cond_5

    const v0, 0x7fffffff

    if-ne v1, v0, :cond_1

    iget p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v3, v8

    :goto_1
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_f

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v2, p3, p2

    move-object v0, p0

    move-object v1, p1

    move-object v4, v6

    move-object v5, p1

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 203
    :cond_1
    :try_start_1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-nez v0, :cond_2

    move-object v0, v7

    goto :goto_2

    .line 199
    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    .line 5
    invoke-virtual {p3, v0, v1}, Lcom/google/android/gms/internal/ads/zzigm;->zzd(Lcom/google/android/gms/internal/ads/zziii;I)Lcom/google/android/gms/internal/ads/zziha;

    move-result-object v0

    :goto_2
    if-nez v0, :cond_4

    if-nez v8, :cond_3

    .line 6
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v8

    .line 7
    :cond_3
    invoke-virtual {v6, v8, p2, v9}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_0

    iget p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v3, v8

    :goto_3
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_f

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v2, p3, p2

    move-object v0, p0

    move-object v1, p1

    move-object v4, v6

    move-object v5, p1

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :catchall_0
    move-exception p2

    goto/16 :goto_a

    .line 200
    :cond_4
    :try_start_2
    move-object p2, p1

    check-cast p2, Lcom/google/android/gms/internal/ads/zzigy;

    .line 201
    throw v7

    .line 8
    :cond_5
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    ushr-int/lit8 v3, v2, 0x14

    and-int/lit16 v3, v3, 0xff

    const v4, 0xfffff

    packed-switch v3, :pswitch_data_0

    if-nez v8, :cond_d

    .line 194
    :try_start_3
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v8

    goto/16 :goto_7

    .line 147
    :pswitch_0
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziii;

    .line 148
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    .line 149
    invoke-virtual {p2, v2, v3, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzp(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 150
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_1
    and-int/2addr v2, v4

    .line 144
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzw()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    int-to-long v4, v2

    .line 145
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 146
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_2
    and-int/2addr v2, v4

    .line 141
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzv()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    .line 142
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 143
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_3
    and-int/2addr v2, v4

    .line 138
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzu()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    int-to-long v4, v2

    .line 139
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 140
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_4
    and-int/2addr v2, v4

    .line 135
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    .line 136
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 137
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    .line 151
    :pswitch_5
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzs()I

    move-result v3

    .line 152
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 153
    invoke-interface {v5, v3}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_4

    .line 156
    :cond_6
    invoke-static {p1, v1, v3, v8, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzH(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v8

    goto/16 :goto_0

    :cond_7
    :goto_4
    and-int/2addr v2, v4

    .line 154
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 155
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_6
    and-int/2addr v2, v4

    .line 132
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzr()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    .line 133
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 134
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_7
    and-int/2addr v2, v4

    .line 130
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v3

    int-to-long v4, v2

    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 131
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    .line 157
    :pswitch_8
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziii;

    .line 158
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    .line 159
    invoke-virtual {p2, v2, v3, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 160
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_0

    .line 161
    :pswitch_9
    invoke-direct {p0, p1, v2, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V

    .line 162
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_a
    and-int/2addr v2, v4

    .line 127
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzl()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    int-to-long v4, v2

    .line 128
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 129
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_b
    and-int/2addr v2, v4

    .line 124
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzk()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    .line 125
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 126
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_c
    and-int/2addr v2, v4

    .line 121
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzj()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    int-to-long v4, v2

    .line 122
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 123
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_d
    and-int/2addr v2, v4

    .line 118
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzi()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v4, v2

    .line 119
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 120
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_e
    and-int/2addr v2, v4

    .line 115
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzg()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    int-to-long v4, v2

    .line 116
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 117
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_f
    and-int/2addr v2, v4

    .line 112
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzh()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    int-to-long v4, v2

    .line 113
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 114
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_10
    and-int/2addr v2, v4

    .line 109
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzf()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    int-to-long v4, v2

    .line 110
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 111
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    :pswitch_11
    and-int/2addr v2, v4

    .line 106
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zze()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    int-to-long v4, v2

    .line 107
    invoke-static {p1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 108
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_0

    .line 163
    :pswitch_12
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v1

    .line 164
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v0

    and-int/2addr v0, v4

    int-to-long v2, v0

    .line 165
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8

    .line 170
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v0

    .line 171
    invoke-static {p1, v2, v3, v0}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_5

    .line 166
    :cond_8
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zziie;->zza(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 167
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v4

    .line 168
    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-static {p1, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v0, v4

    .line 172
    :cond_9
    :goto_5
    check-cast v0, Lcom/google/android/gms/internal/ads/zziid;

    .line 173
    check-cast v1, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v1

    .line 174
    invoke-virtual {p2, v0, v1, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzP(Ljava/util/Map;Lcom/google/android/gms/internal/ads/zziib;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_0

    :pswitch_13
    and-int v1, v2, v4

    .line 103
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    int-to-long v1, v1

    .line 104
    invoke-static {p1, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 105
    invoke-virtual {p2, v1, v0, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzH(Ljava/util/List;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_0

    :pswitch_14
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 69
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 70
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzO(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_15
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 67
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 68
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzN(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_16
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 65
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 66
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzM(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_17
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 63
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 64
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzL(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_18
    and-int/2addr v2, v4

    int-to-long v2, v2

    .line 59
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 60
    invoke-virtual {p2, v2}, Lcom/google/android/gms/internal/ads/zzigc;->zzK(Ljava/util/List;)V

    .line 61
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v3

    move-object v0, p1

    move-object v4, v8

    move-object v5, v6

    .line 62
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v8

    goto/16 :goto_0

    :pswitch_19
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 57
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 58
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzJ(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1a
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 55
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 56
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzE(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1b
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 53
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 54
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzD(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1c
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 51
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 52
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzC(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1d
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 49
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 50
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzB(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1e
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 47
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 48
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzz(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_1f
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 45
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 46
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzA(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_20
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 43
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 44
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzy(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_21
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 41
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 42
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzx(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_22
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 39
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 40
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzO(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_23
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 37
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 38
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzN(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_24
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 35
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 36
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzM(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_25
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 33
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 34
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzL(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_26
    and-int/2addr v2, v4

    int-to-long v2, v2

    .line 29
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 30
    invoke-virtual {p2, v2}, Lcom/google/android/gms/internal/ads/zzigc;->zzK(Ljava/util/List;)V

    .line 31
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v3

    move-object v0, p1

    move-object v4, v8

    move-object v5, v6

    .line 32
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v8

    goto/16 :goto_0

    :pswitch_27
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 27
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 28
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzJ(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_28
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 25
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 26
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzI(Ljava/util/List;)V

    goto/16 :goto_0

    .line 175
    :pswitch_29
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    and-int v1, v2, v4

    int-to-long v1, v1

    .line 176
    invoke-static {p1, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 177
    invoke-virtual {p2, v1, v0, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzG(Ljava/util/List;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_0

    .line 98
    :pswitch_2a
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v0

    if-eqz v0, :cond_a

    and-int v0, v2, v4

    int-to-long v0, v0

    .line 101
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    .line 102
    invoke-virtual {p2, v0, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzF(Ljava/util/List;Z)V

    goto/16 :goto_0

    :cond_a
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 99
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 100
    invoke-virtual {p2, v0, v9}, Lcom/google/android/gms/internal/ads/zzigc;->zzF(Ljava/util/List;Z)V

    goto/16 :goto_0

    :pswitch_2b
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 23
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 24
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzE(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_2c
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 21
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 22
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzD(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_2d
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 19
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 20
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzC(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_2e
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 17
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 18
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzB(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_2f
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 15
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 16
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzz(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_30
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 13
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 14
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzA(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_31
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 11
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 12
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzy(Ljava/util/List;)V

    goto/16 :goto_0

    :pswitch_32
    and-int v0, v2, v4

    int-to-long v0, v0

    .line 9
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 10
    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzigc;->zzx(Ljava/util/List;)V

    goto/16 :goto_0

    .line 178
    :pswitch_33
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziii;

    .line 179
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    .line 180
    invoke-virtual {p2, v1, v2, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzp(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 181
    invoke-direct {p0, p1, v0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_34
    and-int v1, v2, v4

    .line 97
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzw()J

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 98
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_35
    and-int v1, v2, v4

    .line 95
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzv()I

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 96
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_36
    and-int v1, v2, v4

    .line 93
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzu()J

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_37
    and-int v1, v2, v4

    .line 91
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzt()I

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 92
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 182
    :pswitch_38
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzs()I

    move-result v3

    .line 183
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v5

    if-eqz v5, :cond_c

    .line 184
    invoke-interface {v5, v3}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v5

    if-eqz v5, :cond_b

    goto :goto_6

    .line 187
    :cond_b
    invoke-static {p1, v1, v3, v8, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzH(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v8

    goto/16 :goto_0

    :cond_c
    :goto_6
    and-int v1, v2, v4

    int-to-long v1, v1

    .line 185
    invoke-static {p1, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 186
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_39
    and-int v1, v2, v4

    .line 89
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzr()I

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_3a
    and-int v1, v2, v4

    .line 87
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 188
    :pswitch_3b
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziii;

    .line 189
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    .line 190
    invoke-virtual {p2, v1, v2, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 191
    invoke-direct {p0, p1, v0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_0

    .line 192
    :pswitch_3c
    invoke-direct {p0, p1, v2, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V

    .line 193
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_3d
    and-int v1, v2, v4

    .line 85
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzl()Z

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    .line 86
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_3e
    and-int v1, v2, v4

    .line 83
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzk()I

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 84
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_3f
    and-int v1, v2, v4

    .line 81
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzj()J

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 82
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_40
    and-int v1, v2, v4

    .line 79
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzi()I

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 80
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_41
    and-int v1, v2, v4

    .line 77
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzg()J

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 78
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_42
    and-int v1, v2, v4

    .line 75
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzh()J

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 76
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_43
    and-int v1, v2, v4

    .line 73
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzf()F

    move-result v2

    int-to-long v3, v1

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    :pswitch_44
    and-int v1, v2, v4

    .line 71
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zze()D

    move-result-wide v2

    int-to-long v4, v1

    invoke-static {p1, v4, v5, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    .line 72
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 195
    :cond_d
    :goto_7
    invoke-virtual {v6, v8, p2, v9}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result v0
    :try_end_3
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v0, :cond_0

    iget p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v3, v8

    :goto_8
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_f

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v2, p3, p2

    move-object v0, p0

    move-object v1, p1

    move-object v4, v6

    move-object v5, p1

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    :catch_0
    if-nez v8, :cond_e

    .line 196
    :try_start_4
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v0

    move-object v8, v0

    .line 197
    :cond_e
    invoke-virtual {v6, v8, p2, v9}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v0, :cond_0

    iget p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v3, v8

    :goto_9
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_f

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v2, p3, p2

    move-object v0, p0

    move-object v1, p1

    move-object v4, v6

    move-object v5, p1

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_9

    :cond_f
    if-eqz v3, :cond_10

    .line 202
    check-cast v3, Lcom/google/android/gms/internal/ads/zzijl;

    .line 203
    check-cast p1, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v3, p1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_10
    return-void

    .line 193
    :goto_a
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v3, v8

    :goto_b
    iget v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p3, v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v2, v0, p3

    move-object v0, p0

    move-object v1, p1

    move-object v4, v6

    move-object v5, p1

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 p3, p3, 0x1

    goto :goto_b

    :cond_11
    if-eqz v3, :cond_12

    .line 202
    check-cast v3, Lcom/google/android/gms/internal/ads/zzijl;

    .line 203
    check-cast p1, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v3, p1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 204
    :cond_12
    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method final zzi(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/ads/zzifl;)I
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v15, p2

    move/from16 v14, p4

    move/from16 v13, p5

    move-object/from16 v12, p6

    .line 1
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    sget-object v11, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    const/16 v16, 0x0

    move/from16 v0, p3

    move/from16 v2, v16

    move v3, v2

    move v4, v3

    const/4 v1, -0x1

    const v5, 0xfffff

    :goto_0
    const/16 v17, 0x0

    const-string v8, "Failed to parse the message."

    if-ge v0, v14, :cond_69

    add-int/lit8 v3, v0, 0x1

    .line 2
    aget-byte v0, v15, v0

    if-gez v0, :cond_0

    .line 3
    invoke-static {v0, v15, v3, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzb(I[BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v3, v12, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    goto :goto_1

    :cond_0
    move/from16 v35, v3

    move v3, v0

    move/from16 v0, v35

    :goto_1
    ushr-int/lit8 v9, v3, 0x3

    const/4 v10, 0x3

    if-le v9, v1, :cond_2

    div-int/2addr v2, v10

    iget v1, v6, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    if-lt v9, v1, :cond_1

    iget v1, v6, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    if-gt v9, v1, :cond_1

    .line 4
    invoke-direct {v6, v9, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzP(II)I

    move-result v1

    goto :goto_2

    :cond_1
    const/4 v1, -0x1

    goto :goto_2

    .line 5
    :cond_2
    invoke-direct {v6, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzO(I)I

    move-result v1

    :goto_2
    move v2, v1

    const/4 v1, -0x1

    if-ne v2, v1, :cond_3

    move v2, v0

    move/from16 v18, v1

    move/from16 v19, v4

    move/from16 v30, v5

    move-object/from16 v34, v8

    move-object v4, v11

    move-object v5, v12

    move v6, v13

    move/from16 v22, v16

    move v12, v3

    move-object v8, v7

    move v3, v9

    goto/16 :goto_4d

    :cond_3
    and-int/lit8 v1, v3, 0x7

    .line 272
    iget-object v10, v6, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 v20, v2, 0x1

    move/from16 v21, v3

    .line 6
    aget v3, v10, v20

    move-object/from16 v20, v8

    ushr-int/lit8 v8, v3, 0x14

    const v18, 0xfffff

    and-int v13, v3, v18

    and-int/lit16 v8, v8, 0xff

    int-to-long v13, v13

    move/from16 v22, v9

    const-wide/16 v23, 0x1

    const-string v9, ""

    const-wide/16 v26, 0x0

    move-object/from16 v28, v9

    const/16 v9, 0x11

    if-gt v8, v9, :cond_11

    add-int/lit8 v9, v2, 0x2

    .line 7
    aget v9, v10, v9

    ushr-int/lit8 v10, v9, 0x14

    const/16 v25, 0x1

    shl-int v10, v25, v10

    const v6, 0xfffff

    and-int/2addr v9, v6

    move/from16 v18, v2

    move/from16 v25, v3

    if-eq v9, v5, :cond_6

    if-eq v5, v6, :cond_4

    int-to-long v2, v5

    .line 8
    invoke-virtual {v11, v7, v2, v3, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_4
    if-ne v9, v6, :cond_5

    move/from16 v4, v16

    goto :goto_3

    :cond_5
    int-to-long v2, v9

    .line 9
    invoke-virtual {v11, v7, v2, v3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    move v4, v2

    :goto_3
    move/from16 v30, v9

    goto :goto_4

    :cond_6
    move/from16 v30, v5

    :goto_4
    packed-switch v8, :pswitch_data_0

    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x3

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    or-int/2addr v4, v10

    .line 10
    invoke-direct {v8, v7, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    shl-int/lit8 v1, v22, 0x3

    or-int/lit8 v13, v1, 0x4

    .line 11
    invoke-direct {v8, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move-object v2, v8

    move-object v8, v0

    move v14, v9

    move/from16 v10, v18

    move/from16 v5, v22

    move-object v9, v1

    move v1, v10

    move/from16 v18, v19

    move-object/from16 v10, p2

    move-object v5, v11

    move v11, v3

    move-object v3, v12

    move/from16 v12, p4

    move/from16 p3, v4

    move v4, v14

    move-object/from16 v14, p6

    .line 12
    invoke-static/range {v8 .. v14}, Lcom/google/android/gms/internal/ads/zzifm;->zzl(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    .line 13
    invoke-direct {v2, v7, v4, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    move/from16 v14, p4

    move/from16 v13, p5

    move-object v12, v3

    move-object v11, v5

    move v3, v6

    move v0, v8

    move/from16 v1, v22

    move/from16 v5, v30

    move-object v6, v2

    move v2, v4

    move/from16 v4, p3

    goto/16 :goto_0

    :pswitch_0
    if-nez v1, :cond_7

    or-int v8, v4, v10

    .line 14
    invoke-static {v15, v0, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v9

    iget-wide v0, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 15
    sget v2, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/4 v2, 0x1

    ushr-long v2, v0, v2

    and-long v0, v0, v23

    neg-long v0, v0

    xor-long v4, v2, v0

    move-object v0, v11

    const/16 v19, -0x1

    move-object/from16 v1, p1

    move/from16 v10, v18

    move/from16 v6, v21

    move-wide v2, v13

    .line 16
    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v14, p4

    move/from16 v13, p5

    move v3, v6

    move v4, v8

    move v0, v9

    move v2, v10

    goto :goto_5

    :cond_7
    move/from16 v10, v18

    move/from16 v6, v21

    const/16 v19, -0x1

    const v1, 0xfffff

    move-object/from16 v2, p0

    move v3, v0

    move v8, v4

    move v4, v10

    goto :goto_6

    :pswitch_1
    move/from16 v9, v18

    move/from16 v6, v21

    const/16 v19, -0x1

    if-nez v1, :cond_8

    or-int/2addr v4, v10

    .line 17
    invoke-static {v15, v0, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 18
    sget v2, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    and-int/2addr v1, v3

    neg-int v1, v1

    xor-int/2addr v1, v2

    .line 19
    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v14, p4

    move/from16 v13, p5

    move v3, v6

    move v2, v9

    :goto_5
    move/from16 v1, v22

    move/from16 v5, v30

    move-object/from16 v6, p0

    goto/16 :goto_0

    :cond_8
    const v1, 0xfffff

    move-object/from16 v2, p0

    move v3, v0

    move v8, v4

    move v4, v9

    :goto_6
    move-object v5, v11

    move-object v0, v12

    goto :goto_8

    :pswitch_2
    move/from16 v9, v18

    move/from16 v6, v21

    const/16 v19, -0x1

    if-nez v1, :cond_b

    .line 20
    invoke-static {v15, v0, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    const v18, 0xfffff

    move-object/from16 v8, p0

    .line 21
    invoke-direct {v8, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v2

    const/high16 v3, -0x80000000

    and-int v3, v25, v3

    if-eqz v3, :cond_a

    if-eqz v2, :cond_a

    .line 22
    invoke-interface {v2, v1}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_7

    .line 24
    :cond_9
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v2

    int-to-long v13, v1

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v6, v1}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    goto/16 :goto_c

    :cond_a
    :goto_7
    or-int/2addr v4, v10

    .line 23
    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_c

    :cond_b
    const v18, 0xfffff

    move-object/from16 v2, p0

    move v3, v0

    move v8, v4

    move v4, v9

    move-object v5, v11

    move-object v0, v12

    move/from16 v1, v18

    :goto_8
    move/from16 v18, v19

    goto/16 :goto_10

    :pswitch_3
    const/4 v2, 0x2

    const/16 v19, -0x1

    move-object/from16 v8, p0

    move/from16 v9, v18

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v2, :cond_c

    or-int/2addr v4, v10

    .line 25
    invoke-static {v15, v0, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-object v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 26
    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_c

    :pswitch_4
    const/4 v2, 0x2

    const/16 v19, -0x1

    move-object/from16 v8, p0

    move/from16 v9, v18

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v2, :cond_c

    or-int/2addr v10, v4

    .line 27
    invoke-direct {v8, v7, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v13

    .line 28
    invoke-direct {v8, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move v3, v0

    move-object v0, v13

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    .line 29
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzk(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    .line 30
    invoke-direct {v8, v7, v9, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    move/from16 v14, p4

    move/from16 v13, p5

    move v3, v6

    move-object v6, v8

    move v2, v9

    move v4, v10

    goto/16 :goto_d

    :cond_c
    move v3, v0

    goto/16 :goto_f

    :pswitch_5
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x2

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    or-int/2addr v4, v10

    invoke-static/range {v25 .. v25}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 31
    invoke-static {v15, v3, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzg([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    goto :goto_9

    .line 32
    :cond_d
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 33
    array-length v0, v15

    invoke-static {v15, v3, v0, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v1, :cond_e

    move-object/from16 v2, v28

    iput-object v2, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_9

    :cond_e
    new-instance v2, Ljava/lang/String;

    .line 34
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v15, v0, v1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v2, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    add-int/2addr v0, v1

    .line 31
    :goto_9
    iget-object v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 35
    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_c

    :pswitch_6
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    move/from16 v18, v6

    move/from16 v6, v21

    if-nez v1, :cond_10

    or-int/2addr v4, v10

    .line 36
    invoke-static {v15, v3, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v1, v1, v26

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_a

    :cond_f
    move/from16 v1, v16

    .line 37
    :goto_a
    invoke-static {v7, v13, v14, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    goto/16 :goto_c

    :pswitch_7
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x5

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    add-int/lit8 v0, v3, 0x4

    or-int/2addr v4, v10

    .line 38
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_c

    :pswitch_8
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x1

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    add-int/lit8 v17, v3, 0x8

    or-int/2addr v10, v4

    .line 39
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v4

    move-object v0, v11

    move-object/from16 v1, p1

    move-wide v2, v13

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    goto :goto_b

    :pswitch_9
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    move/from16 v18, v6

    move/from16 v6, v21

    if-nez v1, :cond_10

    or-int/2addr v4, v10

    .line 40
    invoke-static {v15, v3, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v12, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 41
    invoke-virtual {v11, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_c

    :pswitch_a
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    move/from16 v18, v6

    move/from16 v6, v21

    if-nez v1, :cond_10

    or-int/2addr v10, v4

    .line 42
    invoke-static {v15, v3, v12}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v17

    iget-wide v4, v12, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    move-object v0, v11

    move-object/from16 v1, p1

    move-wide v2, v13

    .line 43
    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    :goto_b
    move/from16 v14, p4

    move/from16 v13, p5

    move v3, v6

    move-object v6, v8

    move v2, v9

    move v4, v10

    move/from16 v0, v17

    goto :goto_d

    :pswitch_b
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x5

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    add-int/lit8 v0, v3, 0x4

    or-int/2addr v4, v10

    .line 44
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 45
    invoke-static {v7, v13, v14, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    goto :goto_c

    :pswitch_c
    const/16 v19, -0x1

    move-object/from16 v8, p0

    move v3, v0

    move/from16 v9, v18

    const/4 v0, 0x1

    move/from16 v18, v6

    move/from16 v6, v21

    if-ne v1, v0, :cond_10

    add-int/lit8 v0, v3, 0x8

    or-int/2addr v4, v10

    .line 46
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    .line 47
    invoke-static {v7, v13, v14, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    :goto_c
    move/from16 v14, p4

    move/from16 v13, p5

    move v3, v6

    move-object v6, v8

    move v2, v9

    :goto_d
    move/from16 v1, v22

    :goto_e
    move/from16 v5, v30

    goto/16 :goto_0

    :cond_10
    :goto_f
    move-object v2, v8

    move-object v5, v11

    move-object v0, v12

    move/from16 v1, v18

    move/from16 v18, v19

    move v8, v4

    move v4, v9

    :goto_10
    move v2, v3

    move v12, v6

    move/from16 v19, v8

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, p5

    move/from16 v22, v4

    move-object v4, v5

    move-object v8, v7

    move-object v5, v0

    goto/16 :goto_4d

    :cond_11
    move/from16 v25, v3

    move/from16 v19, v4

    move/from16 v30, v5

    move-object v5, v11

    move/from16 v11, v22

    const/16 v18, -0x1

    move v3, v0

    move v4, v2

    move-object v0, v12

    move-object/from16 v2, v28

    move-object v12, v6

    move/from16 v6, v21

    const/16 v9, 0x1b

    if-ne v8, v9, :cond_15

    const/4 v9, 0x2

    if-ne v1, v9, :cond_14

    .line 48
    invoke-virtual {v5, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziho;

    .line 49
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v2

    if-nez v2, :cond_13

    .line 50
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v2

    if-nez v2, :cond_12

    const/16 v2, 0xa

    goto :goto_11

    :cond_12
    add-int/2addr v2, v2

    .line 51
    :goto_11
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v1

    .line 52
    invoke-virtual {v5, v7, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_13
    move-object v13, v1

    .line 53
    invoke-direct {v12, v4}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v8

    const v1, 0xfffff

    move v9, v6

    move-object/from16 v10, p2

    move v2, v11

    move v11, v3

    move-object v3, v12

    move/from16 v12, p4

    move-object/from16 v14, p6

    .line 54
    invoke-static/range {v8 .. v14}, Lcom/google/android/gms/internal/ads/zzifm;->zzo(Lcom/google/android/gms/internal/ads/zziiz;I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    move/from16 v14, p4

    move/from16 v13, p5

    move-object v12, v0

    move v1, v2

    move v2, v4

    move-object v11, v5

    move v0, v8

    move/from16 v4, v19

    move/from16 v5, v30

    move/from16 v35, v6

    move-object v6, v3

    move/from16 v3, v35

    goto/16 :goto_0

    :cond_14
    move-object v7, v0

    move v9, v3

    move v12, v4

    move-object/from16 v32, v5

    move/from16 v25, v6

    move/from16 v22, v11

    move-object/from16 v14, v20

    move/from16 v6, p4

    goto/16 :goto_3e

    :cond_15
    const/16 v9, 0x31

    move/from16 v22, v4

    const-string v4, "Protocol message had invalid UTF-8."

    if-gt v8, v9, :cond_4e

    move/from16 v9, v25

    int-to-long v9, v9

    .line 55
    invoke-virtual {v5, v7, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v28, v4

    move-object/from16 v4, v25

    check-cast v4, Lcom/google/android/gms/internal/ads/zziho;

    .line 56
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v25

    if-nez v25, :cond_16

    .line 57
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v25

    move-object/from16 v31, v2

    add-int v2, v25, v25

    .line 58
    invoke-interface {v4, v2}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v2

    .line 59
    invoke-virtual {v5, v7, v13, v14, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v13, v2

    goto :goto_12

    :cond_16
    move-object/from16 v31, v2

    move-object v13, v4

    :goto_12
    const-string v2, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    packed-switch v8, :pswitch_data_1

    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v33, v22

    const/4 v0, 0x3

    const v12, 0xfffff

    move/from16 v22, v11

    move/from16 v11, p4

    if-ne v1, v0, :cond_31

    and-int/lit8 v0, v6, -0x8

    or-int/lit8 v14, v0, 0x4

    move/from16 v5, v33

    .line 60
    invoke-direct {v7, v5}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p2

    move v2, v9

    move/from16 v3, p4

    move v4, v14

    move v12, v5

    move-object/from16 v5, p6

    .line 61
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzj(Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-object v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 62
    invoke-interface {v13, v1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto/16 :goto_36

    :pswitch_d
    const/4 v4, 0x2

    if-ne v1, v4, :cond_19

    .line 66
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 67
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 68
    array-length v1, v15

    invoke-static {v15, v3, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v4, v1

    :goto_13
    if-ge v1, v4, :cond_17

    .line 69
    invoke-static {v15, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 70
    sget v10, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/4 v10, 0x1

    ushr-long v25, v8, v10

    and-long v8, v8, v23

    neg-long v8, v8

    xor-long v8, v25, v8

    invoke-virtual {v13, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_13

    :cond_17
    if-ne v1, v4, :cond_18

    move-object v8, v0

    move v0, v1

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v12, v22

    move/from16 v22, v11

    move/from16 v11, p4

    goto/16 :goto_38

    .line 292
    :cond_18
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 273
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 274
    throw v0

    :cond_19
    if-nez v1, :cond_1a

    .line 71
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 72
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 73
    invoke-static {v15, v3, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 74
    sget v2, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/4 v2, 0x1

    ushr-long v25, v8, v2

    and-long v8, v8, v23

    neg-long v8, v8

    xor-long v8, v25, v8

    invoke-virtual {v13, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    move/from16 v4, p4

    move/from16 v14, v22

    :goto_14
    if-ge v1, v4, :cond_1e

    .line 75
    invoke-static {v15, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v8, :cond_1e

    .line 76
    invoke-static {v15, v2, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    const/4 v2, 0x1

    ushr-long v25, v8, v2

    and-long v8, v8, v23

    neg-long v8, v8

    xor-long v8, v25, v8

    .line 77
    invoke-virtual {v13, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_14

    :cond_1a
    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v12, v22

    move/from16 v22, v11

    move/from16 v11, p4

    goto/16 :goto_37

    :pswitch_e
    move/from16 v4, p4

    move/from16 v14, v22

    const/4 v8, 0x2

    if-ne v1, v8, :cond_1d

    .line 78
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 79
    check-cast v13, Lcom/google/android/gms/internal/ads/zzihd;

    .line 80
    array-length v1, v15

    invoke-static {v15, v3, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v8, v1

    :goto_15
    if-ge v1, v8, :cond_1b

    .line 81
    invoke-static {v15, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 82
    sget v10, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v10, v9, 0x1

    const/16 v22, 0x1

    and-int/lit8 v9, v9, 0x1

    neg-int v9, v9

    xor-int/2addr v9, v10

    invoke-virtual {v13, v9}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    goto :goto_15

    :cond_1b
    if-ne v1, v8, :cond_1c

    goto :goto_17

    .line 274
    :cond_1c
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 275
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 276
    throw v0

    :cond_1d
    if-nez v1, :cond_1f

    .line 83
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 84
    check-cast v13, Lcom/google/android/gms/internal/ads/zzihd;

    .line 85
    invoke-static {v15, v3, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 86
    sget v8, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v8, v2, 0x1

    const/4 v9, 0x1

    and-int/2addr v2, v9

    neg-int v2, v2

    xor-int/2addr v2, v8

    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    :goto_16
    if-ge v1, v4, :cond_1e

    .line 87
    invoke-static {v15, v1, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v8, :cond_1e

    .line 88
    invoke-static {v15, v2, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    ushr-int/lit8 v8, v2, 0x1

    const/4 v9, 0x1

    and-int/2addr v2, v9

    neg-int v2, v2

    xor-int/2addr v2, v8

    .line 89
    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    goto :goto_16

    :cond_1e
    :goto_17
    move-object v8, v0

    move v0, v1

    move v9, v3

    move-object/from16 v32, v5

    move/from16 v22, v11

    move-object v7, v12

    move v12, v14

    move-object/from16 v10, v20

    move v11, v4

    goto/16 :goto_38

    :cond_1f
    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    goto :goto_1a

    :pswitch_f
    move/from16 v4, p4

    move/from16 v14, v22

    const/4 v2, 0x2

    if-ne v1, v2, :cond_20

    .line 90
    invoke-static {v15, v3, v13, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzn([BILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    move-object v10, v0

    move/from16 v22, v1

    move v9, v3

    move v8, v4

    move-object/from16 v32, v5

    goto :goto_18

    :cond_20
    if-nez v1, :cond_21

    move-object v10, v0

    move v0, v6

    move-object/from16 v1, p2

    move v2, v3

    move v9, v3

    move/from16 v3, p4

    move v8, v4

    move-object v4, v13

    move-object/from16 v32, v5

    move-object/from16 v5, p6

    .line 91
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzm(I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    move/from16 v22, v1

    .line 92
    :goto_18
    invoke-direct {v12, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, v12, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    move-object/from16 v0, p1

    move v1, v11

    move-object v2, v13

    .line 93
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-object v7, v12

    move v12, v14

    move/from16 v0, v22

    move/from16 v22, v11

    :goto_19
    move v11, v8

    move-object v8, v10

    move-object/from16 v10, v20

    goto/16 :goto_38

    :cond_21
    move-object/from16 v32, v5

    move-object v8, v0

    move v9, v3

    :goto_1a
    move/from16 v22, v11

    move-object v7, v12

    move v12, v14

    move-object/from16 v10, v20

    move v11, v4

    goto/16 :goto_37

    :pswitch_10
    move/from16 v8, p4

    move-object v10, v0

    move v9, v3

    move-object/from16 v32, v5

    move/from16 v14, v22

    const/4 v0, 0x2

    if-ne v1, v0, :cond_25

    .line 94
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 95
    array-length v0, v15

    invoke-static {v15, v9, v0, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v1, :cond_22

    .line 96
    sget-object v1, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-interface {v13, v1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 97
    :cond_22
    invoke-static {v15, v0, v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzt([BII)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v2

    invoke-interface {v13, v2}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_1b
    add-int/2addr v0, v1

    :goto_1c
    if-ge v0, v8, :cond_24

    .line 98
    invoke-static {v15, v0, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v2, :cond_24

    .line 99
    array-length v0, v15

    invoke-static {v15, v1, v0, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v1, :cond_23

    sget-object v1, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    .line 100
    invoke-interface {v13, v1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 101
    :cond_23
    invoke-static {v15, v0, v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzt([BII)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v2

    invoke-interface {v13, v2}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_24
    move/from16 v22, v11

    move-object v7, v12

    move v12, v14

    goto :goto_19

    :cond_25
    move/from16 v22, v11

    move-object v7, v12

    goto :goto_1d

    :pswitch_11
    move/from16 v8, p4

    move-object v10, v0

    move v9, v3

    move-object/from16 v32, v5

    move/from16 v14, v22

    const/4 v0, 0x2

    if-ne v1, v0, :cond_26

    .line 102
    invoke-direct {v12, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    move v5, v8

    move-object/from16 v4, v20

    move-object v8, v0

    move v3, v9

    const v0, 0xfffff

    move v9, v6

    move-object v2, v10

    move-object/from16 v10, p2

    move v1, v11

    move v11, v3

    move-object v7, v12

    move/from16 v12, p4

    move/from16 v33, v14

    move-object/from16 v14, p6

    .line 103
    invoke-static/range {v8 .. v14}, Lcom/google/android/gms/internal/ads/zzifm;->zzo(Lcom/google/android/gms/internal/ads/zziiz;I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    move/from16 v22, v1

    move v9, v3

    move-object v10, v4

    move v11, v5

    move v0, v8

    move/from16 v12, v33

    move-object v8, v2

    goto/16 :goto_38

    :cond_26
    move-object v7, v12

    move/from16 v22, v11

    :goto_1d
    move v12, v14

    move v11, v8

    move-object v8, v10

    move-object/from16 v10, v20

    goto/16 :goto_37

    :pswitch_12
    move-object v2, v0

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v4, v20

    move/from16 v33, v22

    const v0, 0xfffff

    const/4 v8, 0x2

    move/from16 v5, p4

    move v12, v11

    if-ne v1, v8, :cond_2f

    const-wide/32 v20, 0x20000000

    and-long v8, v9, v20

    cmp-long v1, v8, v26

    if-nez v1, :cond_29

    .line 104
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 105
    array-length v1, v15

    invoke-static {v15, v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v8, :cond_27

    move-object/from16 v11, v31

    .line 106
    invoke-interface {v13, v11}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_27
    move-object/from16 v11, v31

    .line 113
    new-instance v9, Ljava/lang/String;

    .line 107
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v15, v1, v8, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 108
    invoke-interface {v13, v9}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_1e
    add-int/2addr v1, v8

    :goto_1f
    if-ge v1, v5, :cond_2d

    .line 109
    invoke-static {v15, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    iget v9, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v9, :cond_2d

    .line 110
    array-length v1, v15

    invoke-static {v15, v8, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v8, :cond_28

    .line 111
    invoke-interface {v13, v11}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_28
    new-instance v9, Ljava/lang/String;

    .line 112
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v15, v1, v8, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 113
    invoke-interface {v13, v9}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_29
    move-object/from16 v11, v31

    .line 114
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 115
    array-length v1, v15

    invoke-static {v15, v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v8, :cond_2a

    .line 116
    invoke-interface {v13, v11}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_2a
    add-int v9, v1, v8

    .line 117
    invoke-static {v15, v1, v9}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v10

    if-eqz v10, :cond_2e

    .line 278
    new-instance v10, Ljava/lang/String;

    .line 118
    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v15, v1, v8, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 119
    invoke-interface {v13, v10}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_20
    move v1, v9

    :goto_21
    if-ge v1, v5, :cond_2d

    .line 120
    invoke-static {v15, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    iget v9, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v9, :cond_2d

    .line 121
    array-length v1, v15

    invoke-static {v15, v8, v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v8, :cond_2b

    .line 122
    invoke-interface {v13, v11}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_2b
    add-int v9, v1, v8

    .line 123
    invoke-static {v15, v1, v9}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v10

    if-eqz v10, :cond_2c

    .line 280
    new-instance v10, Ljava/lang/String;

    .line 124
    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v15, v1, v8, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 125
    invoke-interface {v13, v10}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 123
    :cond_2c
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    move-object/from16 v1, v28

    .line 279
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 280
    throw v0

    :cond_2d
    move v0, v1

    move-object v8, v2

    goto/16 :goto_2b

    :cond_2e
    move-object/from16 v1, v28

    .line 117
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 277
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 278
    throw v0

    :cond_2f
    move-object v8, v2

    :cond_30
    move v9, v3

    move-object v10, v4

    move v11, v5

    move/from16 v22, v12

    :cond_31
    :goto_22
    move/from16 v12, v33

    goto/16 :goto_37

    :pswitch_13
    move-object v8, v0

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v4, v20

    move/from16 v33, v22

    const v0, 0xfffff

    const/4 v9, 0x2

    move/from16 v5, p4

    move v12, v11

    if-ne v1, v9, :cond_35

    .line 126
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 127
    check-cast v13, Lcom/google/android/gms/internal/ads/zzifn;

    .line 128
    array-length v1, v15

    invoke-static {v15, v3, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v9, v1

    :goto_23
    if-ge v1, v9, :cond_33

    .line 129
    invoke-static {v15, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v10, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v10, v10, v26

    if-eqz v10, :cond_32

    const/4 v10, 0x1

    goto :goto_24

    :cond_32
    move/from16 v10, v16

    .line 130
    :goto_24
    invoke-virtual {v13, v10}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    goto :goto_23

    :cond_33
    if-ne v1, v9, :cond_34

    goto/16 :goto_2a

    .line 276
    :cond_34
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 281
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 282
    throw v0

    :cond_35
    if-nez v1, :cond_30

    .line 131
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 132
    check-cast v13, Lcom/google/android/gms/internal/ads/zzifn;

    .line 133
    invoke-static {v15, v3, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v2, v9, v26

    if-eqz v2, :cond_36

    const/4 v2, 0x1

    goto :goto_25

    :cond_36
    move/from16 v2, v16

    .line 134
    :goto_25
    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    :goto_26
    if-ge v1, v5, :cond_3b

    .line 135
    invoke-static {v15, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v9, :cond_3b

    .line 136
    invoke-static {v15, v2, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v2, v9, v26

    if-eqz v2, :cond_37

    const/4 v2, 0x1

    goto :goto_27

    :cond_37
    move/from16 v2, v16

    .line 137
    :goto_27
    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    goto :goto_26

    :pswitch_14
    move-object v8, v0

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v4, v20

    move/from16 v33, v22

    const v0, 0xfffff

    const/4 v9, 0x2

    move/from16 v5, p4

    move v12, v11

    if-ne v1, v9, :cond_3a

    .line 138
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 139
    check-cast v13, Lcom/google/android/gms/internal/ads/zzihd;

    .line 140
    array-length v1, v15

    invoke-static {v15, v3, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v10, v1, v9

    .line 141
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzihd;->size()I

    move-result v11

    div-int/lit8 v9, v9, 0x4

    add-int/2addr v11, v9

    invoke-virtual {v13, v11}, Lcom/google/android/gms/internal/ads/zzihd;->zzj(I)V

    :goto_28
    if-ge v1, v10, :cond_38

    .line 142
    invoke-static {v15, v1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v9

    invoke-virtual {v13, v9}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    add-int/lit8 v1, v1, 0x4

    goto :goto_28

    :cond_38
    if-ne v1, v10, :cond_39

    goto :goto_2a

    .line 282
    :cond_39
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 283
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 284
    throw v0

    :cond_3a
    const/4 v2, 0x5

    if-ne v1, v2, :cond_30

    add-int/lit8 v1, v3, 0x4

    .line 143
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 144
    check-cast v13, Lcom/google/android/gms/internal/ads/zzihd;

    .line 145
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v2

    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    :goto_29
    if-ge v1, v5, :cond_3b

    .line 146
    invoke-static {v15, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v9, :cond_3b

    .line 147
    invoke-static {v15, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-virtual {v13, v1}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    add-int/lit8 v1, v2, 0x4

    goto :goto_29

    :cond_3b
    :goto_2a
    move v0, v1

    :goto_2b
    move v9, v3

    move-object v10, v4

    move v11, v5

    move/from16 v22, v12

    goto/16 :goto_2f

    :pswitch_15
    move-object v8, v0

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v4, v20

    move/from16 v33, v22

    const v0, 0xfffff

    const/4 v9, 0x2

    move/from16 v5, p4

    move v12, v11

    if-ne v1, v9, :cond_3e

    .line 148
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 149
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 150
    array-length v1, v15

    invoke-static {v15, v3, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v10, v1, v9

    .line 151
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zziia;->size()I

    move-result v11

    div-int/lit8 v9, v9, 0x8

    add-int/2addr v11, v9

    invoke-virtual {v13, v11}, Lcom/google/android/gms/internal/ads/zziia;->zzi(I)V

    :goto_2c
    if-ge v1, v10, :cond_3c

    move/from16 v22, v12

    .line 152
    invoke-static {v15, v1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v11

    invoke-virtual {v13, v11, v12}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    add-int/lit8 v1, v1, 0x8

    move/from16 v12, v22

    goto :goto_2c

    :cond_3c
    move/from16 v22, v12

    if-ne v1, v10, :cond_3d

    goto :goto_2e

    .line 284
    :cond_3d
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 285
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 286
    throw v0

    :cond_3e
    move/from16 v22, v12

    const/4 v2, 0x1

    if-ne v1, v2, :cond_42

    add-int/lit8 v1, v3, 0x8

    .line 153
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 154
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 155
    invoke-static {v15, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v9

    invoke-virtual {v13, v9, v10}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    :goto_2d
    if-ge v1, v5, :cond_3f

    .line 156
    invoke-static {v15, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v9, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v9, :cond_3f

    .line 157
    invoke-static {v15, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v9

    invoke-virtual {v13, v9, v10}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    add-int/lit8 v1, v2, 0x8

    goto :goto_2d

    :pswitch_16
    move-object v8, v0

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v4, v20

    move/from16 v33, v22

    const v0, 0xfffff

    const/4 v2, 0x2

    move/from16 v5, p4

    move/from16 v22, v11

    if-ne v1, v2, :cond_41

    .line 158
    invoke-static {v15, v3, v13, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzn([BILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    :cond_3f
    :goto_2e
    move v0, v1

    move v9, v3

    move-object v10, v4

    move v11, v5

    :cond_40
    :goto_2f
    move/from16 v12, v33

    goto/16 :goto_38

    :cond_41
    if-nez v1, :cond_42

    move v12, v0

    move v0, v6

    move-object/from16 v1, p2

    move v2, v3

    move v9, v3

    move/from16 v3, p4

    move-object v10, v4

    move-object v4, v13

    move v11, v5

    move-object/from16 v5, p6

    .line 159
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzm(I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    goto :goto_2f

    :cond_42
    move v9, v3

    move-object v10, v4

    move v11, v5

    goto/16 :goto_22

    :pswitch_17
    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v33, v22

    const/4 v0, 0x2

    const v12, 0xfffff

    move/from16 v22, v11

    move/from16 v11, p4

    if-ne v1, v0, :cond_45

    .line 160
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 161
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 162
    array-length v0, v15

    invoke-static {v15, v9, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v1, v0

    :goto_30
    if-ge v0, v1, :cond_43

    .line 163
    invoke-static {v15, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v3, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 164
    invoke-virtual {v13, v3, v4}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_30

    :cond_43
    if-ne v0, v1, :cond_44

    goto :goto_2f

    .line 286
    :cond_44
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 287
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 288
    throw v0

    :cond_45
    if-nez v1, :cond_31

    .line 165
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 166
    check-cast v13, Lcom/google/android/gms/internal/ads/zziia;

    .line 167
    invoke-static {v15, v9, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 168
    invoke-virtual {v13, v1, v2}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    :goto_31
    if-ge v0, v11, :cond_40

    .line 169
    invoke-static {v15, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v2, :cond_40

    .line 170
    invoke-static {v15, v1, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 171
    invoke-virtual {v13, v1, v2}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_31

    :pswitch_18
    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v33, v22

    const/4 v0, 0x2

    const v12, 0xfffff

    move/from16 v22, v11

    move/from16 v11, p4

    if-ne v1, v0, :cond_48

    .line 172
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 173
    check-cast v13, Lcom/google/android/gms/internal/ads/zzigt;

    .line 174
    array-length v0, v15

    invoke-static {v15, v9, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v3, v0, v1

    .line 175
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzigt;->size()I

    move-result v4

    div-int/lit8 v1, v1, 0x4

    add-int/2addr v4, v1

    invoke-virtual {v13, v4}, Lcom/google/android/gms/internal/ads/zzigt;->zzi(I)V

    :goto_32
    if-ge v0, v3, :cond_46

    .line 176
    invoke-static {v15, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 177
    invoke-virtual {v13, v1}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    add-int/lit8 v0, v0, 0x4

    goto :goto_32

    :cond_46
    if-ne v0, v3, :cond_47

    goto/16 :goto_2f

    .line 5
    :cond_47
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 289
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 290
    throw v0

    :cond_48
    const/4 v0, 0x5

    if-ne v1, v0, :cond_31

    add-int/lit8 v0, v9, 0x4

    .line 178
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 179
    check-cast v13, Lcom/google/android/gms/internal/ads/zzigt;

    .line 180
    invoke-static {v15, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 181
    invoke-virtual {v13, v1}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    :goto_33
    if-ge v0, v11, :cond_40

    .line 182
    invoke-static {v15, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v2, :cond_40

    .line 183
    invoke-static {v15, v1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 184
    invoke-virtual {v13, v0}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    add-int/lit8 v0, v1, 0x4

    goto :goto_33

    :pswitch_19
    move-object v8, v0

    move v9, v3

    move-object/from16 v32, v5

    move-object v7, v12

    move-object/from16 v10, v20

    move/from16 v33, v22

    const/4 v0, 0x2

    const v12, 0xfffff

    move/from16 v22, v11

    move/from16 v11, p4

    if-ne v1, v0, :cond_4b

    .line 185
    sget v0, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 186
    check-cast v13, Lcom/google/android/gms/internal/ads/zzigj;

    .line 187
    array-length v0, v15

    invoke-static {v15, v9, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v3, v0, v1

    .line 188
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzigj;->size()I

    move-result v4

    div-int/lit8 v1, v1, 0x8

    add-int/2addr v4, v1

    invoke-virtual {v13, v4}, Lcom/google/android/gms/internal/ads/zzigj;->zzi(I)V

    :goto_34
    if-ge v0, v3, :cond_49

    .line 189
    invoke-static {v15, v0}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v4

    .line 190
    invoke-virtual {v13, v4, v5}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    add-int/lit8 v0, v0, 0x8

    goto :goto_34

    :cond_49
    if-ne v0, v3, :cond_4a

    goto/16 :goto_2f

    .line 307
    :cond_4a
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 291
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 292
    throw v0

    :cond_4b
    const/4 v0, 0x1

    if-ne v1, v0, :cond_31

    add-int/lit8 v0, v9, 0x8

    .line 191
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 192
    check-cast v13, Lcom/google/android/gms/internal/ads/zzigj;

    .line 193
    invoke-static {v15, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    .line 194
    invoke-virtual {v13, v1, v2}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    :goto_35
    if-ge v0, v11, :cond_40

    .line 195
    invoke-static {v15, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v2, :cond_40

    .line 196
    invoke-static {v15, v1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    .line 197
    invoke-virtual {v13, v2, v3}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    add-int/lit8 v0, v1, 0x8

    goto :goto_35

    :goto_36
    if-ge v0, v11, :cond_4c

    .line 63
    invoke-static {v15, v0, v8}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v6, v1, :cond_4c

    move-object/from16 v0, v20

    move-object/from16 v1, p2

    move/from16 v3, p4

    move v4, v14

    move-object/from16 v5, p6

    .line 64
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzj(Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-object v1, v8, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 65
    invoke-interface {v13, v1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :goto_37
    move v0, v9

    :cond_4c
    :goto_38
    if-eq v0, v9, :cond_4d

    move/from16 v13, p5

    move v3, v6

    move-object v6, v7

    move v14, v11

    move v2, v12

    move/from16 v4, v19

    move/from16 v1, v22

    move/from16 v5, v30

    move-object/from16 v11, v32

    move-object/from16 v7, p1

    move-object v12, v8

    goto/16 :goto_0

    :cond_4d
    move v2, v0

    move-object v5, v8

    move-object/from16 v34, v10

    move/from16 v3, v22

    move-object/from16 v4, v32

    move-object/from16 v8, p1

    move/from16 v22, v12

    move v12, v6

    move/from16 v6, p5

    goto/16 :goto_4d

    :cond_4e
    move-object/from16 v32, v5

    move-object v7, v12

    move/from16 v12, v22

    move/from16 v9, v25

    move/from16 v5, p4

    move/from16 v22, v11

    move-object v11, v2

    move-object/from16 v35, v4

    move-object v4, v0

    move-object/from16 v0, v35

    const/16 v2, 0x32

    if-ne v8, v2, :cond_59

    const/4 v2, 0x2

    if-ne v1, v2, :cond_58

    .line 198
    invoke-direct {v7, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v8, p1

    move-object/from16 v9, v32

    .line 199
    invoke-virtual {v9, v8, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 200
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zziie;->zza(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 201
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v2

    .line 202
    invoke-static {v2, v1}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    invoke-virtual {v9, v8, v13, v14, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v1, v2

    .line 204
    :cond_4f
    check-cast v0, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v10

    .line 205
    move-object v11, v1

    check-cast v11, Lcom/google/android/gms/internal/ads/zziid;

    .line 206
    invoke-static {v15, v3, v5, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v4, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v13, v0, v1

    iget-object v1, v10, Lcom/google/android/gms/internal/ads/zziib;->zzb:Ljava/lang/Object;

    iget-object v14, v10, Lcom/google/android/gms/internal/ads/zziib;->zzd:Ljava/lang/Object;

    move-object v2, v1

    move-object v1, v14

    :goto_39
    if-ge v0, v13, :cond_55

    move-object/from16 p3, v1

    add-int/lit8 v1, v0, 0x1

    .line 207
    aget-byte v0, v15, v0

    if-gez v0, :cond_50

    .line 208
    invoke-static {v0, v15, v1, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzb(I[BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v4, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    move/from16 v35, v1

    move v1, v0

    move/from16 v0, v35

    :cond_50
    move-object/from16 v23, v2

    ushr-int/lit8 v2, v0, 0x3

    move/from16 v25, v3

    and-int/lit8 v3, v0, 0x7

    const/4 v4, 0x1

    if-eq v2, v4, :cond_53

    const/4 v4, 0x2

    if-eq v2, v4, :cond_51

    move-object/from16 v2, p3

    move-object/from16 v7, p6

    move-object/from16 v32, v9

    move-object/from16 v8, v23

    move/from16 v9, v25

    move/from16 v25, v6

    move v6, v5

    move-object/from16 v35, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v35

    goto/16 :goto_3b

    .line 214
    :cond_51
    iget-object v4, v10, Lcom/google/android/gms/internal/ads/zziib;->zzc:Lcom/google/android/gms/internal/ads/zzijx;

    .line 209
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzijx;->zzb()I

    move-result v2

    if-ne v3, v2, :cond_52

    .line 210
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v24

    move-object/from16 v0, p2

    move-object/from16 v3, v23

    move-object/from16 v35, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v35

    move/from16 v2, p4

    move-object v8, v3

    move-object/from16 v32, v9

    move/from16 v9, v25

    move-object v3, v4

    move-object/from16 v7, p6

    move-object/from16 v4, v24

    move/from16 v25, v6

    move v6, v5

    move-object/from16 v5, p6

    .line 211
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-object v1, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_3c

    :cond_52
    move-object/from16 v7, p6

    move-object/from16 v32, v9

    move-object/from16 v8, v23

    move/from16 v9, v25

    move/from16 v25, v6

    move v6, v5

    move-object/from16 v35, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v35

    goto :goto_3a

    :cond_53
    move-object/from16 v7, p6

    move-object/from16 v32, v9

    move-object/from16 v8, v23

    move/from16 v9, v25

    move/from16 v25, v6

    move v6, v5

    move-object/from16 v35, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v35

    iget-object v4, v10, Lcom/google/android/gms/internal/ads/zziib;->zza:Lcom/google/android/gms/internal/ads/zzijx;

    .line 212
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzijx;->zzb()I

    move-result v2

    if-ne v3, v2, :cond_54

    const/4 v5, 0x0

    move-object/from16 v0, p2

    move-object/from16 v8, p3

    move/from16 v2, p4

    move-object v3, v4

    move-object v4, v5

    move-object/from16 v5, p6

    .line 213
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-object v2, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    move v5, v6

    move-object v4, v7

    move-object v1, v8

    goto :goto_3d

    :cond_54
    :goto_3a
    move-object/from16 v2, p3

    .line 214
    :goto_3b
    invoke-static {v0, v15, v1, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzq(I[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    move-object v1, v2

    :goto_3c
    move v5, v6

    move-object v4, v7

    move-object v2, v8

    :goto_3d
    move v3, v9

    move/from16 v6, v25

    move-object/from16 v9, v32

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v35, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v35

    goto/16 :goto_39

    :cond_55
    move-object v8, v2

    move-object v7, v4

    move/from16 v25, v6

    move-object/from16 v32, v9

    move-object/from16 v14, v20

    move-object v2, v1

    move v9, v3

    move v6, v5

    if-ne v0, v13, :cond_57

    .line 215
    invoke-interface {v11, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v13, v9, :cond_56

    move v14, v6

    move v2, v12

    move v0, v13

    move/from16 v4, v19

    move/from16 v1, v22

    move/from16 v3, v25

    move/from16 v5, v30

    move-object/from16 v11, v32

    move-object/from16 v6, p0

    move/from16 v13, p5

    move-object v12, v7

    move-object/from16 v7, p1

    goto/16 :goto_0

    :cond_56
    move-object/from16 v8, p1

    move/from16 v6, p5

    move-object v5, v7

    move v2, v13

    goto :goto_3f

    .line 213
    :cond_57
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 293
    invoke-direct {v0, v14}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 294
    throw v0

    :cond_58
    move v9, v3

    move-object v7, v4

    move/from16 v25, v6

    move-object/from16 v14, v20

    move v6, v5

    :goto_3e
    move-object/from16 v8, p1

    move/from16 v6, p5

    move-object v5, v7

    move v2, v9

    :goto_3f
    move-object/from16 v34, v14

    move/from16 v3, v22

    move-object/from16 v4, v32

    move/from16 v22, v12

    move/from16 v12, v25

    goto/16 :goto_4d

    :cond_59
    move-object v7, v4

    move/from16 v25, v6

    move v2, v9

    move-object/from16 v4, v32

    move v9, v3

    move v6, v5

    move-object/from16 v5, p1

    add-int/lit8 v3, v12, 0x2

    .line 216
    aget v3, v10, v3

    const v21, 0xfffff

    and-int v3, v3, v21

    move/from16 v28, v9

    int-to-long v9, v3

    packed-switch v8, :pswitch_data_2

    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    :goto_40
    move/from16 v22, v12

    move/from16 v12, v25

    goto/16 :goto_4b

    :pswitch_1a
    const/4 v3, 0x3

    if-ne v1, v3, :cond_5a

    and-int/lit8 v0, v25, -0x8

    or-int/lit8 v13, v0, 0x4

    move-object v3, v7

    move/from16 v0, v22

    move-object/from16 v7, p0

    .line 217
    invoke-direct {v7, v5, v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 218
    invoke-direct {v7, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v9

    move-object v8, v1

    move/from16 v2, v28

    move-object/from16 v10, p2

    move v11, v2

    move v14, v12

    move/from16 v6, v21

    move/from16 v12, p4

    move v6, v14

    move-object/from16 v34, v20

    move-object/from16 v14, p6

    .line 219
    invoke-static/range {v8 .. v14}, Lcom/google/android/gms/internal/ads/zzifm;->zzl(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    .line 220
    invoke-direct {v7, v5, v0, v6, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    move/from16 v22, v6

    move/from16 v12, v25

    move v6, v2

    move-object/from16 v35, v3

    move v3, v0

    move v0, v8

    move-object v8, v5

    move-object/from16 v5, v35

    goto/16 :goto_4c

    :cond_5a
    move-object v3, v7

    move-object/from16 v34, v20

    move-object/from16 v7, p0

    move-object v8, v5

    move/from16 v6, v28

    move-object v5, v3

    move/from16 v3, v22

    goto :goto_40

    :pswitch_1b
    move-object v3, v7

    move v6, v12

    move-object/from16 v34, v20

    move/from16 v0, v22

    move/from16 v2, v28

    move-object/from16 v7, p0

    if-nez v1, :cond_5b

    .line 221
    invoke-static {v15, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-wide v11, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 222
    sget v8, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/4 v8, 0x1

    ushr-long v26, v11, v8

    and-long v11, v11, v23

    neg-long v11, v11

    xor-long v11, v26, v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v4, v5, v13, v14, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 223
    invoke-virtual {v4, v5, v9, v10, v0}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_41

    :pswitch_1c
    move-object v3, v7

    move v6, v12

    move-object/from16 v34, v20

    move/from16 v0, v22

    move/from16 v2, v28

    move-object/from16 v7, p0

    if-nez v1, :cond_5b

    .line 224
    invoke-static {v15, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v3, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 225
    sget v11, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v11, v8, 0x1

    const/4 v12, 0x1

    and-int/2addr v8, v12

    neg-int v8, v8

    xor-int/2addr v8, v11

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v5, v13, v14, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 226
    invoke-virtual {v4, v5, v9, v10, v0}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_41
    move-object v8, v5

    move/from16 v22, v6

    move/from16 v12, v25

    goto/16 :goto_44

    :cond_5b
    move-object v8, v5

    move/from16 v22, v6

    move/from16 v12, v25

    goto/16 :goto_47

    :pswitch_1d
    move-object v3, v7

    move v6, v12

    move-object/from16 v34, v20

    move/from16 v0, v22

    move/from16 v2, v28

    move-object/from16 v7, p0

    if-nez v1, :cond_5e

    .line 227
    invoke-static {v15, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v8, v3, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 228
    invoke-direct {v7, v6}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v11

    if-eqz v11, :cond_5d

    .line 229
    invoke-interface {v11, v8}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v11

    if-eqz v11, :cond_5c

    goto :goto_42

    .line 232
    :cond_5c
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v9

    int-to-long v10, v8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    move/from16 v12, v25

    invoke-virtual {v9, v12, v8}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    goto :goto_43

    :cond_5d
    :goto_42
    move/from16 v12, v25

    .line 230
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v5, v13, v14, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 231
    invoke-virtual {v4, v5, v9, v10, v0}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_43

    :cond_5e
    move/from16 v12, v25

    goto/16 :goto_46

    :pswitch_1e
    move-object v3, v7

    move v6, v12

    move-object/from16 v34, v20

    move/from16 v0, v22

    move/from16 v12, v25

    move/from16 v2, v28

    const/4 v8, 0x2

    move-object/from16 v7, p0

    if-ne v1, v8, :cond_5f

    .line 233
    invoke-static {v15, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget-object v8, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 234
    invoke-virtual {v4, v5, v13, v14, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 235
    invoke-virtual {v4, v5, v9, v10, v0}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_43
    move-object v8, v5

    move/from16 v22, v6

    :goto_44
    move v6, v2

    move-object v5, v3

    move v3, v0

    :goto_45
    move v0, v1

    goto/16 :goto_4c

    :pswitch_1f
    move-object v3, v7

    move v6, v12

    move-object/from16 v34, v20

    move/from16 v0, v22

    move/from16 v12, v25

    move/from16 v2, v28

    const/4 v8, 0x2

    move-object/from16 v7, p0

    if-ne v1, v8, :cond_5f

    .line 236
    invoke-direct {v7, v5, v0, v6}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v8

    .line 237
    invoke-direct {v7, v6}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move v9, v0

    move-object v0, v8

    move v10, v2

    move-object/from16 v2, p2

    move-object v11, v3

    move v3, v10

    move-object v13, v4

    move/from16 v4, p4

    move-object v14, v5

    move-object/from16 v5, p6

    .line 238
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzk(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    .line 239
    invoke-direct {v7, v14, v9, v6, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    move/from16 v22, v6

    move v3, v9

    move v6, v10

    move-object v5, v11

    move-object v4, v13

    move-object v8, v14

    goto/16 :goto_4c

    :cond_5f
    :goto_46
    move-object v8, v5

    move/from16 v22, v6

    :goto_47
    move v6, v2

    move-object v5, v3

    move v3, v0

    goto/16 :goto_4b

    :pswitch_20
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    const/4 v7, 0x2

    move/from16 v22, v12

    move/from16 v12, v25

    if-ne v1, v7, :cond_64

    .line 240
    array-length v1, v15

    invoke-static {v15, v6, v1, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v7, v5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v7, :cond_60

    .line 241
    invoke-virtual {v4, v8, v13, v14, v11}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_49

    :cond_60
    add-int v11, v1, v7

    const/high16 v20, 0x20000000

    and-int v2, v2, v20

    if-eqz v2, :cond_62

    .line 242
    invoke-static {v15, v1, v11}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v2

    if-eqz v2, :cond_61

    goto :goto_48

    :cond_61
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 295
    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 296
    throw v1

    :cond_62
    :goto_48
    new-instance v0, Ljava/lang/String;

    .line 243
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v15, v1, v7, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 244
    invoke-virtual {v4, v8, v13, v14, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move v1, v11

    .line 245
    :goto_49
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_45

    :pswitch_21
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    move/from16 v22, v12

    move/from16 v12, v25

    if-nez v1, :cond_64

    .line 246
    invoke-static {v15, v6, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v1, v5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v1, v1, v26

    if-eqz v1, :cond_63

    const/16 v29, 0x1

    goto :goto_4a

    :cond_63
    move/from16 v29, v16

    .line 247
    :goto_4a
    invoke-static/range {v29 .. v29}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 248
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_22
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    const/4 v0, 0x5

    move/from16 v22, v12

    move/from16 v12, v25

    if-ne v1, v0, :cond_64

    add-int/lit8 v0, v6, 0x4

    .line 249
    invoke-static {v15, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 250
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_23
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    const/4 v0, 0x1

    move/from16 v22, v12

    move/from16 v12, v25

    if-ne v1, v0, :cond_64

    add-int/lit8 v0, v6, 0x8

    .line 251
    invoke-static {v15, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 252
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_24
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    move/from16 v22, v12

    move/from16 v12, v25

    if-nez v1, :cond_64

    .line 253
    invoke-static {v15, v6, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget v1, v5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 254
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 255
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_25
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    move/from16 v22, v12

    move/from16 v12, v25

    if-nez v1, :cond_64

    .line 256
    invoke-static {v15, v6, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    iget-wide v1, v5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 257
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 258
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :pswitch_26
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    const/4 v0, 0x5

    move/from16 v22, v12

    move/from16 v12, v25

    if-ne v1, v0, :cond_64

    add-int/lit8 v0, v6, 0x4

    .line 259
    invoke-static {v15, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 260
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 261
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :pswitch_27
    move-object v8, v5

    move-object v5, v7

    move-object/from16 v34, v20

    move/from16 v3, v22

    move/from16 v6, v28

    const/4 v0, 0x1

    move/from16 v22, v12

    move/from16 v12, v25

    if-ne v1, v0, :cond_64

    add-int/lit8 v0, v6, 0x8

    .line 262
    invoke-static {v15, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    .line 263
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v4, v8, v13, v14, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 264
    invoke-virtual {v4, v8, v9, v10, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :cond_64
    :goto_4b
    move v0, v6

    :goto_4c
    if-eq v0, v6, :cond_65

    move-object/from16 v6, p0

    move/from16 v14, p4

    move/from16 v13, p5

    move v1, v3

    move-object v11, v4

    move-object v7, v8

    move v3, v12

    move/from16 v4, v19

    move/from16 v2, v22

    move-object v12, v5

    goto/16 :goto_e

    :cond_65
    move/from16 v6, p5

    move v2, v0

    :goto_4d
    if-ne v12, v6, :cond_66

    if-eqz v6, :cond_66

    const v0, 0xfffff

    move-object/from16 v7, p0

    move v9, v2

    move-object v11, v4

    move/from16 v4, v19

    move/from16 v5, v30

    goto/16 :goto_4f

    :cond_66
    move-object/from16 v7, p0

    .line 305
    iget-boolean v0, v7, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_68

    iget-object v0, v5, Lcom/google/android/gms/internal/ads/zzifl;->zzd:Lcom/google/android/gms/internal/ads/zzigm;

    .line 265
    sget v1, Lcom/google/android/gms/internal/ads/zzigm;->zzb:I

    .line 266
    sget v1, Lcom/google/android/gms/internal/ads/zzifk;->zza:I

    sget-object v1, Lcom/google/android/gms/internal/ads/zzigm;->zza:Lcom/google/android/gms/internal/ads/zzigm;

    if-eq v0, v1, :cond_68

    iget-object v1, v7, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    .line 267
    sget v9, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 268
    invoke-virtual {v0, v1, v3}, Lcom/google/android/gms/internal/ads/zzigm;->zzd(Lcom/google/android/gms/internal/ads/zziii;I)Lcom/google/android/gms/internal/ads/zziha;

    move-result-object v0

    if-nez v0, :cond_67

    .line 269
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v9

    move v0, v12

    move-object/from16 v1, p2

    move v10, v3

    move/from16 v3, p4

    move-object v11, v4

    move-object v4, v9

    move-object/from16 v5, p6

    .line 270
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzp(I[BIILcom/google/android/gms/internal/ads/zzijl;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    goto :goto_4e

    .line 306
    :cond_67
    move-object v0, v8

    check-cast v0, Lcom/google/android/gms/internal/ads/zzigy;

    .line 307
    throw v17

    :cond_68
    move v10, v3

    move-object v11, v4

    .line 271
    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v4

    move v0, v12

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    .line 272
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzp(I[BIILcom/google/android/gms/internal/ads/zzijl;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v0

    :goto_4e
    move/from16 v14, p4

    move v13, v6

    move-object v6, v7

    move-object v7, v8

    move v1, v10

    move v3, v12

    move/from16 v4, v19

    move/from16 v2, v22

    move/from16 v5, v30

    move-object/from16 v12, p6

    goto/16 :goto_0

    :cond_69
    move/from16 v19, v4

    move/from16 v30, v5

    move-object/from16 v34, v8

    move-object v8, v7

    move-object v7, v6

    move v6, v13

    move v9, v0

    move v12, v3

    const v0, 0xfffff

    :goto_4f
    if-eq v5, v0, :cond_6a

    int-to-long v0, v5

    .line 297
    invoke-virtual {v11, v8, v0, v1, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_6a
    iget v0, v7, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move v10, v0

    move-object/from16 v3, v17

    :goto_50
    iget v0, v7, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge v10, v0, :cond_6b

    iget-object v0, v7, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    iget-object v4, v7, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    .line 298
    aget v2, v0, v10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v5, p1

    .line 299
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/google/android/gms/internal/ads/zzijl;

    add-int/lit8 v10, v10, 0x1

    goto :goto_50

    :cond_6b
    if-eqz v3, :cond_6c

    .line 300
    move-object v0, v3

    check-cast v0, Lcom/google/android/gms/internal/ads/zzijl;

    .line 301
    move-object v0, v8

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_6c
    if-nez v6, :cond_6e

    move/from16 v0, p4

    if-ne v9, v0, :cond_6d

    goto :goto_51

    :cond_6d
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    move-object/from16 v1, v34

    .line 302
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 303
    throw v0

    :cond_6e
    move/from16 v0, p4

    move-object/from16 v1, v34

    if-gt v9, v0, :cond_6f

    if-ne v12, v6, :cond_6f

    :goto_51
    return v9

    :cond_6f
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 304
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 305
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_2
        :pswitch_7
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x33
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_24
        :pswitch_1d
        :pswitch_22
        :pswitch_23
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public final zzj(Ljava/lang/Object;[BIILcom/google/android/gms/internal/ads/zzifl;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 1
    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzi(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    return-void
.end method

.method public final zzk(Ljava/lang/Object;)V
    .locals 7

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzihc;

    if-eqz v0, :cond_1

    .line 2
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbq()V

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbb()V

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzaY()V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_5

    .line 6
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    ushr-int/lit8 v2, v2, 0x14

    and-int/lit16 v2, v2, 0xff

    int-to-long v3, v3

    const/16 v5, 0x9

    if-eq v2, v5, :cond_3

    const/16 v5, 0x3c

    if-eq v2, v5, :cond_2

    const/16 v5, 0x44

    if-eq v2, v5, :cond_2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 11
    :pswitch_0
    sget-object v2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 12
    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 13
    move-object v6, v5

    check-cast v6, Lcom/google/android/gms/internal/ads/zziid;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zziid;->zzd()V

    .line 14
    invoke-virtual {v2, p1, v3, v4, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_1

    .line 7
    :pswitch_1
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziho;

    .line 8
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zziho;->zzb()V

    goto :goto_1

    .line 9
    :cond_2
    aget v2, v0, v1

    .line 10
    invoke-direct {p0, p1, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 11
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zziiz;->zzk(Ljava/lang/Object;)V

    goto :goto_1

    .line 15
    :cond_3
    :pswitch_2
    invoke-direct {p0, p1, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 16
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zziiz;->zzk(Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    .line 17
    :cond_5
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzijl;->zzd()V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_6

    .line 19
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 20
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzigr;->zzb()V

    :cond_6
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzl(Ljava/lang/Object;)Z
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v8, 0x0

    const v9, 0xfffff

    move v1, v8

    move v10, v1

    move v0, v9

    .line 1
    :goto_0
    iget v2, v6, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    const/4 v3, 0x1

    if-ge v10, v2, :cond_c

    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    aget v11, v2, v10

    .line 2
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v12

    iget-object v13, v6, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 v2, v11, 0x2

    .line 3
    aget v2, v13, v2

    and-int v4, v2, v9

    ushr-int/lit8 v2, v2, 0x14

    shl-int v14, v3, v2

    if-eq v4, v0, :cond_1

    if-eq v4, v9, :cond_0

    int-to-long v0, v4

    sget-object v2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 4
    invoke-virtual {v2, v7, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    :cond_0
    move/from16 v16, v1

    move v15, v4

    goto :goto_1

    :cond_1
    move v15, v0

    move/from16 v16, v1

    :goto_1
    const/high16 v0, 0x10000000

    and-int/2addr v0, v12

    if-eqz v0, :cond_3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    move/from16 v4, v16

    move v5, v14

    .line 5
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    return v8

    :cond_3
    :goto_2
    ushr-int/lit8 v0, v12, 0x14

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x9

    if-eq v0, v1, :cond_a

    const/16 v1, 0x11

    if-eq v0, v1, :cond_a

    const/16 v1, 0x1b

    if-eq v0, v1, :cond_8

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_7

    const/16 v1, 0x44

    if-eq v0, v1, :cond_7

    const/16 v1, 0x31

    if-eq v0, v1, :cond_8

    const/16 v1, 0x32

    if-eq v0, v1, :cond_4

    goto/16 :goto_4

    :cond_4
    and-int v0, v12, v9

    int-to-long v0, v0

    .line 12
    invoke-static {v7, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 13
    check-cast v0, Lcom/google/android/gms/internal/ads/zziid;

    .line 14
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 15
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v1

    .line 16
    check-cast v1, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v1

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zziib;->zzc:Lcom/google/android/gms/internal/ads/zzijx;

    .line 17
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzijx;->zza()Lcom/google/android/gms/internal/ads/zzijy;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/ads/zzijy;->zzi:Lcom/google/android/gms/internal/ads/zzijy;

    if-ne v1, v2, :cond_b

    .line 18
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_6

    .line 19
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object v1

    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 20
    :cond_6
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    return v8

    .line 21
    :cond_7
    aget v0, v13, v11

    .line 22
    invoke-direct {v6, v7, v0, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 23
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    invoke-static {v7, v12, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z

    move-result v0

    if-nez v0, :cond_b

    return v8

    :cond_8
    and-int v0, v12, v9

    int-to-long v0, v0

    .line 6
    invoke-static {v7, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 8
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move v2, v8

    .line 9
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 10
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 11
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v8

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    move/from16 v4, v16

    move v5, v14

    .line 24
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 25
    invoke-direct {v6, v11}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    invoke-static {v7, v12, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z

    move-result v0

    if-nez v0, :cond_b

    return v8

    :cond_b
    :goto_4
    add-int/lit8 v10, v10, 0x1

    move v0, v15

    move/from16 v1, v16

    goto/16 :goto_0

    :cond_c
    iget-boolean v0, v6, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_d

    .line 26
    move-object v0, v7

    check-cast v0, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzigr;->zzd()Z

    move-result v0

    if-nez v0, :cond_d

    return v8

    :cond_d
    return v3
.end method
