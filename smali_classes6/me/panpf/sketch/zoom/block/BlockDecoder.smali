.class public Lme/panpf/sketch/zoom/block/BlockDecoder;
.super Ljava/lang/Object;
.source "BlockDecoder.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "BlockDecoder"


# instance fields
.field private blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

.field private decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

.field private initKeyCounter:Lme/panpf/sketch/util/KeyCounter;

.field private initializing:Z

.field private running:Z


# direct methods
.method public constructor <init>(Lme/panpf/sketch/zoom/BlockDisplayer;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    .line 40
    new-instance p1, Lme/panpf/sketch/util/KeyCounter;

    invoke-direct {p1}, Lme/panpf/sketch/util/KeyCounter;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initKeyCounter:Lme/panpf/sketch/util/KeyCounter;

    return-void
.end method


# virtual methods
.method clean(Ljava/lang/String;)V
    .locals 2

    const v0, 0x100002

    .line 76
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    const-string v0, "clean. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "BlockDecoder"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 80
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initKeyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {p1}, Lme/panpf/sketch/util/KeyCounter;->refresh()V

    return-void
.end method

.method decodeBlock(Lme/panpf/sketch/zoom/block/Block;)V
    .locals 2

    .line 66
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getInfo()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "BlockDecoder"

    const-string v1, "not ready. decodeBlock. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 71
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    iput-object v0, p1, Lme/panpf/sketch/zoom/block/Block;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getBlockExecutor()Lme/panpf/sketch/zoom/block/BlockExecutor;

    move-result-object v0

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/Block;->getKey()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lme/panpf/sketch/zoom/block/BlockExecutor;->submitDecodeBlock(ILme/panpf/sketch/zoom/block/Block;)V

    return-void
.end method

.method public getDecoder()Lme/panpf/sketch/zoom/block/ImageRegionDecoder;
    .locals 1

    .line 119
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    return-object v0
.end method

.method public initCompleted(Ljava/lang/String;Lme/panpf/sketch/zoom/block/ImageRegionDecoder;)V
    .locals 2

    const v0, 0x100002

    .line 94
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    const-string v0, "init completed. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "BlockDecoder"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    const/4 p1, 0x0

    .line 98
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initializing:Z

    .line 99
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    return-void
.end method

.method public initError(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 1

    const v0, 0x100002

    .line 103
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "BlockDecoder"

    const-string v0, "init failed. %s. %s"

    invoke-static {p2, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    const/4 p1, 0x0

    .line 107
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initializing:Z

    return-void
.end method

.method public isInitializing()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initializing:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 111
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public recycle(Ljava/lang/String;)V
    .locals 2

    const v0, 0x100002

    .line 84
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    const-string v0, "recycle. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "BlockDecoder"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 88
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    if-eqz p1, :cond_1

    .line 89
    invoke-virtual {p1}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->recycle()V

    :cond_1
    return-void
.end method

.method public setImage(Ljava/lang/String;Z)V
    .locals 2

    .line 47
    const-string v0, "setImage"

    invoke-virtual {p0, v0}, Lme/panpf/sketch/zoom/block/BlockDecoder;->clean(Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {v0}, Lme/panpf/sketch/zoom/block/ImageRegionDecoder;->recycle()V

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->decoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    .line 54
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initializing:Z

    iput-boolean v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->running:Z

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->getBlockExecutor()Lme/panpf/sketch/zoom/block/BlockExecutor;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initKeyCounter:Lme/panpf/sketch/util/KeyCounter;

    invoke-virtual {v0, p1, v1, p2}, Lme/panpf/sketch/zoom/block/BlockExecutor;->submitInit(Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;Z)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 58
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->initializing:Z

    iput-boolean p1, p0, Lme/panpf/sketch/zoom/block/BlockDecoder;->running:Z

    :goto_0
    return-void
.end method
