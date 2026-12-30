.class public Lcom/ys/module/utils/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadHead(Ljava/lang/String;Lme/panpf/sketch/SketchImageView;I)V
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadHead path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ys/module/log/LogUtils;->i(Ljava/lang/String;)V

    .line 30
    invoke-virtual {p1}, Lme/panpf/sketch/SketchImageView;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-static {}, Lme/panpf/sketch/process/CircleImageProcessor;->getInstance()Lme/panpf/sketch/process/CircleImageProcessor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayOptions;

    .line 31
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 32
    invoke-virtual {p1, p2}, Lme/panpf/sketch/SketchImageView;->displayResourceImage(I)Lme/panpf/sketch/request/DisplayRequest;

    return-void

    .line 35
    :cond_0
    new-instance v0, Lcom/ys/module/utils/ImageUtils$1;

    invoke-direct {v0, p1, p2}, Lcom/ys/module/utils/ImageUtils$1;-><init>(Lme/panpf/sketch/SketchImageView;I)V

    invoke-virtual {p1, v0}, Lme/panpf/sketch/SketchImageView;->setDisplayListener(Lme/panpf/sketch/request/DisplayListener;)V

    .line 57
    invoke-virtual {p1, p0}, Lme/panpf/sketch/SketchImageView;->displayImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;

    return-void
.end method
