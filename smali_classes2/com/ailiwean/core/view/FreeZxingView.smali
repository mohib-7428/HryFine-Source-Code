.class public abstract Lcom/ailiwean/core/view/FreeZxingView;
.super Lcom/google/android/cameraview/BaseCameraView;
.source "FreeZxingView.kt"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lcom/ailiwean/core/view/FreeInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/view/FreeZxingView$BusHandler;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFreeZxingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FreeZxingView.kt\ncom/ailiwean/core/view/FreeZxingView\n*L\n1#1,376:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u00a4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008&\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003:\u0001IB%\u0008\u0007\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u0008\u0010#\u001a\u00020$H\u0002J\u0008\u0010%\u001a\u00020&H\u0016J\u0010\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020*H\u0016J\u0008\u0010+\u001a\u00020$H\u0002J\u0008\u0010,\u001a\u00020(H\u0016J\u0008\u0010-\u001a\u00020(H\u0016J\u0010\u0010.\u001a\u00020$2\u0006\u0010/\u001a\u000200H\u0016J\u0008\u00101\u001a\u00020$H\u0016J\u0008\u00102\u001a\u00020$H\u0016J\u0012\u00103\u001a\u00020$2\u0008\u00104\u001a\u0004\u0018\u000105H\u0002J\u0008\u00106\u001a\u00020$H\u0016J\u0018\u00107\u001a\u00020$2\u0006\u0010/\u001a\u0002002\u0006\u00108\u001a\u000209H\u0016J\u0012\u0010:\u001a\u00020$2\u0008\u0010;\u001a\u0004\u0018\u00010<H\u0004J\u0010\u0010=\u001a\u00020$2\u0006\u0010>\u001a\u00020?H\u0004J\u0008\u0010@\u001a\u00020AH\u0014J\u0008\u0010B\u001a\u00020\tH&J\u0010\u0010C\u001a\u00020$2\u0006\u0010D\u001a\u00020EH&J\u0012\u0010F\u001a\u00020$2\u0008\u0010D\u001a\u0004\u0018\u000105H\u0014J\u0008\u0010G\u001a\u00020$H\u0002J\u000e\u0010H\u001a\u00020$2\u0006\u00104\u001a\u00020ER\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010\r\u001a\u00020\u000e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R\u0016\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016R\u0016\u0010\u0017\u001a\u0004\u0018\u00010\u00188BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u001aR\u0016\u0010\u001b\u001a\u0004\u0018\u00010\u001c8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u001eR\u0016\u0010\u001f\u001a\u0004\u0018\u00010 8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008!\u0010\"\u00a8\u0006J"
    }
    d2 = {
        "Lcom/ailiwean/core/view/FreeZxingView;",
        "Lcom/google/android/cameraview/BaseCameraView;",
        "Landroid/os/Handler$Callback;",
        "Lcom/ailiwean/core/view/FreeInterface;",
        "context",
        "Landroid/content/Context;",
        "attributeSet",
        "Landroid/util/AttributeSet;",
        "def",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "ableCollect",
        "Lcom/ailiwean/core/able/AbleManager;",
        "busHandle",
        "Lcom/ailiwean/core/view/FreeZxingView$BusHandler;",
        "getBusHandle",
        "()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;",
        "busHandle$delegate",
        "Lkotlin/Lazy;",
        "lightView",
        "Lcom/ailiwean/core/view/ScanLightViewCallBack;",
        "getLightView",
        "()Lcom/ailiwean/core/view/ScanLightViewCallBack;",
        "locView",
        "Lcom/ailiwean/core/view/ScanLocViewCallBack;",
        "getLocView",
        "()Lcom/ailiwean/core/view/ScanLocViewCallBack;",
        "parseRect",
        "Landroid/view/View;",
        "getParseRect",
        "()Landroid/view/View;",
        "scanBarView",
        "Lcom/ailiwean/core/view/ScanBarCallBack;",
        "getScanBarView",
        "()Lcom/ailiwean/core/view/ScanBarCallBack;",
        "cameraStartLaterConfig",
        "",
        "configScanType",
        "Lcom/ailiwean/core/zxing/ScanTypeConfig;",
        "handleMessage",
        "",
        "m",
        "Landroid/os/Message;",
        "initScanType",
        "isSupportAutoZoom",
        "isSupportBlackEdgeQrScan",
        "onCameraOpenBack",
        "camera",
        "Lcom/google/android/cameraview/CameraView;",
        "onCreate",
        "onDestroy",
        "onParseResult",
        "result",
        "Lcom/ailiwean/core/zxing/core/Result;",
        "onPause",
        "onPreviewByteBack",
        "data",
        "",
        "parseBitmap",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "parseFile",
        "filePath",
        "",
        "provideAspectRatio",
        "Lcom/google/android/cameraview/AspectRatio;",
        "provideFloorView",
        "resultBack",
        "content",
        "Lcom/ailiwean/core/Result;",
        "resultBackFile",
        "scanSucHelper",
        "showQRLoc",
        "BusHandler",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/KProperty;


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private ableCollect:Lcom/ailiwean/core/able/AbleManager;

.field private final busHandle$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/reflect/KProperty;

    new-instance v1, Lkotlin/jvm/internal/PropertyReference1Impl;

    const-class v2, Lcom/ailiwean/core/view/FreeZxingView;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    const-string v3, "busHandle"

    const-string v4, "getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/PropertyReference1Impl;-><init>(Lkotlin/reflect/KDeclarationContainer;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Reflection;->property1(Lkotlin/jvm/internal/PropertyReference1;)Lkotlin/reflect/KProperty1;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/ailiwean/core/view/FreeZxingView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/core/view/FreeZxingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/core/view/FreeZxingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 43
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->setFacing(I)V

    .line 46
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->initScanType()V

    .line 71
    new-instance p1, Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;

    invoke-direct {p1, p0}, Lcom/ailiwean/core/view/FreeZxingView$busHandle$2;-><init>(Lcom/ailiwean/core/view/FreeZxingView;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView;->busHandle$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    .line 35
    move-object p5, p2

    check-cast p5, Landroid/util/AttributeSet;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 36
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/ailiwean/core/view/FreeZxingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$defineScanParseRect(Lcom/ailiwean/core/view/FreeZxingView;Landroid/view/View;)V
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->defineScanParseRect(Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getLightView$p(Lcom/ailiwean/core/view/FreeZxingView;)Lcom/ailiwean/core/view/ScanLightViewCallBack;
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getParseRect$p(Lcom/ailiwean/core/view/FreeZxingView;)Landroid/view/View;
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getParseRect()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$onParseResult(Lcom/ailiwean/core/view/FreeZxingView;Lcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->onParseResult(Lcom/ailiwean/core/zxing/core/Result;)V

    return-void
.end method

.method public static final synthetic access$scanSucHelper(Lcom/ailiwean/core/view/FreeZxingView;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->scanSucHelper()V

    return-void
.end method

.method private final cameraStartLaterConfig()V
    .locals 3

    .line 217
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getLocView()Lcom/ailiwean/core/view/ScanLocViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanLocViewCallBack;->cameraStartLaterInit()V

    .line 219
    :cond_0
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanBarCallBack;->cameraStartLaterInit()V

    .line 221
    :cond_1
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanLightViewCallBack;->cameraStartLaterInit()V

    .line 223
    :cond_2
    new-instance v0, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$1;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/FreeZxingView;->post(Ljava/lang/Runnable;)Z

    .line 227
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$2;

    invoke-direct {v1, p0}, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$2;-><init>(Lcom/ailiwean/core/view/FreeZxingView;)V

    check-cast v1, Ljava/lang/Runnable;

    .line 229
    new-instance v2, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$3;

    invoke-direct {v2, p0}, Lcom/ailiwean/core/view/FreeZxingView$cameraStartLaterConfig$3;-><init>(Lcom/ailiwean/core/view/FreeZxingView;)V

    check-cast v2, Ljava/lang/Runnable;

    .line 227
    invoke-interface {v0, v1, v2}, Lcom/ailiwean/core/view/ScanLightViewCallBack;->regLightOperator(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    :cond_3
    const/4 v0, 0x0

    .line 232
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/FreeZxingView;->lightOperator(Z)V

    .line 234
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanBarCallBack;->startScanAnimator()V

    .line 236
    :cond_4
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/ailiwean/core/able/AbleManager;->loadAbility()V

    .line 238
    :cond_5
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->enable(Z)V

    .line 240
    invoke-static {}, Lcom/ailiwean/core/helper/VibrateHelper;->playInit()V

    return-void
.end method

.method private final getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;
    .locals 3

    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->busHandle$delegate:Lkotlin/Lazy;

    sget-object v1, Lcom/ailiwean/core/view/FreeZxingView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    return-object v0
.end method

.method private final getLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->provideLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;

    move-result-object v0

    return-object v0
.end method

.method private final getLocView()Lcom/ailiwean/core/view/ScanLocViewCallBack;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->provideLocView()Lcom/ailiwean/core/view/ScanLocViewCallBack;

    move-result-object v0

    return-object v0
.end method

.method private final getParseRect()Landroid/view/View;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->provideParseRectView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private final getScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->provideScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;

    move-result-object v0

    return-object v0
.end method

.method private final initScanType()V
    .locals 1

    .line 277
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->configScanType()Lcom/ailiwean/core/zxing/ScanTypeConfig;

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/Config;->scanTypeConfig:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    .line 278
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->isSupportBlackEdgeQrScan()Z

    move-result v0

    sput-boolean v0, Lcom/ailiwean/core/Config;->isSupportBlackEdge:Z

    .line 279
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->isSupportAutoZoom()Z

    move-result v0

    sput-boolean v0, Lcom/ailiwean/core/Config;->isSupportAutoZoom:Z

    return-void
.end method

.method private final onParseResult(Lcom/ailiwean/core/zxing/core/Result;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 311
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->mainHand:Landroid/os/Handler;

    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;

    invoke-direct {v1, p0, p1}, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;Lcom/ailiwean/core/zxing/core/Result;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 317
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView;->mainHand:Landroid/os/Handler;

    new-instance v0, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$2;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/view/FreeZxingView$onParseResult$2;-><init>(Lcom/ailiwean/core/view/FreeZxingView;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method private final scanSucHelper()V
    .locals 1

    .line 159
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->onCameraPause()V

    .line 162
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ailiwean/core/able/AbleManager;->clear()V

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanBarCallBack;->stopScanAnimator()V

    .line 168
    :cond_1
    invoke-static {}, Lcom/ailiwean/core/helper/VibrateHelper;->playVibrate()V

    .line 171
    invoke-static {}, Lcom/ailiwean/core/helper/VibrateHelper;->playBeep()V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/ailiwean/core/view/FreeZxingView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public configScanType()Lcom/ailiwean/core/zxing/ScanTypeConfig;
    .locals 1

    .line 328
    sget-object v0, Lcom/ailiwean/core/zxing/ScanTypeConfig;->HIGH_FREQUENCY:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    const-string v0, "m"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    .line 89
    new-instance v0, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;

    invoke-direct {v0, p0, p1}, Lcom/ailiwean/core/view/FreeZxingView$handleMessage$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;Landroid/os/Message;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/FreeZxingView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public isSupportAutoZoom()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isSupportBlackEdgeQrScan()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCameraOpenBack(Lcom/google/android/cameraview/CameraView;)V
    .locals 3

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    invoke-super {p0, p1}, Lcom/google/android/cameraview/BaseCameraView;->onCameraOpenBack(Lcom/google/android/cameraview/CameraView;)V

    .line 259
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->_$_clearFindViewByIdCache()V

    .line 260
    sget p1, Lcom/google/android/cameraview/R$id;->provideViewId:I

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 261
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->removeView(Landroid/view/View;)V

    .line 263
    :cond_0
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->provideFloorView()I

    move-result v0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 265
    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lcom/google/android/cameraview/R$id;->provideViewId:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setId(I)V

    .line 266
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/FreeZxingView;->addView(Landroid/view/View;)V

    .line 268
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->cameraStartLaterConfig()V

    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 179
    invoke-super {p0}, Lcom/google/android/cameraview/BaseCameraView;->onCreate()V

    .line 180
    sget-object v0, Lcom/ailiwean/core/able/AbleManager;->Companion:Lcom/ailiwean/core/able/AbleManager$Companion;

    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/able/AbleManager$Companion;->createInstance(Landroid/os/Handler;)Lcom/ailiwean/core/able/AbleManager;

    move-result-object v0

    iput-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 198
    invoke-super {p0}, Lcom/google/android/cameraview/BaseCameraView;->onDestroy()V

    .line 199
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 200
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ailiwean/core/able/AbleManager;->release()V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 187
    invoke-super {p0}, Lcom/google/android/cameraview/BaseCameraView;->onPause()V

    .line 188
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->enable(Z)V

    .line 189
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 190
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ailiwean/core/able/AbleManager;->clear()V

    .line 191
    :cond_0
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ailiwean/core/view/ScanBarCallBack;->stopScanAnimator()V

    :cond_1
    return-void
.end method

.method public onPreviewByteBack(Lcom/google/android/cameraview/CameraView;[B)V
    .locals 3

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    invoke-super {p0, p1, p2}, Lcom/google/android/cameraview/BaseCameraView;->onPreviewByteBack(Lcom/google/android/cameraview/CameraView;[B)V

    .line 150
    iget-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView;->ableCollect:Lcom/ailiwean/core/able/AbleManager;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    const-string v1, "scanRect"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getDataX()I

    move-result v0

    sget-object v2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/ScanRect;->getDataY()I

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/ailiwean/core/able/AbleManager;->cusAction([BII)V

    :cond_0
    return-void
.end method

.method protected final parseBitmap(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 301
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->proscribeCamera()V

    .line 303
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 304
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;

    invoke-direct {v1, p0, p1}, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;Landroid/graphics/Bitmap;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected final parseFile(Ljava/lang/String;)V
    .locals 2

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 287
    invoke-virtual {p0}, Lcom/ailiwean/core/view/FreeZxingView;->proscribeCamera()V

    .line 289
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 290
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getBusHandle()Lcom/ailiwean/core/view/FreeZxingView$BusHandler;

    move-result-object v0

    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$parseFile$1;

    invoke-direct {v1, p0, p1}, Lcom/ailiwean/core/view/FreeZxingView$parseFile$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView$BusHandler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected provideAspectRatio()Lcom/google/android/cameraview/AspectRatio;
    .locals 2

    const/16 v0, 0x10

    const/16 v1, 0x9

    .line 79
    invoke-static {v0, v1}, Lcom/google/android/cameraview/AspectRatio;->of(II)Lcom/google/android/cameraview/AspectRatio;

    move-result-object v0

    const-string v1, "AspectRatio.of(16, 9)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public abstract provideFloorView()I
.end method

.method public abstract resultBack(Lcom/ailiwean/core/Result;)V
.end method

.method protected resultBackFile(Lcom/ailiwean/core/zxing/core/Result;)V
    .locals 0

    return-void
.end method

.method public final showQRLoc(Lcom/ailiwean/core/Result;)V
    .locals 2

    const-string v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    invoke-direct {p0}, Lcom/ailiwean/core/view/FreeZxingView;->getLocView()Lcom/ailiwean/core/view/ScanLocViewCallBack;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ailiwean/core/view/FreeZxingView$showQRLoc$1;

    invoke-direct {v1, p0, p1}, Lcom/ailiwean/core/view/FreeZxingView$showQRLoc$1;-><init>(Lcom/ailiwean/core/view/FreeZxingView;Lcom/ailiwean/core/Result;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v0, p1, v1}, Lcom/ailiwean/core/view/ScanLocViewCallBack;->toLocation(Lcom/ailiwean/core/Result;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
