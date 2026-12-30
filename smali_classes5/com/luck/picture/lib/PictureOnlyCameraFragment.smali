.class public Lcom/luck/picture/lib/PictureOnlyCameraFragment;
.super Lcom/luck/picture/lib/basic/PictureCommonFragment;
.source "PictureOnlyCameraFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "PictureOnlyCameraFragment"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/luck/picture/lib/basic/PictureCommonFragment;-><init>()V

    return-void
.end method

.method public static newInstance()Lcom/luck/picture/lib/PictureOnlyCameraFragment;
    .locals 1

    .line 30
    new-instance v0, Lcom/luck/picture/lib/PictureOnlyCameraFragment;

    invoke-direct {v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;-><init>()V

    return-object v0
.end method


# virtual methods
.method public dispatchCameraMediaResult(Lcom/luck/picture/lib/entity/LocalMedia;)V
    .locals 1

    const/4 v0, 0x0

    .line 70
    invoke-virtual {p0, p1, v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I

    move-result p1

    if-nez p1, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->dispatchTransformResult()V

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->onKeyBackFragmentFinish()V

    :goto_0
    return-void
.end method

.method public getFragmentTag()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public getResourceId()I
    .locals 1

    .line 40
    sget v0, Lcom/luck/picture/lib/R$layout;->ps_empty:I

    return v0
.end method

.method public handlePermissionSettingResult([Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p0, v1, v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->onPermissionExplainEvent(Z[Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;

    .line 92
    invoke-interface {v0, p0, p1}, Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;->hasPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckCamera(Landroid/content/Context;)Z

    move-result p1

    .line 95
    invoke-static {}, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 97
    :cond_1
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckWriteExternalStorage(Landroid/content/Context;)Z

    move-result p1

    :goto_0
    if-eqz p1, :cond_2

    .line 101
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->openSelectedCamera()V

    goto :goto_2

    .line 103
    :cond_2
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckCamera(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 104
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/luck/picture/lib/R$string;->ps_camera:I

    invoke-virtual {p0, v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/luck/picture/lib/utils/ToastUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 106
    :cond_3
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckWriteExternalStorage(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 107
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/luck/picture/lib/R$string;->ps_jurisdiction:I

    invoke-virtual {p0, v0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/luck/picture/lib/utils/ToastUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 110
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->onKeyBackFragmentFinish()V

    .line 112
    :goto_2
    new-array p1, v1, [Ljava/lang/String;

    sput-object p1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 80
    invoke-super {p0, p1, p2, p3}, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onActivityResult(IILandroid/content/Intent;)V

    if-nez p2, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->onKeyBackFragmentFinish()V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 46
    invoke-super {p0, p1, p2}, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    if-nez p2, :cond_1

    .line 49
    invoke-static {}, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isQ()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/luck/picture/lib/PictureOnlyCameraFragment;->openSelectedCamera()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 52
    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x0

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v0, p1, p2

    .line 53
    invoke-static {}, Lcom/luck/picture/lib/permissions/PermissionChecker;->getInstance()Lcom/luck/picture/lib/permissions/PermissionChecker;

    move-result-object p2

    new-instance v0, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;

    invoke-direct {v0, p0, p1}, Lcom/luck/picture/lib/PictureOnlyCameraFragment$1;-><init>(Lcom/luck/picture/lib/PictureOnlyCameraFragment;[Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1, v0}, Lcom/luck/picture/lib/permissions/PermissionChecker;->requestPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;Lcom/luck/picture/lib/permissions/PermissionResultCallback;)V

    :cond_1
    :goto_0
    return-void
.end method
