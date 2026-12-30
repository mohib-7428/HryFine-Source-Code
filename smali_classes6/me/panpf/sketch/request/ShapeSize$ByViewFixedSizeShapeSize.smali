.class Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;
.super Lme/panpf/sketch/request/ShapeSize;
.source "ShapeSize.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/ShapeSize;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ByViewFixedSizeShapeSize"
.end annotation


# static fields
.field static final INSTANCE:Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 99
    new-instance v0, Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;

    invoke-direct {v0}, Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;-><init>()V

    sput-object v0, Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;->INSTANCE:Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 98
    invoke-direct {p0, v0}, Lme/panpf/sketch/request/ShapeSize;-><init>(Lme/panpf/sketch/request/ShapeSize$1;)V

    return-void
.end method
