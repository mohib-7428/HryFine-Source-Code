.class Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;
.super Ljava/lang/Object;
.source "ClickPlayGifFunction.java"

# interfaces
.implements Lme/panpf/sketch/request/RedisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/ClickPlayGifFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PlayGifRedisplayListener"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/viewfun/ClickPlayGifFunction$1;)V
    .locals 0

    .line 116
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction$PlayGifRedisplayListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreCommit(Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 0

    .line 120
    new-instance p1, Lme/panpf/sketch/state/OldStateImage;

    invoke-direct {p1}, Lme/panpf/sketch/state/OldStateImage;-><init>()V

    invoke-virtual {p2, p1}, Lme/panpf/sketch/request/DisplayOptions;->setLoadingImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    const/4 p1, 0x1

    .line 121
    invoke-virtual {p2, p1}, Lme/panpf/sketch/request/DisplayOptions;->setDecodeGifImage(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-void
.end method
