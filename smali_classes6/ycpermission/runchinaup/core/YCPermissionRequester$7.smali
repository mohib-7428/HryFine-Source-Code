.class Lycpermission/runchinaup/core/YCPermissionRequester$7;
.super Ljava/lang/Object;
.source "YCPermissionRequester.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lycpermission/runchinaup/core/YCPermissionRequester;->cfgPermissionInfoDialogForNeverAsk(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

.field final synthetic val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;


# direct methods
.method constructor <init>(Lycpermission/runchinaup/core/YCPermissionRequester;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$7;->this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

    iput-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$7;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 166
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 167
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$7;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$7;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lycpermission/runchinaup/core/callback/PermissionDialogCallback;->onCancel(Z)V

    :cond_0
    return-void
.end method
