.class public Lcom/ironsource/h8;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/ironsource/k8;


# direct methods
.method constructor <init>(Lcom/ironsource/k8;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/h8;->a:Lcom/ironsource/k8;

    return-void
.end method


# virtual methods
.method public receiveMessageFromExternal(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/h8;->a:Lcom/ironsource/k8;

    invoke-virtual {v0, p1}, Lcom/ironsource/k8;->handleMessageFromAd(Ljava/lang/String;)V

    return-void
.end method
