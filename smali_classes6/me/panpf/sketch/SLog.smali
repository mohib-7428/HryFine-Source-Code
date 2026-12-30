.class public Lme/panpf/sketch/SLog;
.super Ljava/lang/Object;
.source "SLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/SLog$ProxyImpl;,
        Lme/panpf/sketch/SLog$Proxy;,
        Lme/panpf/sketch/SLog$Type;,
        Lme/panpf/sketch/SLog$Level;
    }
.end annotation


# static fields
.field public static final LEVEL_DEBUG:I = 0x2

.field public static final LEVEL_ERROR:I = 0x10

.field public static final LEVEL_INFO:I = 0x4

.field public static final LEVEL_NAME_DEBUG:Ljava/lang/String; = "DEBUG"

.field public static final LEVEL_NAME_ERROR:Ljava/lang/String; = "ERROR"

.field public static final LEVEL_NAME_INFO:Ljava/lang/String; = "INFO"

.field public static final LEVEL_NAME_NONE:Ljava/lang/String; = "NONE"

.field public static final LEVEL_NAME_VERBOSE:Ljava/lang/String; = "VERBOSE"

.field public static final LEVEL_NAME_WARNING:Ljava/lang/String; = "WARNING"

.field public static final LEVEL_NONE:I = 0x20

.field public static final LEVEL_VERBOSE:I = 0x1

.field public static final LEVEL_WARNING:I = 0x8

.field private static final NAME:Ljava/lang/String; = "SLog"

.field private static final TAG:Ljava/lang/String; = "Sketch"

.field public static final TYPE_CACHE:I = 0x20000

.field public static final TYPE_FLOW:I = 0x10000

.field public static final TYPE_TIME:I = 0x40000

.field public static final TYPE_ZOOM:I = 0x80000

.field public static final TYPE_ZOOM_BLOCK_DISPLAY:I = 0x100000

.field private static levelAndTypeFlags:I

.field private static proxy:Lme/panpf/sketch/SLog$Proxy;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 101
    new-instance v0, Lme/panpf/sketch/SLog$ProxyImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lme/panpf/sketch/SLog$ProxyImpl;-><init>(Lme/panpf/sketch/SLog$1;)V

    sput-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v0, 0x4

    .line 104
    invoke-static {v0}, Lme/panpf/sketch/SLog;->setLevel(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 374
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 375
    const-string p0, ""

    return-object p0

    .line 378
    :cond_0
    const-string v0, ". "

    if-eqz p2, :cond_2

    array-length v1, p2

    if-lez v1, :cond_2

    .line 379
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 382
    :cond_1
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 386
    :cond_2
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 387
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object p1
.end method

.method public static closeType(I)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    .line 260
    invoke-static {}, Lme/panpf/sketch/SLog;->getTypeNames()Ljava/lang/String;

    move-result-object v0

    .line 262
    sget v1, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    not-int p0, p0

    and-int/2addr p0, v1

    sput p0, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    .line 263
    invoke-static {}, Lme/panpf/sketch/SLog;->getTypeNames()Ljava/lang/String;

    move-result-object p0

    .line 265
    const-string v1, "SLog"

    filled-new-array {v1, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s. closeType: %s -> %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Sketch"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x2

    .line 451
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 454
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Sketch"

    invoke-interface {v0, p1, p0}, Lme/panpf/sketch/SLog$Proxy;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x2

    .line 437
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 440
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const-string v1, "Sketch"

    invoke-static {p0, p1, p2}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lme/panpf/sketch/SLog$Proxy;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x2

    .line 466
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 469
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p2, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "Sketch"

    invoke-interface {v0, p2, p0, p1}, Lme/panpf/sketch/SLog$Proxy;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p0

    return p0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/16 v0, 0x10

    .line 577
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 580
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Sketch"

    invoke-interface {v0, p1, p0}, Lme/panpf/sketch/SLog$Proxy;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static varargs e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 2

    const/16 v0, 0x10

    .line 563
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 566
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const-string v1, "Sketch"

    invoke-static {p0, p1, p2}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lme/panpf/sketch/SLog$Proxy;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I
    .locals 3

    const/16 v0, 0x10

    .line 592
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 595
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p2, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "Sketch"

    invoke-interface {v0, p2, p0, p1}, Lme/panpf/sketch/SLog$Proxy;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p0

    return p0
.end method

.method public static getLevel()I
    .locals 2

    const/4 v0, 0x1

    .line 157
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x2

    .line 159
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const/4 v0, 0x4

    .line 161
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const/16 v0, 0x8

    .line 163
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    const/16 v0, 0x10

    .line 165
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_4

    return v0

    :cond_4
    const/16 v0, 0x20

    .line 167
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_5

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public static getLevelName()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    .line 207
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    const-string v0, "VERBOSE"

    return-object v0

    :cond_0
    const/4 v0, 0x2

    .line 209
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    const-string v0, "DEBUG"

    return-object v0

    :cond_1
    const/4 v0, 0x4

    .line 211
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 212
    const-string v0, "INFO"

    return-object v0

    :cond_2
    const/16 v0, 0x8

    .line 213
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 214
    const-string v0, "WARNING"

    return-object v0

    :cond_3
    const/16 v0, 0x10

    .line 215
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 216
    const-string v0, "ERROR"

    return-object v0

    :cond_4
    const/16 v0, 0x20

    .line 217
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 218
    const-string v0, "NONE"

    return-object v0

    .line 220
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UNKNOWN("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lme/panpf/sketch/SLog;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getTypeNames()Ljava/lang/String;
    .locals 3

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v1, 0x10000

    .line 270
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    const-string v2, ", "

    if-eqz v1, :cond_1

    .line 271
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 272
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    :cond_0
    const-string v1, "FLOW"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/high16 v1, 0x20000

    .line 276
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 277
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 278
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    :cond_2
    const-string v1, "CACHE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const/high16 v1, 0x80000

    .line 282
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 283
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 284
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    :cond_4
    const-string v1, "ZOOM"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const/high16 v1, 0x100000

    .line 288
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 289
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 290
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    :cond_6
    const-string v1, "ZOOM_BLOCK_DISPLAY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    const/high16 v1, 0x40000

    .line 294
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 295
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_8

    .line 296
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    :cond_8
    const-string v1, "TIME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    :cond_9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_a

    .line 301
    const-string v1, "NONE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    :cond_a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x4

    .line 498
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 501
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Sketch"

    invoke-interface {v0, p1, p0}, Lme/panpf/sketch/SLog$Proxy;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static varargs i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x4

    .line 484
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 487
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const-string v1, "Sketch"

    invoke-static {p0, p1, p2}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lme/panpf/sketch/SLog$Proxy;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static isLoggable(I)Z
    .locals 8

    const v0, 0xffff

    and-int v1, p0, v0

    .line 134
    invoke-static {v1}, Lme/panpf/sketch/SLog;->low16One(I)I

    move-result v1

    const/high16 v2, -0x10000

    and-int v3, p0, v2

    .line 139
    sget v4, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    and-int/2addr v0, v4

    and-int v5, v4, v2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    if-lt v1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v6

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v7

    :goto_1
    if-eqz v3, :cond_3

    if-eqz v5, :cond_2

    and-int/2addr p0, v4

    and-int/2addr p0, v2

    if-ne p0, v3, :cond_2

    goto :goto_2

    :cond_2
    move p0, v6

    goto :goto_3

    :cond_3
    :goto_2
    move p0, v7

    :goto_3
    if-eqz v0, :cond_4

    if-eqz p0, :cond_4

    move v6, v7

    :cond_4
    return v6
.end method

.method private static low16One(I)I
    .locals 4

    const v0, 0xffff

    and-int/2addr v0, p0

    .line 312
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "1"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 315
    invoke-static {v0}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_0
    if-gt v2, v0, :cond_0

    .line 317
    const-string v3, "0"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 319
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 320
    invoke-static {v0, v1}, Lme/panpf/sketch/SLog;->parseUnsignedInt(Ljava/lang/String;I)I

    move-result v0

    const/high16 v1, -0x10000

    or-int/2addr v0, v1

    and-int/2addr p0, v0

    return p0
.end method

.method public static openType(I)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    .line 236
    sget v0, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    if-eqz p0, :cond_0

    or-int/2addr v0, p0

    .line 241
    :cond_0
    invoke-static {}, Lme/panpf/sketch/SLog;->getTypeNames()Ljava/lang/String;

    move-result-object p0

    .line 242
    sput v0, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    .line 243
    invoke-static {}, Lme/panpf/sketch/SLog;->getTypeNames()Ljava/lang/String;

    move-result-object v0

    .line 245
    const-string v1, "SLog"

    filled-new-array {v1, p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s. openType: %s -> %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Sketch"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static parseUnsignedInt(Ljava/lang/String;I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    if-eqz p0, :cond_5

    .line 342
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v1, 0x0

    .line 344
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_3

    const/4 v1, 0x5

    if-le v0, v1, :cond_2

    const/16 v1, 0xa

    if-ne p1, v1, :cond_0

    const/16 v1, 0x9

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 352
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    const-wide v2, -0x100000000L

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    long-to-int p0, v0

    return p0

    .line 356
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "String value %s exceeds range of unsigned int."

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 350
    :cond_2
    :goto_0
    invoke-static {p0, p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 346
    :cond_3
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Illegal leading minus sign on unsigned string %s."

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 361
    :cond_4
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "For input string: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 339
    :cond_5
    new-instance p0, Ljava/lang/NumberFormatException;

    const-string p1, "null"

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setLevel(I)V
    .locals 2

    const v0, 0xffff

    and-int/2addr p0, v0

    .line 186
    invoke-static {p0}, Lme/panpf/sketch/SLog;->low16One(I)I

    move-result p0

    .line 188
    sget v0, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    if-eqz p0, :cond_0

    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    or-int/2addr v0, p0

    .line 196
    :cond_0
    invoke-static {}, Lme/panpf/sketch/SLog;->getLevelName()Ljava/lang/String;

    move-result-object p0

    .line 197
    sput v0, Lme/panpf/sketch/SLog;->levelAndTypeFlags:I

    .line 198
    invoke-static {}, Lme/panpf/sketch/SLog;->getLevelName()Ljava/lang/String;

    move-result-object v0

    .line 200
    const-string v1, "SLog"

    filled-new-array {v1, p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s. setLevel. %s -> %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Sketch"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setProxy(Lme/panpf/sketch/SLog$Proxy;)V
    .locals 1

    .line 113
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    if-eq v0, p0, :cond_1

    .line 114
    invoke-interface {v0}, Lme/panpf/sketch/SLog$Proxy;->onReplaced()V

    if-eqz p0, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    new-instance p0, Lme/panpf/sketch/SLog$ProxyImpl;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lme/panpf/sketch/SLog$ProxyImpl;-><init>(Lme/panpf/sketch/SLog$1;)V

    :goto_0
    sput-object p0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    :cond_1
    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x1

    .line 419
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 422
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Sketch"

    invoke-interface {v0, p1, p0}, Lme/panpf/sketch/SLog$Proxy;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static varargs v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x1

    .line 405
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 408
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const-string v1, "Sketch"

    invoke-static {p0, p1, p2}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lme/panpf/sketch/SLog$Proxy;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/16 v0, 0x8

    .line 530
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 533
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Sketch"

    invoke-interface {v0, p1, p0}, Lme/panpf/sketch/SLog$Proxy;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static varargs w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 2

    const/16 v0, 0x8

    .line 516
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 519
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const-string v1, "Sketch"

    invoke-static {p0, p1, p2}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lme/panpf/sketch/SLog$Proxy;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static w(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I
    .locals 3

    const/16 v0, 0x8

    .line 545
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 548
    :cond_0
    sget-object v0, Lme/panpf/sketch/SLog;->proxy:Lme/panpf/sketch/SLog$Proxy;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-static {p0, p2, v1}, Lme/panpf/sketch/SLog;->assembleLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "Sketch"

    invoke-interface {v0, p2, p0, p1}, Lme/panpf/sketch/SLog$Proxy;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p0

    return p0
.end method
