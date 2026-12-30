.class Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;
.super Ljava/lang/Object;
.source "PictureOnlyCameraFragment.java"

# interfaces
.implements Lcom/luck/picture/lib/permissions/PermissionResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/luck/picture/lib/PictureOnlyCameraFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/luck/picture/lib/PictureOnlyCameraFragment;

.field final synthetic val$writePermissionArray:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/luck/picture/lib/PictureOnlyCameraFragment;[Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;->this$0:Lcom/luck/picture/lib/PictureOnlyCameraFragment;

    iput-object p2, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;->val$writePermissionArray:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied()V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;->this$0:Lcom/luck/picture/lib/PictureOnlyCameraFragment;

    iget-object v1, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;->val$writePermissionArray:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->handlePermissionDenied([Ljava/lang/String;)V

    return-void
.end method

.method public onGranted()V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;->this$0:Lcom/luck/picture/lib/PictureOnlyCameraFragment;

    invoke-virtual {v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->openSelectedCamera()V

    return-void
.end method
