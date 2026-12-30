.class public Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;
.super Ljava/lang/Object;
.source "InitHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/InitHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Wrapper"
.end annotation


# instance fields
.field public correctImageOrientationDisabled:Z

.field public imageUri:Ljava/lang/String;

.field public keyCounter:Lme/panpf/sketch/util/KeyCounter;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLme/panpf/sketch/util/KeyCounter;)V
    .locals 0

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->imageUri:Ljava/lang/String;

    .line 121
    iput-boolean p2, p0, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->correctImageOrientationDisabled:Z

    .line 122
    iput-object p3, p0, Lme/panpf/sketch/zoom/block/InitHandler$Wrapper;->keyCounter:Lme/panpf/sketch/util/KeyCounter;

    return-void
.end method
