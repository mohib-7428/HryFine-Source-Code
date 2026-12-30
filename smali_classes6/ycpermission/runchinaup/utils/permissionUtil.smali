.class Lycpermission/runchinaup/utils/permissionUtil;
.super Ljava/lang/Object;
.source "permissionUtil.java"


# static fields
.field private static final MANUFACTURER_HUAWEI:Ljava/lang/String; = "Huawei"

.field private static final MANUFACTURER_LENOVO:Ljava/lang/String; = "LENOVO"

.field private static final MANUFACTURER_LETV:Ljava/lang/String; = "Letv"

.field private static final MANUFACTURER_LG:Ljava/lang/String; = "LG"

.field private static final MANUFACTURER_MEIZU:Ljava/lang/String; = "Meizu"

.field private static final MANUFACTURER_OPPO:Ljava/lang/String; = "OPPO"

.field private static final MANUFACTURER_SAMSUNG:Ljava/lang/String; = "samsung"

.field private static final MANUFACTURER_SONY:Ljava/lang/String; = "Sony"

.field private static final MANUFACTURER_VIVO:Ljava/lang/String; = "vivo"

.field private static final MANUFACTURER_XIAOMI:Ljava/lang/String; = "Xiaomi"

.field private static final MANUFACTURER_YULONG:Ljava/lang/String; = "YuLong"

.field private static final MANUFACTURER_ZTE:Ljava/lang/String; = "ZTE"

.field private static final PERMISSION_SETTING_FOR_RESULT:I = 0xa

.field public static isAppSettingOpen:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GoToSetting(Landroid/app/Activity;)V
    .locals 3

    .line 45
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "Meizu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_1
    const-string v1, "Sony"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_2
    const-string v1, "OPPO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_3
    const-string v1, "Letv"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_4
    const-string v1, "LG"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_5
    const-string v1, "Xiaomi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_6
    const-string v1, "Huawei"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 69
    :try_start_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 72
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->SystemConfig(Landroid/app/Activity;)V

    goto :goto_1

    .line 50
    :pswitch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->Meizu(Landroid/app/Activity;)V

    goto :goto_1

    .line 56
    :pswitch_1
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->Sony(Landroid/app/Activity;)V

    goto :goto_1

    .line 59
    :pswitch_2
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->OPPO(Landroid/app/Activity;)V

    goto :goto_1

    .line 65
    :pswitch_3
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->Letv(Landroid/app/Activity;)V

    goto :goto_1

    .line 62
    :pswitch_4
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->LG(Landroid/app/Activity;)V

    goto :goto_1

    .line 53
    :pswitch_5
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->Xiaomi(Landroid/app/Activity;)V

    goto :goto_1

    .line 47
    :pswitch_6
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->Huawei(Landroid/app/Activity;)V

    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7e8471f9 -> :sswitch_6
        -0x63e01f25 -> :sswitch_5
        0x97b -> :sswitch_4
        0x2415db -> :sswitch_3
        0x251fa0 -> :sswitch_2
        0x276947 -> :sswitch_1
        0x46c94ac -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static Huawei(Landroid/app/Activity;)V
    .locals 4

    .line 85
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 86
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 87
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.huawei.systemmanager"

    const-string v3, "com.huawei.permissionmanager.ui.MainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/16 v1, 0xa

    .line 90
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v0, 0x0

    .line 91
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 93
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static LG(Landroid/app/Activity;)V
    .locals 4

    .line 193
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 194
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 195
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.android.settings"

    const-string v3, "com.android.settings.Settings$AccessLockSummaryActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 198
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 199
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 201
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static Letv(Landroid/app/Activity;)V
    .locals 4

    .line 213
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 214
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 215
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.letv.android.letvsafe"

    const-string v3, "com.letv.android.letvsafe.PermissionAndApps"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 218
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 219
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 221
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static Meizu(Landroid/app/Activity;)V
    .locals 3

    .line 105
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.meizu.safe.security.SHOW_APPSEC"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 106
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 107
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 108
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 109
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 111
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static OPPO(Landroid/app/Activity;)V
    .locals 4

    .line 173
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 174
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 175
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 176
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.color.safecenter"

    const-string v3, "com.color.safecenter.permission.PermissionManagerActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 178
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 179
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 181
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static Sony(Landroid/app/Activity;)V
    .locals 4

    .line 153
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 154
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 155
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.sonymobile.cta"

    const-string v3, "com.sonymobile.cta.SomcCTAMainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 158
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 159
    sput-boolean v0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 161
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static SystemConfig(Landroid/app/Activity;)V
    .locals 2

    .line 251
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 252
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static Xiaomi(Landroid/app/Activity;)V
    .locals 7

    .line 123
    const-string v0, "extra_pkgname"

    const-string v1, "com.miui.securitycenter"

    const-string v2, "miui.intent.action.APP_PERM_EDITOR"

    const/4 v3, 0x0

    const/16 v4, 0xa

    :try_start_0
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 124
    const-string v6, "com.miui.permcenter.permissions.PermissionsEditorActivity"

    invoke-virtual {v5, v1, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    invoke-virtual {p0, v5, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 127
    sput-boolean v3, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 131
    :catch_0
    :try_start_1
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 132
    const-string v2, "com.miui.permcenter.permissions.AppPermissionsEditorActivity"

    invoke-virtual {v5, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 134
    invoke-virtual {p0, v5, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 135
    sput-boolean v3, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 138
    :catch_1
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method public static _360(Landroid/app/Activity;)V
    .locals 4

    .line 233
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 234
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 235
    const-string v1, "packageName"

    const-string v2, "androidx.appcompat.appcompat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 236
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.qihoo360.mobilesafe"

    const-string v3, "com.qihoo360.mobilesafe.ui.index.AppEnterActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 238
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 240
    :catch_0
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->openAppDetailSetting(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method private static getAppDetailSettingIntent(Landroid/app/Activity;)Landroid/content/Intent;
    .locals 3

    .line 261
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 262
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 264
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 265
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, p0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    return-object v0
.end method

.method public static openAppDetailSetting(Landroid/app/Activity;)V
    .locals 2

    .line 275
    invoke-static {p0}, Lycpermission/runchinaup/utils/permissionUtil;->getAppDetailSettingIntent(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 p0, 0x1

    .line 276
    sput-boolean p0, Lycpermission/runchinaup/utils/permissionUtil;->isAppSettingOpen:Z

    return-void
.end method
