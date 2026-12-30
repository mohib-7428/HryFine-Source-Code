.class Lcom/ys/module/utils/ImageUtils$1;
.super Ljava/lang/Object;
.source "ImageUtils.java"

# interfaces
.implements Lme/panpf/sketch/request/DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/utils/ImageUtils;->loadHead(Ljava/lang/String;Lme/panpf/sketch/SketchImageView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$defHead:I

.field final synthetic val$headImg:Lme/panpf/sketch/SketchImageView;


# direct methods
.method constructor <init>(Lme/panpf/sketch/SketchImageView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/ys/module/utils/ImageUtils$1;->val$headImg:Lme/panpf/sketch/SketchImageView;

    iput p2, p0, Lcom/ys/module/utils/ImageUtils$1;->val$defHead:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(Lme/panpf/sketch/request/CancelCause;)V
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadHead onCanceled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lme/panpf/sketch/request/CancelCause;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V
    .locals 0

    .line 43
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "loadHead onCompleted: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadHead onError: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lme/panpf/sketch/request/ErrorCause;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    .line 49
    iget-object p1, p0, Lcom/ys/module/utils/ImageUtils$1;->val$headImg:Lme/panpf/sketch/SketchImageView;

    iget v0, p0, Lcom/ys/module/utils/ImageUtils$1;->val$defHead:I

    invoke-virtual {p1, v0}, Lme/panpf/sketch/SketchImageView;->displayResourceImage(I)Lme/panpf/sketch/request/DisplayRequest;

    return-void
.end method

.method public onStarted()V
    .locals 0

    return-void
.end method
