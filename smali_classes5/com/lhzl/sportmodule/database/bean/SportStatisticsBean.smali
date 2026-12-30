.class public Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;
.super Ljava/lang/Object;
.source "SportStatisticsBean.java"


# instance fields
.field private calorie:I

.field private cyclingDistance:D

.field private cyclingFarthestDistance:D

.field private cyclingFarthestDistanceDate:Ljava/lang/String;

.field private cyclingFastestPace:D

.field private cyclingFastestPaceDate:Ljava/lang/String;

.field private cyclingFastestSpeed:D

.field private cyclingFastestSpeedDate:Ljava/lang/String;

.field private cyclingLongestDuration:J

.field private cyclingLongestDurationDate:Ljava/lang/String;

.field private distance:D

.field private duration:J

.field private farthestDistance:D

.field private farthestDistanceDate:Ljava/lang/String;

.field private fastest10Km:J

.field private fastest10KmDate:Ljava/lang/String;

.field private fastest21Km:J

.field private fastest21KmDate:Ljava/lang/String;

.field private fastest42Km:J

.field private fastest42KmDate:Ljava/lang/String;

.field private fastest5Km:J

.field private fastest5KmDate:Ljava/lang/String;

.field private fastestPace:D

.field private fastestPaceDate:Ljava/lang/String;

.field private fastestSpeed:D

.field private fastestSpeedDate:Ljava/lang/String;

.field private id:Ljava/lang/Long;

.field private indoorDistance:D

.field private indoorFarthestDistance:D

.field private indoorFarthestDistanceDate:Ljava/lang/String;

.field private indoorFastestPace:D

.field private indoorFastestPaceDate:Ljava/lang/String;

.field private indoorFastestSpeed:D

.field private indoorFastestSpeedDate:Ljava/lang/String;

.field private indoorLongestDuration:J

.field private indoorLongestDurationDate:Ljava/lang/String;

.field private longestDuration:J

.field private longestDurationDate:Ljava/lang/String;

.field private runDistance:D

.field private runFarthestDistance:D

.field private runFarthestDistanceDate:Ljava/lang/String;

.field private runFastestPace:D

.field private runFastestPaceDate:Ljava/lang/String;

.field private runFastestSpeed:D

.field private runFastestSpeedDate:Ljava/lang/String;

.field private runLongestDuration:J

.field private runLongestDurationDate:Ljava/lang/String;

.field private sportTimes:I

.field private walkingDistance:D

.field private walkingFarthestDistance:D

.field private walkingFarthestDistanceDate:Ljava/lang/String;

.field private walkingFastestPace:D

.field private walkingFastestPaceDate:Ljava/lang/String;

.field private walkingFastestSpeed:D

.field private walkingFastestSpeedDate:Ljava/lang/String;

.field private walkingLongestDuration:J

.field private walkingLongestDurationDate:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Long;IIDJDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;JLjava/lang/String;JLjava/lang/String;JLjava/lang/String;JLjava/lang/String;)V
    .locals 3

    move-object v0, p0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 108
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->id:Ljava/lang/Long;

    move v1, p2

    .line 109
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->sportTimes:I

    move v1, p3

    .line 110
    iput v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->calorie:I

    move-wide v1, p4

    .line 111
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->distance:D

    move-wide v1, p6

    .line 112
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->duration:J

    move-wide v1, p8

    .line 113
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistance:D

    move-object v1, p10

    .line 114
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistanceDate:Ljava/lang/String;

    move-wide v1, p11

    .line 115
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDuration:J

    move-object/from16 v1, p13

    .line 116
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDurationDate:Ljava/lang/String;

    move-wide/from16 v1, p14

    .line 117
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeed:D

    move-object/from16 v1, p16

    .line 118
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeedDate:Ljava/lang/String;

    move-wide/from16 v1, p17

    .line 119
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPace:D

    move-object/from16 v1, p19

    .line 120
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPaceDate:Ljava/lang/String;

    move-wide/from16 v1, p20

    .line 121
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingDistance:D

    move-wide/from16 v1, p22

    .line 122
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistance:D

    move-object/from16 v1, p24

    .line 123
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistanceDate:Ljava/lang/String;

    move-wide/from16 v1, p25

    .line 124
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDuration:J

    move-object/from16 v1, p27

    .line 125
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDurationDate:Ljava/lang/String;

    move-wide/from16 v1, p28

    .line 126
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeed:D

    move-object/from16 v1, p30

    .line 127
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeedDate:Ljava/lang/String;

    move-wide/from16 v1, p31

    .line 128
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPace:D

    move-object/from16 v1, p33

    .line 129
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPaceDate:Ljava/lang/String;

    move-wide/from16 v1, p34

    .line 130
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runDistance:D

    move-wide/from16 v1, p36

    .line 131
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistance:D

    move-object/from16 v1, p38

    .line 132
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistanceDate:Ljava/lang/String;

    move-wide/from16 v1, p39

    .line 133
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDuration:J

    move-object/from16 v1, p41

    .line 134
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDurationDate:Ljava/lang/String;

    move-wide/from16 v1, p42

    .line 135
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeed:D

    move-object/from16 v1, p44

    .line 136
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeedDate:Ljava/lang/String;

    move-wide/from16 v1, p45

    .line 137
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPace:D

    move-object/from16 v1, p47

    .line 138
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPaceDate:Ljava/lang/String;

    move-wide/from16 v1, p48

    .line 139
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingDistance:D

    move-wide/from16 v1, p50

    .line 140
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistance:D

    move-object/from16 v1, p52

    .line 141
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistanceDate:Ljava/lang/String;

    move-wide/from16 v1, p53

    .line 142
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDuration:J

    move-object/from16 v1, p55

    .line 143
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDurationDate:Ljava/lang/String;

    move-wide/from16 v1, p56

    .line 144
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeed:D

    move-object/from16 v1, p58

    .line 145
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeedDate:Ljava/lang/String;

    move-wide/from16 v1, p59

    .line 146
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPace:D

    move-object/from16 v1, p61

    .line 147
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPaceDate:Ljava/lang/String;

    move-wide/from16 v1, p62

    .line 148
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorDistance:D

    move-wide/from16 v1, p64

    .line 149
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistance:D

    move-object/from16 v1, p66

    .line 150
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistanceDate:Ljava/lang/String;

    move-wide/from16 v1, p67

    .line 151
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDuration:J

    move-object/from16 v1, p69

    .line 152
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDurationDate:Ljava/lang/String;

    move-wide/from16 v1, p70

    .line 153
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeed:D

    move-object/from16 v1, p72

    .line 154
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeedDate:Ljava/lang/String;

    move-wide/from16 v1, p73

    .line 155
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPace:D

    move-object/from16 v1, p75

    .line 156
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPaceDate:Ljava/lang/String;

    move-wide/from16 v1, p76

    .line 157
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5Km:J

    move-object/from16 v1, p78

    .line 158
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5KmDate:Ljava/lang/String;

    move-wide/from16 v1, p79

    .line 159
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10Km:J

    move-object/from16 v1, p81

    .line 160
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10KmDate:Ljava/lang/String;

    move-wide/from16 v1, p82

    .line 161
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21Km:J

    move-object/from16 v1, p84

    .line 162
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21KmDate:Ljava/lang/String;

    move-wide/from16 v1, p85

    .line 163
    iput-wide v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42Km:J

    move-object/from16 v1, p87

    .line 164
    iput-object v1, v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42KmDate:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCalorie()I
    .locals 1

    .line 188
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->calorie:I

    return v0
.end method

.method public getCyclingDistance()D
    .locals 2

    .line 420
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingDistance:D

    return-wide v0
.end method

.method public getCyclingFarthestDistance()D
    .locals 2

    .line 428
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistance:D

    return-wide v0
.end method

.method public getCyclingFarthestDistanceDate()Ljava/lang/String;
    .locals 1

    .line 436
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistanceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getCyclingFastestPace()D
    .locals 2

    .line 476
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPace:D

    return-wide v0
.end method

.method public getCyclingFastestPaceDate()Ljava/lang/String;
    .locals 1

    .line 484
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPaceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getCyclingFastestSpeed()D
    .locals 2

    .line 460
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeed:D

    return-wide v0
.end method

.method public getCyclingFastestSpeedDate()Ljava/lang/String;
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeedDate:Ljava/lang/String;

    return-object v0
.end method

.method public getCyclingLongestDuration()J
    .locals 2

    .line 444
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDuration:J

    return-wide v0
.end method

.method public getCyclingLongestDurationDate()Ljava/lang/String;
    .locals 1

    .line 452
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDurationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getDistance()D
    .locals 2

    .line 196
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->distance:D

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 204
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->duration:J

    return-wide v0
.end method

.method public getFarthestDistance()D
    .locals 2

    .line 212
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistance:D

    return-wide v0
.end method

.method public getFarthestDistanceDate()Ljava/lang/String;
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistanceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastest10Km()J
    .locals 2

    .line 580
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10Km:J

    return-wide v0
.end method

.method public getFastest10KmDate()Ljava/lang/String;
    .locals 1

    .line 588
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10KmDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastest21Km()J
    .locals 2

    .line 596
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21Km:J

    return-wide v0
.end method

.method public getFastest21KmDate()Ljava/lang/String;
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21KmDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastest42Km()J
    .locals 2

    .line 612
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42Km:J

    return-wide v0
.end method

.method public getFastest42KmDate()Ljava/lang/String;
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42KmDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastest5Km()J
    .locals 2

    .line 564
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5Km:J

    return-wide v0
.end method

.method public getFastest5KmDate()Ljava/lang/String;
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5KmDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastestPace()D
    .locals 2

    .line 260
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPace:D

    return-wide v0
.end method

.method public getFastestPaceDate()Ljava/lang/String;
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPaceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getFastestSpeed()D
    .locals 2

    .line 244
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeed:D

    return-wide v0
.end method

.method public getFastestSpeedDate()Ljava/lang/String;
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeedDate:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/Long;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public getIndoorDistance()D
    .locals 2

    .line 492
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorDistance:D

    return-wide v0
.end method

.method public getIndoorFarthestDistance()D
    .locals 2

    .line 500
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistance:D

    return-wide v0
.end method

.method public getIndoorFarthestDistanceDate()Ljava/lang/String;
    .locals 1

    .line 508
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistanceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getIndoorFastestPace()D
    .locals 2

    .line 548
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPace:D

    return-wide v0
.end method

.method public getIndoorFastestPaceDate()Ljava/lang/String;
    .locals 1

    .line 556
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPaceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getIndoorFastestSpeed()D
    .locals 2

    .line 532
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeed:D

    return-wide v0
.end method

.method public getIndoorFastestSpeedDate()Ljava/lang/String;
    .locals 1

    .line 540
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeedDate:Ljava/lang/String;

    return-object v0
.end method

.method public getIndoorLongestDuration()J
    .locals 2

    .line 516
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDuration:J

    return-wide v0
.end method

.method public getIndoorLongestDurationDate()Ljava/lang/String;
    .locals 1

    .line 524
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDurationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getLongestDuration()J
    .locals 2

    .line 228
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDuration:J

    return-wide v0
.end method

.method public getLongestDurationDate()Ljava/lang/String;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDurationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getRunDistance()D
    .locals 2

    .line 348
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runDistance:D

    return-wide v0
.end method

.method public getRunFarthestDistance()D
    .locals 2

    .line 356
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistance:D

    return-wide v0
.end method

.method public getRunFarthestDistanceDate()Ljava/lang/String;
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistanceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getRunFastestPace()D
    .locals 2

    .line 404
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPace:D

    return-wide v0
.end method

.method public getRunFastestPaceDate()Ljava/lang/String;
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPaceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getRunFastestSpeed()D
    .locals 2

    .line 388
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeed:D

    return-wide v0
.end method

.method public getRunFastestSpeedDate()Ljava/lang/String;
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeedDate:Ljava/lang/String;

    return-object v0
.end method

.method public getRunLongestDuration()J
    .locals 2

    .line 372
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDuration:J

    return-wide v0
.end method

.method public getRunLongestDurationDate()Ljava/lang/String;
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDurationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getSportTimes()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->sportTimes:I

    return v0
.end method

.method public getWalkingDistance()D
    .locals 2

    .line 276
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingDistance:D

    return-wide v0
.end method

.method public getWalkingFarthestDistance()D
    .locals 2

    .line 284
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistance:D

    return-wide v0
.end method

.method public getWalkingFarthestDistanceDate()Ljava/lang/String;
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistanceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getWalkingFastestPace()D
    .locals 2

    .line 332
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPace:D

    return-wide v0
.end method

.method public getWalkingFastestPaceDate()Ljava/lang/String;
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPaceDate:Ljava/lang/String;

    return-object v0
.end method

.method public getWalkingFastestSpeed()D
    .locals 2

    .line 316
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeed:D

    return-wide v0
.end method

.method public getWalkingFastestSpeedDate()Ljava/lang/String;
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeedDate:Ljava/lang/String;

    return-object v0
.end method

.method public getWalkingLongestDuration()J
    .locals 2

    .line 300
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDuration:J

    return-wide v0
.end method

.method public getWalkingLongestDurationDate()Ljava/lang/String;
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDurationDate:Ljava/lang/String;

    return-object v0
.end method

.method public setCalorie(I)V
    .locals 0

    .line 192
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->calorie:I

    return-void
.end method

.method public setCyclingDistance(D)V
    .locals 0

    .line 424
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingDistance:D

    return-void
.end method

.method public setCyclingFarthestDistance(D)V
    .locals 0

    .line 432
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistance:D

    return-void
.end method

.method public setCyclingFarthestDistanceDate(Ljava/lang/String;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFarthestDistanceDate:Ljava/lang/String;

    return-void
.end method

.method public setCyclingFastestPace(D)V
    .locals 0

    .line 480
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPace:D

    return-void
.end method

.method public setCyclingFastestPaceDate(Ljava/lang/String;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestPaceDate:Ljava/lang/String;

    return-void
.end method

.method public setCyclingFastestSpeed(D)V
    .locals 0

    .line 464
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeed:D

    return-void
.end method

.method public setCyclingFastestSpeedDate(Ljava/lang/String;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingFastestSpeedDate:Ljava/lang/String;

    return-void
.end method

.method public setCyclingLongestDuration(J)V
    .locals 0

    .line 448
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDuration:J

    return-void
.end method

.method public setCyclingLongestDurationDate(Ljava/lang/String;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->cyclingLongestDurationDate:Ljava/lang/String;

    return-void
.end method

.method public setDistance(D)V
    .locals 0

    .line 200
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->distance:D

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    .line 208
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->duration:J

    return-void
.end method

.method public setFarthestDistance(D)V
    .locals 0

    .line 216
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistance:D

    return-void
.end method

.method public setFarthestDistanceDate(Ljava/lang/String;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->farthestDistanceDate:Ljava/lang/String;

    return-void
.end method

.method public setFastest10Km(J)V
    .locals 0

    .line 584
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10Km:J

    return-void
.end method

.method public setFastest10KmDate(Ljava/lang/String;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest10KmDate:Ljava/lang/String;

    return-void
.end method

.method public setFastest21Km(J)V
    .locals 0

    .line 600
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21Km:J

    return-void
.end method

.method public setFastest21KmDate(Ljava/lang/String;)V
    .locals 0

    .line 608
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest21KmDate:Ljava/lang/String;

    return-void
.end method

.method public setFastest42Km(J)V
    .locals 0

    .line 616
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42Km:J

    return-void
.end method

.method public setFastest42KmDate(Ljava/lang/String;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest42KmDate:Ljava/lang/String;

    return-void
.end method

.method public setFastest5Km(J)V
    .locals 0

    .line 568
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5Km:J

    return-void
.end method

.method public setFastest5KmDate(Ljava/lang/String;)V
    .locals 0

    .line 576
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastest5KmDate:Ljava/lang/String;

    return-void
.end method

.method public setFastestPace(D)V
    .locals 0

    .line 264
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPace:D

    return-void
.end method

.method public setFastestPaceDate(Ljava/lang/String;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestPaceDate:Ljava/lang/String;

    return-void
.end method

.method public setFastestSpeed(D)V
    .locals 0

    .line 248
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeed:D

    return-void
.end method

.method public setFastestSpeedDate(Ljava/lang/String;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->fastestSpeedDate:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/Long;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->id:Ljava/lang/Long;

    return-void
.end method

.method public setIndoorDistance(D)V
    .locals 0

    .line 496
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorDistance:D

    return-void
.end method

.method public setIndoorFarthestDistance(D)V
    .locals 0

    .line 504
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistance:D

    return-void
.end method

.method public setIndoorFarthestDistanceDate(Ljava/lang/String;)V
    .locals 0

    .line 512
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFarthestDistanceDate:Ljava/lang/String;

    return-void
.end method

.method public setIndoorFastestPace(D)V
    .locals 0

    .line 552
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPace:D

    return-void
.end method

.method public setIndoorFastestPaceDate(Ljava/lang/String;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestPaceDate:Ljava/lang/String;

    return-void
.end method

.method public setIndoorFastestSpeed(D)V
    .locals 0

    .line 536
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeed:D

    return-void
.end method

.method public setIndoorFastestSpeedDate(Ljava/lang/String;)V
    .locals 0

    .line 544
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorFastestSpeedDate:Ljava/lang/String;

    return-void
.end method

.method public setIndoorLongestDuration(J)V
    .locals 0

    .line 520
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDuration:J

    return-void
.end method

.method public setIndoorLongestDurationDate(Ljava/lang/String;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->indoorLongestDurationDate:Ljava/lang/String;

    return-void
.end method

.method public setLongestDuration(J)V
    .locals 0

    .line 232
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDuration:J

    return-void
.end method

.method public setLongestDurationDate(Ljava/lang/String;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->longestDurationDate:Ljava/lang/String;

    return-void
.end method

.method public setRunDistance(D)V
    .locals 0

    .line 352
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runDistance:D

    return-void
.end method

.method public setRunFarthestDistance(D)V
    .locals 0

    .line 360
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistance:D

    return-void
.end method

.method public setRunFarthestDistanceDate(Ljava/lang/String;)V
    .locals 0

    .line 368
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFarthestDistanceDate:Ljava/lang/String;

    return-void
.end method

.method public setRunFastestPace(D)V
    .locals 0

    .line 408
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPace:D

    return-void
.end method

.method public setRunFastestPaceDate(Ljava/lang/String;)V
    .locals 0

    .line 416
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestPaceDate:Ljava/lang/String;

    return-void
.end method

.method public setRunFastestSpeed(D)V
    .locals 0

    .line 392
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeed:D

    return-void
.end method

.method public setRunFastestSpeedDate(Ljava/lang/String;)V
    .locals 0

    .line 400
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runFastestSpeedDate:Ljava/lang/String;

    return-void
.end method

.method public setRunLongestDuration(J)V
    .locals 0

    .line 376
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDuration:J

    return-void
.end method

.method public setRunLongestDurationDate(Ljava/lang/String;)V
    .locals 0

    .line 384
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->runLongestDurationDate:Ljava/lang/String;

    return-void
.end method

.method public setSportTimes(I)V
    .locals 0

    .line 184
    iput p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->sportTimes:I

    return-void
.end method

.method public setWalkingDistance(D)V
    .locals 0

    .line 280
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingDistance:D

    return-void
.end method

.method public setWalkingFarthestDistance(D)V
    .locals 0

    .line 288
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistance:D

    return-void
.end method

.method public setWalkingFarthestDistanceDate(Ljava/lang/String;)V
    .locals 0

    .line 296
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFarthestDistanceDate:Ljava/lang/String;

    return-void
.end method

.method public setWalkingFastestPace(D)V
    .locals 0

    .line 336
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPace:D

    return-void
.end method

.method public setWalkingFastestPaceDate(Ljava/lang/String;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestPaceDate:Ljava/lang/String;

    return-void
.end method

.method public setWalkingFastestSpeed(D)V
    .locals 0

    .line 320
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeed:D

    return-void
.end method

.method public setWalkingFastestSpeedDate(Ljava/lang/String;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingFastestSpeedDate:Ljava/lang/String;

    return-void
.end method

.method public setWalkingLongestDuration(J)V
    .locals 0

    .line 304
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDuration:J

    return-void
.end method

.method public setWalkingLongestDurationDate(Ljava/lang/String;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->walkingLongestDurationDate:Ljava/lang/String;

    return-void
.end method
