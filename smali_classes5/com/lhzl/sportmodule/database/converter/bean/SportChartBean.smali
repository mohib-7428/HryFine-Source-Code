.class public Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;
.super Ljava/lang/Object;
.source "SportChartBean.java"


# instance fields
.field private time:J

.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JI)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->time:J

    .line 19
    iput p3, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->value:I

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->time:J

    return-wide v0
.end method

.method public getValue()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->value:I

    return v0
.end method

.method public setTime(J)V
    .locals 0

    .line 27
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->time:J

    return-void
.end method

.method public setValue(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->value:I

    return-void
.end method
