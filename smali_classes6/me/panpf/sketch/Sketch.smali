.class public Lme/panpf/sketch/Sketch;
.super Ljava/lang/Object;
.source "Sketch.java"


# static fields
.field public static final META_DATA_KEY_INITIALIZER:Ljava/lang/String; = "SKETCH_INITIALIZER"

.field private static volatile instance:Lme/panpf/sketch/Sketch;


# instance fields
.field private configuration:Lme/panpf/sketch/Configuration;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Lme/panpf/sketch/Configuration;

    invoke-direct {v0, p1}, Lme/panpf/sketch/Configuration;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    return-void
.end method

.method public static cancel(Lme/panpf/sketch/SketchView;)Z
    .locals 1

    .line 97
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->findDisplayRequest(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayRequest;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 98
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 99
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->BE_CANCELLED:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->cancel(Lme/panpf/sketch/request/CancelCause;)Z

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;
    .locals 7

    .line 71
    sget-object v0, Lme/panpf/sketch/Sketch;->instance:Lme/panpf/sketch/Sketch;

    if-nez v0, :cond_2

    .line 72
    const-class v0, Lme/panpf/sketch/Sketch;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lme/panpf/sketch/Sketch;->instance:Lme/panpf/sketch/Sketch;

    if-nez v1, :cond_1

    .line 74
    new-instance v1, Lme/panpf/sketch/Sketch;

    invoke-direct {v1, p0}, Lme/panpf/sketch/Sketch;-><init>(Landroid/content/Context;)V

    .line 75
    const-string v2, "Version %s %s(%d) -> %s"

    const-string v3, "release"

    const-string v4, "2.6.0"

    const/16 v5, 0xa28

    .line 76
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v1, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v6}, Lme/panpf/sketch/Configuration;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 75
    invoke-static {v4, v2, v3}, Lme/panpf/sketch/SLog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 78
    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->findInitializer(Landroid/content/Context;)Lme/panpf/sketch/Initializer;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iget-object v3, v1, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-interface {v2, p0, v3}, Lme/panpf/sketch/Initializer;->onInitialize(Landroid/content/Context;Lme/panpf/sketch/Configuration;)V

    .line 82
    :cond_0
    sput-object v1, Lme/panpf/sketch/Sketch;->instance:Lme/panpf/sketch/Sketch;

    .line 84
    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 86
    :cond_2
    :goto_0
    sget-object p0, Lme/panpf/sketch/Sketch;->instance:Lme/panpf/sketch/Sketch;

    return-object p0
.end method


# virtual methods
.method public display(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 191
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getDisplayHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    return-object p1
.end method

.method public displayFromAsset(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 203
    invoke-static {p1}, Lme/panpf/sketch/uri/AssetUriModel;->makeUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 204
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getDisplayHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    return-object p1
.end method

.method public displayFromContent(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 229
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getDisplayHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    return-object p1
.end method

.method public displayFromResource(ILme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 216
    invoke-static {p1}, Lme/panpf/sketch/uri/DrawableUriModel;->makeUri(I)Ljava/lang/String;

    move-result-object p1

    .line 217
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getDisplayHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    return-object p1
.end method

.method public download(Ljava/lang/String;Lme/panpf/sketch/request/DownloadListener;)Lme/panpf/sketch/request/DownloadHelper;
    .locals 1

    .line 126
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getDownloadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/DownloadListener;)Lme/panpf/sketch/request/DownloadHelper;

    move-result-object p1

    return-object p1
.end method

.method public getConfiguration()Lme/panpf/sketch/Configuration;
    .locals 1

    .line 113
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 138
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getLoadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;

    move-result-object p1

    return-object p1
.end method

.method public loadFromAsset(Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 151
    invoke-static {p1}, Lme/panpf/sketch/uri/AssetUriModel;->makeUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 152
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getLoadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;

    move-result-object p1

    return-object p1
.end method

.method public loadFromContent(Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 179
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getLoadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;

    move-result-object p1

    return-object p1
.end method

.method public loadFromResource(ILme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 165
    invoke-static {p1}, Lme/panpf/sketch/uri/DrawableUriModel;->makeUri(I)Ljava/lang/String;

    move-result-object p1

    .line 166
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lme/panpf/sketch/request/HelperFactory;->getLoadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;

    move-result-object p1

    return-object p1
.end method

.method public onLowMemory()V
    .locals 3

    .line 260
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 261
    const-class v1, Landroid/app/Application;

    const-string v2, "onLowMemory"

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/util/SketchUtils;->invokeIn([Ljava/lang/StackTraceElement;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 266
    const-string v1, "Memory is very low, clean memory cache and bitmap pool"

    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    invoke-interface {v0}, Lme/panpf/sketch/cache/MemoryCache;->clear()V

    .line 269
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    invoke-interface {v0}, Lme/panpf/sketch/cache/BitmapPool;->clear()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3

    .line 241
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 242
    const-class v1, Landroid/app/Application;

    const-string v2, "onTrimMemory"

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/util/SketchUtils;->invokeIn([Ljava/lang/StackTraceElement;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 247
    :cond_0
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getTrimLevelName(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "Trim of memory, level= %s"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 249
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/MemoryCache;->trimMemory(I)V

    .line 250
    iget-object v0, p0, Lme/panpf/sketch/Sketch;->configuration:Lme/panpf/sketch/Configuration;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    invoke-interface {v0, p1}, Lme/panpf/sketch/cache/BitmapPool;->trimMemory(I)V

    return-void
.end method
