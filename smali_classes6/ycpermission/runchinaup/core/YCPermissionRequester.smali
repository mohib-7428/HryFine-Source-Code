.class public Lycpermission/runchinaup/core/YCPermissionRequester;
.super Lycpermission/runchinaup/core/AbsPermsRequester;
.source "YCPermissionRequester.java"


# instance fields
.field aginDialog:Landroid/app/AlertDialog;

.field firstDialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lycpermission/runchinaup/core/AbsPermsRequester;-><init>(Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    const/4 p1, 0x0

    .line 28
    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    .line 29
    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method protected cfgPermissionInfoDialog(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 3

    .line 33
    iget-object v0, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionSureText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$2;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$2;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 45
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionCancelText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$1;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$1;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 57
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    .line 59
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 60
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 62
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 63
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 65
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 66
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 67
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected cfgPermissionInfoDialog(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 3

    .line 187
    iget-object v0, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 188
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionSureText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$10;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$10;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 199
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionCancelText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$9;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$9;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 211
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    .line 213
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 214
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 216
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 217
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 219
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 220
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 221
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected cfgPermissionInfoDialog(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V
    .locals 3

    .line 111
    iget-object v0, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 112
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 113
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionSureText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$6;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$6;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionCancelText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lycpermission/runchinaup/core/YCPermissionRequester$5;

    invoke-direct {v2, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$5;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 135
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    .line 137
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 138
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 140
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 141
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 143
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 144
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 145
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->firstDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected cfgPermissionInfoDialogForNeverAsk(Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .locals 2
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

    .line 72
    iget-object p3, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    if-nez p3, :cond_0

    .line 73
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionSureText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lycpermission/runchinaup/core/YCPermissionRequester$4;

    invoke-direct {v1, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$4;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Activity;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 86
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionCancelText()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lycpermission/runchinaup/core/YCPermissionRequester$3;

    invoke-direct {v0, p0, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$3;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    .line 97
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 98
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 100
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 101
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 103
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 104
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 105
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected cfgPermissionInfoDialogForNeverAsk(Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .locals 2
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

    .line 226
    iget-object p3, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    if-nez p3, :cond_0

    .line 227
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionSureText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lycpermission/runchinaup/core/YCPermissionRequester$12;

    invoke-direct {v1, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$12;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroid/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 239
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionCancelText()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lycpermission/runchinaup/core/YCPermissionRequester$11;

    invoke-direct {v0, p0, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$11;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 247
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    .line 249
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 250
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 252
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 253
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 255
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 256
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 257
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected cfgPermissionInfoDialogForNeverAsk(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;Ljava/util/List;)V
    .locals 2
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

    .line 150
    iget-object p3, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    if-nez p3, :cond_0

    .line 151
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionSureText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lycpermission/runchinaup/core/YCPermissionRequester$8;

    invoke-direct {v1, p0, p1, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$8;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 163
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionCancelText()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lycpermission/runchinaup/core/YCPermissionRequester$7;

    invoke-direct {v0, p0, p2}, Lycpermission/runchinaup/core/YCPermissionRequester$7;-><init>(Lycpermission/runchinaup/core/YCPermissionRequester;Lycpermission/runchinaup/core/RequestPermissionInfo;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 171
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    .line 173
    :cond_0
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 174
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 176
    :cond_1
    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 177
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Lycpermission/runchinaup/core/RequestPermissionInfo;->getAgainPermissionMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 179
    :cond_2
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 180
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 181
    iget-object p1, p0, Lycpermission/runchinaup/core/YCPermissionRequester;->aginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public bridge synthetic checkDeniedPermissionsNeverAskAgain(Ljava/lang/Object;Ljava/util/List;)Z
    .locals 0

    .line 22
    invoke-super {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->checkDeniedPermissionsNeverAskAgain(Ljava/lang/Object;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic getPermissionInfo()Lycpermission/runchinaup/core/RequestPermissionInfo;
    .locals 1

    .line 22
    invoke-super {p0}, Lycpermission/runchinaup/core/AbsPermsRequester;->getPermissionInfo()Lycpermission/runchinaup/core/RequestPermissionInfo;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 0

    .line 22
    invoke-super/range {p0 .. p5}, Lycpermission/runchinaup/core/AbsPermsRequester;->onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V

    return-void
.end method

.method public bridge synthetic onRequestPermissionsResult(Landroidx/fragment/app/Fragment;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 0

    .line 22
    invoke-super/range {p0 .. p5}, Lycpermission/runchinaup/core/AbsPermsRequester;->onRequestPermissionsResult(Landroidx/fragment/app/Fragment;I[Ljava/lang/String;[ILycpermission/runchinaup/core/callback/PermissionCallback;)V

    return-void
.end method

.method public bridge synthetic requestPermission(Landroid/app/Activity;Lycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 0

    .line 22
    invoke-super {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->requestPermission(Landroid/app/Activity;Lycpermission/runchinaup/core/callback/PermissionCallback;)V

    return-void
.end method

.method public bridge synthetic requestPermission(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/callback/PermissionCallback;)V
    .locals 0

    .line 22
    invoke-super {p0, p1, p2}, Lycpermission/runchinaup/core/AbsPermsRequester;->requestPermission(Landroidx/fragment/app/Fragment;Lycpermission/runchinaup/core/callback/PermissionCallback;)V

    return-void
.end method
