.class public Lcom/luck/picture/lib/permissions/PermissionConfig;
.super Ljava/lang/Object;
.source "PermissionConfig.java"


# static fields
.field public static final CAMERA:[Ljava/lang/String;

.field public static CURRENT_REQUEST_PERMISSION:[Ljava/lang/String; = null

.field public static final READ_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.READ_EXTERNAL_STORAGE"

.field public static final READ_MEDIA_AUDIO:Ljava/lang/String; = "android.permission.READ_MEDIA_AUDIO"

.field public static final READ_MEDIA_IMAGES:Ljava/lang/String; = "android.permission.READ_MEDIA_IMAGES"

.field public static final READ_MEDIA_VIDEO:Ljava/lang/String; = "android.permission.READ_MEDIA_VIDEO"

.field public static final WRITE_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.WRITE_EXTERNAL_STORAGE"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    .line 24
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;

    const/4 v1, 0x1

    .line 29
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "android.permission.CAMERA"

    aput-object v2, v1, v0

    sput-object v1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CAMERA:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getReadPermissionArray(Landroid/content/Context;I)[Ljava/lang/String;
    .locals 8

    .line 35
    invoke-static {}, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isTIRAMISU()Z

    move-result v0

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_7

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 37
    invoke-static {}, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I

    move-result v0

    const-string v5, "android.permission.READ_MEDIA_IMAGES"

    const/16 v6, 0x21

    if-ne p1, v0, :cond_1

    if-lt p0, v6, :cond_0

    .line 39
    new-array p0, v3, [Ljava/lang/String;

    aput-object v5, p0, v4

    goto :goto_0

    .line 40
    :cond_0
    new-array p0, v2, [Ljava/lang/String;

    aput-object v5, p0, v4

    aput-object v1, p0, v3

    :goto_0
    return-object p0

    .line 41
    :cond_1
    invoke-static {}, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I

    move-result v0

    const-string v7, "android.permission.READ_MEDIA_VIDEO"

    if-ne p1, v0, :cond_3

    if-lt p0, v6, :cond_2

    .line 43
    new-array p0, v3, [Ljava/lang/String;

    aput-object v7, p0, v4

    goto :goto_1

    .line 44
    :cond_2
    new-array p0, v2, [Ljava/lang/String;

    aput-object v7, p0, v4

    aput-object v1, p0, v3

    :goto_1
    return-object p0

    .line 45
    :cond_3
    invoke-static {}, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I

    move-result v0

    if-ne p1, v0, :cond_5

    .line 46
    const-string p1, "android.permission.READ_MEDIA_AUDIO"

    if-lt p0, v6, :cond_4

    .line 47
    new-array p0, v3, [Ljava/lang/String;

    aput-object p1, p0, v4

    goto :goto_2

    .line 48
    :cond_4
    new-array p0, v2, [Ljava/lang/String;

    aput-object p1, p0, v4

    aput-object v1, p0, v3

    :goto_2
    return-object p0

    :cond_5
    if-lt p0, v6, :cond_6

    .line 51
    new-array p0, v2, [Ljava/lang/String;

    aput-object v5, p0, v4

    aput-object v7, p0, v3

    goto :goto_3

    :cond_6
    const/4 p0, 0x3

    .line 52
    new-array p0, p0, [Ljava/lang/String;

    aput-object v5, p0, v4

    aput-object v7, p0, v3

    aput-object v1, p0, v2

    :goto_3
    return-object p0

    .line 55
    :cond_7
    new-array p0, v2, [Ljava/lang/String;

    aput-object v1, p0, v4

    const-string p1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object p1, p0, v3

    return-object p0
.end method
