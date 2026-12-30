.class public Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlResult;
.super Lcom/tencent/cos/xml/model/object/GetObjectResult;
.source "PreviewDocumentInHtmlResult.java"


# instance fields
.field private final previewFilePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/object/GetObjectResult;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlResult;->previewFilePath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPreviewFilePath()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/PreviewDocumentInHtmlResult;->previewFilePath:Ljava/lang/String;

    return-object v0
.end method
