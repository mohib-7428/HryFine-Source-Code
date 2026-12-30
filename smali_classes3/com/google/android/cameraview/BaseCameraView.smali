.class public abstract Lcom/google/android/cameraview/BaseCameraView;
.super Lcom/google/android/cameraview/CameraView;
.source "BaseCameraView.kt"

# interfaces
.implements Lcom/ailiwean/core/view/LifeOwner;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBaseCameraView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BaseCameraView.kt\ncom/google/android/cameraview/BaseCameraView\n*L\n1#1,259:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\r\n\u0002\u0010\u0012\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u00012\u00020\u0002B%\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0008\u0010\u0019\u001a\u00020\u001aH\u0002J\u000e\u0010\u001b\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u0017J\u0010\u0010\u001d\u001a\u00020\u001a2\u0006\u0010\u001e\u001a\u00020\u0001H\u0016J\u0008\u0010\u001f\u001a\u00020\u001aH\u0002J\u0010\u0010 \u001a\u00020\u001a2\u0006\u0010\u001e\u001a\u00020\u0001H\u0016J\u0008\u0010!\u001a\u00020\u001aH\u0004J\u0008\u0010\"\u001a\u00020\u001aH\u0004J\u0008\u0010#\u001a\u00020\u001aH\u0016J\u0008\u0010$\u001a\u00020\u001aH\u0017J\u0008\u0010%\u001a\u00020\u001aH\u0016J\u0018\u0010&\u001a\u00020\u001a2\u0006\u0010\u001e\u001a\u00020\u00012\u0006\u0010\'\u001a\u00020(H\u0016J\u0018\u0010)\u001a\u00020\u001a2\u0006\u0010\u001e\u001a\u00020\u00012\u0006\u0010\'\u001a\u00020(H\u0016J\u0008\u0010*\u001a\u00020\u001aH\u0016J\u0008\u0010+\u001a\u00020\u001aH\u0016J\u0012\u0010,\u001a\u00020\u001a2\u0008\u0008\u0002\u0010-\u001a\u00020\u0011H\u0002J\u0006\u0010.\u001a\u00020\u001aJ\u0010\u0010/\u001a\u00020\u001a2\u0006\u00100\u001a\u000201H\u0016J\u000e\u00102\u001a\u00020\u001a2\u0006\u00103\u001a\u000204J\u000e\u00105\u001a\u00020\u001a2\u0006\u00106\u001a\u000207J\u000e\u00105\u001a\u00020\u001a2\u0006\u00108\u001a\u000209J\u000e\u00105\u001a\u00020\u001a2\u0006\u0010:\u001a\u00020;J\u0006\u0010<\u001a\u00020\u001aR\u001b\u0010\n\u001a\u00020\u000b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000e\u0010\u000f\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0010\u001a\u00020\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006="
    }
    d2 = {
        "Lcom/google/android/cameraview/BaseCameraView;",
        "Lcom/google/android/cameraview/CameraView;",
        "Lcom/ailiwean/core/view/LifeOwner;",
        "context",
        "Landroid/content/Context;",
        "attributeSet",
        "Landroid/util/AttributeSet;",
        "def",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "cameraHandler",
        "Landroid/os/Handler;",
        "getCameraHandler",
        "()Landroid/os/Handler;",
        "cameraHandler$delegate",
        "Lkotlin/Lazy;",
        "cameraStartTime",
        "",
        "getCameraStartTime",
        "()J",
        "setCameraStartTime",
        "(J)V",
        "isProscribeCamera",
        "",
        "isShoudCreateOpen",
        "closeCamera",
        "",
        "lightOperator",
        "isOpen",
        "onCameraCloseBack",
        "camera",
        "onCameraCreate",
        "onCameraOpenBack",
        "onCameraPause",
        "onCameraResume",
        "onCreate",
        "onDestroy",
        "onPause",
        "onPictureTakeBack",
        "data",
        "",
        "onPreviewByteBack",
        "onResume",
        "onStop",
        "openCamera",
        "delayValues",
        "proscribeCamera",
        "setAspectRatio",
        "ratio",
        "Lcom/google/android/cameraview/AspectRatio;",
        "setZoom",
        "percent",
        "",
        "synchLifeStart",
        "activity",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "fragment",
        "Landroidx/fragment/app/Fragment;",
        "lifecycle",
        "Landroidx/lifecycle/Lifecycle;",
        "unProscibeCamera",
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

.field private final cameraHandler$delegate:Lkotlin/Lazy;

.field private cameraStartTime:J

.field private isProscribeCamera:Z

.field private isShoudCreateOpen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/reflect/KProperty;

    new-instance v1, Lkotlin/jvm/internal/PropertyReference1Impl;

    const-class v2, Lcom/google/android/cameraview/BaseCameraView;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    const-string v3, "cameraHandler"

    const-string v4, "getCameraHandler()Landroid/os/Handler;"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/PropertyReference1Impl;-><init>(Lkotlin/reflect/KDeclarationContainer;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Reflection;->property1(Lkotlin/jvm/internal/PropertyReference1;)Lkotlin/reflect/KProperty1;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/google/android/cameraview/BaseCameraView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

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

    invoke-direct/range {v0 .. v5}, Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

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

    invoke-direct/range {v0 .. v5}, Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/cameraview/CameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 31
    iput-boolean p2, p0, Lcom/google/android/cameraview/BaseCameraView;->isShoudCreateOpen:Z

    .line 37
    sget-object p3, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {p3, p1}, Lcom/ailiwean/core/Utils;->init(Landroid/content/Context;)V

    .line 38
    invoke-static {}, Lcom/ailiwean/core/Config;->initConfig()V

    .line 39
    invoke-virtual {p0, p2}, Lcom/google/android/cameraview/BaseCameraView;->setAutoFocus(Z)V

    const/4 p1, 0x0

    .line 40
    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/BaseCameraView;->setAdjustViewBounds(Z)V

    .line 41
    new-instance p1, Lcom/google/android/cameraview/BaseCameraView$1;

    invoke-direct {p1, p0}, Lcom/google/android/cameraview/BaseCameraView$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast p1, Lcom/google/android/cameraview/CameraView$Callback;

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/BaseCameraView;->addCallback(Lcom/google/android/cameraview/CameraView$Callback;)V

    .line 171
    new-instance p1, Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;

    invoke-direct {p1, p0}, Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraHandler$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    .line 25
    move-object p5, p2

    check-cast p5, Landroid/util/AttributeSet;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 26
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$isProscribeCamera$p(Lcom/google/android/cameraview/BaseCameraView;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/google/android/cameraview/BaseCameraView;->isProscribeCamera:Z

    return p0
.end method

.method public static final synthetic access$onCameraCreate(Lcom/google/android/cameraview/BaseCameraView;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->onCameraCreate()V

    return-void
.end method

.method public static final synthetic access$setProscribeCamera$p(Lcom/google/android/cameraview/BaseCameraView;Z)V
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/google/android/cameraview/BaseCameraView;->isProscribeCamera:Z

    return-void
.end method

.method private final closeCamera()V
    .locals 4

    .line 194
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 195
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/google/android/cameraview/BaseCameraView$closeCamera$1;

    invoke-direct {v1, p0}, Lcom/google/android/cameraview/BaseCameraView$closeCamera$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast v1, Ljava/lang/Runnable;

    .line 197
    iget-wide v2, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraStartTime:J

    .line 195
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private final getCameraHandler()Landroid/os/Handler;
    .locals 3

    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraHandler$delegate:Lkotlin/Lazy;

    sget-object v1, Lcom/google/android/cameraview/BaseCameraView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    return-object v0
.end method

.method private final onCameraCreate()V
    .locals 4

    .line 117
    iget-boolean v0, p0, Lcom/google/android/cameraview/BaseCameraView;->isShoudCreateOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Utils;->checkPermissionCamera(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->openCameraBefore()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 121
    invoke-static {p0, v2, v3, v0, v1}, Lcom/google/android/cameraview/BaseCameraView;->openCamera$default(Lcom/google/android/cameraview/BaseCameraView;JILjava/lang/Object;)V

    goto :goto_0

    .line 123
    :cond_1
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Utils;->requstPermission(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private final openCamera(J)V
    .locals 2

    .line 183
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 184
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;

    invoke-direct {v1, p0}, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic openCamera$default(Lcom/google/android/cameraview/BaseCameraView;JILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x0

    .line 182
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/google/android/cameraview/BaseCameraView;->openCamera(J)V

    return-void

    .line 0
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: openCamera"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/cameraview/BaseCameraView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final getCameraStartTime()J
    .locals 2

    .line 180
    iget-wide v0, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraStartTime:J

    return-wide v0
.end method

.method public final lightOperator(Z)V
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->lightOperator(Z)V

    return-void
.end method

.method public onCameraCloseBack(Lcom/google/android/cameraview/CameraView;)V
    .locals 1

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    sget-object p1, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-virtual {p1, p0}, Lcom/ailiwean/core/helper/ZoomHelper;->close(Lcom/google/android/cameraview/BaseCameraView;)V

    return-void
.end method

.method public onCameraOpenBack(Lcom/google/android/cameraview/CameraView;)V
    .locals 1

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    sget-object p1, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-virtual {p1, p0}, Lcom/ailiwean/core/helper/ZoomHelper;->toAutoZoom(Lcom/google/android/cameraview/BaseCameraView;)V

    return-void
.end method

.method protected final onCameraPause()V
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->closeCameraBefore()V

    .line 145
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->closeCamera()V

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/google/android/cameraview/BaseCameraView;->isShoudCreateOpen:Z

    return-void
.end method

.method protected final onCameraResume()V
    .locals 4

    .line 131
    iget-boolean v0, p0, Lcom/google/android/cameraview/BaseCameraView;->isShoudCreateOpen:Z

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/Utils;->checkPermissionCamera(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->isCameraOpened()Z

    move-result v0

    if-nez v0, :cond_2

    .line 135
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->openCameraBefore()V

    .line 136
    iget-wide v0, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x64

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/google/android/cameraview/BaseCameraView;->openCamera(J)V

    :cond_2
    return-void
.end method

.method public onCreate()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 241
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onPictureTakeBack(Lcom/google/android/cameraview/CameraView;[B)V
    .locals 1

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "data"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onPreviewByteBack(Lcom/google/android/cameraview/CameraView;[B)V
    .locals 1

    const-string v0, "camera"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "data"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method

.method public final proscribeCamera()V
    .locals 1

    const/4 v0, 0x1

    .line 248
    iput-boolean v0, p0, Lcom/google/android/cameraview/BaseCameraView;->isProscribeCamera:Z

    .line 249
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->onCameraPause()V

    return-void
.end method

.method public setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V
    .locals 1

    const-string v0, "ratio"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-super {p0, p1}, Lcom/google/android/cameraview/CameraView;->setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V

    .line 155
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->isCameraOpened()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->closeCameraBefore()V

    .line 157
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->openCameraBefore()V

    .line 158
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 159
    invoke-direct {p0}, Lcom/google/android/cameraview/BaseCameraView;->getCameraHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/google/android/cameraview/BaseCameraView$setAspectRatio$1;

    invoke-direct {v0, p0}, Lcom/google/android/cameraview/BaseCameraView$setAspectRatio$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final setCameraStartTime(J)V
    .locals 0

    .line 180
    iput-wide p1, p0, Lcom/google/android/cameraview/BaseCameraView;->cameraStartTime:J

    return-void
.end method

.method public final setZoom(F)V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    .line 205
    iget-object v1, p0, Lcom/google/android/cameraview/BaseCameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v1}, Lcom/google/android/cameraview/CameraViewImpl;->toZoomMax()V

    goto :goto_0

    :cond_0
    cmpg-float v1, p1, v2

    if-gtz v1, :cond_1

    .line 206
    iget-object v1, p0, Lcom/google/android/cameraview/BaseCameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v1}, Lcom/google/android/cameraview/CameraViewImpl;->toZoomMin()V

    goto :goto_0

    .line 207
    :cond_1
    iget-object v1, p0, Lcom/google/android/cameraview/BaseCameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v1, p1}, Lcom/google/android/cameraview/CameraViewImpl;->setZoom(F)V

    :goto_0
    const/4 v1, 0x0

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_2

    move p1, v2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_3

    move p1, v0

    .line 210
    :cond_3
    :goto_1
    sput p1, Lcom/ailiwean/core/Config;->currentZoom:F

    return-void
.end method

.method public final synchLifeStart(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    const-string v0, "activity.lifecycle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/BaseCameraView;->synchLifeStart(Landroidx/lifecycle/Lifecycle;)V

    return-void
.end method

.method public final synchLifeStart(Landroidx/fragment/app/Fragment;)V
    .locals 1

    const-string v0, "fragment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    const-string v0, "fragment.lifecycle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/BaseCameraView;->synchLifeStart(Landroidx/lifecycle/Lifecycle;)V

    return-void
.end method

.method public final synchLifeStart(Landroidx/lifecycle/Lifecycle;)V
    .locals 1

    const-string v0, "lifecycle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleObserver;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 88
    new-instance v0, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;

    invoke-direct {v0, p0}, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;)V

    check-cast v0, Landroidx/lifecycle/LifecycleObserver;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    return-void
.end method

.method public final unProscibeCamera()V
    .locals 1

    const/4 v0, 0x0

    .line 256
    iput-boolean v0, p0, Lcom/google/android/cameraview/BaseCameraView;->isProscribeCamera:Z

    .line 257
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView;->onCameraResume()V

    return-void
.end method
