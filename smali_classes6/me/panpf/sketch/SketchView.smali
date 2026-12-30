.class public interface abstract Lme/panpf/sketch/SketchView;
.super Ljava/lang/Object;
.source "SketchView.java"


# virtual methods
.method public abstract clearAnimation()V
.end method

.method public abstract displayAssetImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
.end method

.method public abstract displayContentImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
.end method

.method public abstract displayImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
.end method

.method public abstract displayResourceImage(I)Lme/panpf/sketch/request/DisplayRequest;
.end method

.method public abstract getDisplayCache()Lme/panpf/sketch/request/DisplayCache;
.end method

.method public abstract getDisplayListener()Lme/panpf/sketch/request/DisplayListener;
.end method

.method public abstract getDownloadProgressListener()Lme/panpf/sketch/request/DownloadProgressListener;
.end method

.method public abstract getDrawable()Landroid/graphics/drawable/Drawable;
.end method

.method public abstract getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
.end method

.method public abstract getOptions()Lme/panpf/sketch/request/DisplayOptions;
.end method

.method public abstract getPaddingBottom()I
.end method

.method public abstract getPaddingLeft()I
.end method

.method public abstract getPaddingRight()I
.end method

.method public abstract getPaddingTop()I
.end method

.method public abstract getResources()Landroid/content/res/Resources;
.end method

.method public abstract getScaleType()Landroid/widget/ImageView$ScaleType;
.end method

.method public abstract isUseSmallerThumbnails()Z
.end method

.method public abstract isZoomEnabled()Z
.end method

.method public abstract onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)V
.end method

.method public abstract redisplay(Lme/panpf/sketch/request/RedisplayListener;)Z
.end method

.method public abstract setDisplayCache(Lme/panpf/sketch/request/DisplayCache;)V
.end method

.method public abstract setDisplayListener(Lme/panpf/sketch/request/DisplayListener;)V
.end method

.method public abstract setDownloadProgressListener(Lme/panpf/sketch/request/DownloadProgressListener;)V
.end method

.method public abstract setImageDrawable(Landroid/graphics/drawable/Drawable;)V
.end method

.method public abstract setOptions(Lme/panpf/sketch/request/DisplayOptions;)V
.end method

.method public abstract startAnimation(Landroid/view/animation/Animation;)V
.end method
