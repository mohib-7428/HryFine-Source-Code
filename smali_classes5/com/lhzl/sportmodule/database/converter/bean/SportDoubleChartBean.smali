.class public Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;
.super Ljava/lang/Object;
.source "SportDoubleChartBean.java"


# instance fields
.field private time:J

.field private value:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JD)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->time:J

    .line 19
    iput-wide p3, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->value:D

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->time:J

    return-wide v0
.end method

.method public getValue()D
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->value:D

    return-wide v0
.end method

.method public setTime(J)V
    .locals 0

    .line 27
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->time:J

    return-void
.end method

.method public setValue(D)V
    .locals 0

    .line 35
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->value:D

    return-void
.end method
