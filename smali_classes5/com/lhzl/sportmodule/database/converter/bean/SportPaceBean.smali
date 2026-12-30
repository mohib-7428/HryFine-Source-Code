.class public Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;
.super Ljava/lang/Object;
.source "SportPaceBean.java"


# instance fields
.field private distance:D

.field private isComplete:Z

.field private pace:D

.field private time:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JDDZ)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->time:J

    .line 21
    iput-wide p3, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->pace:D

    .line 22
    iput-wide p5, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->distance:D

    .line 23
    iput-boolean p7, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->isComplete:Z

    return-void
.end method


# virtual methods
.method public getDistance()D
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->distance:D

    return-wide v0
.end method

.method public getPace()D
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->pace:D

    return-wide v0
.end method

.method public getTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->time:J

    return-wide v0
.end method

.method public isComplete()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->isComplete:Z

    return v0
.end method

.method public setComplete(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->isComplete:Z

    return-void
.end method

.method public setDistance(D)V
    .locals 0

    .line 47
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->distance:D

    return-void
.end method

.method public setPace(D)V
    .locals 0

    .line 39
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->pace:D

    return-void
.end method

.method public setTime(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPaceBean;->time:J

    return-void
.end method
