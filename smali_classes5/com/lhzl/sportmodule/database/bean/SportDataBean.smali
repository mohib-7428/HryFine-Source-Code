.class public Lcom/lhzl/sportmodule/database/bean/SportDataBean;
.super Ljava/lang/Object;
.source "SportDataBean.java"


# instance fields
.field private averageCadence:I

.field private averageStride:I

.field private cadenceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private calorie:I

.field private climb:D

.field private climbList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private date:Ljava/lang/String;

.field private distance:D

.field private duration:J

.field private duration10Km:J

.field private duration21Km:J

.field private duration42Km:J

.field private duration5Km:J

.field private endPoint:Ljava/lang/String;

.field private endTime:J

.field private fastestSpeed:D

.field private id:Ljava/lang/Long;

.field private isEnd:Z

.field private mac:Ljava/lang/String;

.field private northeastLat:D

.field private northeastLng:D

.field private pace:D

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

.field private southwestLat:D

.field private southwestLng:D

.field private speed:D

.field private speedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private sportMode:I

.field private startPoint:Ljava/lang/String;

.field private startTime:J

.field private step:I

.field private strideList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation
.end field

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 57
    iput-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->fastestSpeed:D

    return-void
.end method

.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIDIDJJJLjava/lang/String;Ljava/lang/String;Ljava/util/List;IDDDDIIDLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;DDDDJJJJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZIDIDJJJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;",
            ">;>;IDDDDIID",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;DDDDJJJJ)V"
        }
    .end annotation

    move-object v0, p0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 93
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->id:Ljava/lang/Long;

    move-object v1, p2

    .line 94
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->userId:Ljava/lang/String;

    move-object v1, p3

    .line 95
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->date:Ljava/lang/String;

    move-object v1, p4

    .line 96
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->mac:Ljava/lang/String;

    move v1, p5

    .line 97
    iput-boolean v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->isEnd:Z

    move v1, p6

    .line 98
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->sportMode:I

    move-wide v1, p7

    .line 99
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->distance:D

    move v1, p9

    .line 100
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->step:I

    move-wide v1, p10

    .line 101
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climb:D

    move-wide v1, p12

    .line 102
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startTime:J

    move-wide/from16 v1, p14

    .line 103
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endTime:J

    move-wide/from16 v1, p16

    .line 104
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration:J

    move-object/from16 v1, p18

    .line 105
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startPoint:Ljava/lang/String;

    move-object/from16 v1, p19

    .line 106
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endPoint:Ljava/lang/String;

    move-object/from16 v1, p20

    .line 107
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pathLinePointList:Ljava/util/List;

    move/from16 v1, p21

    .line 108
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->calorie:I

    move-wide/from16 v1, p22

    .line 109
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speed:D

    move-wide/from16 v1, p24

    .line 110
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pace:D

    move-wide/from16 v1, p26

    .line 111
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceFastest:D

    move-wide/from16 v1, p28

    .line 112
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceSlowest:D

    move/from16 v1, p30

    .line 113
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageCadence:I

    move/from16 v1, p31

    .line 114
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageStride:I

    move-wide/from16 v1, p32

    .line 115
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->fastestSpeed:D

    move-object/from16 v1, p34

    .line 116
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->cadenceList:Ljava/util/List;

    move-object/from16 v1, p35

    .line 117
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->strideList:Ljava/util/List;

    move-object/from16 v1, p36

    .line 118
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climbList:Ljava/util/List;

    move-object/from16 v1, p37

    .line 119
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceList:Ljava/util/List;

    move-object/from16 v1, p38

    .line 120
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speedList:Ljava/util/List;

    move-wide/from16 v1, p39

    .line 121
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLat:D

    move-wide/from16 v1, p41

    .line 122
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLng:D

    move-wide/from16 v1, p43

    .line 123
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLat:D

    move-wide/from16 v1, p45

    .line 124
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLng:D

    move-wide/from16 v1, p47

    .line 125
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration5Km:J

    move-wide/from16 v1, p49

    .line 126
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration10Km:J

    move-wide/from16 v1, p51

    .line 127
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration21Km:J

    move-wide/from16 v1, p53

    .line 128
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration42Km:J

    return-void
.end method


# virtual methods
.method public getAverageCadence()I
    .locals 1

    .line 296
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageCadence:I

    return v0
.end method

.method public getAverageStride()I
    .locals 1

    .line 304
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageStride:I

    return v0
.end method

.method public getCadenceList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;",
            ">;"
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->cadenceList:Ljava/util/List;

    return-object v0
.end method

.method public getCalorie()I
    .locals 1

    .line 256
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->calorie:I

    return v0
.end method

.method public getClimb()D
    .locals 2

    .line 200
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climb:D

    return-wide v0
.end method

.method public getClimbList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation

    .line 336
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climbList:Ljava/util/List;

    return-object v0
.end method

.method public getDate()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->date:Ljava/lang/String;

    return-object v0
.end method

.method public getDistance()D
    .locals 2

    .line 184
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->distance:D

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 224
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration:J

    return-wide v0
.end method

.method public getDuration10Km()J
    .locals 2

    .line 400
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration10Km:J

    return-wide v0
.end method

.method public getDuration21Km()J
    .locals 2

    .line 408
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration21Km:J

    return-wide v0
.end method

.method public getDuration42Km()J
    .locals 2

    .line 416
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration42Km:J

    return-wide v0
.end method

.method public getDuration5Km()J
    .locals 2

    .line 392
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration5Km:J

    return-wide v0
.end method

.method public getEndPoint()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endPoint:Ljava/lang/String;

    return-object v0
.end method

.method public getEndTime()J
    .locals 2

    .line 216
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endTime:J

    return-wide v0
.end method

.method public getFastestSpeed()D
    .locals 2

    .line 312
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->fastestSpeed:D

    return-wide v0
.end method

.method public getId()Ljava/lang/Long;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public getIsEnd()Z
    .locals 1

    .line 168
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->isEnd:Z

    return v0
.end method

.method public getMac()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->mac:Ljava/lang/String;

    return-object v0
.end method

.method public getNortheastLat()D
    .locals 2

    .line 376
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLat:D

    return-wide v0
.end method

.method public getNortheastLng()D
    .locals 2

    .line 384
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLng:D

    return-wide v0
.end method

.method public getPace()D
    .locals 2

    .line 272
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pace:D

    return-wide v0
.end method

.method public getPaceFastest()D
    .locals 2

    .line 280
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceFastest:D

    return-wide v0
.end method

.method public getPaceList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;"
        }
    .end annotation

    .line 344
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceList:Ljava/util/List;

    return-object v0
.end method

.method public getPaceSlowest()D
    .locals 2

    .line 288
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceSlowest:D

    return-wide v0
.end method

.method public getPathLinePointList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;",
            ">;>;"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pathLinePointList:Ljava/util/List;

    return-object v0
.end method

.method public getSouthwestLat()D
    .locals 2

    .line 360
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLat:D

    return-wide v0
.end method

.method public getSouthwestLng()D
    .locals 2

    .line 368
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLng:D

    return-wide v0
.end method

.method public getSpeed()D
    .locals 2

    .line 264
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speed:D

    return-wide v0
.end method

.method public getSpeedList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speedList:Ljava/util/List;

    return-object v0
.end method

.method public getSportMode()I
    .locals 1

    .line 176
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->sportMode:I

    return v0
.end method

.method public getStartPoint()Ljava/lang/String;
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startPoint:Ljava/lang/String;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    .line 208
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startTime:J

    return-wide v0
.end method

.method public getStep()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->step:I

    return v0
.end method

.method public getStrideList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;"
        }
    .end annotation

    .line 328
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->strideList:Ljava/util/List;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public setAverageCadence(I)V
    .locals 0

    .line 300
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageCadence:I

    return-void
.end method

.method public setAverageStride(I)V
    .locals 0

    .line 308
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->averageStride:I

    return-void
.end method

.method public setCadenceList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;",
            ">;)V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->cadenceList:Ljava/util/List;

    return-void
.end method

.method public setCalorie(I)V
    .locals 0

    .line 260
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->calorie:I

    return-void
.end method

.method public setClimb(D)V
    .locals 0

    .line 204
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climb:D

    return-void
.end method

.method public setClimbList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;)V"
        }
    .end annotation

    .line 340
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->climbList:Ljava/util/List;

    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->date:Ljava/lang/String;

    return-void
.end method

.method public setDistance(D)V
    .locals 0

    .line 188
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->distance:D

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    .line 228
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration:J

    return-void
.end method

.method public setDuration10Km(J)V
    .locals 0

    .line 404
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration10Km:J

    return-void
.end method

.method public setDuration21Km(J)V
    .locals 0

    .line 412
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration21Km:J

    return-void
.end method

.method public setDuration42Km(J)V
    .locals 0

    .line 420
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration42Km:J

    return-void
.end method

.method public setDuration5Km(J)V
    .locals 0

    .line 396
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->duration5Km:J

    return-void
.end method

.method public setEndPoint(Ljava/lang/String;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endPoint:Ljava/lang/String;

    return-void
.end method

.method public setEndTime(J)V
    .locals 0

    .line 220
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->endTime:J

    return-void
.end method

.method public setFastestSpeed(D)V
    .locals 0

    .line 316
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->fastestSpeed:D

    return-void
.end method

.method public setId(Ljava/lang/Long;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->id:Ljava/lang/Long;

    return-void
.end method

.method public setIsEnd(Z)V
    .locals 0

    .line 172
    iput-boolean p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->isEnd:Z

    return-void
.end method

.method public setMac(Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->mac:Ljava/lang/String;

    return-void
.end method

.method public setNortheastLat(D)V
    .locals 0

    .line 380
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLat:D

    return-void
.end method

.method public setNortheastLng(D)V
    .locals 0

    .line 388
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->northeastLng:D

    return-void
.end method

.method public setPace(D)V
    .locals 0

    .line 276
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pace:D

    return-void
.end method

.method public setPaceFastest(D)V
    .locals 0

    .line 284
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceFastest:D

    return-void
.end method

.method public setPaceList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;",
            ">;)V"
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceList:Ljava/util/List;

    return-void
.end method

.method public setPaceSlowest(D)V
    .locals 0

    .line 292
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->paceSlowest:D

    return-void
.end method

.method public setPathLinePointList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;",
            ">;>;)V"
        }
    .end annotation

    .line 252
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->pathLinePointList:Ljava/util/List;

    return-void
.end method

.method public setSouthwestLat(D)V
    .locals 0

    .line 364
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLat:D

    return-void
.end method

.method public setSouthwestLng(D)V
    .locals 0

    .line 372
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->southwestLng:D

    return-void
.end method

.method public setSpeed(D)V
    .locals 0

    .line 268
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speed:D

    return-void
.end method

.method public setSpeedList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;)V"
        }
    .end annotation

    .line 356
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->speedList:Ljava/util/List;

    return-void
.end method

.method public setSportMode(I)V
    .locals 0

    .line 180
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->sportMode:I

    return-void
.end method

.method public setStartPoint(Ljava/lang/String;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startPoint:Ljava/lang/String;

    return-void
.end method

.method public setStartTime(J)V
    .locals 0

    .line 212
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->startTime:J

    return-void
.end method

.method public setStep(I)V
    .locals 0

    .line 196
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->step:I

    return-void
.end method

.method public setStrideList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;",
            ">;)V"
        }
    .end annotation

    .line 332
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->strideList:Ljava/util/List;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->userId:Ljava/lang/String;

    return-void
.end method
