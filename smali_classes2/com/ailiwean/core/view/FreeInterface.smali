.class public interface abstract Lcom/ailiwean/core/view/FreeInterface;
.super Ljava/lang/Object;
.source "FreeInterface.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\n\u0010\u0002\u001a\u0004\u0018\u00010\u0003H&J\n\u0010\u0004\u001a\u0004\u0018\u00010\u0005H&J\n\u0010\u0006\u001a\u0004\u0018\u00010\u0007H&J\n\u0010\u0008\u001a\u0004\u0018\u00010\tH&\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ailiwean/core/view/FreeInterface;",
        "",
        "provideLightView",
        "Lcom/ailiwean/core/view/ScanLightViewCallBack;",
        "provideLocView",
        "Lcom/ailiwean/core/view/ScanLocViewCallBack;",
        "provideParseRectView",
        "Landroid/view/View;",
        "provideScanBarView",
        "Lcom/ailiwean/core/view/ScanBarCallBack;",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# virtual methods
.method public abstract provideLightView()Lcom/ailiwean/core/view/ScanLightViewCallBack;
.end method

.method public abstract provideLocView()Lcom/ailiwean/core/view/ScanLocViewCallBack;
.end method

.method public abstract provideParseRectView()Landroid/view/View;
.end method

.method public abstract provideScanBarView()Lcom/ailiwean/core/view/ScanBarCallBack;
.end method
