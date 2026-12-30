.class public final Lcom/google/ads/mediation/line/LineSdkWrapper;
.super Ljava/lang/Object;
.source "LineSdkWrapper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/google/ads/mediation/line/LineSdkWrapper;",
        "",
        "()V",
        "delegate",
        "Lcom/google/ads/mediation/line/SdkWrapper;",
        "getDelegate$line_release",
        "()Lcom/google/ads/mediation/line/SdkWrapper;",
        "setDelegate$line_release",
        "(Lcom/google/ads/mediation/line/SdkWrapper;)V",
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
.field public static final INSTANCE:Lcom/google/ads/mediation/line/LineSdkWrapper;

.field private static delegate:Lcom/google/ads/mediation/line/SdkWrapper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ads/mediation/line/LineSdkWrapper;

    invoke-direct {v0}, Lcom/google/ads/mediation/line/LineSdkWrapper;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/line/LineSdkWrapper;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkWrapper;

    .line 30
    new-instance v0, Lcom/google/ads/mediation/line/LineSdkWrapper$delegate$1;

    invoke-direct {v0}, Lcom/google/ads/mediation/line/LineSdkWrapper$delegate$1;-><init>()V

    check-cast v0, Lcom/google/ads/mediation/line/SdkWrapper;

    sput-object v0, Lcom/google/ads/mediation/line/LineSdkWrapper;->delegate:Lcom/google/ads/mediation/line/SdkWrapper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDelegate$line_release()Lcom/google/ads/mediation/line/SdkWrapper;
    .locals 1

    .line 29
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkWrapper;->delegate:Lcom/google/ads/mediation/line/SdkWrapper;

    return-object v0
.end method

.method public final setDelegate$line_release(Lcom/google/ads/mediation/line/SdkWrapper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    sput-object p1, Lcom/google/ads/mediation/line/LineSdkWrapper;->delegate:Lcom/google/ads/mediation/line/SdkWrapper;

    return-void
.end method
