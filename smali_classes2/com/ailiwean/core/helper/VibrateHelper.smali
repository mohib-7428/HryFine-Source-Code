.class public Lcom/ailiwean/core/helper/VibrateHelper;
.super Ljava/lang/Object;
.source "VibrateHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;
    }
.end annotation


# static fields
.field private static final BEEP_VOLUME:F = 0.5f

.field private static final VIBRATE_DURATION:I = 0xa

.field private static soundPool:Landroid/media/SoundPool;

.field private static voiceId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static playBeep()V
    .locals 7

    .line 31
    sget-object v0, Lcom/ailiwean/core/helper/VibrateHelper;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 32
    sget v1, Lcom/ailiwean/core/helper/VibrateHelper;->voiceId:I

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    :cond_0
    return-void
.end method

.method public static playInit()V
    .locals 4

    .line 37
    sget-object v0, Lcom/ailiwean/core/helper/VibrateHelper;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    .line 42
    :cond_0
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v1, 0x1

    .line 44
    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    .line 46
    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x3

    .line 48
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    .line 50
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    .line 51
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/helper/VibrateHelper;->soundPool:Landroid/media/SoundPool;

    .line 60
    sget-object v2, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {v2}, Lcom/ailiwean/core/Utils;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/google/android/cameraview/R$raw;->scan:I

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    sput v0, Lcom/ailiwean/core/helper/VibrateHelper;->voiceId:I

    return-void
.end method

.method public static playVibrate()V
    .locals 2

    .line 64
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {v0}, Lcom/ailiwean/core/Utils;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    sget-object v0, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    invoke-virtual {v0}, Lcom/ailiwean/core/Utils;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcom/ailiwean/core/helper/VibrateHelper$RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method
