.class public Lcom/lhzl/sportmodule/service/SportDataService;
.super Landroid/app/Service;
.source "SportDataService.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;,
        Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;,
        Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;
    }
.end annotation


# instance fields
.field private curStepCount:I

.field private duration:J

.field private handler:Landroid/os/Handler;

.field private hasStepRecord:Z

.field private initialStepCount:I

.field private isGPSWork:Z

.field private locationListener:Landroid/location/LocationListener;

.field private locationManager:Landroid/location/LocationManager;

.field private final mBinder:Landroid/os/IBinder;

.field private mContext:Landroid/content/Context;

.field private previousPauseStepCount:I

.field private sportDataChangeListener:Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

.field private sportMode:I

.field private stepValueFlag:I

.field private timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 44
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 47
    new-instance v0, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/service/SportDataService$SportDataBinder;-><init>(Lcom/lhzl/sportmodule/service/SportDataService;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->mBinder:Landroid/os/IBinder;

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportDataChangeListener:Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    .line 52
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    .line 53
    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->isGPSWork:Z

    const-wide/16 v1, 0x0

    .line 57
    iput-wide v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->duration:J

    .line 58
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->hasStepRecord:Z

    .line 59
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->stepValueFlag:I

    .line 61
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->initialStepCount:I

    .line 63
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->previousPauseStepCount:I

    .line 65
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->curStepCount:I

    .line 100
    new-instance v0, Lcom/lhzl/sportmodule/service/SportDataService$1;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/service/SportDataService$1;-><init>(Lcom/lhzl/sportmodule/service/SportDataService;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationListener:Landroid/location/LocationListener;

    return-void
.end method

.method static synthetic access$000(Lcom/lhzl/sportmodule/service/SportDataService;)Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportDataChangeListener:Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lhzl/sportmodule/service/SportDataService;)J
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->duration:J

    return-wide v0
.end method

.method static synthetic access$208(Lcom/lhzl/sportmodule/service/SportDataService;)J
    .locals 4

    .line 44
    iget-wide v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->duration:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/lhzl/sportmodule/service/SportDataService;->duration:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/lhzl/sportmodule/service/SportDataService;)Landroid/os/Handler;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private startCountStep()V
    .locals 3

    .line 172
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/service/SportDataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    const/16 v1, 0x13

    .line 174
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x3

    .line 177
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    return-void
.end method

.method private startLocation()V
    .locals 9

    .line 219
    const-string/jumbo v0, "startLocation-------------startLocation"

    const-string v1, "TAG"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationManager:Landroid/location/LocationManager;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v0

    .line 226
    const-string v2, "gps"

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 229
    const-string v0, "is GPS"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 230
    :cond_1
    const-string v2, "network"

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 233
    const-string v0, "is network"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    move-object v4, v2

    if-eqz v4, :cond_3

    .line 236
    iget-object v3, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationManager:Landroid/location/LocationManager;

    const/high16 v7, 0x3f800000    # 1.0f

    iget-object v8, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationListener:Landroid/location/LocationListener;

    const-wide/16 v5, 0x3e8

    invoke-virtual/range {v3 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    :cond_3
    return-void
.end method

.method private stopCountStep()V
    .locals 1

    const/4 v0, 0x0

    .line 183
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->hasStepRecord:Z

    .line 184
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->initialStepCount:I

    .line 185
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->stepValueFlag:I

    .line 186
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->curStepCount:I

    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->previousPauseStepCount:I

    .line 188
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/service/SportDataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_0
    return-void
.end method

.method private stopLocation()V
    .locals 2

    .line 241
    const-string v0, "TAG"

    const-string/jumbo v1, "stopLocation-------------stopLocation"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationListener:Landroid/location/LocationListener;

    if-eqz v0, :cond_0

    .line 243
    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationManager:Landroid/location/LocationManager;

    invoke-virtual {v1, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    const/4 v0, 0x0

    .line 244
    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationListener:Landroid/location/LocationListener;

    :cond_0
    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2

    .line 279
    const-string/jumbo v0, "sportMode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 282
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startCountStep()V

    .line 283
    :cond_0
    iget p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    .line 284
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startLocation()V

    .line 286
    :cond_1
    iget-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->mBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 5

    .line 69
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 70
    iput-object p0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->mContext:Landroid/content/Context;

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 72
    new-instance v0, Landroid/app/Notification;

    invoke-direct {v0}, Landroid/app/Notification;-><init>()V

    invoke-virtual {p0, v2, v0}, Lcom/lhzl/sportmodule/service/SportDataService;->startForeground(ILandroid/app/Notification;)V

    goto :goto_0

    .line 74
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/lhzl/sportmodule/SportActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 75
    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->mContext:Landroid/content/Context;

    const/high16 v3, 0xc000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 76
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/sportmodule/SportConfigure;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$string;->app_name:I

    .line 78
    invoke-virtual {p0, v1}, Lcom/lhzl/sportmodule/service/SportDataService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$string;->sport_notif_service:I

    .line 79
    invoke-virtual {p0, v1}, Lcom/lhzl/sportmodule/service/SportDataService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 80
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/SportConfigure;->getNotificationIconId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 81
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSound(Landroid/net/Uri;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [J

    const-wide/16 v3, 0x0

    aput-wide v3, v1, v2

    .line 82
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setVibrate([J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 84
    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 86
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/16 v3, 0xa

    if-lt v1, v2, :cond_1

    const/16 v1, 0x8

    .line 87
    invoke-virtual {p0, v3, v0, v1}, Lcom/lhzl/sportmodule/service/SportDataService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 89
    :cond_1
    invoke-virtual {p0, v3, v0}, Lcom/lhzl/sportmodule/service/SportDataService;->startForeground(ILandroid/app/Notification;)V

    .line 93
    :goto_0
    const-string v0, "location"

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/service/SportDataService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->locationManager:Landroid/location/LocationManager;

    .line 94
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 266
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->stopLocation()V

    .line 267
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 3

    .line 196
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->stepValueFlag:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    add-int/2addr v0, v1

    .line 197
    iput v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->stepValueFlag:I

    goto :goto_0

    .line 199
    :cond_0
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->hasStepRecord:Z

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 200
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v2

    float-to-int p1, p1

    iput p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->initialStepCount:I

    .line 202
    iput-boolean v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->hasStepRecord:Z

    goto :goto_0

    .line 205
    :cond_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v2

    float-to-int p1, p1

    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->initialStepCount:I

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->previousPauseStepCount:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->curStepCount:I

    .line 207
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportDataChangeListener:Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    if-eqz v0, :cond_2

    .line 208
    invoke-interface {v0, p1}, Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;->onStepUpdate(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 292
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public restoreSport(JI)V
    .locals 0

    .line 143
    iput-wide p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->duration:J

    .line 144
    iput p3, p0, Lcom/lhzl/sportmodule/service/SportDataService;->previousPauseStepCount:I

    .line 145
    iget p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    .line 146
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startCountStep()V

    .line 147
    :cond_0
    iget p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    .line 148
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startLocation()V

    .line 149
    :cond_1
    iget-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    if-nez p1, :cond_2

    .line 150
    new-instance p1, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;-><init>(Lcom/lhzl/sportmodule/service/SportDataService;Lcom/lhzl/sportmodule/service/SportDataService$1;)V

    iput-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    .line 151
    :cond_2
    iget-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setLocationUpdateListener(Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportDataChangeListener:Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;

    return-void
.end method

.method public sportContinue()V
    .locals 4

    .line 163
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 164
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startCountStep()V

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    if-eqz v0, :cond_1

    .line 167
    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public sportPause()V
    .locals 2

    .line 155
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 156
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->stopCountStep()V

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    if-eqz v0, :cond_1

    .line 159
    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public sportStart()V
    .locals 2

    .line 133
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 134
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startCountStep()V

    .line 135
    :cond_0
    iget v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->sportMode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    .line 136
    invoke-direct {p0}, Lcom/lhzl/sportmodule/service/SportDataService;->startLocation()V

    .line 137
    :cond_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    if-nez v0, :cond_2

    .line 138
    new-instance v0, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;-><init>(Lcom/lhzl/sportmodule/service/SportDataService;Lcom/lhzl/sportmodule/service/SportDataService$1;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    .line 139
    :cond_2
    iget-object v0, p0, Lcom/lhzl/sportmodule/service/SportDataService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lhzl/sportmodule/service/SportDataService;->timeRunnable:Lcom/lhzl/sportmodule/service/SportDataService$TimeRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
