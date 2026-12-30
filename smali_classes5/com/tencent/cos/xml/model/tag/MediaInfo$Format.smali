.class public Lcom/tencent/cos/xml/model/tag/MediaInfo$Format;
.super Ljava/lang/Object;
.source "MediaInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/MediaInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Format"
.end annotation


# instance fields
.field public bitrate:F

.field public duration:F

.field public formatLongName:Ljava/lang/String;

.field public formatName:Ljava/lang/String;

.field public numProgram:I

.field public numStream:I

.field public size:F

.field public startTime:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
