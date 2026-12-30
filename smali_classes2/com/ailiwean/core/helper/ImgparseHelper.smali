.class public final Lcom/ailiwean/core/helper/ImgparseHelper;
.super Ljava/lang/Object;
.source "ImgparseHelper.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nImgparseHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ImgparseHelper.kt\ncom/ailiwean/core/helper/ImgparseHelper\n*L\n1#1,59:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006J\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ailiwean/core/helper/ImgparseHelper;",
        "",
        "()V",
        "parseBitmap",
        "Lcom/ailiwean/core/zxing/core/Result;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "parseFile",
        "filePath",
        "",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/ailiwean/core/helper/ImgparseHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lcom/ailiwean/core/helper/ImgparseHelper;

    invoke-direct {v0}, Lcom/ailiwean/core/helper/ImgparseHelper;-><init>()V

    sput-object v0, Lcom/ailiwean/core/helper/ImgparseHelper;->INSTANCE:Lcom/ailiwean/core/helper/ImgparseHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parseBitmap(Landroid/graphics/Bitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 52
    :cond_0
    new-instance v0, Lcom/ailiwean/core/zxing/BitmapLuminanceSource;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/BitmapLuminanceSource;-><init>(Landroid/graphics/Bitmap;)V

    .line 53
    invoke-static {}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->getInstance()Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    move-result-object p1

    .line 54
    new-instance v1, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    new-instance v2, Lcom/ailiwean/core/zxing/core/common/GlobalHistogramBinarizer;

    check-cast v0, Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-direct {v2, v0}, Lcom/ailiwean/core/zxing/core/common/GlobalHistogramBinarizer;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    check-cast v2, Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-direct {v1, v2}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    invoke-virtual {p1, v1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 55
    :cond_1
    invoke-static {}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->getInstance()Lcom/ailiwean/core/zxing/CustomMultiFormatReader;

    move-result-object p1

    .line 56
    new-instance v1, Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    new-instance v2, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;

    invoke-direct {v2, v0}, Lcom/ailiwean/core/zxing/core/common/HybridBinarizer;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    check-cast v2, Lcom/ailiwean/core/zxing/core/Binarizer;

    invoke-direct {v1, v2}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;-><init>(Lcom/ailiwean/core/zxing/core/Binarizer;)V

    invoke-virtual {p1, v1}, Lcom/ailiwean/core/zxing/CustomMultiFormatReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final parseFile(Ljava/lang/String;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 4

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 28
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 30
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v0, v2, :cond_2

    .line 31
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {v0}, Lcom/ailiwean/core/Utils;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 32
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 33
    sget-object v3, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {v3, v0, p1}, Lcom/ailiwean/core/Utils;->getMediaUriFromPath(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 35
    sget-object v0, Lcom/ailiwean/core/helper/ImgparseHelper$parseFile$bitmap$1$2$1;->INSTANCE:Lcom/ailiwean/core/helper/ImgparseHelper$parseFile$bitmap$1$2$1;

    check-cast v0, Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v1

    goto :goto_0

    .line 42
    :cond_2
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x2

    .line 43
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 42
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    .line 46
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/helper/ImgparseHelper;->parseBitmap(Landroid/graphics/Bitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v1
.end method
