.class public final Lcom/ironsource/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/mediationsdk/impressionData/ImpressionDataListener;


# instance fields
.field private final a:Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;

.field private final b:Lcom/ironsource/xb;


# direct methods
.method public static synthetic $r8$lambda$zgOK_QodtJSSV-2pHiZDQplnE9M(Lcom/ironsource/i0;Lcom/ironsource/X8;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/i0;->a(Lcom/ironsource/i0;Lcom/ironsource/X8;)V

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;Lcom/ironsource/xb;)V
    .locals 1

    const-string v0, "adQualityBridge"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tools"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/i0;->a:Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;

    .line 3
    iput-object p2, p0, Lcom/ironsource/i0;->b:Lcom/ironsource/xb;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;Lcom/ironsource/xb;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 4
    new-instance p2, Lcom/ironsource/xb;

    invoke-direct {p2}, Lcom/ironsource/xb;-><init>()V

    .line 5
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ironsource/i0;-><init>(Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;Lcom/ironsource/xb;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/i0;Lcom/ironsource/X8;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/ironsource/i0;->a:Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;

    invoke-virtual {p0, p1}, Lcom/ironsource/mediationsdk/adquality/AdQualityBridge;->sendCustomMediationRevenue$mediationsdk_release(Lcom/ironsource/X8;)V

    return-void
.end method


# virtual methods
.method public onImpressionSuccess(Lcom/ironsource/X8;)V
    .locals 2

    const-string v0, "impressionData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/i0;->b:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/i0$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/i0$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/i0;Lcom/ironsource/X8;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method
