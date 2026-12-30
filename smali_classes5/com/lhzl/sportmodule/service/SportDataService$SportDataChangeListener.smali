.class public interface abstract Lcom/lhzl/sportmodule/service/SportDataService$SportDataChangeListener;
.super Ljava/lang/Object;
.source "SportDataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/service/SportDataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SportDataChangeListener"
.end annotation


# virtual methods
.method public abstract onGpsChange(I)V
.end method

.method public abstract onLocationUpdate(Landroid/location/Location;ZZ)V
.end method

.method public abstract onStepUpdate(I)V
.end method

.method public abstract onTimeUpdate(J)V
.end method
