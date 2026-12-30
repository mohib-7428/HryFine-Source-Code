.class public Lycpermission/runchinaup/log/ycPerLog;
.super Ljava/lang/Object;
.source "ycPerLog.java"


# static fields
.field public static allowD:Z = true

.field public static allowE:Z = true

.field public static allowI:Z = true

.field public static allowV:Z = true

.field public static allowW:Z = true

.field public static allowWtf:Z = true

.field static logTag:Ljava/lang/String; = "ycPermission"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 1

    .line 59
    sget-boolean v0, Lycpermission/runchinaup/log/ycPerLog;->allowD:Z

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    sget-object v0, Lycpermission/runchinaup/log/ycPerLog;->logTag:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .locals 1

    .line 49
    sget-boolean v0, Lycpermission/runchinaup/log/ycPerLog;->allowE:Z

    if-nez v0, :cond_0

    return-void

    .line 50
    :cond_0
    sget-object v0, Lycpermission/runchinaup/log/ycPerLog;->logTag:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setLogTag(Ljava/lang/String;)V
    .locals 0

    .line 36
    sput-object p0, Lycpermission/runchinaup/log/ycPerLog;->logTag:Ljava/lang/String;

    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 1

    .line 54
    sget-boolean v0, Lycpermission/runchinaup/log/ycPerLog;->allowW:Z

    if-nez v0, :cond_0

    return-void

    .line 55
    :cond_0
    sget-object v0, Lycpermission/runchinaup/log/ycPerLog;->logTag:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
