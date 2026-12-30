.class final Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;
.super Ljava/lang/Object;
.source "CallbackHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/CallbackHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InitErrorResult"
.end annotation


# instance fields
.field public exception:Ljava/lang/Exception;

.field public imageUrl:Ljava/lang/String;

.field public keyCounter:Lme/panpf/sketch/util/KeyCounter;


# direct methods
.method public constructor <init>(Ljava/lang/Exception;Ljava/lang/String;Lme/panpf/sketch/util/KeyCounter;)V
    .locals 0

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->exception:Ljava/lang/Exception;

    .line 235
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->imageUrl:Ljava/lang/String;

    .line 236
    iput-object p3, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$InitErrorResult;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    return-void
.end method
