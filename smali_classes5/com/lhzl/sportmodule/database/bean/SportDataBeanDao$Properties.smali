.class public Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;
.super Ljava/lang/Object;
.source "SportDataBeanDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final AverageCadence:Lorg/greenrobot/greendao/Property;

.field public static final AverageStride:Lorg/greenrobot/greendao/Property;

.field public static final CadenceList:Lorg/greenrobot/greendao/Property;

.field public static final Calorie:Lorg/greenrobot/greendao/Property;

.field public static final Climb:Lorg/greenrobot/greendao/Property;

.field public static final ClimbList:Lorg/greenrobot/greendao/Property;

.field public static final Date:Lorg/greenrobot/greendao/Property;

.field public static final Distance:Lorg/greenrobot/greendao/Property;

.field public static final Duration:Lorg/greenrobot/greendao/Property;

.field public static final Duration10Km:Lorg/greenrobot/greendao/Property;

.field public static final Duration21Km:Lorg/greenrobot/greendao/Property;

.field public static final Duration42Km:Lorg/greenrobot/greendao/Property;

.field public static final Duration5Km:Lorg/greenrobot/greendao/Property;

.field public static final EndPoint:Lorg/greenrobot/greendao/Property;

.field public static final EndTime:Lorg/greenrobot/greendao/Property;

.field public static final FastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final Id:Lorg/greenrobot/greendao/Property;

.field public static final IsEnd:Lorg/greenrobot/greendao/Property;

.field public static final Mac:Lorg/greenrobot/greendao/Property;

.field public static final NortheastLat:Lorg/greenrobot/greendao/Property;

.field public static final NortheastLng:Lorg/greenrobot/greendao/Property;

.field public static final Pace:Lorg/greenrobot/greendao/Property;

.field public static final PaceFastest:Lorg/greenrobot/greendao/Property;

.field public static final PaceList:Lorg/greenrobot/greendao/Property;

.field public static final PaceSlowest:Lorg/greenrobot/greendao/Property;

.field public static final PathLinePointList:Lorg/greenrobot/greendao/Property;

.field public static final SouthwestLat:Lorg/greenrobot/greendao/Property;

.field public static final SouthwestLng:Lorg/greenrobot/greendao/Property;

.field public static final Speed:Lorg/greenrobot/greendao/Property;

.field public static final SpeedList:Lorg/greenrobot/greendao/Property;

.field public static final SportMode:Lorg/greenrobot/greendao/Property;

.field public static final StartPoint:Lorg/greenrobot/greendao/Property;

.field public static final StartTime:Lorg/greenrobot/greendao/Property;

.field public static final Step:Lorg/greenrobot/greendao/Property;

.field public static final StrideList:Lorg/greenrobot/greendao/Property;

.field public static final UserId:Lorg/greenrobot/greendao/Property;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 31
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/Long;

    const/4 v4, 0x1

    const-string v5, "_id"

    const/4 v1, 0x0

    const-string v3, "id"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Id:Lorg/greenrobot/greendao/Property;

    .line 32
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "USER_ID"

    const/4 v8, 0x1

    const-string/jumbo v10, "userId"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->UserId:Lorg/greenrobot/greendao/Property;

    .line 33
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "DATE"

    const/4 v2, 0x2

    const-string v4, "date"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Date:Lorg/greenrobot/greendao/Property;

    .line 34
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "MAC"

    const/4 v8, 0x3

    const-string v10, "mac"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Mac:Lorg/greenrobot/greendao/Property;

    .line 35
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v6, "IS_END"

    const/4 v2, 0x4

    const-string v4, "isEnd"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->IsEnd:Lorg/greenrobot/greendao/Property;

    .line 36
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v12, "SPORT_MODE"

    const/4 v8, 0x5

    const-string/jumbo v10, "sportMode"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->SportMode:Lorg/greenrobot/greendao/Property;

    .line 37
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "DISTANCE"

    const/4 v2, 0x6

    const-string v4, "distance"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Distance:Lorg/greenrobot/greendao/Property;

    .line 38
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v12, "STEP"

    const/4 v8, 0x7

    const-string/jumbo v10, "step"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Step:Lorg/greenrobot/greendao/Property;

    .line 39
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "CLIMB"

    const/16 v2, 0x8

    const-string v4, "climb"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Climb:Lorg/greenrobot/greendao/Property;

    .line 40
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "START_TIME"

    const/16 v8, 0x9

    const-string/jumbo v10, "startTime"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->StartTime:Lorg/greenrobot/greendao/Property;

    .line 41
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "END_TIME"

    const/16 v2, 0xa

    const-string v4, "endTime"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->EndTime:Lorg/greenrobot/greendao/Property;

    .line 42
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "DURATION"

    const/16 v8, 0xb

    const-string v10, "duration"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Duration:Lorg/greenrobot/greendao/Property;

    .line 43
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "START_POINT"

    const/16 v2, 0xc

    const-string/jumbo v4, "startPoint"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->StartPoint:Lorg/greenrobot/greendao/Property;

    .line 44
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "END_POINT"

    const/16 v8, 0xd

    const-string v10, "endPoint"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->EndPoint:Lorg/greenrobot/greendao/Property;

    .line 45
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "PATH_LINE_POINT_LIST"

    const/16 v2, 0xe

    const-string v4, "pathLinePointList"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->PathLinePointList:Lorg/greenrobot/greendao/Property;

    .line 46
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v12, "CALORIE"

    const/16 v8, 0xf

    const-string v10, "calorie"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Calorie:Lorg/greenrobot/greendao/Property;

    .line 47
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "SPEED"

    const/16 v2, 0x10

    const-string/jumbo v4, "speed"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Speed:Lorg/greenrobot/greendao/Property;

    .line 48
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "PACE"

    const/16 v8, 0x11

    const-string v10, "pace"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Pace:Lorg/greenrobot/greendao/Property;

    .line 49
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "PACE_FASTEST"

    const/16 v2, 0x12

    const-string v4, "paceFastest"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->PaceFastest:Lorg/greenrobot/greendao/Property;

    .line 50
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "PACE_SLOWEST"

    const/16 v8, 0x13

    const-string v10, "paceSlowest"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->PaceSlowest:Lorg/greenrobot/greendao/Property;

    .line 51
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v6, "AVERAGE_CADENCE"

    const/16 v2, 0x14

    const-string v4, "averageCadence"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->AverageCadence:Lorg/greenrobot/greendao/Property;

    .line 52
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v12, "AVERAGE_STRIDE"

    const/16 v8, 0x15

    const-string v10, "averageStride"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->AverageStride:Lorg/greenrobot/greendao/Property;

    .line 53
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "FASTEST_SPEED"

    const/16 v2, 0x16

    const-string v4, "fastestSpeed"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->FastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 54
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CADENCE_LIST"

    const/16 v8, 0x17

    const-string v10, "cadenceList"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->CadenceList:Lorg/greenrobot/greendao/Property;

    .line 55
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "STRIDE_LIST"

    const/16 v2, 0x18

    const-string/jumbo v4, "strideList"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->StrideList:Lorg/greenrobot/greendao/Property;

    .line 56
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CLIMB_LIST"

    const/16 v8, 0x19

    const-string v10, "climbList"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->ClimbList:Lorg/greenrobot/greendao/Property;

    .line 57
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "PACE_LIST"

    const/16 v2, 0x1a

    const-string v4, "paceList"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->PaceList:Lorg/greenrobot/greendao/Property;

    .line 58
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "SPEED_LIST"

    const/16 v8, 0x1b

    const-string/jumbo v10, "speedList"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->SpeedList:Lorg/greenrobot/greendao/Property;

    .line 59
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "SOUTHWEST_LAT"

    const/16 v2, 0x1c

    const-string/jumbo v4, "southwestLat"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->SouthwestLat:Lorg/greenrobot/greendao/Property;

    .line 60
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "SOUTHWEST_LNG"

    const/16 v8, 0x1d

    const-string/jumbo v10, "southwestLng"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->SouthwestLng:Lorg/greenrobot/greendao/Property;

    .line 61
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "NORTHEAST_LAT"

    const/16 v2, 0x1e

    const-string v4, "northeastLat"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->NortheastLat:Lorg/greenrobot/greendao/Property;

    .line 62
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "NORTHEAST_LNG"

    const/16 v8, 0x1f

    const-string v10, "northeastLng"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->NortheastLng:Lorg/greenrobot/greendao/Property;

    .line 63
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "DURATION5_KM"

    const/16 v2, 0x20

    const-string v4, "duration5Km"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Duration5Km:Lorg/greenrobot/greendao/Property;

    .line 64
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "DURATION10_KM"

    const/16 v8, 0x21

    const-string v10, "duration10Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Duration10Km:Lorg/greenrobot/greendao/Property;

    .line 65
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "DURATION21_KM"

    const/16 v2, 0x22

    const-string v4, "duration21Km"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Duration21Km:Lorg/greenrobot/greendao/Property;

    .line 66
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "DURATION42_KM"

    const/16 v8, 0x23

    const-string v10, "duration42Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;->Duration42Km:Lorg/greenrobot/greendao/Property;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
