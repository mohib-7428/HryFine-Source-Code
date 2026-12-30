.class public Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;
.super Ljava/lang/Object;
.source "SportPathLineBean.java"


# instance fields
.field private latLng:Lcom/google/android/gms/maps/model/LatLng;

.field private speed:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/maps/model/LatLng;D)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->latLng:Lcom/google/android/gms/maps/model/LatLng;

    .line 21
    iput-wide p2, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->speed:D

    return-void
.end method


# virtual methods
.method public getLatLng()Lcom/google/android/gms/maps/model/LatLng;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->latLng:Lcom/google/android/gms/maps/model/LatLng;

    return-object v0
.end method

.method public getSpeed()D
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->speed:D

    return-wide v0
.end method

.method public setLatLng(Lcom/google/android/gms/maps/model/LatLng;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->latLng:Lcom/google/android/gms/maps/model/LatLng;

    return-void
.end method

.method public setSpeed(D)V
    .locals 0

    .line 37
    iput-wide p1, p0, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->speed:D

    return-void
.end method
