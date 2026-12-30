.class public Lme/panpf/sketch/decode/ResizeCalculator$Mapping;
.super Ljava/lang/Object;
.source "ResizeCalculator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/decode/ResizeCalculator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mapping"
.end annotation


# instance fields
.field public destRect:Landroid/graphics/Rect;

.field public imageHeight:I

.field public imageWidth:I

.field public srcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
