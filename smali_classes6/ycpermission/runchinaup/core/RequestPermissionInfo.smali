.class public Lycpermission/runchinaup/core/RequestPermissionInfo;
.super Ljava/lang/Object;
.source "RequestPermissionInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private againPermissionCancelText:Ljava/lang/String;

.field private againPermissionMessage:Ljava/lang/String;

.field private againPermissionSureText:Ljava/lang/String;

.field private againPermissionTitle:Ljava/lang/String;

.field private permissionArr:[Ljava/lang/String;

.field private permissionCancelText:Ljava/lang/String;

.field private permissionDialogCallback:Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

.field private permissionMessage:Ljava/lang/String;

.field private permissionSureText:Ljava/lang/String;

.field private permissionTitle:Ljava/lang/String;

.field private requestCode:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionTitle:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionMessage:Ljava/lang/String;

    const/4 v1, 0x0

    .line 20
    iput-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionArr:[Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionCancelText:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionSureText:Ljava/lang/String;

    const/16 v1, 0x29a

    .line 27
    iput v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->requestCode:I

    .line 30
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionTitle:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionMessage:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionCancelText:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionSureText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAgainPermissionCancelText()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionCancelText:Ljava/lang/String;

    return-object v0
.end method

.method public getAgainPermissionMessage()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getAgainPermissionSureText()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionSureText:Ljava/lang/String;

    return-object v0
.end method

.method public getAgainPermissionTitle()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionArr()[Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionArr:[Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionCancelText()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionCancelText:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionDialogCallback()Lycpermission/runchinaup/core/callback/PermissionDialogCallback;
    .locals 1

    .line 53
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionDialogCallback:Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    return-object v0
.end method

.method public getPermissionMessage()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionSureText()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionSureText:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionTitle()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestCode()I
    .locals 1

    .line 81
    iget v0, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->requestCode:I

    return v0
.end method

.method public setAgainPermissionCancelText(Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionCancelText:Ljava/lang/String;

    return-void
.end method

.method public setAgainPermissionMessage(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionMessage:Ljava/lang/String;

    return-void
.end method

.method public setAgainPermissionSureText(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionSureText:Ljava/lang/String;

    return-void
.end method

.method public setAgainPermissionTitle(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionTitle:Ljava/lang/String;

    return-void
.end method

.method public setPermissionArr([Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionArr:[Ljava/lang/String;

    return-void
.end method

.method public setPermissionCancelText(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionCancelText:Ljava/lang/String;

    return-void
.end method

.method public setPermissionDialogCallback(Lycpermission/runchinaup/core/callback/PermissionDialogCallback;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionDialogCallback:Lycpermission/runchinaup/core/callback/PermissionDialogCallback;

    return-void
.end method

.method public setPermissionMessage(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionMessage:Ljava/lang/String;

    return-void
.end method

.method public setPermissionSureText(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionSureText:Ljava/lang/String;

    return-void
.end method

.method public setPermissionTitle(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionTitle:Ljava/lang/String;

    return-void
.end method

.method public setRequestCode(I)V
    .locals 0

    .line 85
    iput p1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->requestCode:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequestPermissionInfo{permissionTitle=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', permissionMessage=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', permissionArr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionArr:[Ljava/lang/String;

    .line 135
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", permissionCancelText=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionCancelText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', permissionSureText=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->permissionSureText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', requestCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->requestCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", againPermissionTitle=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', againPermissionMessage=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', againPermissionCancelText=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionCancelText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', againPermissionSureText=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lycpermission/runchinaup/core/RequestPermissionInfo;->againPermissionSureText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
