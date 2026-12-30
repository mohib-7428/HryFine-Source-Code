.class final Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;
.super Ljava/lang/Object;
.source "CallbackHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/CallbackHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InitResult"
.end annotation


# instance fields
.field public imageRegionDecoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

.field public imageUrl:Ljava/lang/String;

.field public keyCounter:Lme/panpf/sketch/util/KeyCounter;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/zoom/block/ImageRegionDecoder;Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;)V
    .locals 0

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->imageRegionDecoder:Lme/panpf/sketch/zoom/block/ImageRegionDecoder;

    .line 223
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->imageUrl:Ljava/lang/String;

    .line 224
    iput-object p3, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitResult;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    return-void
.end method
