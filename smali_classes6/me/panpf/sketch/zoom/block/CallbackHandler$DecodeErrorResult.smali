.class final Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;
.super Ljava/lang/Object;
.source "CallbackHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/CallbackHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DecodeErrorResult"
.end annotation


# instance fields
.field public block:Lme/panpf/sketch/zoom/block/Block;

.field public exception:Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
    .locals 0

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;->block:Lme/panpf/sketch/zoom/block/Block;

    .line 212
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeErrorResult;->exception:Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;

    return-void
.end method
