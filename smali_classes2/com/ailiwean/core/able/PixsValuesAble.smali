.class public abstract Lcom/ailiwean/core/able/PixsValuesAble;
.super Ljava/lang/Object;
.source "PixsValuesAble.java"


# instance fields
.field handlerHolder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field

.field reader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-static {}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->getInstance()Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    move-result-object v0

    iput-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->reader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    .line 28
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->handlerHolder:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method protected cusAction([BII)V
    .locals 0

    return-void
.end method

.method protected cusAction([BIIZ)V
    .locals 0

    return-void
.end method

.method public isCycleRun(Z)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    return-void
.end method

.method public provideType(Z)I
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public release()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->handlerHolder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->handlerHolder:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method protected sendMessage(ILjava/lang/Object;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->handlerHolder:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->handlerHolder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-static {v0, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 57
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method toLaunchParse(Lcom/ailiwean/core/zxing/core/Binarizer;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/ailiwean/core/able/PixsValuesAble;->reader:Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    new-instance v1, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    invoke-direct {v1, p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method
