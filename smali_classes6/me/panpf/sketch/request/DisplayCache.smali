.class public Lme/panpf/sketch/request/DisplayCache;
.super Ljava/lang/Object;
.source "DisplayCache.java"


# instance fields
.field public options:Lme/panpf/sketch/request/DisplayOptions;

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lme/panpf/sketch/request/DisplayOptions;

    invoke-direct {v0}, Lme/panpf/sketch/request/DisplayOptions;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    return-void
.end method
