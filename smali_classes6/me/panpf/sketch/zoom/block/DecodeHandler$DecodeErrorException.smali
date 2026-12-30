.class public Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;
.super Ljava/lang/Exception;
.source "DecodeHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/DecodeHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DecodeErrorException"
.end annotation


# static fields
.field public static final CAUSE_AFTER_KEY_EXPIRED:I = 0x44f

.field public static final CAUSE_BEFORE_KEY_EXPIRED:I = 0x44e

.field public static final CAUSE_BITMAP_NULL:I = 0x44d

.field public static final CAUSE_BITMAP_RECYCLED:I = 0x44c

.field public static final CAUSE_CALLBACK_KEY_EXPIRED:I = 0x450

.field public static final CAUSE_DECODER_NULL_OR_NOT_READY:I = 0x452

.field public static final CAUSE_DECODE_PARAM_EMPTY:I = 0x451

.field public static final CAUSE_ROTATE_BITMAP_RECYCLED:I = 0x453


# instance fields
.field private cause:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 206
    iput p1, p0, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;->cause:I

    return-void
.end method


# virtual methods
.method public getCauseMessage()Ljava/lang/String;
    .locals 2

    .line 214
    iget v0, p0, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;->cause:I

    const/16 v1, 0x44c

    if-ne v0, v1, :cond_0

    .line 215
    const-string v0, "bitmap is recycled"

    return-object v0

    :cond_0
    const/16 v1, 0x44d

    if-ne v0, v1, :cond_1

    .line 217
    const-string v0, "bitmap is null or recycled"

    return-object v0

    :cond_1
    const/16 v1, 0x44e

    if-ne v0, v1, :cond_2

    .line 219
    const-string v0, "key expired before decode"

    return-object v0

    :cond_2
    const/16 v1, 0x44f

    if-ne v0, v1, :cond_3

    .line 221
    const-string v0, "key expired after decode"

    return-object v0

    :cond_3
    const/16 v1, 0x450

    if-ne v0, v1, :cond_4

    .line 223
    const-string v0, "key expired before callback"

    return-object v0

    :cond_4
    const/16 v1, 0x451

    if-ne v0, v1, :cond_5

    .line 225
    const-string v0, "decode param is empty"

    return-object v0

    :cond_5
    const/16 v1, 0x452

    if-ne v0, v1, :cond_6

    .line 227
    const-string v0, "decoder is null or not ready"

    return-object v0

    :cond_6
    const/16 v1, 0x453

    if-ne v0, v1, :cond_7

    .line 229
    const-string v0, "rotate result bitmap is recycled"

    return-object v0

    .line 231
    :cond_7
    const-string v0, "unknown"

    return-object v0
.end method

.method public getErrorCause()I
    .locals 1

    .line 210
    iget v0, p0, Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;->cause:I

    return v0
.end method
