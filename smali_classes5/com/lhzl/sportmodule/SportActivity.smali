.class public Lcom/lhzl/sportmodule/SportActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SportActivity.java"

# interfaces
.implements Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;
.implements Lcom/google/android/gms/maps/OnMapReadyCallback;
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final MAPVIEW_BUNDLE_KEY:Ljava/lang/String; = "MapViewBundleKey"


# instance fields
.field private final KM_TO_MILE:D

.field private accuracy:F

.field private averageSpeed:D

.field private burnedTv:Landroid/widget/TextView;

.field private cadenceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private calorieCoefficient:D

.field private climbList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private countDownFl:Landroid/widget/FrameLayout;

.field private countDownTv:Landroid/widget/TextView;

.field private curLatLng:Lcom/google/android/gms/maps/model/LatLng;

.field private curSpeed:D

.field private curStepCount:I

.field private dataRightDesTv:Lcom/ys/module/view/MarqueeTextView;

.field private dataRightTv:Lcom/ys/module/view/MarqueeTextView;

.field private dateFormat:Ljava/text/SimpleDateFormat;

.field private decimalFormat:Ljava/text/DecimalFormat;

.field private distance:D

.field private distanceFlag:I

.field private distanceTv:Landroid/widget/TextView;

.field private distanceUnitTv:Landroid/widget/TextView;

.field private duration:J

.field private durationTv:Landroid/widget/TextView;

.field private fastestSpeed:D

.field private gpsLl:Landroid/widget/LinearLayout;

.field private gpsStatusImg:Landroid/widget/ImageView;

.field private gpsTv:Landroid/widget/TextView;

.field private isGPSWork:Z

.field private isKeepScreenOn:Z

.field private isMoveCamera:Z

.field private isPause:Z

.field private isRestore:Z

.field private isSportEnd:Z

.field private keepScreenOnRl:Landroid/widget/RelativeLayout;

.field private lastAltitude:Ljava/lang/Double;

.field private lastLatLng:Lcom/google/android/gms/maps/model/LatLng;

.field private mAltitude:D

.field private mConnection:Landroid/content/ServiceConnection;

.field private mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

.field private mMapView:Lcom/google/android/gms/maps/MapView;

.field private mPathSmoothTool:Lcom/lhzl/sportmodule/utils/PathSmoothTool;

.field private mapDistanceUnitTv:Landroid/widget/TextView;

.field private maxFlag:F

.field private paceFastest:D

.field private paceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;"
        }
    .end annotation
.end field

.field private paceSlowest:D

.field private paceTime:J

.field private pathLinePointList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;",
            ">;>;"
        }
    .end annotation
.end field

.field private pauseTv:Landroid/widget/TextView;

.field private pauseViewLl:Landroid/widget/LinearLayout;

.field private positionBitmap:Landroid/graphics/Bitmap;

.field private positionMarker:Lcom/google/android/gms/maps/model/Marker;

.field private showMapTv:Landroid/widget/TextView;

.field private speedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private sportAverageSpeedTv:Landroid/widget/TextView;

.field private sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

.field private sportDataRl:Landroid/widget/ScrollView;

.field private sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

.field private sportHideMapImg:Landroid/widget/ImageView;

.field private sportMapAverageSpeedTv:Landroid/widget/TextView;

.field private sportMapBurnedTv:Landroid/widget/TextView;

.field private sportMapDataRl:Landroid/widget/RelativeLayout;

.field private sportMapDistanceTv:Landroid/widget/TextView;

.field private sportMapDurationTv:Landroid/widget/TextView;

.field private sportMode:I

.field private sportPathList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;>;"
        }
    .end annotation
.end field

.field private startBitmap:Landroid/graphics/Bitmap;

.field private startLatLng:Lcom/google/android/gms/maps/model/LatLng;

.field private startTime:J

.field private statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

.field private statusView:Landroid/view/View;

.field private strideList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private titleTv:Landroid/widget/TextView;

.field private totalClimb:D

.field private trackPolylineList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/Polyline;",
            ">;"
        }
    .end annotation
.end field

.field private userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 68
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mPathSmoothTool:Lcom/lhzl/sportmodule/utils/PathSmoothTool;

    .line 107
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyyy-MM-dd"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    .line 108
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "0.00"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    .line 109
    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    .line 110
    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    const-wide/16 v1, 0x0

    .line 117
    iput-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    .line 118
    iput-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    const-wide/16 v3, 0x0

    .line 119
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    .line 120
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->trackPolylineList:Ljava/util/List;

    .line 122
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    .line 124
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 126
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->cadenceList:Ljava/util/List;

    .line 128
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->strideList:Ljava/util/List;

    .line 130
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->climbList:Ljava/util/List;

    .line 132
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    .line 134
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->speedList:Ljava/util/List;

    .line 141
    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    .line 145
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    .line 148
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    .line 150
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->totalClimb:D

    .line 152
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isGPSWork:Z

    .line 153
    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    .line 154
    iput-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceTime:J

    .line 155
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isPause:Z

    .line 156
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 157
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    .line 158
    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->curSpeed:D

    .line 159
    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/high16 v1, 0x41700000    # 15.0f

    .line 160
    iput v1, p0, Lcom/lhzl/sportmodule/SportActivity;->maxFlag:F

    .line 161
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    .line 162
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    const/4 v0, 0x1

    .line 165
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isMoveCamera:Z

    const-wide v0, 0x3fe3df3b645a1cacL    # 0.621

    .line 167
    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->KM_TO_MILE:D

    .line 1047
    new-instance v0, Lcom/lhzl/sportmodule/SportActivity$3;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/SportActivity$3;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/lhzl/sportmodule/SportActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownFl:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/service/SportDataService;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

    return-object p0
.end method

.method static synthetic access$102(Lcom/lhzl/sportmodule/SportActivity;Lcom/lhzl/sportmodule/service/SportDataService;)Lcom/lhzl/sportmodule/service/SportDataService;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

    return-object p1
.end method

.method static synthetic access$200(Lcom/lhzl/sportmodule/SportActivity;)Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    return p0
.end method

.method static synthetic access$300(Lcom/lhzl/sportmodule/SportActivity;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/lhzl/sportmodule/SportActivity;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    return p0
.end method

.method static synthetic access$500(Lcom/lhzl/sportmodule/SportActivity;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    return-wide v0
.end method

.method static synthetic access$502(Lcom/lhzl/sportmodule/SportActivity;J)J
    .locals 0

    .line 68
    iput-wide p1, p0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    return-wide p1
.end method

.method static synthetic access$600(Lcom/lhzl/sportmodule/SportActivity;)Lcom/lhzl/sportmodule/database/bean/SportDataBean;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    return-object p0
.end method

.method static synthetic access$602(Lcom/lhzl/sportmodule/SportActivity;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Lcom/lhzl/sportmodule/database/bean/SportDataBean;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    return-object p1
.end method

.method private addPathLine(Landroid/location/Location;D)V
    .locals 4

    const/4 v0, 0x0

    .line 407
    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    const-wide v0, 0x407f400000000000L    # 500.0

    cmpl-double p2, p2, v0

    const/4 p3, 0x1

    if-lez p2, :cond_1

    .line 411
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, p3, :cond_0

    .line 412
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-interface {p2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 414
    :cond_0
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 415
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 416
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 418
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 419
    new-instance p3, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result p1

    float-to-double v1, p1

    invoke-direct {p3, v0, v1, v2}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;-><init>(Lcom/google/android/gms/maps/model/LatLng;D)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 422
    :cond_1
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 423
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    new-instance p3, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result p1

    float-to-double v1, p1

    invoke-direct {p3, v0, v1, v2}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;-><init>(Lcom/google/android/gms/maps/model/LatLng;D)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 427
    :goto_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->trackPolylineList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_2

    .line 428
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->trackPolylineList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/maps/model/Polyline;

    .line 429
    invoke-virtual {p2}, Lcom/google/android/gms/maps/model/Polyline;->remove()V

    goto :goto_1

    :cond_2
    const-wide/16 p1, 0x0

    .line 433
    iput-wide p1, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    .line 453
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 454
    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    invoke-static {p2}, Lcom/lhzl/sportmodule/utils/SportUtils;->getDistance(Ljava/util/List;)Ljava/lang/Double;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    .line 455
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    if-eqz p3, :cond_3

    .line 457
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->trackPolylineList:Ljava/util/List;

    new-instance v1, Lcom/google/android/gms/maps/model/PolylineOptions;

    invoke-direct {v1}, Lcom/google/android/gms/maps/model/PolylineOptions;-><init>()V

    .line 458
    invoke-virtual {v1, p2}, Lcom/google/android/gms/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/google/android/gms/maps/model/PolylineOptions;

    move-result-object p2

    .line 459
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lhzl/sportmodule/R$color;->poly_line:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->color(I)Lcom/google/android/gms/maps/model/PolylineOptions;

    move-result-object p2

    const/high16 v1, 0x41700000    # 15.0f

    .line 460
    invoke-virtual {p2, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->width(F)Lcom/google/android/gms/maps/model/PolylineOptions;

    move-result-object p2

    .line 457
    invoke-virtual {p3, p2}, Lcom/google/android/gms/maps/GoogleMap;->addPolyline(Lcom/google/android/gms/maps/model/PolylineOptions;)Lcom/google/android/gms/maps/model/Polyline;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 466
    :cond_4
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->positionMarker:Lcom/google/android/gms/maps/model/Marker;

    if-eqz p1, :cond_5

    .line 467
    invoke-virtual {p1}, Lcom/google/android/gms/maps/model/Marker;->remove()V

    .line 469
    :cond_5
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    if-eqz p1, :cond_6

    .line 470
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->positionBitmap:Landroid/graphics/Bitmap;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {p2, p3, v0, v0}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;FF)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->positionMarker:Lcom/google/android/gms/maps/model/Marker;

    .line 472
    iget-boolean p1, p0, Lcom/lhzl/sportmodule/SportActivity;->isMoveCamera:Z

    if-eqz p1, :cond_6

    .line 473
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    new-instance p2, Lcom/google/android/gms/maps/model/CameraPosition;

    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    .line 477
    invoke-virtual {v0}, Lcom/google/android/gms/maps/GoogleMap;->getCameraPosition()Lcom/google/android/gms/maps/model/CameraPosition;

    move-result-object v0

    iget v0, v0, Lcom/google/android/gms/maps/model/CameraPosition;->zoom:F

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    .line 478
    invoke-virtual {v1}, Lcom/google/android/gms/maps/GoogleMap;->getCameraPosition()Lcom/google/android/gms/maps/model/CameraPosition;

    move-result-object v1

    iget v1, v1, Lcom/google/android/gms/maps/model/CameraPosition;->tilt:F

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    .line 479
    invoke-virtual {v2}, Lcom/google/android/gms/maps/GoogleMap;->getCameraPosition()Lcom/google/android/gms/maps/model/CameraPosition;

    move-result-object v2

    iget v2, v2, Lcom/google/android/gms/maps/model/CameraPosition;->bearing:F

    invoke-direct {p2, p3, v0, v1, v2}, Lcom/google/android/gms/maps/model/CameraPosition;-><init>(Lcom/google/android/gms/maps/model/LatLng;FFF)V

    .line 474
    invoke-static {p2}, Lcom/google/android/gms/maps/CameraUpdateFactory;->newCameraPosition(Lcom/google/android/gms/maps/model/CameraPosition;)Lcom/google/android/gms/maps/CameraUpdate;

    move-result-object p2

    .line 473
    invoke-virtual {p1, p2}, Lcom/google/android/gms/maps/GoogleMap;->moveCamera(Lcom/google/android/gms/maps/CameraUpdate;)V

    .line 484
    :cond_6
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->lastLatLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 487
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->calculateDistanceData()V

    return-void
.end method

.method private calculateDistanceData()V
    .locals 15

    .line 664
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v0

    const-wide v1, 0x408f400000000000L    # 1000.0

    iget-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    div-double/2addr v3, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide v0, 0x3fe3df3b645a1cacL    # 0.621

    mul-double/2addr v3, v0

    .line 668
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getWeight()I

    move-result v0

    if-eqz v0, :cond_1

    .line 669
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getWeight()I

    move-result v0

    goto :goto_1

    :cond_1
    const/16 v0, 0x32

    :goto_1
    int-to-double v0, v0

    mul-double/2addr v0, v3

    .line 671
    iget-wide v5, p0, Lcom/lhzl/sportmodule/SportActivity;->calorieCoefficient:D

    mul-double/2addr v0, v5

    double-to-int v0, v0

    .line 672
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->burnedTv:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 673
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapBurnedTv:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    double-to-int v0, v3

    .line 676
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_7

    .line 677
    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    iget-wide v5, p0, Lcom/lhzl/sportmodule/SportActivity;->paceTime:J

    sub-long/2addr v1, v5

    long-to-double v1, v1

    const-wide/high16 v5, 0x404e000000000000L    # 60.0

    div-double v10, v1, v5

    .line 678
    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    const-wide/16 v5, 0x0

    cmpl-double v5, v1, v5

    if-nez v5, :cond_2

    .line 679
    iput-wide v10, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 680
    iput-wide v10, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    goto :goto_2

    .line 682
    :cond_2
    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 683
    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    .line 686
    :goto_2
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    new-instance v2, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    iget-wide v8, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    int-to-double v12, v0

    const/4 v14, 0x1

    move-object v7, v2

    invoke-direct/range {v7 .. v14}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;-><init>(JDDZ)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 687
    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceTime:J

    .line 688
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    .line 689
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_6

    const/16 v1, 0xa

    if-eq v0, v1, :cond_5

    const/16 v1, 0x15

    if-eq v0, v1, :cond_4

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_3

    goto :goto_3

    .line 703
    :cond_3
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    invoke-virtual {v0, v1, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration42Km(J)V

    goto :goto_3

    .line 699
    :cond_4
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    invoke-virtual {v0, v1, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration21Km(J)V

    goto :goto_3

    .line 695
    :cond_5
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    invoke-virtual {v0, v1, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration10Km(J)V

    goto :goto_3

    .line 691
    :cond_6
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    invoke-virtual {v0, v1, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration5Km(J)V

    .line 709
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v1, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 710
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    .line 711
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDistanceTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v1, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    return-void
.end method

.method private endSport()V
    .locals 4

    .line 716
    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_1

    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    const-wide/16 v2, 0xf

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 736
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    .line 738
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->saveData()V

    .line 739
    const-string/jumbo v0, "share_name_restore_sport_id"

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 740
    const-string/jumbo v0, "share_name_restore_path_list"

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 741
    invoke-static {}, Lcom/lhzl/sportmodule/observer/SportEndHelper;->getInstance()Lcom/lhzl/sportmodule/observer/SportEndHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/observer/SportEndHelper;->notifySportEnd()V

    .line 742
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->finish()V

    return-void

    .line 717
    :cond_1
    :goto_0
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/lhzl/sportmodule/R$string;->sport_can_not_save_msg:I

    .line 718
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setMessage(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_end:I

    new-instance v2, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    .line 719
    invoke-virtual {v0, v1, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(ILcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    sget v1, Lcom/lhzl/sportmodule/R$string;->sport_continue:I

    new-instance v2, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda1;-><init>()V

    .line 729
    invoke-virtual {v0, v1, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(ILcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    .line 731
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object v0

    const/4 v1, 0x0

    .line 732
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->setCancelable(Z)V

    .line 733
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    return-void
.end method

.method private getBounds(Ljava/util/List;)Lcom/google/android/gms/maps/model/LatLngBounds;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/maps/model/LatLng;",
            ">;)",
            "Lcom/google/android/gms/maps/model/LatLngBounds;"
        }
    .end annotation

    .line 1032
    invoke-static {}, Lcom/google/android/gms/maps/model/LatLngBounds;->builder()Lcom/google/android/gms/maps/model/LatLngBounds$Builder;

    move-result-object v0

    if-nez p1, :cond_0

    .line 1034
    invoke-virtual {v0}, Lcom/google/android/gms/maps/model/LatLngBounds$Builder;->build()Lcom/google/android/gms/maps/model/LatLngBounds;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 1036
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1037
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/maps/model/LatLngBounds$Builder;->include(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1039
    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/maps/model/LatLngBounds$Builder;->build()Lcom/google/android/gms/maps/model/LatLngBounds;

    move-result-object p1

    return-object p1
.end method

.method private initView()V
    .locals 7

    .line 304
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-nez v0, :cond_0

    .line 305
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_walking:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_0
    if-ne v0, v4, :cond_1

    .line 307
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_run:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    .line 309
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_cycling:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(I)V

    .line 310
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightDesTv:Lcom/ys/module/view/MarqueeTextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_hr:I

    invoke-virtual {v0, v5}, Lcom/ys/module/view/MarqueeTextView;->setText(I)V

    .line 311
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightTv:Lcom/ys/module/view/MarqueeTextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v0, v5}, Lcom/ys/module/view/MarqueeTextView;->setTextSize(F)V

    .line 312
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightTv:Lcom/ys/module/view/MarqueeTextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_no_hr_device:I

    invoke-virtual {v0, v5}, Lcom/ys/module/view/MarqueeTextView;->setText(I)V

    const/high16 v0, 0x41c80000    # 25.0f

    .line 313
    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->maxFlag:F

    goto :goto_0

    :cond_2
    if-ne v0, v1, :cond_3

    .line 315
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_indoor_running:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(I)V

    .line 316
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->showMapTv:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 317
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsLl:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 319
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceUnitTv:Landroid/widget/TextView;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v5

    if-eqz v5, :cond_4

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_km:I

    goto :goto_1

    :cond_4
    sget v5, Lcom/lhzl/sportmodule/R$string;->text_mile:I

    :goto_1
    invoke-virtual {p0, v5}, Lcom/lhzl/sportmodule/SportActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 320
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mapDistanceUnitTv:Landroid/widget/TextView;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v5

    if-eqz v5, :cond_5

    sget v5, Lcom/lhzl/sportmodule/R$string;->text_km:I

    goto :goto_2

    :cond_5
    sget v5, Lcom/lhzl/sportmodule/R$string;->text_mile:I

    :goto_2
    invoke-virtual {p0, v5}, Lcom/lhzl/sportmodule/SportActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0xa

    .line 321
    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceTv:Landroid/widget/TextView;

    const/4 v6, 0x0

    aput-object v5, v0, v6

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDistanceTv:Landroid/widget/TextView;

    aput-object v5, v0, v4

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->durationTv:Landroid/widget/TextView;

    aput-object v5, v0, v2

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDurationTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->burnedTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapBurnedTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportAverageSpeedTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapAverageSpeedTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightTv:Lcom/ys/module/view/MarqueeTextView;

    aput-object v1, v0, v3

    const/16 v1, 0x9

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/SportTypefaceUtils;->setNumTypeface([Landroid/widget/TextView;)V

    .line 323
    new-array v0, v4, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    aput-object v1, v0, v6

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/SportTypefaceUtils;->setPingFangBold([Landroid/widget/TextView;)V

    return-void
.end method

.method private initViews()V
    .locals 1

    .line 267
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_keep_on_rl:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->keepScreenOnRl:Landroid/widget/RelativeLayout;

    .line 268
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_mapView:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/maps/MapView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    .line 269
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_count_down_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownTv:Landroid/widget/TextView;

    .line 270
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_count_down_fl:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownFl:Landroid/widget/FrameLayout;

    .line 271
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_status_view:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->statusView:Landroid/view/View;

    .line 272
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_title_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    .line 273
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_gps_img:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsStatusImg:Landroid/widget/ImageView;

    .line 274
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_gps_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsTv:Landroid/widget/TextView;

    .line 275
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_distance_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceTv:Landroid/widget/TextView;

    .line 276
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_duration_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->durationTv:Landroid/widget/TextView;

    .line 277
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_burned_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->burnedTv:Landroid/widget/TextView;

    .line 278
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_data_right_description_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/ys/module/view/MarqueeTextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightDesTv:Lcom/ys/module/view/MarqueeTextView;

    .line 279
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_data_right_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/ys/module/view/MarqueeTextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightTv:Lcom/ys/module/view/MarqueeTextView;

    .line 280
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_pause_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseTv:Landroid/widget/TextView;

    .line 281
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_pause_view_ll:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseViewLl:Landroid/widget/LinearLayout;

    .line 282
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_show_map_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->showMapTv:Landroid/widget/TextView;

    .line 283
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_hide_map_img:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportHideMapImg:Landroid/widget/ImageView;

    .line 284
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_distance_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDistanceTv:Landroid/widget/TextView;

    .line 285
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_burned_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapBurnedTv:Landroid/widget/TextView;

    .line 286
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_duration_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDurationTv:Landroid/widget/TextView;

    .line 287
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_data_rl:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDataRl:Landroid/widget/RelativeLayout;

    .line 288
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_data_rl:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataRl:Landroid/widget/ScrollView;

    .line 289
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_average_speed_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapAverageSpeedTv:Landroid/widget/TextView;

    .line 290
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_average_speed_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportAverageSpeedTv:Landroid/widget/TextView;

    .line 291
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_gps_ll:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsLl:Landroid/widget/LinearLayout;

    .line 292
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_distance_unit_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceUnitTv:Landroid/widget/TextView;

    .line 293
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_map_distance_unit_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mapDistanceUnitTv:Landroid/widget/TextView;

    .line 295
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_end_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_continue_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->showMapTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportHideMapImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownFl:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$endSport$3(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 0

    .line 730
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->dismiss()V

    return-void
.end method

.method private restoreSport()V
    .locals 9

    .line 746
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSportMode()I

    move-result v0

    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    .line 747
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    .line 748
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStep()I

    move-result v0

    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    .line 749
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimb()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->totalClimb:D

    .line 750
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    .line 752
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 753
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeed()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    .line 754
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    .line 755
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->cadenceList:Ljava/util/List;

    .line 756
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->strideList:Ljava/util/List;

    .line 757
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->climbList:Ljava/util/List;

    .line 758
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    .line 760
    new-instance v0, Lcom/lhzl/sportmodule/SportActivity$2;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/SportActivity$2;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    .line 761
    invoke-virtual {v0}, Lcom/lhzl/sportmodule/SportActivity$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 760
    const-string/jumbo v1, "share_name_restore_path_list"

    invoke-static {v1, v0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->getShareData(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 763
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    .line 766
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_1

    .line 767
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->startLatLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 768
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 769
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->lastLatLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 772
    :cond_1
    iget-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-double v5, v0

    const-wide v7, 0x408f400000000000L    # 1000.0

    mul-double/2addr v5, v7

    sub-double/2addr v3, v5

    const-wide/16 v5, 0x0

    cmpl-double v0, v3, v5

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 773
    :cond_2
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 776
    :cond_3
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 777
    :goto_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    if-nez v1, :cond_4

    .line 779
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v2

    iput-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 780
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v2

    iput-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    goto :goto_1

    .line 782
    :cond_4
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 783
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->getPace()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 788
    :cond_5
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->onStepUpdate(I)V

    .line 789
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportAverageSpeedTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 790
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    div-double/2addr v2, v7

    goto :goto_2

    :cond_6
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    div-double/2addr v2, v7

    const-wide v4, 0x3fe3df3b645a1cacL    # 0.621

    mul-double/2addr v2, v4

    :goto_2
    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private saveData()V
    .locals 19

    move-object/from16 v0, p0

    .line 794
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->burnedTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 795
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setUserId(Ljava/lang/String;)V

    .line 796
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDate(Ljava/lang/String;)V

    .line 797
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setMac(Ljava/lang/String;)V

    .line 798
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-boolean v4, v0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    invoke-virtual {v2, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setIsEnd(Z)V

    .line 799
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget v4, v0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    invoke-virtual {v2, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSportMode(I)V

    .line 800
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    invoke-virtual {v2, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDistance(D)V

    .line 801
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget v4, v0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    invoke-virtual {v2, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStep(I)V

    .line 802
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->totalClimb:D

    invoke-virtual {v2, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setClimb(D)V

    .line 803
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setEndTime(J)V

    .line 804
    iget v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x3

    if-eq v2, v6, :cond_1

    .line 805
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 806
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 807
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v7}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v7

    iget-wide v7, v7, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ";"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 809
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v8

    iget-wide v8, v8, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 806
    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStartPoint(Ljava/lang/String;)V

    .line 810
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 811
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    iget-object v9, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 812
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v5

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v8

    iget-wide v8, v8, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v7, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 814
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    iget-object v8, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    .line 815
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    invoke-virtual {v7}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v7

    iget-wide v7, v7, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 810
    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setEndPoint(Ljava/lang/String;)V

    goto :goto_0

    .line 817
    :cond_0
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStartPoint(Ljava/lang/String;)V

    .line 818
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setEndPoint(Ljava/lang/String;)V

    .line 821
    :cond_1
    :goto_0
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPathLinePointList(Ljava/util/List;)V

    .line 822
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v2, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setCalorie(I)V

    .line 823
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v7, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    invoke-virtual {v2, v7, v8}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSpeed(D)V

    .line 824
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v7, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    long-to-double v7, v7

    const-wide/high16 v9, 0x404e000000000000L    # 60.0

    div-double/2addr v7, v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    const-wide v13, 0x408f400000000000L    # 1000.0

    div-double/2addr v11, v13

    div-double/2addr v7, v11

    invoke-virtual {v2, v7, v8}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPace(D)V

    .line 825
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget v3, v0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    int-to-float v3, v3

    iget-wide v7, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    long-to-float v7, v7

    const/high16 v8, 0x42700000    # 60.0f

    div-float/2addr v7, v8

    div-float/2addr v3, v7

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setAverageCadence(I)V

    .line 826
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget v3, v0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    iget-wide v7, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    const-wide/high16 v11, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v11

    int-to-double v3, v3

    div-double/2addr v7, v3

    double-to-int v4, v7

    :goto_1
    invoke-virtual {v2, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setAverageStride(I)V

    .line 827
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->cadenceList:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setCadenceList(Ljava/util/List;)V

    .line 828
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->strideList:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStrideList(Ljava/util/List;)V

    .line 829
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->climbList:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setClimbList(Ljava/util/List;)V

    .line 830
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    invoke-virtual {v2, v3, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration(J)V

    .line 831
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->fastestSpeed:D

    invoke-virtual {v2, v3, v4}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setFastestSpeed(D)V

    .line 833
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->paceList:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 834
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const-wide/16 v7, 0x0

    if-eqz v3, :cond_3

    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    int-to-double v11, v11

    mul-double/2addr v11, v13

    sub-double/2addr v3, v11

    cmpl-double v3, v3, v7

    if-lez v3, :cond_6

    .line 835
    :cond_3
    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->paceTime:J

    sub-long/2addr v3, v11

    long-to-double v3, v3

    div-double/2addr v3, v9

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    int-to-double v11, v11

    mul-double/2addr v11, v13

    sub-double/2addr v9, v11

    div-double/2addr v9, v13

    div-double v14, v3, v9

    .line 836
    iget-boolean v3, v0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    if-eqz v3, :cond_5

    .line 837
    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v9, v3, v7

    if-nez v9, :cond_4

    .line 838
    iput-wide v14, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 839
    iput-wide v14, v0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    goto :goto_2

    .line 841
    :cond_4
    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    iput-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    .line 842
    iget-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    iput-wide v3, v0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    .line 845
    :cond_5
    :goto_2
    new-instance v3, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;

    iget-wide v12, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    const/16 v18, 0x0

    move-object v11, v3

    move-wide/from16 v16, v9

    invoke-direct/range {v11 .. v18}, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;-><init>(JDDZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 847
    :cond_6
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceFastest(D)V

    .line 848
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->paceSlowest:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceSlowest(D)V

    .line 849
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceList(Ljava/util/List;)V

    .line 850
    iget-object v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->speedList:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSpeedList(Ljava/util/List;)V

    .line 852
    iget v2, v0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    if-eq v2, v6, :cond_8

    .line 853
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 854
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 855
    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_3

    .line 857
    :cond_7
    invoke-direct {v0, v2}, Lcom/lhzl/sportmodule/SportActivity;->getBounds(Ljava/util/List;)Lcom/google/android/gms/maps/model/LatLngBounds;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 859
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v4, v2, Lcom/google/android/gms/maps/model/LatLngBounds;->northeast:Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v9, v4, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setNortheastLat(D)V

    .line 860
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v4, v2, Lcom/google/android/gms/maps/model/LatLngBounds;->northeast:Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v9, v4, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setNortheastLng(D)V

    .line 861
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v4, v2, Lcom/google/android/gms/maps/model/LatLngBounds;->southwest:Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v9, v4, Lcom/google/android/gms/maps/model/LatLng;->latitude:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSouthwestLat(D)V

    .line 862
    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iget-object v2, v2, Lcom/google/android/gms/maps/model/LatLngBounds;->southwest:Lcom/google/android/gms/maps/model/LatLng;

    iget-wide v9, v2, Lcom/google/android/gms/maps/model/LatLng;->longitude:D

    invoke-virtual {v3, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSouthwestLng(D)V

    .line 866
    :cond_8
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object v2

    iget-object v3, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v2, v3}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->saveOrUpdate(Ljava/lang/Object;)J

    move-result-wide v2

    .line 867
    iget-boolean v4, v0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    if-nez v4, :cond_9

    .line 868
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/JsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v4, "share_name_restore_path_list"

    invoke-static {v4, v1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->saveData(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 869
    const-string/jumbo v1, "share_name_restore_sport_id"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->saveData(Ljava/lang/String;Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 871
    :cond_9
    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getSportTimes()I

    move-result v9

    add-int/2addr v9, v5

    invoke-virtual {v4, v9}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setSportTimes(I)V

    .line 872
    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCalorie()I

    move-result v9

    add-int/2addr v9, v1

    invoke-virtual {v4, v9}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCalorie(I)V

    .line 873
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDistance()D

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    add-double/2addr v9, v11

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setDistance(D)V

    .line 874
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDuration()J

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    add-long/2addr v9, v11

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setDuration(J)V

    .line 875
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFarthestDistance()D

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    cmpg-double v1, v9, v11

    if-gez v1, :cond_a

    .line 876
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFarthestDistance(D)V

    .line 877
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFarthestDistanceDate(Ljava/lang/String;)V

    .line 879
    :cond_a
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getLongestDuration()J

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    cmp-long v1, v9, v11

    if-gez v1, :cond_b

    .line 880
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setLongestDuration(J)V

    .line 881
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setLongestDurationDate(Ljava/lang/String;)V

    .line 883
    :cond_b
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestSpeed()D

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    cmpg-double v1, v9, v11

    if-gez v1, :cond_c

    .line 884
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestSpeed(D)V

    .line 885
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestSpeedDate(Ljava/lang/String;)V

    .line 887
    :cond_c
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPace()D

    move-result-wide v9

    cmpl-double v1, v9, v7

    if-nez v1, :cond_d

    .line 888
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPace(D)V

    .line 889
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPaceDate(Ljava/lang/String;)V

    goto :goto_4

    .line 890
    :cond_d
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPace()D

    move-result-wide v9

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v1, v9, v11

    if-lez v1, :cond_e

    .line 891
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPace(D)V

    .line 892
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPaceDate(Ljava/lang/String;)V

    .line 894
    :cond_e
    :goto_4
    iget v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    if-eqz v1, :cond_26

    const-wide/16 v9, 0x0

    if-eq v1, v5, :cond_1d

    const/4 v4, 0x2

    if-eq v1, v4, :cond_18

    if-eq v1, v6, :cond_f

    goto/16 :goto_7

    .line 982
    :cond_f
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorDistance()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    add-double/2addr v4, v11

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorDistance(D)V

    .line 983
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFarthestDistance()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    cmpg-double v1, v4, v11

    if-gez v1, :cond_10

    .line 984
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFarthestDistance(D)V

    .line 985
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFarthestDistanceDate(Ljava/lang/String;)V

    .line 987
    :cond_10
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorLongestDuration()J

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    cmp-long v1, v4, v11

    if-gez v1, :cond_11

    .line 988
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorLongestDuration(J)V

    .line 989
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorLongestDurationDate(Ljava/lang/String;)V

    .line 991
    :cond_11
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestSpeed()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    cmpg-double v1, v4, v11

    if-gez v1, :cond_12

    .line 992
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestSpeed(D)V

    .line 993
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestSpeedDate(Ljava/lang/String;)V

    .line 995
    :cond_12
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPace()D

    move-result-wide v4

    cmpl-double v1, v4, v7

    if-nez v1, :cond_13

    .line 996
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPace(D)V

    .line 997
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPaceDate(Ljava/lang/String;)V

    goto :goto_5

    .line 998
    :cond_13
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPace()D

    move-result-wide v4

    iget-wide v6, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v1, v4, v6

    if-lez v1, :cond_14

    .line 999
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v6, v7}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPace(D)V

    .line 1000
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPaceDate(Ljava/lang/String;)V

    .line 1003
    :cond_14
    :goto_5
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_15

    .line 1004
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5Km(J)V

    .line 1005
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5KmDate(Ljava/lang/String;)V

    .line 1007
    :cond_15
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_16

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_16

    .line 1008
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10Km(J)V

    .line 1009
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10KmDate(Ljava/lang/String;)V

    .line 1011
    :cond_16
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_17

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_17

    .line 1012
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21Km(J)V

    .line 1013
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21KmDate(Ljava/lang/String;)V

    .line 1015
    :cond_17
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_2b

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_2b

    .line 1016
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42Km(J)V

    .line 1017
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42KmDate(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 959
    :cond_18
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingDistance()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    add-double/2addr v4, v9

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingDistance(D)V

    .line 960
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFarthestDistance()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    cmpg-double v1, v4, v9

    if-gez v1, :cond_19

    .line 961
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFarthestDistance(D)V

    .line 962
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFarthestDistanceDate(Ljava/lang/String;)V

    .line 964
    :cond_19
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingLongestDuration()J

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    cmp-long v1, v4, v9

    if-gez v1, :cond_1a

    .line 965
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingLongestDuration(J)V

    .line 966
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingLongestDurationDate(Ljava/lang/String;)V

    .line 968
    :cond_1a
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestSpeed()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    cmpg-double v1, v4, v9

    if-gez v1, :cond_1b

    .line 969
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestSpeed(D)V

    .line 970
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestSpeedDate(Ljava/lang/String;)V

    .line 972
    :cond_1b
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPace()D

    move-result-wide v4

    cmpl-double v1, v4, v7

    if-nez v1, :cond_1c

    .line 973
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPace(D)V

    .line 974
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPaceDate(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 975
    :cond_1c
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPace()D

    move-result-wide v4

    iget-wide v6, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v1, v4, v6

    if-lez v1, :cond_2b

    .line 976
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v6, v7}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPace(D)V

    .line 977
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPaceDate(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 919
    :cond_1d
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunDistance()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    add-double/2addr v4, v11

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunDistance(D)V

    .line 920
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFarthestDistance()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    cmpg-double v1, v4, v11

    if-gez v1, :cond_1e

    .line 921
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFarthestDistance(D)V

    .line 922
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFarthestDistanceDate(Ljava/lang/String;)V

    .line 924
    :cond_1e
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunLongestDuration()J

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    cmp-long v1, v4, v11

    if-gez v1, :cond_1f

    .line 925
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunLongestDuration(J)V

    .line 926
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunLongestDurationDate(Ljava/lang/String;)V

    .line 928
    :cond_1f
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestSpeed()D

    move-result-wide v4

    iget-wide v11, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    cmpg-double v1, v4, v11

    if-gez v1, :cond_20

    .line 929
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v11, v12}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestSpeed(D)V

    .line 930
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestSpeedDate(Ljava/lang/String;)V

    .line 932
    :cond_20
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPace()D

    move-result-wide v4

    cmpl-double v1, v4, v7

    if-nez v1, :cond_21

    .line 933
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPace(D)V

    .line 934
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPaceDate(Ljava/lang/String;)V

    goto :goto_6

    .line 935
    :cond_21
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPace()D

    move-result-wide v4

    iget-wide v6, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v1, v4, v6

    if-lez v1, :cond_22

    .line 936
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v6, v7}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPace(D)V

    .line 937
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPaceDate(Ljava/lang/String;)V

    .line 940
    :cond_22
    :goto_6
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_23

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_23

    .line 941
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5Km(J)V

    .line 942
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5KmDate(Ljava/lang/String;)V

    .line 944
    :cond_23
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_24

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_24

    .line 945
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10Km(J)V

    .line 946
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10KmDate(Ljava/lang/String;)V

    .line 948
    :cond_24
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_25

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_25

    .line 949
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21Km(J)V

    .line 950
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21KmDate(Ljava/lang/String;)V

    .line 952
    :cond_25
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_2b

    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v4

    cmp-long v1, v4, v9

    if-eqz v1, :cond_2b

    .line 953
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v4

    iget-object v6, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {v6}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42Km(J)V

    .line 954
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42KmDate(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 896
    :cond_26
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingDistance()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    add-double/2addr v4, v9

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingDistance(D)V

    .line 897
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFarthestDistance()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    cmpg-double v1, v4, v9

    if-gez v1, :cond_27

    .line 898
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFarthestDistance(D)V

    .line 899
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFarthestDistanceDate(Ljava/lang/String;)V

    .line 901
    :cond_27
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingLongestDuration()J

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    cmp-long v1, v4, v9

    if-gez v1, :cond_28

    .line 902
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingLongestDuration(J)V

    .line 903
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingLongestDurationDate(Ljava/lang/String;)V

    .line 905
    :cond_28
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestSpeed()D

    move-result-wide v4

    iget-wide v9, v0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    cmpg-double v1, v4, v9

    if-gez v1, :cond_29

    .line 906
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v9, v10}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestSpeed(D)V

    .line 907
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestSpeedDate(Ljava/lang/String;)V

    .line 909
    :cond_29
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPace()D

    move-result-wide v4

    cmpl-double v1, v4, v7

    if-nez v1, :cond_2a

    .line 910
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-wide v4, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    invoke-virtual {v1, v4, v5}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPace(D)V

    .line 911
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPaceDate(Ljava/lang/String;)V

    goto :goto_7

    .line 912
    :cond_2a
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPace()D

    move-result-wide v4

    iget-wide v6, v0, Lcom/lhzl/sportmodule/SportActivity;->paceFastest:D

    cmpl-double v1, v4, v6

    if-lez v1, :cond_2b

    .line 913
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v6, v7}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPace(D)V

    .line 914
    iget-object v1, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v5, v0, Lcom/lhzl/sportmodule/SportActivity;->startTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPaceDate(Ljava/lang/String;)V

    .line 1022
    :cond_2b
    :goto_7
    const-string/jumbo v1, "share_name_last_sport_data"

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-static {v1, v4}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->saveJsonData(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1024
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportStatisticsManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    move-result-object v1

    iget-object v4, v0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {v1, v4}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;->saveOrUpdate(Ljava/lang/Object;)J

    .line 1025
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/lhzl/sportmodule/SportSummaryActivity;

    invoke-direct {v1, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1026
    const-string v4, "selectRecordId"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1027
    invoke-virtual {v0, v1}, Lcom/lhzl/sportmodule/SportActivity;->startActivity(Landroid/content/Intent;)V

    :goto_8
    return-void
.end method

.method private setupMap()V
    .locals 2

    .line 557
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/GoogleMap;->getUiSettings()Lcom/google/android/gms/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/maps/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 558
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/GoogleMap;->getUiSettings()Lcom/google/android/gms/maps/UiSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/maps/UiSettings;->setZoomControlsEnabled(Z)V

    .line 559
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/GoogleMap;->getUiSettings()Lcom/google/android/gms/maps/UiSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/maps/UiSettings;->setCompassEnabled(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$endSport$2$com-lhzl-sportmodule-SportActivity(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;I)V
    .locals 0

    .line 720
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->dismiss()V

    const/4 p1, 0x1

    .line 721
    iput-boolean p1, p0, Lcom/lhzl/sportmodule/SportActivity;->isSportEnd:Z

    .line 722
    const-string/jumbo p1, "share_name_restore_sport_id"

    invoke-static {p1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 723
    const-string/jumbo p1, "share_name_restore_path_list"

    invoke-static {p1}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->clearShareData(Ljava/lang/String;)V

    .line 724
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 725
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object p1

    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->deleteByKey(Ljava/lang/Object;)V

    .line 727
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onLocationUpdate$0$com-lhzl-sportmodule-SportActivity()V
    .locals 2

    .line 343
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->accuracy:F

    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 344
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsStatusImg:Landroid/widget/ImageView;

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_gps_bad:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 346
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsStatusImg:Landroid/widget/ImageView;

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_gps_normal:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 348
    :cond_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->gpsStatusImg:Landroid/widget/ImageView;

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_gps_good:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method synthetic lambda$onStepUpdate$1$com-lhzl-sportmodule-SportActivity()V
    .locals 2

    .line 542
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 543
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->dataRightTv:Lcom/ys/module/view/MarqueeTextView;

    iget v1, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ys/module/view/MarqueeTextView;->setText(Ljava/lang/CharSequence;)V

    .line 545
    :cond_0
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 546
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->calculateDistanceData()V

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 620
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 621
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_pause_tv:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v0, :cond_1

    .line 623
    iput-boolean v2, p0, Lcom/lhzl/sportmodule/SportActivity;->isPause:Z

    .line 624
    iget-boolean p1, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    if-eqz p1, :cond_0

    .line 625
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->keepScreenOnRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v3}, Landroid/widget/RelativeLayout;->setKeepScreenOn(Z)V

    .line 627
    :cond_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseTv:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 628
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseViewLl:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 629
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/service/SportDataService;->sportPause()V

    goto :goto_0

    .line 630
    :cond_1
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_end_tv:I

    if-ne p1, v0, :cond_3

    .line 632
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/SportActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    if-eqz p1, :cond_2

    .line 634
    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->cancel(I)V

    .line 636
    :cond_2
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->endSport()V

    goto :goto_0

    .line 637
    :cond_3
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_continue_tv:I

    if-ne p1, v0, :cond_5

    .line 639
    iput-boolean v3, p0, Lcom/lhzl/sportmodule/SportActivity;->isPause:Z

    .line 640
    iget-boolean p1, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    if-eqz p1, :cond_4

    .line 641
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->keepScreenOnRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setKeepScreenOn(Z)V

    .line 643
    :cond_4
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseTv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 644
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pauseViewLl:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 645
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/service/SportDataService;->sportContinue()V

    goto :goto_0

    .line 646
    :cond_5
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_show_map_tv:I

    const/16 v2, 0x8

    if-ne p1, v0, :cond_6

    .line 648
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataRl:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 649
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportHideMapImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 650
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDataRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 651
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 652
    :cond_6
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_hide_map_img:I

    if-ne p1, v0, :cond_7

    .line 654
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportHideMapImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 655
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataRl:Landroid/widget/ScrollView;

    invoke-virtual {p1, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 656
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDataRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 657
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->titleTv:Landroid/widget/TextView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 658
    :cond_7
    sget p1, Lcom/lhzl/sportmodule/R$id;->sport_count_down_fl:I

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 171
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 172
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v0

    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v0, v1, :cond_0

    .line 173
    sget v0, Lcom/lhzl/skin/R$style;->ThemeListLight:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->setTheme(I)V

    goto :goto_0

    .line 175
    :cond_0
    sget v0, Lcom/lhzl/skin/R$style;->ThemeListDark:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->setTheme(I)V

    .line 177
    :goto_0
    sget v0, Lcom/lhzl/sportmodule/R$layout;->activity_sport:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->setContentView(I)V

    .line 178
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->initViews()V

    .line 180
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-static {p0}, Lcom/ys/module/utils/AppUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 181
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->statusView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_start:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->startBitmap:Landroid/graphics/Bitmap;

    .line 184
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_location:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->positionBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 188
    const-string v0, "MapViewBundleKey"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 190
    :goto_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 191
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {p1, p0}, Lcom/google/android/gms/maps/MapView;->getMapAsync(Lcom/google/android/gms/maps/OnMapReadyCallback;)V

    .line 193
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/SportConfigure;->getUserInfo()Lcom/lhzl/sportmodule/bean/UserInfoBean;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    .line 195
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "restoreDataID"

    const-wide/16 v1, -0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v1

    const/4 v0, 0x1

    .line 196
    const-string/jumbo v1, "sportMode"

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 197
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->query(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataBean:Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    if-eqz p1, :cond_2

    .line 199
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    .line 200
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->restoreSport()V

    goto :goto_2

    .line 202
    :cond_2
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    goto :goto_2

    .line 205
    :cond_3
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    .line 208
    :goto_2
    iget p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v3, 0x3

    if-nez p1, :cond_4

    const-wide v4, 0x3fea48e8a71de69bL    # 0.8214

    .line 209
    iput-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->calorieCoefficient:D

    goto :goto_4

    :cond_4
    if-eq p1, v0, :cond_6

    if-ne p1, v3, :cond_5

    goto :goto_3

    :cond_5
    const-wide v4, 0x3fe3a786c226809dL    # 0.6142

    .line 213
    iput-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->calorieCoefficient:D

    goto :goto_4

    :cond_6
    :goto_3
    const-wide v4, 0x3ff09374bc6a7efaL    # 1.036

    .line 211
    iput-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->calorieCoefficient:D

    .line 216
    :goto_4
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportStatisticsManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;->queryAll()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 217
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_7

    .line 218
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    goto :goto_5

    .line 220
    :cond_7
    new-instance p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->statisticsBean:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    .line 223
    :goto_5
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->initView()V

    .line 225
    new-instance p1, Landroid/content/Intent;

    const-class v4, Lcom/lhzl/sportmodule/service/SportDataService;

    invoke-direct {p1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 226
    iget v4, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 227
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportActivity;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, p1, v1, v0}, Lcom/lhzl/sportmodule/SportActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 230
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->countDownTv:Landroid/widget/TextView;

    new-instance v0, Lcom/lhzl/sportmodule/SportActivity$1;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/SportActivity$1;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    invoke-static {p1, v0}, Lcom/lhzl/sportmodule/utils/CountDownUtils;->startAnimation(Landroid/widget/TextView;Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;)V

    .line 259
    iget p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    if-eq p1, v3, :cond_8

    .line 260
    new-instance p1, Lcom/lhzl/sportmodule/utils/PathSmoothTool;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mPathSmoothTool:Lcom/lhzl/sportmodule/utils/PathSmoothTool;

    const/4 v0, 0x4

    .line 261
    invoke-virtual {p1, v0}, Lcom/lhzl/sportmodule/utils/PathSmoothTool;->setIntensity(I)V

    .line 263
    :cond_8
    const-string/jumbo p1, "share_name_keep_screen_on"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/lhzl/sportmodule/utils/SportSpUtils;->getData(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 606
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onDestroy()V

    .line 607
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportDataService:Lcom/lhzl/sportmodule/service/SportDataService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lhzl/sportmodule/service/SportDataService;->setLocationUpdateListener(Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;)V

    .line 608
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 609
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onGpsChange(I)V
    .locals 0

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public onLocationUpdate(Landroid/location/Location;ZZ)V
    .locals 7

    .line 328
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isPause:Z

    if-eqz v0, :cond_0

    return-void

    .line 332
    :cond_0
    iput-boolean p3, p0, Lcom/lhzl/sportmodule/SportActivity;->isGPSWork:Z

    .line 334
    new-instance v0, Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 335
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    iput v0, p0, Lcom/lhzl/sportmodule/SportActivity;->accuracy:F

    if-eqz p3, :cond_1

    const/high16 p3, 0x40e00000    # 7.0f

    cmpg-float p3, v0, p3

    if-gez p3, :cond_1

    .line 339
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    .line 342
    :cond_1
    new-instance p3, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0}, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda3;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    invoke-virtual {p0, p3}, Lcom/lhzl/sportmodule/SportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 353
    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result p3

    float-to-double v0, p3

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curSpeed:D

    .line 354
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->fastestSpeed:D

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->fastestSpeed:D

    .line 356
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->lastLatLng:Lcom/google/android/gms/maps/model/LatLng;

    const/high16 v0, 0x41900000    # 18.0f

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez p3, :cond_3

    .line 357
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 358
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->sportPathList:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 361
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 362
    new-instance p3, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result p1

    float-to-double v4, p1

    invoke-direct {p3, v3, v4, v5}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;-><init>(Lcom/google/android/gms/maps/model/LatLng;D)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->pathLinePointList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->lastLatLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 366
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    if-eqz p2, :cond_2

    .line 368
    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->startBitmap:Landroid/graphics/Bitmap;

    invoke-static {p1, p3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    .line 370
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->positionBitmap:Landroid/graphics/Bitmap;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {p2, p3, v3, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;FF)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->positionMarker:Lcom/google/android/gms/maps/model/Marker;

    .line 372
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    new-instance p2, Lcom/google/android/gms/maps/model/CameraPosition;

    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-direct {p2, p3, v0, v2, v2}, Lcom/google/android/gms/maps/model/CameraPosition;-><init>(Lcom/google/android/gms/maps/model/LatLng;FFF)V

    invoke-static {p2}, Lcom/google/android/gms/maps/CameraUpdateFactory;->newCameraPosition(Lcom/google/android/gms/maps/model/CameraPosition;)Lcom/google/android/gms/maps/CameraUpdate;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/maps/GoogleMap;->moveCamera(Lcom/google/android/gms/maps/CameraUpdate;)V

    .line 374
    :cond_2
    iput-boolean v1, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    goto :goto_1

    .line 376
    :cond_3
    iget v3, p0, Lcom/lhzl/sportmodule/SportActivity;->maxFlag:F

    float-to-double v3, v3

    iget-wide v5, p0, Lcom/lhzl/sportmodule/SportActivity;->curSpeed:D

    cmpg-double v3, v3, v5

    if-gez v3, :cond_4

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    add-double/2addr v5, v3

    double-to-float v3, v5

    .line 377
    iput v3, p0, Lcom/lhzl/sportmodule/SportActivity;->maxFlag:F

    .line 380
    :cond_4
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-static {p3, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->calculateDistance(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)F

    move-result p3

    .line 382
    iget v3, p0, Lcom/lhzl/sportmodule/SportActivity;->maxFlag:F

    cmpl-float v4, p3, v3

    if-lez v4, :cond_5

    .line 383
    iget v4, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    goto :goto_0

    .line 385
    :cond_5
    iput v1, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    .line 388
    :goto_0
    iget-boolean v4, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    if-eqz v4, :cond_7

    .line 389
    iget-object p2, p0, Lcom/lhzl/sportmodule/SportActivity;->startLatLng:Lcom/google/android/gms/maps/model/LatLng;

    if-eqz p2, :cond_6

    .line 391
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object v4, p0, Lcom/lhzl/sportmodule/SportActivity;->startBitmap:Landroid/graphics/Bitmap;

    invoke-static {p2, v4}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    :cond_6
    float-to-double p2, p3

    .line 393
    invoke-direct {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/SportActivity;->addPathLine(Landroid/location/Location;D)V

    .line 395
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    new-instance p2, Lcom/google/android/gms/maps/model/CameraPosition;

    iget-object p3, p0, Lcom/lhzl/sportmodule/SportActivity;->curLatLng:Lcom/google/android/gms/maps/model/LatLng;

    invoke-direct {p2, p3, v0, v2, v2}, Lcom/google/android/gms/maps/model/CameraPosition;-><init>(Lcom/google/android/gms/maps/model/LatLng;FFF)V

    invoke-static {p2}, Lcom/google/android/gms/maps/CameraUpdateFactory;->newCameraPosition(Lcom/google/android/gms/maps/model/CameraPosition;)Lcom/google/android/gms/maps/CameraUpdate;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/maps/GoogleMap;->moveCamera(Lcom/google/android/gms/maps/CameraUpdate;)V

    .line 396
    iput-boolean v1, p0, Lcom/lhzl/sportmodule/SportActivity;->isRestore:Z

    return-void

    :cond_7
    float-to-double v0, p3

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v0, v4

    if-ltz v2, :cond_8

    cmpg-float p3, p3, v3

    if-lez p3, :cond_9

    :cond_8
    if-eqz p2, :cond_9

    .line 400
    iget p2, p0, Lcom/lhzl/sportmodule/SportActivity;->distanceFlag:I

    const/4 p3, 0x5

    if-le p2, p3, :cond_a

    .line 401
    :cond_9
    invoke-direct {p0, p1, v0, v1}, Lcom/lhzl/sportmodule/SportActivity;->addPathLine(Landroid/location/Location;D)V

    :cond_a
    :goto_1
    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 614
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onLowMemory()V

    .line 615
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onLowMemory()V

    return-void
.end method

.method public onMapReady(Lcom/google/android/gms/maps/GoogleMap;)V
    .locals 2

    .line 1063
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/maps/MapsInitializer;->initialize(Landroid/content/Context;)I

    .line 1064
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mGoogleMap:Lcom/google/android/gms/maps/GoogleMap;

    .line 1065
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    if-eqz p1, :cond_0

    .line 1066
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->setupMap()V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 585
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 586
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    if-eqz v0, :cond_0

    .line 587
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->keepScreenOnRl:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setKeepScreenOn(Z)V

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 576
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 577
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isKeepScreenOn:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportActivity;->isPause:Z

    if-nez v0, :cond_0

    .line 578
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->keepScreenOnRl:Landroid/widget/RelativeLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setKeepScreenOn(Z)V

    .line 580
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 594
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 595
    const-string v0, "MapViewBundleKey"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_0

    .line 597
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 598
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 601
    :cond_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 564
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 565
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onStart()V

    return-void
.end method

.method public onStepUpdate(I)V
    .locals 6

    .line 531
    iput p1, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    .line 533
    iget p1, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 535
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getHeight()I

    move-result p1

    if-eqz p1, :cond_0

    .line 536
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportActivity;->userInfo:Lcom/lhzl/sportmodule/bean/UserInfoBean;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getHeight()I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 p1, 0xaa

    .line 538
    :goto_0
    iget v0, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    int-to-double v0, v0

    int-to-double v2, p1

    const-wide v4, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    .line 539
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "indoor distance == "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "aa"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    :cond_1
    new-instance p1, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda2;-><init>(Lcom/lhzl/sportmodule/SportActivity;)V

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/SportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 570
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 571
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onStop()V

    return-void
.end method

.method public onTimeUpdate(J)V
    .locals 11

    .line 492
    iput-wide p1, p0, Lcom/lhzl/sportmodule/SportActivity;->duration:J

    .line 493
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->durationTv:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapDurationTv:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    .line 498
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    long-to-double v4, p1

    div-double/2addr v2, v4

    const-wide v4, 0x400ccccccccccccdL    # 3.6

    mul-double/2addr v2, v4

    iput-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    .line 499
    iget-object v4, p0, Lcom/lhzl/sportmodule/SportActivity;->sportAverageSpeedTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v5, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->sportMapAverageSpeedTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportActivity;->decimalFormat:Ljava/text/DecimalFormat;

    iget-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->averageSpeed:D

    invoke-virtual {v3, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const-wide/16 v2, 0xa

    .line 503
    rem-long v2, p1, v2

    cmp-long v2, v2, v0

    if-nez v2, :cond_5

    .line 504
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->cadenceList:Ljava/util/List;

    new-instance v3, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;

    iget v4, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    invoke-direct {v3, p1, p2, v4}, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;-><init>(JI)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->strideList:Ljava/util/List;

    new-instance v3, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    iget v4, p0, Lcom/lhzl/sportmodule/SportActivity;->curStepCount:I

    const-wide/16 v5, 0x0

    if-nez v4, :cond_1

    move-wide v7, v5

    goto :goto_0

    :cond_1
    iget-wide v7, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    int-to-double v9, v4

    div-double/2addr v7, v9

    :goto_0
    invoke-direct {v3, p1, p2, v7, v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;-><init>(JD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    iget-boolean v2, p0, Lcom/lhzl/sportmodule/SportActivity;->isGPSWork:Z

    if-eqz v2, :cond_4

    .line 507
    iget v2, p0, Lcom/lhzl/sportmodule/SportActivity;->accuracy:F

    const/high16 v3, 0x40e00000    # 7.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    .line 508
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->lastAltitude:Ljava/lang/Double;

    if-nez v2, :cond_2

    .line 509
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->lastAltitude:Ljava/lang/Double;

    goto :goto_1

    .line 511
    :cond_2
    iget-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->totalClimb:D

    iget-wide v7, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v2, v7, v9

    if-lez v2, :cond_3

    iget-wide v5, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->lastAltitude:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    sub-double/2addr v5, v7

    :cond_3
    add-double/2addr v3, v5

    iput-wide v3, p0, Lcom/lhzl/sportmodule/SportActivity;->totalClimb:D

    .line 512
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->lastAltitude:Ljava/lang/Double;

    .line 514
    :goto_1
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->climbList:Ljava/util/List;

    new-instance v3, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    iget-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->mAltitude:D

    invoke-direct {v3, p1, p2, v4, v5}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;-><init>(JD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    :cond_4
    iget-object v2, p0, Lcom/lhzl/sportmodule/SportActivity;->speedList:Ljava/util/List;

    new-instance v3, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    iget-wide v4, p0, Lcom/lhzl/sportmodule/SportActivity;->curSpeed:D

    invoke-direct {v3, p1, p2, v4, v5}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;-><init>(JD)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    iget-wide v2, p0, Lcom/lhzl/sportmodule/SportActivity;->distance:D

    const-wide/high16 v4, 0x4049000000000000L    # 50.0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_5

    const-wide/16 v2, 0xf

    cmp-long v2, p1, v2

    if-lez v2, :cond_5

    .line 519
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportActivity;->saveData()V

    :cond_5
    const-wide/16 v2, 0xb4

    .line 522
    rem-long/2addr p1, v2

    cmp-long p1, p1, v0

    if-nez p1, :cond_6

    .line 523
    invoke-static {}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->getInstance()Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->isScreenOn(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 524
    invoke-static {}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->getInstance()Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;->wakeUpScreen(Landroid/content/Context;)V

    :cond_6
    return-void
.end method
