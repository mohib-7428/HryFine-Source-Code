.class public Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;
.super Ljava/lang/Object;
.source "SportStatisticsBeanDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final Calorie:Lorg/greenrobot/greendao/Property;

.field public static final CyclingDistance:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFarthestDistance:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFastestPace:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFastestPaceDate:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final CyclingFastestSpeedDate:Lorg/greenrobot/greendao/Property;

.field public static final CyclingLongestDuration:Lorg/greenrobot/greendao/Property;

.field public static final CyclingLongestDurationDate:Lorg/greenrobot/greendao/Property;

.field public static final Distance:Lorg/greenrobot/greendao/Property;

.field public static final Duration:Lorg/greenrobot/greendao/Property;

.field public static final FarthestDistance:Lorg/greenrobot/greendao/Property;

.field public static final FarthestDistanceDate:Lorg/greenrobot/greendao/Property;

.field public static final Fastest10Km:Lorg/greenrobot/greendao/Property;

.field public static final Fastest10KmDate:Lorg/greenrobot/greendao/Property;

.field public static final Fastest21Km:Lorg/greenrobot/greendao/Property;

.field public static final Fastest21KmDate:Lorg/greenrobot/greendao/Property;

.field public static final Fastest42Km:Lorg/greenrobot/greendao/Property;

.field public static final Fastest42KmDate:Lorg/greenrobot/greendao/Property;

.field public static final Fastest5Km:Lorg/greenrobot/greendao/Property;

.field public static final Fastest5KmDate:Lorg/greenrobot/greendao/Property;

.field public static final FastestPace:Lorg/greenrobot/greendao/Property;

.field public static final FastestPaceDate:Lorg/greenrobot/greendao/Property;

.field public static final FastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final FastestSpeedDate:Lorg/greenrobot/greendao/Property;

.field public static final Id:Lorg/greenrobot/greendao/Property;

.field public static final IndoorDistance:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFarthestDistance:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFastestPace:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFastestPaceDate:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final IndoorFastestSpeedDate:Lorg/greenrobot/greendao/Property;

.field public static final IndoorLongestDuration:Lorg/greenrobot/greendao/Property;

.field public static final IndoorLongestDurationDate:Lorg/greenrobot/greendao/Property;

.field public static final LongestDuration:Lorg/greenrobot/greendao/Property;

.field public static final LongestDurationDate:Lorg/greenrobot/greendao/Property;

.field public static final RunDistance:Lorg/greenrobot/greendao/Property;

.field public static final RunFarthestDistance:Lorg/greenrobot/greendao/Property;

.field public static final RunFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

.field public static final RunFastestPace:Lorg/greenrobot/greendao/Property;

.field public static final RunFastestPaceDate:Lorg/greenrobot/greendao/Property;

.field public static final RunFastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final RunFastestSpeedDate:Lorg/greenrobot/greendao/Property;

.field public static final RunLongestDuration:Lorg/greenrobot/greendao/Property;

.field public static final RunLongestDurationDate:Lorg/greenrobot/greendao/Property;

.field public static final SportTimes:Lorg/greenrobot/greendao/Property;

.field public static final WalkingDistance:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFarthestDistance:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFastestPace:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFastestPaceDate:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFastestSpeed:Lorg/greenrobot/greendao/Property;

.field public static final WalkingFastestSpeedDate:Lorg/greenrobot/greendao/Property;

.field public static final WalkingLongestDuration:Lorg/greenrobot/greendao/Property;

.field public static final WalkingLongestDurationDate:Lorg/greenrobot/greendao/Property;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 25
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/Long;

    const/4 v4, 0x1

    const-string v5, "_id"

    const/4 v1, 0x0

    const-string v3, "id"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Id:Lorg/greenrobot/greendao/Property;

    .line 26
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x0

    const-string v12, "SPORT_TIMES"

    const/4 v8, 0x1

    const-string/jumbo v10, "sportTimes"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->SportTimes:Lorg/greenrobot/greendao/Property;

    .line 27
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    const-string v6, "CALORIE"

    const/4 v2, 0x2

    const-string v4, "calorie"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Calorie:Lorg/greenrobot/greendao/Property;

    .line 28
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "DISTANCE"

    const/4 v8, 0x3

    const-string v10, "distance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Distance:Lorg/greenrobot/greendao/Property;

    .line 29
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "DURATION"

    const/4 v2, 0x4

    const-string v4, "duration"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Duration:Lorg/greenrobot/greendao/Property;

    .line 30
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "FARTHEST_DISTANCE"

    const/4 v8, 0x5

    const-string v10, "farthestDistance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FarthestDistance:Lorg/greenrobot/greendao/Property;

    .line 31
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FARTHEST_DISTANCE_DATE"

    const/4 v2, 0x6

    const-string v4, "farthestDistanceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FarthestDistanceDate:Lorg/greenrobot/greendao/Property;

    .line 32
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "LONGEST_DURATION"

    const/4 v8, 0x7

    const-string v10, "longestDuration"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->LongestDuration:Lorg/greenrobot/greendao/Property;

    .line 33
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "LONGEST_DURATION_DATE"

    const/16 v2, 0x8

    const-string v4, "longestDurationDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->LongestDurationDate:Lorg/greenrobot/greendao/Property;

    .line 34
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST_SPEED"

    const/16 v8, 0x9

    const-string v10, "fastestSpeed"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 35
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST_SPEED_DATE"

    const/16 v2, 0xa

    const-string v4, "fastestSpeedDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FastestSpeedDate:Lorg/greenrobot/greendao/Property;

    .line 36
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST_PACE"

    const/16 v8, 0xb

    const-string v10, "fastestPace"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FastestPace:Lorg/greenrobot/greendao/Property;

    .line 37
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST_PACE_DATE"

    const/16 v2, 0xc

    const-string v4, "fastestPaceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->FastestPaceDate:Lorg/greenrobot/greendao/Property;

    .line 38
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "WALKING_DISTANCE"

    const/16 v8, 0xd

    const-string/jumbo v10, "walkingDistance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingDistance:Lorg/greenrobot/greendao/Property;

    .line 39
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "WALKING_FARTHEST_DISTANCE"

    const/16 v2, 0xe

    const-string/jumbo v4, "walkingFarthestDistance"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFarthestDistance:Lorg/greenrobot/greendao/Property;

    .line 40
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "WALKING_FARTHEST_DISTANCE_DATE"

    const/16 v8, 0xf

    const-string/jumbo v10, "walkingFarthestDistanceDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

    .line 41
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "WALKING_LONGEST_DURATION"

    const/16 v2, 0x10

    const-string/jumbo v4, "walkingLongestDuration"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingLongestDuration:Lorg/greenrobot/greendao/Property;

    .line 42
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "WALKING_LONGEST_DURATION_DATE"

    const/16 v8, 0x11

    const-string/jumbo v10, "walkingLongestDurationDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingLongestDurationDate:Lorg/greenrobot/greendao/Property;

    .line 43
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "WALKING_FASTEST_SPEED"

    const/16 v2, 0x12

    const-string/jumbo v4, "walkingFastestSpeed"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 44
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "WALKING_FASTEST_SPEED_DATE"

    const/16 v8, 0x13

    const-string/jumbo v10, "walkingFastestSpeedDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFastestSpeedDate:Lorg/greenrobot/greendao/Property;

    .line 45
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "WALKING_FASTEST_PACE"

    const/16 v2, 0x14

    const-string/jumbo v4, "walkingFastestPace"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFastestPace:Lorg/greenrobot/greendao/Property;

    .line 46
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "WALKING_FASTEST_PACE_DATE"

    const/16 v8, 0x15

    const-string/jumbo v10, "walkingFastestPaceDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->WalkingFastestPaceDate:Lorg/greenrobot/greendao/Property;

    .line 47
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "RUN_DISTANCE"

    const/16 v2, 0x16

    const-string v4, "runDistance"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunDistance:Lorg/greenrobot/greendao/Property;

    .line 48
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "RUN_FARTHEST_DISTANCE"

    const/16 v8, 0x17

    const-string v10, "runFarthestDistance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFarthestDistance:Lorg/greenrobot/greendao/Property;

    .line 49
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "RUN_FARTHEST_DISTANCE_DATE"

    const/16 v2, 0x18

    const-string v4, "runFarthestDistanceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

    .line 50
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "RUN_LONGEST_DURATION"

    const/16 v8, 0x19

    const-string v10, "runLongestDuration"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunLongestDuration:Lorg/greenrobot/greendao/Property;

    .line 51
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "RUN_LONGEST_DURATION_DATE"

    const/16 v2, 0x1a

    const-string v4, "runLongestDurationDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunLongestDurationDate:Lorg/greenrobot/greendao/Property;

    .line 52
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "RUN_FASTEST_SPEED"

    const/16 v8, 0x1b

    const-string v10, "runFastestSpeed"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 53
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "RUN_FASTEST_SPEED_DATE"

    const/16 v2, 0x1c

    const-string v4, "runFastestSpeedDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFastestSpeedDate:Lorg/greenrobot/greendao/Property;

    .line 54
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "RUN_FASTEST_PACE"

    const/16 v8, 0x1d

    const-string v10, "runFastestPace"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFastestPace:Lorg/greenrobot/greendao/Property;

    .line 55
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "RUN_FASTEST_PACE_DATE"

    const/16 v2, 0x1e

    const-string v4, "runFastestPaceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->RunFastestPaceDate:Lorg/greenrobot/greendao/Property;

    .line 56
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "CYCLING_DISTANCE"

    const/16 v8, 0x1f

    const-string v10, "cyclingDistance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingDistance:Lorg/greenrobot/greendao/Property;

    .line 57
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "CYCLING_FARTHEST_DISTANCE"

    const/16 v2, 0x20

    const-string v4, "cyclingFarthestDistance"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFarthestDistance:Lorg/greenrobot/greendao/Property;

    .line 58
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CYCLING_FARTHEST_DISTANCE_DATE"

    const/16 v8, 0x21

    const-string v10, "cyclingFarthestDistanceDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

    .line 59
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v6, "CYCLING_LONGEST_DURATION"

    const/16 v2, 0x22

    const-string v4, "cyclingLongestDuration"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingLongestDuration:Lorg/greenrobot/greendao/Property;

    .line 60
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CYCLING_LONGEST_DURATION_DATE"

    const/16 v8, 0x23

    const-string v10, "cyclingLongestDurationDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingLongestDurationDate:Lorg/greenrobot/greendao/Property;

    .line 61
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "CYCLING_FASTEST_SPEED"

    const/16 v2, 0x24

    const-string v4, "cyclingFastestSpeed"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 62
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CYCLING_FASTEST_SPEED_DATE"

    const/16 v8, 0x25

    const-string v10, "cyclingFastestSpeedDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFastestSpeedDate:Lorg/greenrobot/greendao/Property;

    .line 63
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "CYCLING_FASTEST_PACE"

    const/16 v2, 0x26

    const-string v4, "cyclingFastestPace"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFastestPace:Lorg/greenrobot/greendao/Property;

    .line 64
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v9, Ljava/lang/String;

    const-string v12, "CYCLING_FASTEST_PACE_DATE"

    const/16 v8, 0x27

    const-string v10, "cyclingFastestPaceDate"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->CyclingFastestPaceDate:Lorg/greenrobot/greendao/Property;

    .line 65
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v6, "INDOOR_DISTANCE"

    const/16 v2, 0x28

    const-string v4, "indoorDistance"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorDistance:Lorg/greenrobot/greendao/Property;

    .line 66
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "INDOOR_FARTHEST_DISTANCE"

    const/16 v8, 0x29

    const-string v10, "indoorFarthestDistance"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFarthestDistance:Lorg/greenrobot/greendao/Property;

    .line 67
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "INDOOR_FARTHEST_DISTANCE_DATE"

    const/16 v2, 0x2a

    const-string v4, "indoorFarthestDistanceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFarthestDistanceDate:Lorg/greenrobot/greendao/Property;

    .line 68
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "INDOOR_LONGEST_DURATION"

    const/16 v8, 0x2b

    const-string v10, "indoorLongestDuration"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorLongestDuration:Lorg/greenrobot/greendao/Property;

    .line 69
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "INDOOR_LONGEST_DURATION_DATE"

    const/16 v2, 0x2c

    const-string v4, "indoorLongestDurationDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorLongestDurationDate:Lorg/greenrobot/greendao/Property;

    .line 70
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "INDOOR_FASTEST_SPEED"

    const/16 v8, 0x2d

    const-string v10, "indoorFastestSpeed"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFastestSpeed:Lorg/greenrobot/greendao/Property;

    .line 71
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "INDOOR_FASTEST_SPEED_DATE"

    const/16 v2, 0x2e

    const-string v4, "indoorFastestSpeedDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFastestSpeedDate:Lorg/greenrobot/greendao/Property;

    .line 72
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-string v12, "INDOOR_FASTEST_PACE"

    const/16 v8, 0x2f

    const-string v10, "indoorFastestPace"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFastestPace:Lorg/greenrobot/greendao/Property;

    .line 73
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "INDOOR_FASTEST_PACE_DATE"

    const/16 v2, 0x30

    const-string v4, "indoorFastestPaceDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->IndoorFastestPaceDate:Lorg/greenrobot/greendao/Property;

    .line 74
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST5_KM"

    const/16 v8, 0x31

    const-string v10, "fastest5Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest5Km:Lorg/greenrobot/greendao/Property;

    .line 75
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST5_KM_DATE"

    const/16 v2, 0x32

    const-string v4, "fastest5KmDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest5KmDate:Lorg/greenrobot/greendao/Property;

    .line 76
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST10_KM"

    const/16 v8, 0x33

    const-string v10, "fastest10Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest10Km:Lorg/greenrobot/greendao/Property;

    .line 77
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST10_KM_DATE"

    const/16 v2, 0x34

    const-string v4, "fastest10KmDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest10KmDate:Lorg/greenrobot/greendao/Property;

    .line 78
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST21_KM"

    const/16 v8, 0x35

    const-string v10, "fastest21Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest21Km:Lorg/greenrobot/greendao/Property;

    .line 79
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST21_KM_DATE"

    const/16 v2, 0x36

    const-string v4, "fastest21KmDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest21KmDate:Lorg/greenrobot/greendao/Property;

    .line 80
    new-instance v0, Lorg/greenrobot/greendao/Property;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v12, "FASTEST42_KM"

    const/16 v8, 0x37

    const-string v10, "fastest42Km"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest42Km:Lorg/greenrobot/greendao/Property;

    .line 81
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const-string v6, "FASTEST42_KM_DATE"

    const/16 v2, 0x38

    const-string v4, "fastest42KmDate"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;->Fastest42KmDate:Lorg/greenrobot/greendao/Property;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
