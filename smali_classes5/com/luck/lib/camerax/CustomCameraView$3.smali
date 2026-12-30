.class Lcom/luck/lib/camerax/CustomCameraView$3;
.super Ljava/lang/Object;
.source "CustomCameraView.java"

# interfaces
.implements Lcom/luck/lib/camerax/listener/CaptureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/luck/lib/camerax/CustomCameraView;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/luck/lib/camerax/CustomCameraView;


# direct methods
.method constructor <init>(Lcom/luck/lib/camerax/CustomCameraView;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeTime(J)V
    .locals 6

    .line 354
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$2300(Lcom/luck/lib/camerax/CustomCameraView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 355
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 356
    invoke-virtual {v1, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 357
    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 358
    invoke-virtual {v5, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide p1

    invoke-virtual {v4, p1, p2}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p1

    sub-long/2addr v2, p1

    .line 357
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 355
    const-string p2, "%02d:%02d"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 359
    iget-object p2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p2}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 360
    iget-object p2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p2}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    :cond_0
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string p2, "00:00"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 363
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public recordEnd(J)V
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0, p1, p2}, Lcom/luck/lib/camerax/CustomCameraView;->access$2602(Lcom/luck/lib/camerax/CustomCameraView;J)J

    .line 387
    :try_start_0
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$2100(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/VideoCapture;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/camera/core/VideoCapture;->stopRecording()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 389
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public recordError()V
    .locals 4

    .line 400
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$2000(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/listener/CameraListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$2000(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/listener/CameraListener;

    move-result-object v0

    const-string v1, "An unknown error"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0, v3, v1, v2}, Lcom/luck/lib/camerax/listener/CameraListener;->onError(ILjava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public recordShort(J)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0, p1, p2}, Lcom/luck/lib/camerax/CustomCameraView;->access$2602(Lcom/luck/lib/camerax/CustomCameraView;J)J

    .line 371
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$800(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 372
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$900(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 373
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 374
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$700(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/widget/CaptureLayout;

    move-result-object p1

    invoke-virtual {p1}, Lcom/luck/lib/camerax/widget/CaptureLayout;->resetCaptureLayout()V

    .line 375
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$700(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/widget/CaptureLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {p2}, Lcom/luck/lib/camerax/CustomCameraView;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/luck/lib/camerax/R$string;->picture_recording_time_is_short:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/luck/lib/camerax/widget/CaptureLayout;->setTextWithAnimation(Ljava/lang/String;)V

    .line 377
    :try_start_0
    iget-object p1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {p1}, Lcom/luck/lib/camerax/CustomCameraView;->access$2100(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/VideoCapture;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/camera/core/VideoCapture;->stopRecording()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 379
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public recordStart()V
    .locals 5

    .line 302
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$400(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/lifecycle/ProcessCameraProvider;

    move-result-object v0

    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$2100(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/VideoCapture;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->isBound(Landroidx/camera/core/UseCase;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 303
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$2200(Lcom/luck/lib/camerax/CustomCameraView;)V

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$602(Lcom/luck/lib/camerax/CustomCameraView;I)I

    .line 306
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$800(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 307
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$900(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 308
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$2300(Lcom/luck/lib/camerax/CustomCameraView;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 311
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$1200(Lcom/luck/lib/camerax/CustomCameraView;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 312
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0}, Lcom/luck/lib/camerax/CustomCameraView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/luck/lib/camerax/utils/FileUtils;->createTempFile(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0

    goto :goto_1

    .line 314
    :cond_2
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0}, Lcom/luck/lib/camerax/CustomCameraView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    .line 315
    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$1300(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v2}, Lcom/luck/lib/camerax/CustomCameraView;->access$2400(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1500(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    .line 314
    invoke-static {v0, v4, v1, v2, v3}, Lcom/luck/lib/camerax/utils/FileUtils;->createCameraFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 317
    :goto_1
    new-instance v1, Landroidx/camera/core/VideoCapture$OutputFileOptions$Builder;

    invoke-direct {v1, v0}, Landroidx/camera/core/VideoCapture$OutputFileOptions$Builder;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroidx/camera/core/VideoCapture$OutputFileOptions$Builder;->build()Landroidx/camera/core/VideoCapture$OutputFileOptions;

    move-result-object v0

    .line 318
    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$2100(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/VideoCapture;

    move-result-object v1

    iget-object v2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v2}, Lcom/luck/lib/camerax/CustomCameraView;->access$1600(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/luck/lib/camerax/CustomCameraView$3$1;

    invoke-direct {v3, p0}, Lcom/luck/lib/camerax/CustomCameraView$3$1;-><init>(Lcom/luck/lib/camerax/CustomCameraView$3;)V

    invoke-virtual {v1, v0, v2, v3}, Landroidx/camera/core/VideoCapture;->startRecording(Landroidx/camera/core/VideoCapture$OutputFileOptions;Ljava/util/concurrent/Executor;Landroidx/camera/core/VideoCapture$OnVideoSavedCallback;)V

    return-void
.end method

.method public recordZoom(F)V
    .locals 0

    return-void
.end method

.method public takePictures()V
    .locals 11

    .line 275
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$400(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/lifecycle/ProcessCameraProvider;

    move-result-object v0

    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$300(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/ImageCapture;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->isBound(Landroidx/camera/core/UseCase;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 276
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$500(Lcom/luck/lib/camerax/CustomCameraView;)V

    .line 278
    :cond_0
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$602(Lcom/luck/lib/camerax/CustomCameraView;I)I

    .line 279
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$700(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/widget/CaptureLayout;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/luck/lib/camerax/widget/CaptureLayout;->setButtonCaptureEnabled(Z)V

    .line 280
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$800(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 281
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$900(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 282
    iget-object v0, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v0}, Lcom/luck/lib/camerax/CustomCameraView;->access$1000(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 283
    new-instance v0, Landroidx/camera/core/ImageCapture$Metadata;

    invoke-direct {v0}, Landroidx/camera/core/ImageCapture$Metadata;-><init>()V

    .line 284
    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1100(Lcom/luck/lib/camerax/CustomCameraView;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/camera/core/ImageCapture$Metadata;->setReversedHorizontal(Z)V

    .line 287
    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1200(Lcom/luck/lib/camerax/CustomCameraView;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 288
    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v1}, Lcom/luck/lib/camerax/CustomCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/luck/lib/camerax/utils/FileUtils;->createTempFile(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v1

    goto :goto_0

    .line 290
    :cond_1
    iget-object v2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v2}, Lcom/luck/lib/camerax/CustomCameraView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    .line 291
    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1300(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v4}, Lcom/luck/lib/camerax/CustomCameraView;->access$1400(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v5}, Lcom/luck/lib/camerax/CustomCameraView;->access$1500(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/lang/String;

    move-result-object v5

    .line 290
    invoke-static {v2, v1, v3, v4, v5}, Lcom/luck/lib/camerax/utils/FileUtils;->createCameraFile(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 293
    :goto_0
    new-instance v2, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;

    invoke-direct {v2, v1}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;-><init>(Ljava/io/File;)V

    .line 294
    invoke-virtual {v2, v0}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;->setMetadata(Landroidx/camera/core/ImageCapture$Metadata;)Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;->build()Landroidx/camera/core/ImageCapture$OutputFileOptions;

    move-result-object v0

    .line 295
    iget-object v1, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v1}, Lcom/luck/lib/camerax/CustomCameraView;->access$300(Lcom/luck/lib/camerax/CustomCameraView;)Landroidx/camera/core/ImageCapture;

    move-result-object v1

    iget-object v2, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v2}, Lcom/luck/lib/camerax/CustomCameraView;->access$1600(Lcom/luck/lib/camerax/CustomCameraView;)Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v10, Lcom/luck/lib/camerax/CustomCameraView$MyImageResultCallback;

    iget-object v4, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    .line 296
    invoke-static {v4}, Lcom/luck/lib/camerax/CustomCameraView;->access$1700(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/widget/ImageView;

    move-result-object v5

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1800(Lcom/luck/lib/camerax/CustomCameraView;)Landroid/view/View;

    move-result-object v6

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    .line 297
    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$700(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/widget/CaptureLayout;

    move-result-object v7

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$1900(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/listener/ImageCallbackListener;

    move-result-object v8

    iget-object v3, p0, Lcom/luck/lib/camerax/CustomCameraView$3;->this$0:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-static {v3}, Lcom/luck/lib/camerax/CustomCameraView;->access$2000(Lcom/luck/lib/camerax/CustomCameraView;)Lcom/luck/lib/camerax/listener/CameraListener;

    move-result-object v9

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Lcom/luck/lib/camerax/CustomCameraView$MyImageResultCallback;-><init>(Lcom/luck/lib/camerax/CustomCameraView;Landroid/widget/ImageView;Landroid/view/View;Lcom/luck/lib/camerax/widget/CaptureLayout;Lcom/luck/lib/camerax/listener/ImageCallbackListener;Lcom/luck/lib/camerax/listener/CameraListener;)V

    .line 295
    invoke-virtual {v1, v0, v2, v10}, Landroidx/camera/core/ImageCapture;->takePicture(Landroidx/camera/core/ImageCapture$OutputFileOptions;Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageCapture$OnImageSavedCallback;)V

    return-void
.end method
