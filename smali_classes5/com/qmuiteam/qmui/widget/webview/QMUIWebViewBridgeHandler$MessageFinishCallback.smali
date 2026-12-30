.class public abstract Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;
.super Ljava/lang/Object;
.source "QMUIWebViewBridgeHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "MessageFinishCallback"
.end annotation


# instance fields
.field private final mCallbackId:Ljava/lang/String;

.field final synthetic this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;


# direct methods
.method public constructor <init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;->mCallbackId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract finish(Ljava/lang/Object;)V
.end method

.method public getCallbackId()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;->mCallbackId:Ljava/lang/String;

    return-object v0
.end method
