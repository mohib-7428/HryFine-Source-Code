.class public Lcom/tencent/cos/xml/model/tag/CallbackResult;
.super Ljava/lang/Object;
.source "CallbackResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/CallbackResult$Error;
    }
.end annotation


# instance fields
.field public callbackBody:Ljava/lang/String;

.field public callbackBodyNotBase64:Z

.field public error:Lcom/tencent/cos/xml/model/tag/CallbackResult$Error;

.field public status:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallbackBody()Ljava/lang/String;
    .locals 1

    .line 36
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/tag/CallbackResult;->callbackBodyNotBase64:Z

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/CallbackResult;->callbackBody:Ljava/lang/String;

    return-object v0

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/CallbackResult;->callbackBody:Ljava/lang/String;

    invoke-static {v0}, Lcom/tencent/cos/xml/utils/DigestUtils;->decodeBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
