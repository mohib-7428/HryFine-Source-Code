.class final Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;
.super Ljava/lang/Object;
.source "FreeZxingView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/view/FreeZxingView;->parseBitmap(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $bitmap:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lcom/ailiwean/core/view/FreeZxingView;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/view/FreeZxingView;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    iput-object p2, p0, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;->$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 305
    iget-object v0, p0, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;->this$0:Lcom/ailiwean/core/view/FreeZxingView;

    sget-object v1, Lcom/ailiwean/core/helper/ImgparseHelper;->INSTANCE:Lcom/ailiwean/core/helper/ImgparseHelper;

    iget-object v2, p0, Lcom/ailiwean/core/view/FreeZxingView$parseBitmap$1;->$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Lcom/ailiwean/core/helper/ImgparseHelper;->parseBitmap(Landroid/graphics/Bitmap;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ailiwean/core/view/FreeZxingView;->access$onParseResult(Lcom/ailiwean/core/view/FreeZxingView;Lcom/ailiwean/core/zxing/core/Result;)V

    return-void
.end method
