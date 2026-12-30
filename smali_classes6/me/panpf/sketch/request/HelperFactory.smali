.class public Lme/panpf/sketch/request/HelperFactory;
.super Ljava/lang/Object;
.source "HelperFactory.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "HelperFactory"


# instance fields
.field private cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDisplayHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 41
    iget-object v0, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Lme/panpf/sketch/request/DisplayHelper;

    invoke-direct {v0}, Lme/panpf/sketch/request/DisplayHelper;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    .line 45
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    const/4 v1, 0x0

    .line 46
    iput-object v1, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    .line 47
    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/request/DisplayHelper;->init(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    return-object v0
.end method

.method public getDownloadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/DownloadListener;)Lme/panpf/sketch/request/DownloadHelper;
    .locals 1

    .line 33
    new-instance v0, Lme/panpf/sketch/request/DownloadHelper;

    invoke-direct {v0, p1, p2, p3}, Lme/panpf/sketch/request/DownloadHelper;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/DownloadListener;)V

    return-object v0
.end method

.method public getLoadHelper(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)Lme/panpf/sketch/request/LoadHelper;
    .locals 1

    .line 37
    new-instance v0, Lme/panpf/sketch/request/LoadHelper;

    invoke-direct {v0, p1, p2, p3}, Lme/panpf/sketch/request/LoadHelper;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/request/LoadListener;)V

    return-object v0
.end method

.method public recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V
    .locals 1

    .line 55
    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->reset()V

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    if-nez v0, :cond_0

    .line 57
    iput-object p1, p0, Lme/panpf/sketch/request/HelperFactory;->cacheDisplayHelper:Lme/panpf/sketch/request/DisplayHelper;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 64
    const-string v0, "HelperFactory"

    return-object v0
.end method
