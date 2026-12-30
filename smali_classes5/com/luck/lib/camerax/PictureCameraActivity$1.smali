.class Lcom/luck/lib/camerax/PictureCameraActivity$1;
.super Ljava/lang/Object;
.source "PictureCameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/luck/lib/camerax/PictureCameraActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/luck/lib/camerax/PictureCameraActivity;


# direct methods
.method constructor <init>(Lcom/luck/lib/camerax/PictureCameraActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity$1;->this$0:Lcom/luck/lib/camerax/PictureCameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity$1;->this$0:Lcom/luck/lib/camerax/PictureCameraActivity;

    invoke-static {v0}, Lcom/luck/lib/camerax/PictureCameraActivity;->access$000(Lcom/luck/lib/camerax/PictureCameraActivity;)Lcom/luck/lib/camerax/CustomCameraView;

    move-result-object v0

    iget-object v1, p0, Lcom/luck/lib/camerax/PictureCameraActivity$1;->this$0:Lcom/luck/lib/camerax/PictureCameraActivity;

    invoke-virtual {v1}, Lcom/luck/lib/camerax/PictureCameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/luck/lib/camerax/CustomCameraView;->setCameraConfig(Landroid/content/Intent;)V

    return-void
.end method
