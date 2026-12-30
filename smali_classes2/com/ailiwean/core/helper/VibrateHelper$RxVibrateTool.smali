.class Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;
.super Ljava/lang/Object;
.source "VibrateHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ailiwean/core/helper/VibrateHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RxVibrateTool"
.end annotation


# static fields
.field private static vibrator:Landroid/os/Vibrator;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static vibrateComplicated(Landroid/content/Context;[JI)V
    .locals 1

    .line 107
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Vibrator;

    sput-object p0, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrator:Landroid/os/Vibrator;

    .line 108
    invoke-virtual {p0, p1, p2}, Landroid/os/Vibrator;->vibrate([JI)V

    return-void
.end method

.method static vibrateOnce(Landroid/content/Context;I)V
    .locals 2

    .line 87
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Vibrator;

    sput-object p0, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrator:Landroid/os/Vibrator;

    .line 88
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p0, v0, :cond_0

    .line 89
    sget-object p0, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrator:Landroid/os/Vibrator;

    int-to-long v0, p1

    const/16 p1, 0x19

    invoke-static {v0, v1, p1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    .line 90
    :cond_0
    sget-object p0, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrator:Landroid/os/Vibrator;

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/os/Vibrator;->vibrate(J)V

    :goto_0
    return-void
.end method

.method public static vibrateStop()V
    .locals 1

    .line 116
    sget-object v0, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    :cond_0
    return-void
.end method
