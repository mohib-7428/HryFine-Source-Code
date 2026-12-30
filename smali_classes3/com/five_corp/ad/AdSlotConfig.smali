.class public Lcom/five_corp/ad/AdSlotConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/five_corp/ad/MediationInfo;

.field public final slotId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/five_corp/ad/AdSlotConfig;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/AdSlotConfig;->slotId:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/five_corp/ad/AdSlotConfig;->a:Lcom/five_corp/ad/MediationInfo;

    return-void
.end method


# virtual methods
.method public getMediationInfo()Lcom/five_corp/ad/MediationInfo;
    .locals 1

    iget-object v0, p0, Lcom/five_corp/ad/AdSlotConfig;->a:Lcom/five_corp/ad/MediationInfo;

    return-object v0
.end method

.method public setMediationInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/five_corp/ad/internal/s;->a:Ljava/lang/String;

    .line 1
    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "version"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    invoke-static {p1}, Lcom/five_corp/ad/internal/s;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/five_corp/ad/internal/s;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    new-instance v0, Lcom/five_corp/ad/MediationInfo;

    invoke-direct {v0, p1, p2}, Lcom/five_corp/ad/MediationInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/five_corp/ad/AdSlotConfig;->a:Lcom/five_corp/ad/MediationInfo;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 74
    iput-object p1, p0, Lcom/five_corp/ad/AdSlotConfig;->a:Lcom/five_corp/ad/MediationInfo;

    return-void
.end method
