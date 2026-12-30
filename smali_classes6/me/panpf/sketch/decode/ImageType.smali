.class public final enum Lme/panpf/sketch/decode/ImageType;
.super Ljava/lang/Enum;
.source "ImageType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/decode/ImageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/decode/ImageType;

.field public static final enum BMP:Lme/panpf/sketch/decode/ImageType;

.field public static final enum GIF:Lme/panpf/sketch/decode/ImageType;

.field public static final enum JPEG:Lme/panpf/sketch/decode/ImageType;

.field public static final enum PNG:Lme/panpf/sketch/decode/ImageType;

.field public static final enum WEBP:Lme/panpf/sketch/decode/ImageType;


# instance fields
.field bestConfig:Landroid/graphics/Bitmap$Config;

.field lowQualityConfig:Landroid/graphics/Bitmap$Config;

.field mimeType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    .line 28
    new-instance v6, Lme/panpf/sketch/decode/ImageType;

    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const-string v1, "JPEG"

    const/4 v2, 0x0

    const-string v3, "image/jpeg"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lme/panpf/sketch/decode/ImageType;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V

    sput-object v6, Lme/panpf/sketch/decode/ImageType;->JPEG:Lme/panpf/sketch/decode/ImageType;

    .line 29
    new-instance v0, Lme/panpf/sketch/decode/ImageType;

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isDisabledARGB4444()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    :goto_0
    move-object v12, v1

    const-string v8, "PNG"

    const/4 v9, 0x1

    const-string v10, "image/png"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lme/panpf/sketch/decode/ImageType;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V

    sput-object v0, Lme/panpf/sketch/decode/ImageType;->PNG:Lme/panpf/sketch/decode/ImageType;

    .line 30
    new-instance v1, Lme/panpf/sketch/decode/ImageType;

    sget-object v17, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isDisabledARGB4444()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_1

    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    :goto_1
    move-object/from16 v18, v2

    const-string v14, "WEBP"

    const/4 v15, 0x2

    const-string v16, "image/webp"

    move-object v13, v1

    invoke-direct/range {v13 .. v18}, Lme/panpf/sketch/decode/ImageType;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V

    sput-object v1, Lme/panpf/sketch/decode/ImageType;->WEBP:Lme/panpf/sketch/decode/ImageType;

    .line 31
    new-instance v2, Lme/panpf/sketch/decode/ImageType;

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isDisabledARGB4444()Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_2

    :cond_2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    :goto_2
    move-object v12, v3

    const-string v8, "GIF"

    const/4 v9, 0x3

    const-string v10, "image/gif"

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Lme/panpf/sketch/decode/ImageType;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V

    sput-object v2, Lme/panpf/sketch/decode/ImageType;->GIF:Lme/panpf/sketch/decode/ImageType;

    .line 32
    new-instance v3, Lme/panpf/sketch/decode/ImageType;

    sget-object v17, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    sget-object v18, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const-string v14, "BMP"

    const/4 v15, 0x4

    const-string v16, "image/bmp"

    move-object v13, v3

    invoke-direct/range {v13 .. v18}, Lme/panpf/sketch/decode/ImageType;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V

    sput-object v3, Lme/panpf/sketch/decode/ImageType;->BMP:Lme/panpf/sketch/decode/ImageType;

    .line 27
    filled-new-array {v6, v0, v1, v2, v3}, [Lme/panpf/sketch/decode/ImageType;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/decode/ImageType;->$VALUES:[Lme/panpf/sketch/decode/ImageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Landroid/graphics/Bitmap$Config;Landroid/graphics/Bitmap$Config;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap$Config;",
            "Landroid/graphics/Bitmap$Config;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput-object p3, p0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lme/panpf/sketch/decode/ImageType;->bestConfig:Landroid/graphics/Bitmap$Config;

    .line 41
    iput-object p5, p0, Lme/panpf/sketch/decode/ImageType;->lowQualityConfig:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;
    .locals 1

    .line 27
    const-class v0, Lme/panpf/sketch/decode/ImageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/decode/ImageType;

    return-object p0
.end method

.method public static valueOfMimeType(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;
    .locals 2

    .line 45
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->JPEG:Lme/panpf/sketch/decode/ImageType;

    iget-object v1, v0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 47
    :cond_0
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->PNG:Lme/panpf/sketch/decode/ImageType;

    iget-object v1, v0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 49
    :cond_1
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->WEBP:Lme/panpf/sketch/decode/ImageType;

    iget-object v1, v0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    .line 51
    :cond_2
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->GIF:Lme/panpf/sketch/decode/ImageType;

    iget-object v1, v0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 53
    :cond_3
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->BMP:Lme/panpf/sketch/decode/ImageType;

    iget-object v1, v0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    return-object v0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/decode/ImageType;
    .locals 1

    .line 27
    sget-object v0, Lme/panpf/sketch/decode/ImageType;->$VALUES:[Lme/panpf/sketch/decode/ImageType;

    invoke-virtual {v0}, [Lme/panpf/sketch/decode/ImageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/decode/ImageType;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/String;)Z
    .locals 1

    .line 82
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getConfig(Z)Landroid/graphics/Bitmap$Config;
    .locals 0

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Lme/panpf/sketch/decode/ImageType;->lowQualityConfig:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/decode/ImageType;->bestConfig:Landroid/graphics/Bitmap$Config;

    :goto_0
    return-object p1
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageType;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public setBestConfig(Landroid/graphics/Bitmap$Config;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lme/panpf/sketch/decode/ImageType;->bestConfig:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public setLowQualityConfig(Landroid/graphics/Bitmap$Config;)V
    .locals 1

    .line 75
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isDisabledARGB4444()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 78
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/decode/ImageType;->lowQualityConfig:Landroid/graphics/Bitmap$Config;

    return-void
.end method
