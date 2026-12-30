.class public final Lcom/google/ads/mediation/line/LineSdkFactory;
.super Ljava/lang/Object;
.source "LineSdkFactory.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000;\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002*\u0001\u0014\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0015\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0002\u00a2\u0006\u0002\u0010\u0017R\u0014\u0010\u0003\u001a\u00020\u0004X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u0082\u0002\u000b\n\u0005\u0008\u00a1\u001e0\u0001\n\u0002\u0008!\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/google/ads/mediation/line/LineSdkFactory;",
        "",
        "()V",
        "BACKGROUND_EXECUTOR",
        "Ljava/util/concurrent/ThreadPoolExecutor;",
        "getBACKGROUND_EXECUTOR$line_release",
        "()Ljava/util/concurrent/ThreadPoolExecutor;",
        "MAX_NUMBER_GENERIC_WORKERS",
        "",
        "MIN_NUMBER_GENERIC_WORKERS",
        "THREAD_KEEP_ALIVE_TIME",
        "Lkotlin/time/Duration;",
        "J",
        "delegate",
        "Lcom/google/ads/mediation/line/SdkFactory;",
        "getDelegate$line_release",
        "()Lcom/google/ads/mediation/line/SdkFactory;",
        "setDelegate$line_release",
        "(Lcom/google/ads/mediation/line/SdkFactory;)V",
        "newThreadFactory",
        "com/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1",
        "poolName",
        "",
        "(Ljava/lang/String;)Lcom/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1;",
        "line_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final BACKGROUND_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static final INSTANCE:Lcom/google/ads/mediation/line/LineSdkFactory;

.field private static final MAX_NUMBER_GENERIC_WORKERS:I = 0x7fffffff

.field private static final MIN_NUMBER_GENERIC_WORKERS:I = 0x2

.field private static final THREAD_KEEP_ALIVE_TIME:J

.field private static delegate:Lcom/google/ads/mediation/line/SdkFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/google/ads/mediation/line/LineSdkFactory;

    invoke-direct {v0}, Lcom/google/ads/mediation/line/LineSdkFactory;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/line/LineSdkFactory;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkFactory;

    .line 40
    sget-object v1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    const/16 v1, 0xa

    sget-object v2, Lkotlin/time/DurationUnit;->SECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v1, v2}, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J

    move-result-wide v1

    sput-wide v1, Lcom/google/ads/mediation/line/LineSdkFactory;->THREAD_KEEP_ALIVE_TIME:J

    .line 44
    new-instance v3, Lcom/google/ads/mediation/line/LineSdkFactory$delegate$1;

    invoke-direct {v3}, Lcom/google/ads/mediation/line/LineSdkFactory$delegate$1;-><init>()V

    check-cast v3, Lcom/google/ads/mediation/line/SdkFactory;

    sput-object v3, Lcom/google/ads/mediation/line/LineSdkFactory;->delegate:Lcom/google/ads/mediation/line/SdkFactory;

    .line 73
    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 76
    invoke-static {v1, v2}, Lkotlin/time/Duration;->getInWholeSeconds-impl(J)J

    move-result-wide v7

    .line 77
    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 78
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v10, v1

    check-cast v10, Ljava/util/concurrent/BlockingQueue;

    .line 79
    const-string v1, "BG"

    invoke-direct {v0, v1}, Lcom/google/ads/mediation/line/LineSdkFactory;->newThreadFactory(Ljava/lang/String;)Lcom/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/util/concurrent/ThreadFactory;

    const/4 v5, 0x2

    const v6, 0x7fffffff

    move-object v4, v3

    .line 73
    invoke-direct/range {v4 .. v11}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v3, Lcom/google/ads/mediation/line/LineSdkFactory;->BACKGROUND_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final newThreadFactory(Ljava/lang/String;)Lcom/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1;
    .locals 1

    .line 64
    new-instance v0, Lcom/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1;

    invoke-direct {v0, p1}, Lcom/google/ads/mediation/line/LineSdkFactory$newThreadFactory$1;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final getBACKGROUND_EXECUTOR$line_release()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 1

    .line 72
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkFactory;->BACKGROUND_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public final getDelegate$line_release()Lcom/google/ads/mediation/line/SdkFactory;
    .locals 1

    .line 43
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkFactory;->delegate:Lcom/google/ads/mediation/line/SdkFactory;

    return-object v0
.end method

.method public final setDelegate$line_release(Lcom/google/ads/mediation/line/SdkFactory;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    sput-object p1, Lcom/google/ads/mediation/line/LineSdkFactory;->delegate:Lcom/google/ads/mediation/line/SdkFactory;

    return-void
.end method
