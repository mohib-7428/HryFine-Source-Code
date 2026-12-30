.class public interface abstract Lycpermission/runchinaup/core/callback/PermissionCallback;
.super Ljava/lang/Object;
.source "PermissionCallback.java"


# virtual methods
.method public abstract onGetAllPermission()V
.end method

.method public abstract onPermissionsDenied(ILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onPermissionsGranted(ILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
