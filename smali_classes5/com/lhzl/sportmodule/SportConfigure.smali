.class public Lcom/lhzl/sportmodule/SportConfigure;
.super Ljava/lang/Object;
.source "SportConfigure.java"


# static fields
.field private static configure:Lcom/lhzl/sportmodule/SportConfigure;


# instance fields
.field private channelId:Ljava/lang/String;

.field private context:Landroid/app/Application;

.field private isMetric:Z

.field private notificationIconId:I

.field private numberTypeface:Landroid/graphics/Typeface;

.field private pingFangBoldTypeface:Landroid/graphics/Typeface;

.field private preferences:Landroid/content/SharedPreferences;

.field private summaryProgressWidth:I

.field private userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->isMetric:Z

    return-void
.end method

.method public static getInstance()Lcom/lhzl/sportmodule/SportConfigure;
    .locals 1

    .line 33
    sget-object v0, Lcom/lhzl/sportmodule/SportConfigure;->configure:Lcom/lhzl/sportmodule/SportConfigure;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcom/lhzl/sportmodule/SportConfigure;

    invoke-direct {v0}, Lcom/lhzl/sportmodule/SportConfigure;-><init>()V

    sput-object v0, Lcom/lhzl/sportmodule/SportConfigure;->configure:Lcom/lhzl/sportmodule/SportConfigure;

    .line 36
    :cond_0
    sget-object v0, Lcom/lhzl/sportmodule/SportConfigure;->configure:Lcom/lhzl/sportmodule/SportConfigure;

    return-object v0
.end method


# virtual methods
.method public getChannelId()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->channelId:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/app/Application;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->context:Landroid/app/Application;

    return-object v0
.end method

.method public getNotificationIconId()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->notificationIconId:I

    return v0
.end method

.method public getNumberTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->numberTypeface:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getPingFangBoldTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->pingFangBoldTypeface:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getPreferences()Landroid/content/SharedPreferences;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->preferences:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public getSummaryProgressWidth()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->summaryProgressWidth:I

    return v0
.end method

.method public getUserInfo()Lcom/lhzl/sportmodule/bean/UserInfoBean;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    return-object v0
.end method

.method public init(Landroid/app/Application;)V
    .locals 2

    .line 40
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->context:Landroid/app/Application;

    .line 42
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->getInstance()Lcom/lhzl/sportmodule/database/manager/DaoManager;

    .line 44
    const-string/jumbo v0, "sport_mode_share"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->preferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method public isMetric()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportConfigure;->isMetric:Z

    return v0
.end method

.method public setChannelId(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->channelId:Ljava/lang/String;

    return-void
.end method

.method public setMetric(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->isMetric:Z

    return-void
.end method

.method public setNotificationIconId(I)V
    .locals 0

    .line 56
    iput p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->notificationIconId:I

    return-void
.end method

.method public setNumberTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->numberTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setPingFangBoldTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->pingFangBoldTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setSummaryProgressWidth(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->summaryProgressWidth:I

    return-void
.end method

.method public setUserInfo(Lcom/lhzl/sportmodule/bean/UserInfoBean;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportConfigure;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    return-void
.end method
