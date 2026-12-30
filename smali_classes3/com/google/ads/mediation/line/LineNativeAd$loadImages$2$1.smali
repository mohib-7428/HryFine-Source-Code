.class final Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;
.super Ljava/lang/Object;
.source "LineNativeAd.kt"

# interfaces
.implements Lcom/five_corp/ad/FiveAdNative$LoadImageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ads/mediation/line/LineNativeAd;->loadImages(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLineNativeAd.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LineNativeAd.kt\ncom/google/ads/mediation/line/LineNativeAd$loadImages$2$1\n+ 2 BitmapDrawable.kt\nandroidx/core/graphics/drawable/BitmapDrawableKt\n*L\n1#1,334:1\n28#2:335\n*S KotlinDebug\n*F\n+ 1 LineNativeAd.kt\ncom/google/ads/mediation/line/LineNativeAd$loadImages$2$1\n*L\n167#1:335\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "image",
        "Landroid/graphics/Bitmap;",
        "onImageLoad"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ads/mediation/line/LineNativeAd;


# direct methods
.method constructor <init>(Lcom/google/ads/mediation/line/LineNativeAd;)V
    .locals 0

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onImageLoad(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 165
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {v0}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getWeakContext$p(Lcom/google/ads/mediation/line/LineNativeAd;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    .line 167
    iget-object v1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    new-instance v2, Lcom/google/ads/mediation/line/LineNativeAd$LineNativeImage;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "getResources(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 335
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    check-cast v3, Landroid/graphics/drawable/Drawable;

    .line 167
    invoke-direct {v2, v3}, Lcom/google/ads/mediation/line/LineNativeAd$LineNativeImage;-><init>(Landroid/graphics/drawable/Drawable;)V

    check-cast v2, Lcom/google/android/gms/ads/nativead/NativeAd$Image;

    invoke-virtual {v1, v2}, Lcom/google/ads/mediation/line/LineNativeAd;->setIcon(Lcom/google/android/gms/ads/nativead/NativeAd$Image;)V

    :cond_0
    return-void
.end method
