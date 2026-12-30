.class final Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;
.super Ljava/lang/Object;
.source "CallbackHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/CallbackHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DecodeResult"
.end annotation


# instance fields
.field public bitmap:Landroid/graphics/Bitmap;

.field public block:Lme/panpf/sketch/zoom/block/Block;

.field public useTime:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Lme/panpf/sketch/zoom/block/Block;I)V
    .locals 0

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->bitmap:Landroid/graphics/Bitmap;

    .line 201
    iput-object p2, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->block:Lme/panpf/sketch/zoom/block/Block;

    .line 202
    iput p3, p0, Lme/panpf/sketch/zoom/block/CallbackHandler$DecodeResult;->useTime:I

    return-void
.end method
