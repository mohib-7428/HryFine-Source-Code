.class public Lme/panpf/sketch/request/DownloadHelper;
.super Ljava/lang/Object;
.source "DownloadHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "DownloadHelper"


# instance fields
.field private downloadListener:Lme/panpf/sketch/request/DownloadListener;

.field private downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

.field private downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

.field private key:Ljava/lang/String;

.field private sketch:Lme/panpf/sketch/Sketch;

.field private sync:Z

.field private uri:Ljava/lang/String;

.field private uriModel:Lme/panpf/sketch/uri/UriModel;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/DownloadListener;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lme/panpf/sketch/request/DownloadOptions;

    invoke-direct {v0}, Lme/panpf/sketch/request/DownloadOptions;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    .line 46
    iput-object p1, p0, Lme/panpf/sketch/request/DownloadHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 47
    iput-object p2, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    .line 48
    iput-object p3, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    .line 49
    invoke-static {p1, p2}, Lme/panpf/sketch/uri/UriModel;->match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/DownloadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    return-void
.end method

.method private checkDiskCache()Z
    .locals 4

    .line 169
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadOptions;->isCacheInDiskDisabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 170
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    .line 171
    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v2, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lme/panpf/sketch/uri/UriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;

    move-result-object v0

    if-eqz v0, :cond_2

    const v1, 0x10002

    .line 173
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 174
    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->key:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "DownloadHelper"

    const-string v3, "Download image completed. %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 176
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    if-eqz v1, :cond_1

    .line 177
    new-instance v1, Lme/panpf/sketch/request/DownloadResult;

    sget-object v2, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v1, v0, v2}, Lme/panpf/sketch/request/DownloadResult;-><init>(Lme/panpf/sketch/cache/DiskCache$Entry;Lme/panpf/sketch/request/ImageFrom;)V

    .line 178
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DownloadListener;->onCompleted(Lme/panpf/sketch/request/DownloadResult;)V

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private checkParam()Z
    .locals 4

    .line 140
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "DownloadHelper"

    if-eqz v0, :cond_0

    .line 141
    const-string v0, "Uri is empty"

    invoke-static {v2, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

    iget-boolean v3, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    invoke-static {v0, v2, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v1

    .line 146
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    if-nez v0, :cond_1

    .line 147
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "Not support uri. %s"

    invoke-static {v2, v3, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 148
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    iget-boolean v3, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    invoke-static {v0, v2, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v1

    .line 152
    :cond_1
    invoke-virtual {v0}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result v0

    if-nez v0, :cond_2

    .line 153
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "Only support http ot https. %s"

    invoke-static {v2, v3, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 154
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    sget-object v2, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    iget-boolean v3, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    invoke-static {v0, v2, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private submitRequest()Lme/panpf/sketch/request/DownloadRequest;
    .locals 9

    .line 188
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    iget-boolean v1, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    invoke-static {v0, v1}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackStarted(Lme/panpf/sketch/request/Listener;Z)V

    .line 190
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getRequestFactory()Lme/panpf/sketch/request/RequestFactory;

    move-result-object v1

    .line 191
    iget-object v2, p0, Lme/panpf/sketch/request/DownloadHelper;->sketch:Lme/panpf/sketch/Sketch;

    iget-object v3, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    iget-object v4, p0, Lme/panpf/sketch/request/DownloadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v5, p0, Lme/panpf/sketch/request/DownloadHelper;->key:Ljava/lang/String;

    iget-object v6, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    iget-object v7, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadListener:Lme/panpf/sketch/request/DownloadListener;

    iget-object v8, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    invoke-virtual/range {v1 .. v8}, Lme/panpf/sketch/request/RequestFactory;->newDownloadRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/DownloadRequest;

    move-result-object v0

    .line 193
    iget-boolean v1, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DownloadRequest;->setSync(Z)V

    const v1, 0x10002

    .line 195
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 196
    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->key:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "DownloadHelper"

    const-string v3, "Run dispatch submitted. %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 198
    :cond_0
    invoke-virtual {v0}, Lme/panpf/sketch/request/DownloadRequest;->submit()V

    return-object v0
.end method


# virtual methods
.method public commit()Lme/panpf/sketch/request/DownloadRequest;
    .locals 2

    .line 122
    iget-boolean v0, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot sync perform the download in the UI thread "

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    :cond_1
    :goto_0
    invoke-direct {p0}, Lme/panpf/sketch/request/DownloadHelper;->checkParam()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    return-object v1

    .line 130
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadHelper;->preProcessOptions()V

    .line 132
    invoke-direct {p0}, Lme/panpf/sketch/request/DownloadHelper;->checkDiskCache()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v1

    .line 136
    :cond_3
    invoke-direct {p0}, Lme/panpf/sketch/request/DownloadHelper;->submitRequest()Lme/panpf/sketch/request/DownloadRequest;

    move-result-object v0

    return-object v0
.end method

.method public disableCacheInDisk()Lme/panpf/sketch/request/DownloadHelper;
    .locals 2

    .line 75
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DownloadOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DownloadOptions;

    return-object p0
.end method

.method public downloadProgressListener(Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/DownloadHelper;
    .locals 0

    .line 99
    iput-object p1, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    return-object p0
.end method

.method public options(Lme/panpf/sketch/request/DownloadOptions;)Lme/panpf/sketch/request/DownloadHelper;
    .locals 1

    .line 87
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DownloadOptions;->copy(Lme/panpf/sketch/request/DownloadOptions;)V

    return-object p0
.end method

.method protected preProcessOptions()V
    .locals 3

    .line 162
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOptionsFilterManager()Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 165
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->uri:Ljava/lang/String;

    iget-object v1, p0, Lme/panpf/sketch/request/DownloadHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v2, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DownloadOptions;->makeKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/util/SketchUtils;->makeRequestKey(Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->key:Ljava/lang/String;

    return-void
.end method

.method public requestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadHelper;
    .locals 1

    if-eqz p1, :cond_0

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadHelper;->downloadOptions:Lme/panpf/sketch/request/DownloadOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DownloadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;

    :cond_0
    return-object p0
.end method

.method public sync()Lme/panpf/sketch/request/DownloadHelper;
    .locals 1

    const/4 v0, 0x1

    .line 111
    iput-boolean v0, p0, Lme/panpf/sketch/request/DownloadHelper;->sync:Z

    return-object p0
.end method
