.class Lycpermission/runchinaup/core/YCPermissionRequester$5;
.super Ljava/lang/Object;
.source "YCPermissionRequester.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lycpermission/runchinaup/core/YCPermissionRequester;->cfgPermissionInfoDialog(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

.field final synthetic val$fragment:Landroidx/fragment/app/Fragment;

.field final synthetic val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;


# direct methods
.method constructor <init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

    iput-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$fragment:Landroidx/fragment/app/Fragment;

    iput-object p3, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 126
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 128
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$fragment:Landroidx/fragment/app/Fragment;

    instance-of p2, p1, Lycpermission/runchinaup/core/callback/PermissionCallback;

    if-eqz p2, :cond_0

    .line 129
    check-cast p1, Lycpermission/runchinaup/core/callback/PermissionCallback;

    iget-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getRequestCode()I

    move-result p2

    iget-object v0, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onPermissionsDenied(ILjava/util/List;)V

    .line 131
    :cond_0
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 132
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$5;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lycpermission/runchinaup/core/callback/PermissionDialogCallback;->onCancel(Z)V

    :cond_1
    return-void
.end method
