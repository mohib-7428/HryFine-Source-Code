.class public final Lcom/ironsource/vb;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlaySDKInternal.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlaySDKInternal.kt\ncom/unity3d/mediation/internal/LevelPlaySDKInternal\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,351:1\n1869#2,2:352\n37#3:354\n36#3,3:355\n*S KotlinDebug\n*F\n+ 1 LevelPlaySDKInternal.kt\ncom/unity3d/mediation/internal/LevelPlaySDKInternal\n*L\n110#1:352,2\n129#1:354\n129#1:355,3\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/ironsource/vb;

.field private static final b:Lcom/ironsource/xb;


# direct methods
.method public static synthetic $r8$lambda$0imGV5OJmLV0h1g_iDef1XID6Yw(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/Wa;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/Wa;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7HBNNH0_IM8L5yKTeq_8d_99VNg(Lcom/ironsource/ue;Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/ue;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/vb;->a(Lcom/ironsource/ue;Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/ue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$829hNnx1pZm3KjJ_WBkghepg-XM(Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/vb;->b(Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SjF3V2eMpfEbHwe-Kf5Pw4wCUtM(Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/vb;->a(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZS4MhjHJaffiwSGl3nMp7cECuXw(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/vb;->b(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eUR3KOfb-H8x4Eg-pYtoQsfUZI8(Ljava/lang/Class;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/vb;->b(Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vZNqMqEuQj5-OOlIHX4nIvgtlgc(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ironsource/vb;->a(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ironsource/vb;

    invoke-direct {v0}, Lcom/ironsource/vb;-><init>()V

    sput-object v0, Lcom/ironsource/vb;->a:Lcom/ironsource/vb;

    .line 1
    new-instance v0, Lcom/ironsource/xb;

    invoke-direct {v0}, Lcom/ironsource/xb;-><init>()V

    sput-object v0, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Lcom/unity3d/mediation/segment/LevelPlaySegment;)Lcom/ironsource/ea;
    .locals 3

    .line 15
    new-instance v0, Lcom/ironsource/ea;

    invoke-direct {v0}, Lcom/ironsource/ea;-><init>()V

    .line 16
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ironsource/ea;->a(I)V

    .line 17
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->getIapTotal()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ironsource/ea;->a(D)V

    .line 18
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->isPaying()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ironsource/ea;->a(Z)V

    .line 19
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->getUserCreationDate()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ironsource/ea;->a(J)V

    .line 20
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->getSegmentName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/ea;->a(Ljava/lang/String;)V

    .line 21
    invoke-virtual {p1}, Lcom/unity3d/mediation/segment/LevelPlaySegment;->getCustoms$mediationsdk_release()Ljava/util/ArrayList;

    move-result-object p1

    .line 263
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    .line 264
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/ironsource/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static final synthetic a()Lcom/ironsource/xb;
    .locals 1

    .line 1
    sget-object v0, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    return-object v0
.end method

.method private static final a(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)Lkotlin/Unit;
    .locals 6

    .line 356
    sget-object v0, Lcom/ironsource/vb;->a:Lcom/ironsource/vb;

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ironsource/vb;->b(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)V

    .line 358
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final a(JLkotlin/jvm/functions/Function0;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 359
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->f()Lcom/ironsource/H8;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H8;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 362
    new-instance v0, Lcom/ironsource/Jf;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/ironsource/Jf;-><init>(Lcom/ironsource/Mf;Lcom/ironsource/kg;Lcom/ironsource/kg;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    new-instance v1, Lcom/ironsource/vb$$ExternalSyntheticLambda5;

    invoke-direct {v1, p3}, Lcom/ironsource/vb$$ExternalSyntheticLambda5;-><init>(Lkotlin/jvm/functions/Function0;)V

    sget-object p3, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    sget-object p3, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {p1, p2, p3}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide p1

    invoke-virtual {v0, v1, p1, p2}, Lcom/ironsource/Jf;->b(Ljava/lang/Runnable;J)Lcom/ironsource/Kf$a;

    return-void

    .line 366
    :cond_0
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private static final a(Lcom/ironsource/ue;Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/ue;)V
    .locals 3

    .line 450
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->CALLBACK:Lcom/ironsource/mediationsdk/logger/IronLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LevelPlayInitListener.LevelPlayInitError() error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 452
    new-instance p0, Lcom/unity3d/mediation/LevelPlayInitError;

    sget-object v0, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    invoke-virtual {v0, p2}, Lcom/ironsource/xb;->a(Lcom/ironsource/ue;)Lcom/ironsource/ue;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/unity3d/mediation/LevelPlayInitError;-><init>(Lcom/ironsource/ue;)V

    .line 453
    invoke-interface {p1, p0}, Lcom/unity3d/mediation/LevelPlayInitListener;->onInitFailed(Lcom/unity3d/mediation/LevelPlayInitError;)V

    :cond_0
    return-void
.end method

.method public static synthetic a(Lcom/ironsource/vb;Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 4
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/ironsource/vb;->a(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    return-void
.end method

.method public static final synthetic a(Lcom/ironsource/vb;Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V

    return-void
.end method

.method public static final synthetic a(Lcom/ironsource/vb;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/ironsource/se;Landroid/content/Context;Lcom/ironsource/g5;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 0

    .line 3
    invoke-direct/range {p0 .. p5}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/ironsource/se;Landroid/content/Context;Lcom/ironsource/g5;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    return-void
.end method

.method private static final a(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/Wa;)V
    .locals 2

    .line 368
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->CALLBACK:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v1, "LevelPlayInitListener.onInitSuccess()"

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 370
    new-instance v0, Lcom/unity3d/mediation/LevelPlayConfiguration;

    .line 371
    invoke-virtual {p1}, Lcom/ironsource/Wa;->m()Z

    move-result v1

    .line 372
    invoke-virtual {p1}, Lcom/ironsource/Wa;->i()Ljava/lang/String;

    move-result-object p1

    .line 373
    invoke-direct {v0, v1, p1}, Lcom/unity3d/mediation/LevelPlayConfiguration;-><init>(ZLjava/lang/String;)V

    .line 374
    invoke-interface {p0, v0}, Lcom/unity3d/mediation/LevelPlayInitListener;->onInitSuccess(Lcom/unity3d/mediation/LevelPlayConfiguration;)V

    :cond_0
    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V
    .locals 8

    .line 446
    invoke-static {p2}, Lcom/ironsource/g5;->a(Lcom/ironsource/g5;)J

    move-result-wide v2

    .line 447
    sget-object p2, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    invoke-virtual {p2, p3}, Lcom/ironsource/xb;->b(Lcom/ironsource/ue;)Lcom/ironsource/ue;

    move-result-object v7

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p2

    move-object v1, v7

    .line 448
    invoke-static/range {v0 .. v6}, Lcom/ironsource/xb;->a(Lcom/ironsource/xb;Lcom/ironsource/ue;JLorg/json/JSONObject;ILjava/lang/Object;)V

    .line 449
    new-instance v0, Lcom/ironsource/vb$$ExternalSyntheticLambda2;

    invoke-direct {v0, p3, p1, v7}, Lcom/ironsource/vb$$ExternalSyntheticLambda2;-><init>(Lcom/ironsource/ue;Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/ue;)V

    invoke-virtual {p2, v0}, Lcom/ironsource/xb;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/ironsource/Wa;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 375
    sget-object v3, Lcom/unity3d/mediation/LevelPlay$AdFormat;->REWARDED:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-direct {v0, v1, v3}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    .line 376
    invoke-virtual/range {p2 .. p2}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/M3;->f()Lcom/ironsource/ke;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 378
    sget-object v4, Lcom/ironsource/ie;->z:Lcom/ironsource/ie$a;

    .line 379
    new-instance v15, Lcom/ironsource/h0;

    sget-object v14, Lcom/ironsource/mediationsdk/IronSource$a;->b:Lcom/ironsource/mediationsdk/IronSource$a;

    sget-object v6, Lcom/ironsource/u7;->a:Lcom/ironsource/u7;

    invoke-virtual {v6}, Lcom/ironsource/u7;->a()Ljava/util/UUID;

    move-result-object v8

    const/16 v13, 0x38

    const/16 v16, 0x0

    const-string v9, ""

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v6, v15

    move-object v7, v14

    move-object/from16 v17, v14

    move-object/from16 v14, v16

    invoke-direct/range {v6 .. v14}, Lcom/ironsource/h0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;Ljava/lang/String;Lcom/ironsource/kd;Lcom/ironsource/Yf;Ljava/lang/Double;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 380
    invoke-virtual {v4, v15, v2, v5}, Lcom/ironsource/ie$a;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;Z)Lcom/ironsource/ie;

    move-result-object v4

    .line 384
    invoke-virtual {v2, v3}, Lcom/ironsource/Wa;->d(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;

    move-result-object v6

    .line 385
    new-instance v7, Lcom/ironsource/Hd;

    .line 386
    new-instance v8, Lcom/ironsource/U0;

    .line 387
    new-instance v9, Lcom/ironsource/q0;

    sget-object v10, Lcom/ironsource/F0$b;->a:Lcom/ironsource/F0$b;

    move-object/from16 v11, v17

    invoke-direct {v9, v11, v10}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Lcom/ironsource/F0$b;)V

    .line 388
    invoke-direct {v8, v9, v4, v10}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V

    .line 389
    invoke-direct {v7, v8, v3, v6, v4}, Lcom/ironsource/Hd;-><init>(Lcom/ironsource/U0;Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/util/List;Lcom/ironsource/y0;)V

    .line 397
    invoke-virtual {v7}, Lcom/ironsource/Hd;->a()V

    .line 401
    :cond_0
    sget-object v3, Lcom/unity3d/mediation/LevelPlay$AdFormat;->INTERSTITIAL:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-direct {v0, v1, v3}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 402
    invoke-virtual/range {p2 .. p2}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/M3;->d()Lcom/ironsource/H9;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 404
    sget-object v4, Lcom/ironsource/F9;->z:Lcom/ironsource/F9$a;

    .line 405
    new-instance v15, Lcom/ironsource/h0;

    sget-object v14, Lcom/ironsource/mediationsdk/IronSource$a;->c:Lcom/ironsource/mediationsdk/IronSource$a;

    sget-object v6, Lcom/ironsource/u7;->a:Lcom/ironsource/u7;

    invoke-virtual {v6}, Lcom/ironsource/u7;->a()Ljava/util/UUID;

    move-result-object v8

    const/16 v13, 0x38

    const/16 v16, 0x0

    const-string v9, ""

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v6, v15

    move-object v7, v14

    move-object/from16 v18, v14

    move-object/from16 v14, v16

    invoke-direct/range {v6 .. v14}, Lcom/ironsource/h0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;Ljava/lang/String;Lcom/ironsource/kd;Lcom/ironsource/Yf;Ljava/lang/Double;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 406
    invoke-virtual {v4, v15, v2, v5}, Lcom/ironsource/F9$a;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;Z)Lcom/ironsource/F9;

    move-result-object v4

    .line 410
    invoke-virtual {v2, v3}, Lcom/ironsource/Wa;->d(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;

    move-result-object v6

    .line 411
    new-instance v7, Lcom/ironsource/Hd;

    .line 412
    new-instance v8, Lcom/ironsource/U0;

    .line 413
    new-instance v9, Lcom/ironsource/q0;

    sget-object v10, Lcom/ironsource/F0$b;->a:Lcom/ironsource/F0$b;

    move-object/from16 v11, v18

    invoke-direct {v9, v11, v10}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Lcom/ironsource/F0$b;)V

    .line 414
    invoke-direct {v8, v9, v4, v10}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V

    .line 415
    invoke-direct {v7, v8, v3, v6, v4}, Lcom/ironsource/Hd;-><init>(Lcom/ironsource/U0;Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/util/List;Lcom/ironsource/y0;)V

    .line 423
    invoke-virtual {v7}, Lcom/ironsource/Hd;->a()V

    .line 427
    :cond_1
    sget-object v3, Lcom/unity3d/mediation/LevelPlay$AdFormat;->BANNER:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-direct {v0, v1, v3}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 428
    invoke-virtual/range {p2 .. p2}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/M3;->c()Lcom/ironsource/U2;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 430
    sget-object v1, Lcom/ironsource/M2;->z:Lcom/ironsource/M2$a;

    new-instance v4, Lcom/ironsource/J2;

    invoke-direct {v4}, Lcom/ironsource/J2;-><init>()V

    invoke-virtual {v1, v4, v2, v5}, Lcom/ironsource/M2$a;->a(Lcom/ironsource/J2;Lcom/ironsource/Wa;Z)Lcom/ironsource/M2;

    move-result-object v1

    .line 431
    invoke-virtual {v2, v3}, Lcom/ironsource/Wa;->d(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;

    move-result-object v2

    .line 432
    new-instance v4, Lcom/ironsource/Hd;

    .line 433
    new-instance v5, Lcom/ironsource/U0;

    .line 434
    new-instance v6, Lcom/ironsource/q0;

    sget-object v7, Lcom/ironsource/mediationsdk/IronSource$a;->d:Lcom/ironsource/mediationsdk/IronSource$a;

    sget-object v8, Lcom/ironsource/F0$b;->a:Lcom/ironsource/F0$b;

    invoke-direct {v6, v7, v8}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Lcom/ironsource/F0$b;)V

    .line 435
    invoke-direct {v5, v6, v1, v8}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V

    .line 436
    invoke-direct {v4, v5, v3, v2, v1}, Lcom/ironsource/Hd;-><init>(Lcom/ironsource/U0;Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/util/List;Lcom/ironsource/y0;)V

    .line 444
    invoke-virtual {v4}, Lcom/ironsource/Hd;->a()V

    :cond_2
    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/ironsource/se;Landroid/content/Context;Lcom/ironsource/g5;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 14

    move-object/from16 v0, p3

    .line 265
    sget-object v1, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v2

    invoke-interface {v2}, Lcom/ironsource/G7;->F()Lcom/ironsource/H8$a;

    move-result-object v2

    .line 267
    new-instance v9, Lcom/ironsource/Wa;

    move-object/from16 v10, p2

    invoke-direct {v9, v10}, Lcom/ironsource/Wa;-><init>(Lcom/ironsource/se;)V

    .line 269
    invoke-virtual {v9}, Lcom/ironsource/Wa;->n()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 270
    sget-object v3, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    invoke-virtual {v3, v0}, Lcom/ironsource/xb;->a(Landroid/content/Context;)V

    .line 274
    :cond_0
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/G7;->b()Lcom/ironsource/J7$a;

    move-result-object v3

    .line 276
    sget-object v4, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    invoke-virtual {v9, v4}, Lcom/ironsource/Wa;->b(Lcom/ironsource/xb;)Lcom/ironsource/nd;

    move-result-object v5

    .line 277
    invoke-virtual {v5, v3}, Lcom/ironsource/nd;->a(Lcom/ironsource/J7$a;)V

    .line 279
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/G7;->l()Lcom/ironsource/o7$a;

    move-result-object v3

    .line 281
    invoke-virtual {v9, v4}, Lcom/ironsource/Wa;->a(Lcom/ironsource/xb;)Lcom/ironsource/w0;

    move-result-object v5

    .line 282
    invoke-virtual {v5, v3}, Lcom/ironsource/w0;->a(Lcom/ironsource/o7$a;)V

    .line 284
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/G7;->v()Lcom/ironsource/N7$a;

    move-result-object v3

    .line 285
    invoke-virtual {v9, v4}, Lcom/ironsource/Wa;->c(Lcom/ironsource/xb;)Lcom/ironsource/Yd;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/ironsource/Yd;->a(Lcom/ironsource/N7$a;)V

    .line 288
    sget-object v11, Lcom/ironsource/vb;->a:Lcom/ironsource/vb;

    move-object v3, p1

    invoke-direct {v11, p1, v9}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/ironsource/Wa;)V

    .line 290
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/H7;->B()Lcom/ironsource/zd;

    move-result-object v3

    invoke-virtual {v3, v9}, Lcom/ironsource/zd;->a(Lcom/ironsource/Wa;)V

    .line 291
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/H7;->G()Lcom/ironsource/zd;

    move-result-object v3

    invoke-virtual {v3, v9}, Lcom/ironsource/zd;->a(Lcom/ironsource/Wa;)V

    .line 293
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v3

    invoke-interface {v3}, Lcom/ironsource/p5;->f()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 294
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v3

    .line 295
    invoke-interface {v3}, Lcom/ironsource/H7;->C()Lcom/ironsource/F7;

    move-result-object v3

    .line 296
    invoke-virtual {v9}, Lcom/ironsource/Wa;->j()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/ironsource/F7;->a(Ljava/util/Set;)V

    .line 300
    :cond_1
    invoke-virtual {v1}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/p5;->o()J

    move-result-wide v12

    .line 302
    invoke-static {}, Lcom/ironsource/environment/ContextProvider;->getInstance()Lcom/ironsource/environment/ContextProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/environment/ContextProvider;->updateStrategyIfNeeded()V

    .line 304
    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/mediationsdk/c;->i()V

    .line 306
    new-instance v1, Lcom/ironsource/vb$$ExternalSyntheticLambda6;

    move-object v3, v1

    move-object v4, v9

    move-object/from16 v5, p4

    move-wide v6, v12

    move-object/from16 v8, p5

    invoke-direct/range {v3 .. v8}, Lcom/ironsource/vb$$ExternalSyntheticLambda6;-><init>(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)V

    invoke-direct {v11, v12, v13, v1}, Lcom/ironsource/vb;->a(JLkotlin/jvm/functions/Function0;)V

    .line 307
    invoke-interface {v2, v9}, Lcom/ironsource/H8$a;->a(Lcom/ironsource/se;)V

    .line 353
    invoke-virtual/range {p2 .. p2}, Lcom/ironsource/se;->a()Lcom/ironsource/M1;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/M1;->f()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 354
    new-instance v1, Lcom/ironsource/Sd;

    sget-object v2, Lcom/ironsource/environment/thread/IronSourceThreadManager;->INSTANCE:Lcom/ironsource/environment/thread/IronSourceThreadManager;

    invoke-virtual {v2}, Lcom/ironsource/environment/thread/IronSourceThreadManager;->getThreadPoolExecutor()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v6

    const/4 v7, 0x7

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/ironsource/Sd;-><init>(Lcom/ironsource/A7;Lkotlin/jvm/functions/Function0;Lcom/ironsource/H7;Ljava/util/concurrent/Executor;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 355
    invoke-virtual {v1, v0}, Lcom/ironsource/Sd;->c(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method private final a(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 14
    sget-object v0, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/vb$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/ironsource/vb$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final a(Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 367
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Z
    .locals 0

    .line 445
    invoke-virtual {p1}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getLegacyAdFormats()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private static final b(Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 1

    .line 20
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ironsource/mediationsdk/p;->a(Ljava/lang/String;Ljava/util/List;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final b(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 1

    .line 1
    sget-object v0, Lcom/ironsource/vb;->a:Lcom/ironsource/vb;

    invoke-direct {v0, p0, p1, p2}, Lcom/ironsource/vb;->c(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    return-void
.end method

.method private final b(Lcom/ironsource/Wa;Lcom/ironsource/g5;JLcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 10

    .line 11
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/G7;->F()Lcom/ironsource/H8$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H8$a;->d()V

    .line 13
    invoke-static {p2}, Lcom/ironsource/g5;->a(Lcom/ironsource/g5;)J

    move-result-wide v2

    .line 14
    sget-object p2, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    .line 15
    invoke-virtual {p1}, Lcom/ironsource/se;->f()Lcom/ironsource/af$a;

    move-result-object v4

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v1, p2

    move-wide v5, p3

    .line 16
    invoke-static/range {v1 .. v9}, Lcom/ironsource/xb;->a(Lcom/ironsource/xb;JLcom/ironsource/af$a;JLorg/json/JSONObject;ILjava/lang/Object;)V

    .line 19
    new-instance p3, Lcom/ironsource/vb$$ExternalSyntheticLambda1;

    invoke-direct {p3, p5, p1}, Lcom/ironsource/vb$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/mediation/LevelPlayInitListener;Lcom/ironsource/Wa;)V

    invoke-virtual {p2, p3}, Lcom/ironsource/xb;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final b(Ljava/lang/Class;)V
    .locals 2

    const/4 v0, 0x0

    .line 6
    invoke-static {v0}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ext1"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 9
    new-instance p0, Lcom/ironsource/x5;

    sget-object v1, Lcom/ironsource/y5;->K3:Lcom/ironsource/y5;

    invoke-direct {p0, v1, v0}, Lcom/ironsource/x5;-><init>(Lcom/ironsource/y5;Lorg/json/JSONObject;)V

    .line 10
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->q()Lcom/ironsource/y1;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/ironsource/k3;->a(Lcom/ironsource/x5;)V

    return-void
.end method

.method private final c(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 7

    .line 6
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->API:Lcom/ironsource/mediationsdk/logger/IronLog;

    .line 8
    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getAppKey()Ljava/lang/String;

    move-result-object v1

    .line 9
    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getUserId()Ljava/lang/String;

    move-result-object v2

    .line 10
    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getLegacyAdFormats()Ljava/util/List;

    move-result-object v3

    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "LevelPlay.init() appkey: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", userId: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", legacyAdFormats: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", context: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    .line 18
    new-instance v0, Lcom/ironsource/g5;

    invoke-direct {v0}, Lcom/ironsource/g5;-><init>()V

    .line 20
    sget-object v1, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getLegacyAdFormats()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    .line 248
    new-array v3, v3, [Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-interface {v2, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    .line 249
    check-cast v2, [Lcom/unity3d/mediation/LevelPlay$AdFormat;

    array-length v3, v2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-virtual {v1, v2}, Lcom/ironsource/xb;->a([Lcom/unity3d/mediation/LevelPlay$AdFormat;)[Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->toMutableList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 250
    new-instance v2, Lcom/ironsource/Ae;

    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getAppKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Lcom/unity3d/mediation/LevelPlayInitRequest;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1}, Lcom/ironsource/Ae;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 251
    sget-object v1, Lcom/ironsource/He;->a:Lcom/ironsource/He;

    .line 254
    new-instance v3, Lcom/ironsource/vb$a;

    invoke-direct {v3, p2, p1, v0, p3}, Lcom/ironsource/vb$a;-><init>(Lcom/unity3d/mediation/LevelPlayInitRequest;Landroid/content/Context;Lcom/ironsource/g5;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    .line 255
    invoke-virtual {v1, p1, v2, v3}, Lcom/ironsource/He;->a(Landroid/content/Context;Lcom/ironsource/Ae;Lcom/ironsource/ye;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initRequest"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    sget-object v0, Lcom/ironsource/vb;->b:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/vb$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1, p2, p3}, Lcom/ironsource/vb$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Lcom/unity3d/mediation/LevelPlayInitRequest;Lcom/unity3d/mediation/LevelPlayInitListener;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V
    .locals 2

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    new-instance v0, Lcom/ironsource/bb;

    invoke-direct {v0, p1}, Lcom/ironsource/bb;-><init>(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    .line 7
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ironsource/mediationsdk/p;->b(Lcom/ironsource/mediationsdk/impressionData/ImpressionDataListener;)V

    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ironsource/vb;->a(Ljava/lang/Class;)V

    return-void
.end method

.method public final a(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;Ljava/lang/String;)V
    .locals 2

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subscriberId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/p5;->f()Z

    move-result v1

    if-nez v1, :cond_0

    .line 10
    invoke-virtual {p0, p1}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    return-void

    .line 13
    :cond_0
    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->C()Lcom/ironsource/F7;

    move-result-object v0

    invoke-interface {v0, p2, p1}, Lcom/ironsource/F7;->a(Ljava/lang/String;Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 454
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 455
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 456
    invoke-virtual {p0, p1, v0}, Lcom/ironsource/vb;->a(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "values"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 457
    sget-object v1, Lcom/ironsource/environment/thread/IronSourceThreadManager;->INSTANCE:Lcom/ironsource/environment/thread/IronSourceThreadManager;

    .line 458
    sget-object v0, Lcom/ironsource/environment/thread/a;->a:Lcom/ironsource/environment/thread/a$a;

    new-instance v2, Lcom/ironsource/vb$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2}, Lcom/ironsource/vb$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Lcom/ironsource/environment/thread/a$a;->a(Lkotlin/jvm/functions/Function0;)Lcom/ironsource/environment/thread/a;

    move-result-object v2

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    .line 459
    invoke-static/range {v1 .. v6}, Lcom/ironsource/environment/thread/IronSourceThreadManager;->postMediationBackgroundTask$default(Lcom/ironsource/environment/thread/IronSourceThreadManager;Ljava/lang/Runnable;JILjava/lang/Object;)V

    return-void
.end method

.method public final b(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    new-instance v0, Lcom/ironsource/bb;

    invoke-direct {v0, p1}, Lcom/ironsource/bb;-><init>(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    .line 4
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object p1

    .line 5
    invoke-virtual {p1, v0}, Lcom/ironsource/mediationsdk/p;->a(Lcom/ironsource/mediationsdk/impressionData/ImpressionDataListener;)V

    return-void
.end method

.method public final b(Lcom/unity3d/mediation/segment/LevelPlaySegment;)V
    .locals 1

    const-string v0, "segment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/ironsource/vb;->a(Lcom/unity3d/mediation/segment/LevelPlaySegment;)Lcom/ironsource/ea;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/mediationsdk/p;->a(Lcom/ironsource/ea;)V

    return-void
.end method

.method public final c(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V
    .locals 2

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/p5;->f()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/ironsource/vb;->b(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    return-void

    .line 5
    :cond_0
    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->C()Lcom/ironsource/F7;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ironsource/F7;->a(Lcom/unity3d/mediation/impression/LevelPlayImpressionDataListener;)V

    return-void
.end method
