.class public Lcom/ailiwean/core/able/LighSolveAble;
.super Lcom/ailiwean/core/able/PixsValuesAble;
.source "LighSolveAble.java"


# static fields
.field static lastRecordTime:J

.field static waitScanTime:I


# instance fields
.field private STANDVALUES:I

.field private isBright:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ailiwean/core/able/LighSolveAble;->lastRecordTime:J

    const/16 v0, 0x3e8

    .line 26
    sput v0, Lcom/ailiwean/core/able/LighSolveAble;->waitScanTime:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/ailiwean/core/able/PixsValuesAble;-><init>(Landroid/os/Handler;)V

    const/16 p1, 0x64

    .line 18
    iput p1, p0, Lcom/ailiwean/core/able/LighSolveAble;->STANDVALUES:I

    const/4 p1, 0x1

    .line 20
    iput-boolean p1, p0, Lcom/ailiwean/core/able/LighSolveAble;->isBright:Z

    return-void
.end method


# virtual methods
.method protected cusAction([BIIZ)V
    .locals 0

    .line 34
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ailiwean/core/able/PixsValuesAble;->cusAction([BIIZ)V

    if-nez p4, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-static {p1, p2, p3}, Lcom/ailiwean/core/helper/LightHelper;->getAvDark([BII)I

    move-result p1

    .line 39
    iget p2, p0, Lcom/ailiwean/core/able/LighSolveAble;->STANDVALUES:I

    const/4 p3, 0x1

    if-le p1, p2, :cond_1

    iget-boolean p2, p0, Lcom/ailiwean/core/able/LighSolveAble;->isBright:Z

    if-nez p2, :cond_1

    .line 40
    iput-boolean p3, p0, Lcom/ailiwean/core/able/LighSolveAble;->isBright:Z

    .line 41
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p3, p2}, Lcom/ailiwean/core/able/LighSolveAble;->sendMessage(ILjava/lang/Object;)V

    .line 43
    :cond_1
    iget p2, p0, Lcom/ailiwean/core/able/LighSolveAble;->STANDVALUES:I

    if-ge p1, p2, :cond_2

    iget-boolean p1, p0, Lcom/ailiwean/core/able/LighSolveAble;->isBright:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 44
    iput-boolean p1, p0, Lcom/ailiwean/core/able/LighSolveAble;->isBright:Z

    .line 45
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Lcom/ailiwean/core/able/LighSolveAble;->sendMessage(ILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public isCycleRun(Z)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 54
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 55
    sget-wide v3, Lcom/ailiwean/core/able/LighSolveAble;->lastRecordTime:J

    sub-long v3, v1, v3

    sget p1, Lcom/ailiwean/core/able/LighSolveAble;->waitScanTime:I

    int-to-long v5, p1

    cmp-long p1, v3, v5

    if-gez p1, :cond_1

    return v0

    .line 58
    :cond_1
    sput-wide v1, Lcom/ailiwean/core/able/LighSolveAble;->lastRecordTime:J

    const/4 p1, 0x1

    return p1
.end method

.method public provideType(Z)I
    .locals 0

    const/4 p1, 0x2

    return p1
.end method
