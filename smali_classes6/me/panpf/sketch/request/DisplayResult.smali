.class public Lme/panpf/sketch/request/DisplayResult;
.super Ljava/lang/Object;
.source "DisplayResult.java"


# instance fields
.field private drawable:Landroid/graphics/drawable/Drawable;

.field private imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

.field private imageFrom:Lme/panpf/sketch/request/ImageFrom;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayResult;->drawable:Landroid/graphics/drawable/Drawable;

    .line 30
    iput-object p2, p0, Lme/panpf/sketch/request/DisplayResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    .line 31
    iput-object p3, p0, Lme/panpf/sketch/request/DisplayResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-void
.end method


# virtual methods
.method public getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 35
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayResult;->drawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;
    .locals 1

    .line 43
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayResult;->imageAttrs:Lme/panpf/sketch/decode/ImageAttrs;

    return-object v0
.end method

.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 39
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayResult;->imageFrom:Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method
