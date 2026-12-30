.class public Lcom/qmuiteam/qmui/util/QMUIToastHelper;
.super Ljava/lang/Object;
.source "QMUIToastHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixRunnable;,
        Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QMUIToastHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fixToastForAndroidN(Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 5

    .line 39
    const-string v0, "mTN"

    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/util/QMUIReflectHelper;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 40
    const-string v1, "QMUIToastHelper"

    if-nez v0, :cond_0

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "The value of field mTN of "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 44
    :cond_0
    const-string v2, "mHandler"

    invoke-static {v0, v2}, Lcom/qmuiteam/qmui/util/QMUIReflectHelper;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 45
    instance-of v3, v2, Landroid/os/Handler;

    if-eqz v3, :cond_1

    .line 46
    new-instance v3, Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixCallback;

    move-object v4, v2

    check-cast v4, Landroid/os/Handler;

    invoke-direct {v3, v4}, Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixCallback;-><init>(Landroid/os/Handler;)V

    const-string v4, "mCallback"

    invoke-static {v2, v4, v3}, Lcom/qmuiteam/qmui/util/QMUIReflectHelper;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object p0

    .line 52
    :cond_1
    const-string v2, "mShow"

    invoke-static {v0, v2}, Lcom/qmuiteam/qmui/util/QMUIReflectHelper;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 53
    instance-of v4, v3, Ljava/lang/Runnable;

    if-eqz v4, :cond_2

    .line 54
    new-instance v4, Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixRunnable;

    check-cast v3, Ljava/lang/Runnable;

    invoke-direct {v4, v3}, Lcom/qmuiteam/qmui/util/QMUIToastHelper$FixRunnable;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0, v2, v4}, Lcom/qmuiteam/qmui/util/QMUIReflectHelper;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object p0

    .line 58
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Neither field mHandler nor mShow of "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is accessible"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public static show(Landroid/widget/Toast;)V
    .locals 2

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-ne v0, v1, :cond_0

    .line 32
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIToastHelper;->fixToastForAndroidN(Landroid/widget/Toast;)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
