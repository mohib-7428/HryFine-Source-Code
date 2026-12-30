.class Lycpermission/runchinaup/core/YCPermissionRequester$12;
.super Ljava/lang/Object;
.source "YCPermissionRequester.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lycpermission/runchinaup/core/YCPermissionRequester;->cfgPermissionInfoDialogForNeverAsk(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

.field final synthetic val$fragment:Landroid/app/Fragment;

.field final synthetic val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;


# direct methods
.method constructor <init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->this$0:Lycpermission/runchinaup/core/YCPermissionRequester;

    iput-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$fragment:Landroid/app/Fragment;

    iput-object p3, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 231
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 232
    iget-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$fragment:Landroid/app/Fragment;

    invoke-virtual {p2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "package"

    invoke-static {v1, p2, v0}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 233
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 234
    iget-object p2, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$fragment:Landroid/app/Fragment;

    iget-object v0, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getRequestCode()I

    move-result v0

    invoke-static {p2, p1, v0}, Lycpermission/runchinaup/core/AbsPermsRequester;->startAppSettingsScreen(Ljava/lang/Object;Landroid/content/Intent;I)V

    .line 235
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 236
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester$12;->val$permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lycpermission/runchinaup/core/callback/PermissionDialogCallback;->onSure(Z)V

    :cond_0
    return-void
.end method
