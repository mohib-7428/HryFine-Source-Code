.class public Lcom/luck/lib/camerax/PictureCameraActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "PictureCameraActivity.java"

# interfaces
.implements Lcom/luck/lib/camerax/listener/IObtainCameraView;


# instance fields
.field private mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

.field private mPermissionResultCallback:Lcom/luck/lib/camerax/permissions/PermissionResultCallback;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/luck/lib/camerax/PictureCameraActivity;)Lcom/luck/lib/camerax/CustomCameraView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/luck/lib/camerax/PictureCameraActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->handleCameraSuccess()V

    return-void
.end method

.method static synthetic access$200(Lcom/luck/lib/camerax/PictureCameraActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->handleCameraCancel()V

    return-void
.end method

.method private handleCameraCancel()V
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, v0}, Lcom/luck/lib/camerax/PictureCameraActivity;->setResult(I)V

    .line 110
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->onBackPressed()V

    return-void
.end method

.method private handleCameraSuccess()V
    .locals 3

    .line 101
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "output"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 102
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 103
    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 104
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/luck/lib/camerax/PictureCameraActivity;->setResult(ILandroid/content/Intent;)V

    .line 105
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->onBackPressed()V

    return-void
.end method


# virtual methods
.method public getCustomCameraView()Landroid/view/ViewGroup;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 139
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 140
    sget-object p2, Lcom/luck/lib/camerax/CustomCameraConfig;->explainListener:Lcom/luck/lib/camerax/listener/OnSimpleXPermissionDescriptionListener;

    if-eqz p2, :cond_0

    .line 141
    sget-object p2, Lcom/luck/lib/camerax/CustomCameraConfig;->explainListener:Lcom/luck/lib/camerax/listener/OnSimpleXPermissionDescriptionListener;

    iget-object p3, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-interface {p2, p3}, Lcom/luck/lib/camerax/listener/OnSimpleXPermissionDescriptionListener;->onDismiss(Landroid/view/ViewGroup;)V

    :cond_0
    const/16 p2, 0x44e

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-ne p1, p2, :cond_2

    .line 144
    new-array p1, v0, [Ljava/lang/String;

    const-string p2, "android.permission.CAMERA"

    aput-object p2, p1, p3

    invoke-static {p0, p1}, Lcom/luck/lib/camerax/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 145
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {p1}, Lcom/luck/lib/camerax/CustomCameraView;->buildUseCameraCases()V

    goto :goto_0

    .line 147
    :cond_1
    invoke-static {p0, p2, v0}, Lcom/luck/lib/camerax/utils/SimpleXSpUtils;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 148
    invoke-direct {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->handleCameraCancel()V

    goto :goto_0

    :cond_2
    const/16 p2, 0x44f

    if-ne p1, p2, :cond_3

    .line 151
    new-array p1, v0, [Ljava/lang/String;

    const-string p2, "android.permission.RECORD_AUDIO"

    aput-object p2, p1, p3

    invoke-static {p0, p1}, Lcom/luck/lib/camerax/permissions/PermissionChecker;->checkSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 152
    invoke-static {p0, p2, v0}, Lcom/luck/lib/camerax/utils/SimpleXSpUtils;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 153
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "Missing recording permission"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 129
    invoke-static {}, Lcom/luck/lib/camerax/CustomCameraConfig;->destroy()V

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_0

    .line 131
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->finishAfterTransition()V

    goto :goto_0

    .line 133
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 123
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 124
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0, p1}, Lcom/luck/lib/camerax/CustomCameraView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 45
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 46
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x8000000

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 50
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/luck/lib/camerax/PictureCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 53
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    new-instance p1, Lcom/luck/lib/camerax/CustomCameraView;

    invoke-direct {p1, p0}, Lcom/luck/lib/camerax/CustomCameraView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    .line 55
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 57
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0, p1}, Lcom/luck/lib/camerax/CustomCameraView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {p0, p1}, Lcom/luck/lib/camerax/PictureCameraActivity;->setContentView(Landroid/view/View;)V

    .line 59
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    new-instance v0, Lcom/luck/lib/camerax/PictureCameraActivity$1;

    invoke-direct {v0, p0}, Lcom/luck/lib/camerax/PictureCameraActivity$1;-><init>(Lcom/luck/lib/camerax/PictureCameraActivity;)V

    invoke-virtual {p1, v0}, Lcom/luck/lib/camerax/CustomCameraView;->post(Ljava/lang/Runnable;)Z

    .line 65
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    new-instance v0, Lcom/luck/lib/camerax/PictureCameraActivity$2;

    invoke-direct {v0, p0}, Lcom/luck/lib/camerax/PictureCameraActivity$2;-><init>(Lcom/luck/lib/camerax/PictureCameraActivity;)V

    invoke-virtual {p1, v0}, Lcom/luck/lib/camerax/CustomCameraView;->setImageCallbackListener(Lcom/luck/lib/camerax/listener/ImageCallbackListener;)V

    .line 73
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    new-instance v0, Lcom/luck/lib/camerax/PictureCameraActivity$3;

    invoke-direct {v0, p0}, Lcom/luck/lib/camerax/PictureCameraActivity$3;-><init>(Lcom/luck/lib/camerax/PictureCameraActivity;)V

    invoke-virtual {p1, v0}, Lcom/luck/lib/camerax/CustomCameraView;->setCameraListener(Lcom/luck/lib/camerax/listener/CameraListener;)V

    .line 92
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    new-instance v0, Lcom/luck/lib/camerax/PictureCameraActivity$4;

    invoke-direct {v0, p0}, Lcom/luck/lib/camerax/PictureCameraActivity$4;-><init>(Lcom/luck/lib/camerax/PictureCameraActivity;)V

    invoke-virtual {p1, v0}, Lcom/luck/lib/camerax/CustomCameraView;->setOnCancelClickListener(Lcom/luck/lib/camerax/listener/ClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0}, Lcom/luck/lib/camerax/CustomCameraView;->onDestroy()V

    .line 170
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mCameraView:Lcom/luck/lib/camerax/CustomCameraView;

    invoke-virtual {v0}, Lcom/luck/lib/camerax/CustomCameraView;->onCancelMedia()V

    .line 118
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 175
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 176
    iget-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mPermissionResultCallback:Lcom/luck/lib/camerax/permissions/PermissionResultCallback;

    if-eqz p1, :cond_0

    .line 177
    invoke-static {}, Lcom/luck/lib/camerax/permissions/PermissionChecker;->getInstance()Lcom/luck/lib/camerax/permissions/PermissionChecker;

    move-result-object p1

    iget-object p2, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mPermissionResultCallback:Lcom/luck/lib/camerax/permissions/PermissionResultCallback;

    .line 178
    invoke-virtual {p1, p3, p2}, Lcom/luck/lib/camerax/permissions/PermissionChecker;->onRequestPermissionsResult([ILcom/luck/lib/camerax/permissions/PermissionResultCallback;)V

    const/4 p1, 0x0

    .line 179
    iput-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mPermissionResultCallback:Lcom/luck/lib/camerax/permissions/PermissionResultCallback;

    :cond_0
    return-void
.end method

.method public setPermissionsResultAction(Lcom/luck/lib/camerax/permissions/PermissionResultCallback;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/luck/lib/camerax/PictureCameraActivity;->mPermissionResultCallback:Lcom/luck/lib/camerax/permissions/PermissionResultCallback;

    return-void
.end method
