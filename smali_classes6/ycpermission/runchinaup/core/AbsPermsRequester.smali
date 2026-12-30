.class abstract Lycpermission/runchinaup/core/AbsPermsRequester;
.super Ljava/lang/Object;
.source "AbsPermsRequester.java"


# instance fields
.field private permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;


# direct methods
.method public constructor <init>(Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    return-void
.end method

.method protected static checkCallingObjectSuitability(Ljava/lang/Object;)V
    .locals 2

    .line 231
    instance-of v0, p0, Landroid/app/Activity;

    .line 232
    instance-of v1, p0, Landroidx/fragment/app/Fragment;

    .line 233
    instance-of p0, p0, Landroid/app/Fragment;

    if-nez v1, :cond_2

    if-nez v0, :cond_2

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 238
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Target SDK needs to be greater than 23 if caller is android.app.Fragment"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 241
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Caller must be an Activity or a Fragment."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method protected static executePermissionsRequest(Ljava/lang/Object;[Ljava/lang/String;I)V
    .locals 1

    .line 218
    invoke-static {p0}, Lycpermission/runchinaup/core/AbsPermsRequester;->checkCallingObjectSuitability(Ljava/lang/Object;)V

    .line 219
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 220
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0, p1, p2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 221
    :cond_0
    instance-of v0, p0, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_1

    .line 222
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2}, Landroidx/fragment/app/Fragment;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 223
    :cond_1
    instance-of v0, p0, Landroid/app/Fragment;

    if-eqz v0, :cond_2

    .line 224
    check-cast p0, Landroid/app/Fragment;

    invoke-virtual {p0, p1, p2}, Landroid/app/Fragment;->requestPermissions([Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static varargs hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 4

    .line 139
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 140
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs hasPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;)Z
    .locals 5

    .line 160
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 161
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method protected static shouldShowRequestPermissionRationale(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    .line 172
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 173
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0, p1}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 174
    :cond_0
    instance-of v0, p0, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_1

    .line 175
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 176
    :cond_1
    instance-of v0, p0, Landroid/app/Fragment;

    if-eqz v0, :cond_2

    .line 177
    check-cast p0, Landroid/app/Fragment;

    invoke-virtual {p0, p1}, Landroid/app/Fragment;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method protected static startAppSettingsScreen(Ljava/lang/Object;Landroid/content/Intent;I)V
    .locals 1

    .line 200
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 201
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 202
    :cond_0
    instance-of v0, p0, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_1

    .line 203
    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2}, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 204
    :cond_1
    instance-of v0, p0, Landroid/app/Fragment;

    if-eqz v0, :cond_2

    .line 205
    check-cast p0, Landroid/app/Fragment;

    invoke-virtual {p0, p1, p2}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected abstract cfgPermissionInfoDialog(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
.end method

.method protected abstract cfgPermissionInfoDialog(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
.end method

.method protected abstract cfgPermissionInfoDialog(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
.end method

.method protected abstract cfgPermissionInfoDialogForNeverAsk(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lycpermission/runchinaup/core/RequestPermissionInfo;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method protected abstract cfgPermissionInfoDialogForNeverAsk(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            "Lycpermission/runchinaup/core/RequestPermissionInfo;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method protected abstract cfgPermissionInfoDialogForNeverAsk(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/Fragment;",
            "Lycpermission/runchinaup/core/RequestPermissionInfo;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public checkDeniedPermissionsNeverAskAgain(Ljava/lang/Object;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 107
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 108
    invoke-static {p1, v1}, Lycpermission/runchinaup/core/AbsPermsRequester;->shouldShowRequestPermissionRationale(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    if-nez p1, :cond_1

    return v0

    .line 112
    :cond_1
    instance-of v1, p1, Landroid/app/Activity;

    if-eqz v1, :cond_2

    .line 113
    check-cast p1, Landroid/app/Activity;

    iget-object v1, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p0, p1, v1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialogForNeverAsk(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V

    goto :goto_0

    .line 114
    :cond_2
    instance-of v1, p1, Landroidx/fragment/app/Fragment;

    if-eqz v1, :cond_3

    .line 115
    check-cast p1, Landroidx/fragment/app/Fragment;

    iget-object v1, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p0, p1, v1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialogForNeverAsk(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V

    goto :goto_0

    .line 116
    :cond_3
    instance-of v1, p1, Landroid/app/Fragment;

    if-eqz v1, :cond_4

    .line 117
    check-cast p1, Landroid/app/Fragment;

    iget-object v1, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p0, p1, v1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialogForNeverAsk(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V

    :cond_4
    :goto_0
    return v0

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method public getPermissionInfo()Lycpermission/runchinaup/core/RequestPermissionInfo;
    .locals 1

    .line 33
    iget-object v0, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    return-object v0
.end method

.method public onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 4

    .line 250
    invoke-static {p1}, Lycpermission/runchinaup/core/AbsPermsRequester;->checkCallingObjectSuitability(Ljava/lang/Object;)V

    .line 252
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 253
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 254
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_1

    .line 255
    aget-object v2, p3, v1

    .line 256
    aget v3, p4, v1

    if-nez v3, :cond_0

    .line 257
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 259
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 264
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    if-eqz p5, :cond_2

    .line 267
    invoke-interface {p5, p2, p1}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onPermissionsGranted(ILjava/util/List;)V

    .line 272
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    if-eqz p5, :cond_3

    .line 274
    invoke-interface {p5, p2, v0}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onPermissionsDenied(ILjava/util/List;)V

    .line 279
    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    if-eqz p5, :cond_4

    .line 281
    invoke-interface {p5}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onGetAllPermission()V

    :cond_4
    return-void
.end method

.method public onRequestPermissionsResult(Landroidx/fragment/app/Fragment;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 4

    .line 289
    invoke-static {p1}, Lycpermission/runchinaup/core/AbsPermsRequester;->checkCallingObjectSuitability(Ljava/lang/Object;)V

    .line 291
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 292
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 293
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_1

    .line 294
    aget-object v2, p3, v1

    .line 295
    aget v3, p4, v1

    if-nez v3, :cond_0

    .line 296
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 298
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 303
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    if-eqz p5, :cond_2

    .line 306
    invoke-interface {p5, p2, p1}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onPermissionsGranted(ILjava/util/List;)V

    .line 311
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    if-eqz p5, :cond_3

    .line 313
    invoke-interface {p5, p2, v0}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onPermissionsDenied(ILjava/util/List;)V

    .line 318
    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    if-eqz p5, :cond_4

    .line 320
    invoke-interface {p5}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onGetAllPermission()V

    :cond_4
    return-void
.end method

.method public requestPermission(Landroid/app/Activity;Lycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Activity;",
            ">(TT;",
            "Lycpermission/runchinaup/core/callback/PermissionCallback;",
            ")V"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 55
    :cond_0
    iget-object v0, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lycpermission/runchinaup/core/AbsPermsRequester;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_2

    .line 57
    invoke-interface {p2}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onGetAllPermission()V

    goto :goto_0

    .line 60
    :cond_1
    iget-object p2, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->requestPermissions(Ljava/lang/Object;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    :cond_2
    :goto_0
    return-void

    .line 52
    :cond_3
    :goto_1
    const-string p1, "\u6743\u9650\u8bf7\u6c42\u7684\u5185\u5bb9\u4e3a\u7a7a\uff01\uff01\uff01"

    invoke-static {p1}, Lycpermission/runchinaup/log/ycPerLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public requestPermission(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/fragment/app/Fragment;",
            ">(TT;",
            "Lycpermission/runchinaup/core/callback/PermissionCallback;",
            ")V"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "permissionInfo==>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {v1}, Lycpermission/runchinaup/core/RequestPermissionInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lycpermission/runchinaup/log/ycPerLog;->e(Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 72
    :cond_0
    iget-object v0, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {v0}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lycpermission/runchinaup/core/AbsPermsRequester;->hasPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_2

    .line 74
    invoke-interface {p2}, Lycpermission/runchinaup/core/callback/PermissionCallback;->onGetAllPermission()V

    goto :goto_0

    .line 77
    :cond_1
    iget-object p2, p0, Lycpermission/runchinaup/core/AbsPermsRequester;->permissionInfo:Lycpermission/runchinaup/core/RequestPermissionInfo;

    invoke-virtual {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->requestPermissions(Ljava/lang/Object;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    :cond_2
    :goto_0
    return-void

    .line 69
    :cond_3
    :goto_1
    const-string p1, "\u6743\u9650\u8bf7\u6c42\u7684\u5185\u5bb9\u4e3a\u7a7a\uff01\uff01\uff01"

    invoke-static {p1}, Lycpermission/runchinaup/log/ycPerLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method protected requestPermissions(Ljava/lang/Object;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 6

    .line 85
    invoke-static {p1}, Lycpermission/runchinaup/core/AbsPermsRequester;->checkCallingObjectSuitability(Ljava/lang/Object;)V

    .line 87
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    if-nez v4, :cond_1

    .line 88
    invoke-static {p1, v5}, Lycpermission/runchinaup/core/AbsPermsRequester;->shouldShowRequestPermissionRationale(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    move v4, v2

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v4, 0x1

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_5

    .line 92
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_3

    .line 93
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialog(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    goto :goto_3

    .line 94
    :cond_3
    instance-of v0, p1, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_4

    .line 95
    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialog(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    goto :goto_3

    .line 96
    :cond_4
    instance-of v0, p1, Landroid/app/Fragment;

    if-eqz v0, :cond_6

    .line 97
    check-cast p1, Landroid/app/Fragment;

    invoke-virtual {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->cfgPermissionInfoDialog(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    goto :goto_3

    .line 100
    :cond_5
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionArr()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getRequestCode()I

    move-result p2

    invoke-static {p1, v0, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->executePermissionsRequest(Ljava/lang/Object;[Ljava/lang/String;I)V

    :cond_6
    :goto_3
    return-void
.end method
