.class public Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;
.super Lorg/greenrobot/greendao/AbstractDao;
.source "SportStatisticsBeanDao.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao$Properties;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/greenrobot/greendao/AbstractDao<",
        "Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final TABLENAME:Ljava/lang/String; = "SPORT_STATISTICS_BEAN"


# direct methods
.method public constructor <init>(Lorg/greenrobot/greendao/internal/DaoConfig;)V
    .locals 0

    .line 86
    invoke-direct {p0, p1}, Lorg/greenrobot/greendao/AbstractDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lcom/lhzl/sportmodule/database/bean/DaoSession;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lorg/greenrobot/greendao/AbstractDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lorg/greenrobot/greendao/AbstractDaoSession;)V

    return-void
.end method

.method public static createTable(Lorg/greenrobot/greendao/database/Database;Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 95
    const-string p1, "IF NOT EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 96
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CREATE TABLE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"SPORT_STATISTICS_BEAN\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT ,\"SPORT_TIMES\" INTEGER NOT NULL ,\"CALORIE\" INTEGER NOT NULL ,\"DISTANCE\" REAL NOT NULL ,\"DURATION\" INTEGER NOT NULL ,\"FARTHEST_DISTANCE\" REAL NOT NULL ,\"FARTHEST_DISTANCE_DATE\" TEXT,\"LONGEST_DURATION\" INTEGER NOT NULL ,\"LONGEST_DURATION_DATE\" TEXT,\"FASTEST_SPEED\" REAL NOT NULL ,\"FASTEST_SPEED_DATE\" TEXT,\"FASTEST_PACE\" REAL NOT NULL ,\"FASTEST_PACE_DATE\" TEXT,\"WALKING_DISTANCE\" REAL NOT NULL ,\"WALKING_FARTHEST_DISTANCE\" REAL NOT NULL ,\"WALKING_FARTHEST_DISTANCE_DATE\" TEXT,\"WALKING_LONGEST_DURATION\" INTEGER NOT NULL ,\"WALKING_LONGEST_DURATION_DATE\" TEXT,\"WALKING_FASTEST_SPEED\" REAL NOT NULL ,\"WALKING_FASTEST_SPEED_DATE\" TEXT,\"WALKING_FASTEST_PACE\" REAL NOT NULL ,\"WALKING_FASTEST_PACE_DATE\" TEXT,\"RUN_DISTANCE\" REAL NOT NULL ,\"RUN_FARTHEST_DISTANCE\" REAL NOT NULL ,\"RUN_FARTHEST_DISTANCE_DATE\" TEXT,\"RUN_LONGEST_DURATION\" INTEGER NOT NULL ,\"RUN_LONGEST_DURATION_DATE\" TEXT,\"RUN_FASTEST_SPEED\" REAL NOT NULL ,\"RUN_FASTEST_SPEED_DATE\" TEXT,\"RUN_FASTEST_PACE\" REAL NOT NULL ,\"RUN_FASTEST_PACE_DATE\" TEXT,\"CYCLING_DISTANCE\" REAL NOT NULL ,\"CYCLING_FARTHEST_DISTANCE\" REAL NOT NULL ,\"CYCLING_FARTHEST_DISTANCE_DATE\" TEXT,\"CYCLING_LONGEST_DURATION\" INTEGER NOT NULL ,\"CYCLING_LONGEST_DURATION_DATE\" TEXT,\"CYCLING_FASTEST_SPEED\" REAL NOT NULL ,\"CYCLING_FASTEST_SPEED_DATE\" TEXT,\"CYCLING_FASTEST_PACE\" REAL NOT NULL ,\"CYCLING_FASTEST_PACE_DATE\" TEXT,\"INDOOR_DISTANCE\" REAL NOT NULL ,\"INDOOR_FARTHEST_DISTANCE\" REAL NOT NULL ,\"INDOOR_FARTHEST_DISTANCE_DATE\" TEXT,\"INDOOR_LONGEST_DURATION\" INTEGER NOT NULL ,\"INDOOR_LONGEST_DURATION_DATE\" TEXT,\"INDOOR_FASTEST_SPEED\" REAL NOT NULL ,\"INDOOR_FASTEST_SPEED_DATE\" TEXT,\"INDOOR_FASTEST_PACE\" REAL NOT NULL ,\"INDOOR_FASTEST_PACE_DATE\" TEXT,\"FASTEST5_KM\" INTEGER NOT NULL ,\"FASTEST5_KM_DATE\" TEXT,\"FASTEST10_KM\" INTEGER NOT NULL ,\"FASTEST10_KM_DATE\" TEXT,\"FASTEST21_KM\" INTEGER NOT NULL ,\"FASTEST21_KM_DATE\" TEXT,\"FASTEST42_KM\" INTEGER NOT NULL ,\"FASTEST42_KM_DATE\" TEXT);"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/greenrobot/greendao/database/Database;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public static dropTable(Lorg/greenrobot/greendao/database/Database;Z)V
    .locals 2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DROP TABLE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "IF EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"SPORT_STATISTICS_BEAN\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-interface {p0, p1}, Lorg/greenrobot/greendao/database/Database;->execSQL(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected final bindValues(Landroid/database/sqlite/SQLiteStatement;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)V
    .locals 4

    .line 326
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 328
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 330
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 332
    :cond_0
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getSportTimes()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x2

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 333
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCalorie()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 334
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/4 v0, 0x5

    .line 335
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 336
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFarthestDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 338
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x7

    .line 340
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_1
    const/16 v0, 0x8

    .line 342
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getLongestDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 344
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v1, 0x9

    .line 346
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_2
    const/16 v0, 0xa

    .line 348
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 350
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0xb

    .line 352
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_3
    const/16 v0, 0xc

    .line 354
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 356
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const/16 v1, 0xd

    .line 358
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_4
    const/16 v0, 0xe

    .line 360
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0xf

    .line 361
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFarthestDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 363
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v1, 0x10

    .line 365
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_5
    const/16 v0, 0x11

    .line 367
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingLongestDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 369
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const/16 v1, 0x12

    .line 371
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_6
    const/16 v0, 0x13

    .line 373
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 375
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    const/16 v1, 0x14

    .line 377
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_7
    const/16 v0, 0x15

    .line 379
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 381
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const/16 v1, 0x16

    .line 383
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_8
    const/16 v0, 0x17

    .line 385
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x18

    .line 386
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFarthestDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 388
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    const/16 v1, 0x19

    .line 390
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_9
    const/16 v0, 0x1a

    .line 392
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunLongestDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 394
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    const/16 v1, 0x1b

    .line 396
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_a
    const/16 v0, 0x1c

    .line 398
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 400
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    const/16 v1, 0x1d

    .line 402
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_b
    const/16 v0, 0x1e

    .line 404
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 406
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    const/16 v1, 0x1f

    .line 408
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_c
    const/16 v0, 0x20

    .line 410
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x21

    .line 411
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFarthestDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 413
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    const/16 v1, 0x22

    .line 415
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_d
    const/16 v0, 0x23

    .line 417
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingLongestDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 419
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    const/16 v1, 0x24

    .line 421
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_e
    const/16 v0, 0x25

    .line 423
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 425
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    const/16 v1, 0x26

    .line 427
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_f
    const/16 v0, 0x27

    .line 429
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 431
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    const/16 v1, 0x28

    .line 433
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_10
    const/16 v0, 0x29

    .line 435
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x2a

    .line 436
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFarthestDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 438
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    const/16 v1, 0x2b

    .line 440
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_11
    const/16 v0, 0x2c

    .line 442
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorLongestDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 444
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    const/16 v1, 0x2d

    .line 446
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_12
    const/16 v0, 0x2e

    .line 448
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 450
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    const/16 v1, 0x2f

    .line 452
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_13
    const/16 v0, 0x30

    .line 454
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 456
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    const/16 v1, 0x31

    .line 458
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_14
    const/16 v0, 0x32

    .line 460
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 462
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    const/16 v1, 0x33

    .line 464
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_15
    const/16 v0, 0x34

    .line 466
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 468
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    const/16 v1, 0x35

    .line 470
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_16
    const/16 v0, 0x36

    .line 472
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 474
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    const/16 v1, 0x37

    .line 476
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_17
    const/16 v0, 0x38

    .line 478
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 480
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42KmDate()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_18

    const/16 v0, 0x39

    .line 482
    invoke-virtual {p1, v0, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_18
    return-void
.end method

.method protected bridge synthetic bindValues(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 16
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->bindValues(Landroid/database/sqlite/SQLiteStatement;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)V

    return-void
.end method

.method protected final bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)V
    .locals 4

    .line 164
    invoke-interface {p1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->clearBindings()V

    .line 166
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 168
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 170
    :cond_0
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getSportTimes()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 171
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCalorie()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x3

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 172
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/4 v0, 0x5

    .line 173
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 174
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFarthestDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 176
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x7

    .line 178
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_1
    const/16 v0, 0x8

    .line 180
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getLongestDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 182
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v1, 0x9

    .line 184
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_2
    const/16 v0, 0xa

    .line 186
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 188
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0xb

    .line 190
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_3
    const/16 v0, 0xc

    .line 192
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 194
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const/16 v1, 0xd

    .line 196
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_4
    const/16 v0, 0xe

    .line 198
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0xf

    .line 199
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFarthestDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 201
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v1, 0x10

    .line 203
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_5
    const/16 v0, 0x11

    .line 205
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingLongestDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 207
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const/16 v1, 0x12

    .line 209
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_6
    const/16 v0, 0x13

    .line 211
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 213
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    const/16 v1, 0x14

    .line 215
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_7
    const/16 v0, 0x15

    .line 217
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 219
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getWalkingFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const/16 v1, 0x16

    .line 221
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_8
    const/16 v0, 0x17

    .line 223
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x18

    .line 224
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFarthestDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 226
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    const/16 v1, 0x19

    .line 228
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_9
    const/16 v0, 0x1a

    .line 230
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunLongestDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 232
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    const/16 v1, 0x1b

    .line 234
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_a
    const/16 v0, 0x1c

    .line 236
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 238
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    const/16 v1, 0x1d

    .line 240
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_b
    const/16 v0, 0x1e

    .line 242
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 244
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getRunFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    const/16 v1, 0x1f

    .line 246
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_c
    const/16 v0, 0x20

    .line 248
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x21

    .line 249
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFarthestDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 251
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    const/16 v1, 0x22

    .line 253
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_d
    const/16 v0, 0x23

    .line 255
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingLongestDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 257
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    const/16 v1, 0x24

    .line 259
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_e
    const/16 v0, 0x25

    .line 261
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 263
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    const/16 v1, 0x26

    .line 265
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_f
    const/16 v0, 0x27

    .line 267
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 269
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getCyclingFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    const/16 v1, 0x28

    .line 271
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_10
    const/16 v0, 0x29

    .line 273
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x2a

    .line 274
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFarthestDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 276
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFarthestDistanceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    const/16 v1, 0x2b

    .line 278
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_11
    const/16 v0, 0x2c

    .line 280
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorLongestDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 282
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorLongestDurationDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    const/16 v1, 0x2d

    .line 284
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_12
    const/16 v0, 0x2e

    .line 286
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 288
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestSpeedDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    const/16 v1, 0x2f

    .line 290
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_13
    const/16 v0, 0x30

    .line 292
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 294
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getIndoorFastestPaceDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    const/16 v1, 0x31

    .line 296
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_14
    const/16 v0, 0x32

    .line 298
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 300
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest5KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    const/16 v1, 0x33

    .line 302
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_15
    const/16 v0, 0x34

    .line 304
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 306
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest10KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    const/16 v1, 0x35

    .line 308
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_16
    const/16 v0, 0x36

    .line 310
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 312
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest21KmDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    const/16 v1, 0x37

    .line 314
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_17
    const/16 v0, 0x38

    .line 316
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 318
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getFastest42KmDate()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_18

    const/16 v0, 0x39

    .line 320
    invoke-interface {p1, v0, p2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_18
    return-void
.end method

.method protected bridge synthetic bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Ljava/lang/Object;)V
    .locals 0

    .line 16
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)V

    return-void
.end method

.method public getKey(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)Ljava/lang/Long;
    .locals 0

    if-eqz p1, :cond_0

    .line 625
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getId()Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 16
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->getKey(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hasKey(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)Z
    .locals 0

    .line 633
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->getId()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public bridge synthetic hasKey(Ljava/lang/Object;)Z
    .locals 0

    .line 16
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->hasKey(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;)Z

    move-result p1

    return p1
.end method

.method protected final isEntityUpdateable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public readEntity(Landroid/database/Cursor;I)Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;
    .locals 91

    move-object/from16 v0, p1

    .line 493
    new-instance v88, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    .line 494
    invoke-interface/range {p1 .. p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_0
    add-int/lit8 v3, p2, 0x1

    .line 495
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    add-int/lit8 v4, p2, 0x2

    .line 496
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    add-int/lit8 v5, p2, 0x3

    .line 497
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    add-int/lit8 v7, p2, 0x4

    .line 498
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    add-int/lit8 v9, p2, 0x5

    .line 499
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v9

    add-int/lit8 v11, p2, 0x6

    .line 500
    invoke-interface {v0, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v11, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    :goto_1
    add-int/lit8 v12, p2, 0x7

    .line 501
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    add-int/lit8 v14, p2, 0x8

    .line 502
    invoke-interface {v0, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-eqz v15, :cond_2

    const/4 v14, 0x0

    goto :goto_2

    :cond_2
    invoke-interface {v0, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    :goto_2
    add-int/lit8 v15, p2, 0x9

    .line 503
    invoke-interface {v0, v15}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v15

    add-int/lit8 v2, p2, 0xa

    .line 504
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_3

    const/16 v18, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v18, v2

    :goto_3
    add-int/lit8 v2, p2, 0xb

    .line 505
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v19

    add-int/lit8 v2, p2, 0xc

    .line 506
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v21

    if-eqz v21, :cond_4

    const/16 v21, 0x0

    goto :goto_4

    :cond_4
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    :goto_4
    add-int/lit8 v2, p2, 0xd

    .line 507
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v22

    add-int/lit8 v2, p2, 0xe

    .line 508
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v24

    add-int/lit8 v2, p2, 0xf

    .line 509
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v26

    if-eqz v26, :cond_5

    const/16 v26, 0x0

    goto :goto_5

    :cond_5
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v26, v2

    :goto_5
    add-int/lit8 v2, p2, 0x10

    .line 510
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v27

    add-int/lit8 v2, p2, 0x11

    .line 511
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v29

    if-eqz v29, :cond_6

    const/16 v29, 0x0

    goto :goto_6

    :cond_6
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v29, v2

    :goto_6
    add-int/lit8 v2, p2, 0x12

    .line 512
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v30

    add-int/lit8 v2, p2, 0x13

    .line 513
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v32

    if-eqz v32, :cond_7

    const/16 v32, 0x0

    goto :goto_7

    :cond_7
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v32, v2

    :goto_7
    add-int/lit8 v2, p2, 0x14

    .line 514
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v33

    add-int/lit8 v2, p2, 0x15

    .line 515
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v35

    if-eqz v35, :cond_8

    const/16 v35, 0x0

    goto :goto_8

    :cond_8
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v35, v2

    :goto_8
    add-int/lit8 v2, p2, 0x16

    .line 516
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v36

    add-int/lit8 v2, p2, 0x17

    .line 517
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v38

    add-int/lit8 v2, p2, 0x18

    .line 518
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v40

    if-eqz v40, :cond_9

    const/16 v40, 0x0

    goto :goto_9

    :cond_9
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v40, v2

    :goto_9
    add-int/lit8 v2, p2, 0x19

    .line 519
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v41

    add-int/lit8 v2, p2, 0x1a

    .line 520
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v43

    if-eqz v43, :cond_a

    const/16 v43, 0x0

    goto :goto_a

    :cond_a
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v43, v2

    :goto_a
    add-int/lit8 v2, p2, 0x1b

    .line 521
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v44

    add-int/lit8 v2, p2, 0x1c

    .line 522
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v46

    if-eqz v46, :cond_b

    const/16 v46, 0x0

    goto :goto_b

    :cond_b
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v46, v2

    :goto_b
    add-int/lit8 v2, p2, 0x1d

    .line 523
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v47

    add-int/lit8 v2, p2, 0x1e

    .line 524
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v49

    if-eqz v49, :cond_c

    const/16 v49, 0x0

    goto :goto_c

    :cond_c
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v49, v2

    :goto_c
    add-int/lit8 v2, p2, 0x1f

    .line 525
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v50

    add-int/lit8 v2, p2, 0x20

    .line 526
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v52

    add-int/lit8 v2, p2, 0x21

    .line 527
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v54

    if-eqz v54, :cond_d

    const/16 v54, 0x0

    goto :goto_d

    :cond_d
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v54, v2

    :goto_d
    add-int/lit8 v2, p2, 0x22

    .line 528
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v55

    add-int/lit8 v2, p2, 0x23

    .line 529
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v57

    if-eqz v57, :cond_e

    const/16 v57, 0x0

    goto :goto_e

    :cond_e
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v57, v2

    :goto_e
    add-int/lit8 v2, p2, 0x24

    .line 530
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v58

    add-int/lit8 v2, p2, 0x25

    .line 531
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v60

    if-eqz v60, :cond_f

    const/16 v60, 0x0

    goto :goto_f

    :cond_f
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v60, v2

    :goto_f
    add-int/lit8 v2, p2, 0x26

    .line 532
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v61

    add-int/lit8 v2, p2, 0x27

    .line 533
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v63

    if-eqz v63, :cond_10

    const/16 v63, 0x0

    goto :goto_10

    :cond_10
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v63, v2

    :goto_10
    add-int/lit8 v2, p2, 0x28

    .line 534
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v64

    add-int/lit8 v2, p2, 0x29

    .line 535
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v66

    add-int/lit8 v2, p2, 0x2a

    .line 536
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v68

    if-eqz v68, :cond_11

    const/16 v68, 0x0

    goto :goto_11

    :cond_11
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v68, v2

    :goto_11
    add-int/lit8 v2, p2, 0x2b

    .line 537
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v69

    add-int/lit8 v2, p2, 0x2c

    .line 538
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v71

    if-eqz v71, :cond_12

    const/16 v71, 0x0

    goto :goto_12

    :cond_12
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v71, v2

    :goto_12
    add-int/lit8 v2, p2, 0x2d

    .line 539
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v72

    add-int/lit8 v2, p2, 0x2e

    .line 540
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v74

    if-eqz v74, :cond_13

    const/16 v74, 0x0

    goto :goto_13

    :cond_13
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v74, v2

    :goto_13
    add-int/lit8 v2, p2, 0x2f

    .line 541
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v75

    add-int/lit8 v2, p2, 0x30

    .line 542
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v77

    if-eqz v77, :cond_14

    const/16 v77, 0x0

    goto :goto_14

    :cond_14
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v77, v2

    :goto_14
    add-int/lit8 v2, p2, 0x31

    .line 543
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v78

    add-int/lit8 v2, p2, 0x32

    .line 544
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v80

    if-eqz v80, :cond_15

    const/16 v80, 0x0

    goto :goto_15

    :cond_15
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v80, v2

    :goto_15
    add-int/lit8 v2, p2, 0x33

    .line 545
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v81

    add-int/lit8 v2, p2, 0x34

    .line 546
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v83

    if-eqz v83, :cond_16

    const/16 v83, 0x0

    goto :goto_16

    :cond_16
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v83, v2

    :goto_16
    add-int/lit8 v2, p2, 0x35

    .line 547
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v84

    add-int/lit8 v2, p2, 0x36

    .line 548
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v86

    if-eqz v86, :cond_17

    const/16 v86, 0x0

    goto :goto_17

    :cond_17
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v86, v2

    :goto_17
    add-int/lit8 v2, p2, 0x37

    .line 549
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v89

    add-int/lit8 v2, p2, 0x38

    .line 550
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v87

    if-eqz v87, :cond_18

    const/16 v87, 0x0

    goto :goto_18

    :cond_18
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v87, v0

    :goto_18
    move-object/from16 v0, v88

    move v2, v3

    move v3, v4

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-object v10, v11

    move-wide v11, v12

    move-object v13, v14

    move-wide v14, v15

    move-object/from16 v16, v18

    move-wide/from16 v17, v19

    move-object/from16 v19, v21

    move-wide/from16 v20, v22

    move-wide/from16 v22, v24

    move-object/from16 v24, v26

    move-wide/from16 v25, v27

    move-object/from16 v27, v29

    move-wide/from16 v28, v30

    move-object/from16 v30, v32

    move-wide/from16 v31, v33

    move-object/from16 v33, v35

    move-wide/from16 v34, v36

    move-wide/from16 v36, v38

    move-object/from16 v38, v40

    move-wide/from16 v39, v41

    move-object/from16 v41, v43

    move-wide/from16 v42, v44

    move-object/from16 v44, v46

    move-wide/from16 v45, v47

    move-object/from16 v47, v49

    move-wide/from16 v48, v50

    move-wide/from16 v50, v52

    move-object/from16 v52, v54

    move-wide/from16 v53, v55

    move-object/from16 v55, v57

    move-wide/from16 v56, v58

    move-object/from16 v58, v60

    move-wide/from16 v59, v61

    move-object/from16 v61, v63

    move-wide/from16 v62, v64

    move-wide/from16 v64, v66

    move-object/from16 v66, v68

    move-wide/from16 v67, v69

    move-object/from16 v69, v71

    move-wide/from16 v70, v72

    move-object/from16 v72, v74

    move-wide/from16 v73, v75

    move-object/from16 v75, v77

    move-wide/from16 v76, v78

    move-object/from16 v78, v80

    move-wide/from16 v79, v81

    move-object/from16 v81, v83

    move-wide/from16 v82, v84

    move-object/from16 v84, v86

    move-wide/from16 v85, v89

    invoke-direct/range {v0 .. v87}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;-><init>(Ljava/lang/Long;IIDJDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;DDLjava/lang/String;JLjava/lang/String;DLjava/lang/String;DLjava/lang/String;JLjava/lang/String;JLjava/lang/String;JLjava/lang/String;JLjava/lang/String;)V

    return-object v88
.end method

.method public bridge synthetic readEntity(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->readEntity(Landroid/database/Cursor;I)Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    move-result-object p1

    return-object p1
.end method

.method public readEntity(Landroid/database/Cursor;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;I)V
    .locals 4

    .line 557
    invoke-interface {p1, p3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setId(Ljava/lang/Long;)V

    add-int/lit8 v0, p3, 0x1

    .line 558
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setSportTimes(I)V

    add-int/lit8 v0, p3, 0x2

    .line 559
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCalorie(I)V

    add-int/lit8 v0, p3, 0x3

    .line 560
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setDistance(D)V

    add-int/lit8 v0, p3, 0x4

    .line 561
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setDuration(J)V

    add-int/lit8 v0, p3, 0x5

    .line 562
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFarthestDistance(D)V

    add-int/lit8 v0, p3, 0x6

    .line 563
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFarthestDistanceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x7

    .line 564
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setLongestDuration(J)V

    add-int/lit8 v0, p3, 0x8

    .line 565
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, v1

    goto :goto_2

    :cond_2
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setLongestDurationDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x9

    .line 566
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestSpeed(D)V

    add-int/lit8 v0, p3, 0xa

    .line 567
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v0, v1

    goto :goto_3

    :cond_3
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestSpeedDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0xb

    .line 568
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPace(D)V

    add-int/lit8 v0, p3, 0xc

    .line 569
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object v0, v1

    goto :goto_4

    :cond_4
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastestPaceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0xd

    .line 570
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingDistance(D)V

    add-int/lit8 v0, p3, 0xe

    .line 571
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFarthestDistance(D)V

    add-int/lit8 v0, p3, 0xf

    .line 572
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v0, v1

    goto :goto_5

    :cond_5
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFarthestDistanceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x10

    .line 573
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingLongestDuration(J)V

    add-int/lit8 v0, p3, 0x11

    .line 574
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_6
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingLongestDurationDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x12

    .line 575
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestSpeed(D)V

    add-int/lit8 v0, p3, 0x13

    .line 576
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_7

    move-object v0, v1

    goto :goto_7

    :cond_7
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_7
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestSpeedDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x14

    .line 577
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPace(D)V

    add-int/lit8 v0, p3, 0x15

    .line 578
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object v0, v1

    goto :goto_8

    :cond_8
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_8
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setWalkingFastestPaceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x16

    .line 579
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunDistance(D)V

    add-int/lit8 v0, p3, 0x17

    .line 580
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFarthestDistance(D)V

    add-int/lit8 v0, p3, 0x18

    .line 581
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_9

    move-object v0, v1

    goto :goto_9

    :cond_9
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_9
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFarthestDistanceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x19

    .line 582
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunLongestDuration(J)V

    add-int/lit8 v0, p3, 0x1a

    .line 583
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_a

    move-object v0, v1

    goto :goto_a

    :cond_a
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_a
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunLongestDurationDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x1b

    .line 584
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestSpeed(D)V

    add-int/lit8 v0, p3, 0x1c

    .line 585
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_b

    move-object v0, v1

    goto :goto_b

    :cond_b
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_b
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestSpeedDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x1d

    .line 586
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPace(D)V

    add-int/lit8 v0, p3, 0x1e

    .line 587
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_c

    move-object v0, v1

    goto :goto_c

    :cond_c
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_c
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setRunFastestPaceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x1f

    .line 588
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingDistance(D)V

    add-int/lit8 v0, p3, 0x20

    .line 589
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFarthestDistance(D)V

    add-int/lit8 v0, p3, 0x21

    .line 590
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_d

    move-object v0, v1

    goto :goto_d

    :cond_d
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_d
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFarthestDistanceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x22

    .line 591
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingLongestDuration(J)V

    add-int/lit8 v0, p3, 0x23

    .line 592
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_e

    move-object v0, v1

    goto :goto_e

    :cond_e
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_e
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingLongestDurationDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x24

    .line 593
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestSpeed(D)V

    add-int/lit8 v0, p3, 0x25

    .line 594
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_f

    move-object v0, v1

    goto :goto_f

    :cond_f
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_f
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestSpeedDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x26

    .line 595
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPace(D)V

    add-int/lit8 v0, p3, 0x27

    .line 596
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_10

    move-object v0, v1

    goto :goto_10

    :cond_10
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_10
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setCyclingFastestPaceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x28

    .line 597
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorDistance(D)V

    add-int/lit8 v0, p3, 0x29

    .line 598
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFarthestDistance(D)V

    add-int/lit8 v0, p3, 0x2a

    .line 599
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_11

    move-object v0, v1

    goto :goto_11

    :cond_11
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_11
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFarthestDistanceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x2b

    .line 600
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorLongestDuration(J)V

    add-int/lit8 v0, p3, 0x2c

    .line 601
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_12

    move-object v0, v1

    goto :goto_12

    :cond_12
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_12
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorLongestDurationDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x2d

    .line 602
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestSpeed(D)V

    add-int/lit8 v0, p3, 0x2e

    .line 603
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_13

    move-object v0, v1

    goto :goto_13

    :cond_13
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_13
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestSpeedDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x2f

    .line 604
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPace(D)V

    add-int/lit8 v0, p3, 0x30

    .line 605
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_14

    move-object v0, v1

    goto :goto_14

    :cond_14
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_14
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setIndoorFastestPaceDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x31

    .line 606
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5Km(J)V

    add-int/lit8 v0, p3, 0x32

    .line 607
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_15

    move-object v0, v1

    goto :goto_15

    :cond_15
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_15
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest5KmDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x33

    .line 608
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10Km(J)V

    add-int/lit8 v0, p3, 0x34

    .line 609
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_16

    move-object v0, v1

    goto :goto_16

    :cond_16
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_16
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest10KmDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x35

    .line 610
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21Km(J)V

    add-int/lit8 v0, p3, 0x36

    .line 611
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_17

    move-object v0, v1

    goto :goto_17

    :cond_17
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_17
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest21KmDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x37

    .line 612
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42Km(J)V

    add-int/lit8 p3, p3, 0x38

    .line 613
    invoke-interface {p1, p3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_18

    :cond_18
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_18
    invoke-virtual {p2, v1}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setFastest42KmDate(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic readEntity(Landroid/database/Cursor;Ljava/lang/Object;I)V
    .locals 0

    .line 16
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->readEntity(Landroid/database/Cursor;Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;I)V

    return-void
.end method

.method public readKey(Landroid/database/Cursor;I)Ljava/lang/Long;
    .locals 1

    .line 488
    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public bridge synthetic readKey(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->readKey(Landroid/database/Cursor;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected final updateKeyAfterInsert(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;J)Ljava/lang/Long;
    .locals 1

    .line 618
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;->setId(Ljava/lang/Long;)V

    .line 619
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic updateKeyAfterInsert(Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 0

    .line 16
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;->updateKeyAfterInsert(Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
