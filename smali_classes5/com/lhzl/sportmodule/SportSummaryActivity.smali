.class public Lcom/lhzl/sportmodule/SportSummaryActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SportSummaryActivity.java"

# interfaces
.implements Lcom/google/android/gms/maps/OnMapReadyCallback;


# static fields
.field private static final MAPVIEW_BUNDLE_KEY:Ljava/lang/String; = "SummaryMapViewBundleKey"


# instance fields
.field private final KM_TO_MILE:D

.field private aMap:Lcom/google/android/gms/maps/GoogleMap;

.field private altitudeChartLl:Landroid/widget/LinearLayout;

.field private averCadenceTv:Landroid/widget/TextView;

.field private averPaceTv:Landroid/widget/TextView;

.field private averSpeedTv:Landroid/widget/TextView;

.field private averStrideTv:Landroid/widget/TextView;

.field private backImg:Landroid/widget/ImageView;

.field private bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

.field private cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

.field private cadenceStrideLl:Landroid/widget/LinearLayout;

.field private climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

.field private dateFormat:Ljava/text/SimpleDateFormat;

.field private dateTv:Landroid/widget/TextView;

.field private decimalFormat:Ljava/text/DecimalFormat;

.field private distanceUnitTv:Landroid/widget/TextView;

.field private durationTv:Landroid/widget/TextView;

.field private endBitmap:Landroid/graphics/Bitmap;

.field private everyInfoTv:Landroid/widget/TextView;

.field private fastestTv:Landroid/widget/TextView;

.field private fastestUnitTv:Landroid/widget/TextView;

.field private headImg:Lme/panpf/sketch/SketchImageView;

.field private isMetric:Z

.field private kcalTv:Landroid/widget/TextView;

.field private mHandler:Landroid/os/Handler;

.field private mMapView:Lcom/google/android/gms/maps/MapView;

.field private paceAdapter:Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

.field private paceAverTv:Landroid/widget/TextView;

.field private paceFastestTv:Landroid/widget/TextView;

.field private paceInfoKmTv:Landroid/widget/TextView;

.field private paceList:Lcom/lhzl/sportmodule/view/NestedListView;

.field private paceSlowestTv:Landroid/widget/TextView;

.field private scrollView:Landroidx/core/widget/NestedScrollView;

.field private speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

.field private speedLl:Landroid/widget/LinearLayout;

.field private sportModeTv:Landroid/widget/TextView;

.field private startBitmap:Landroid/graphics/Bitmap;

.field private stepDesTv:Landroid/widget/TextView;

.field private stepTv:Landroid/widget/TextView;

.field private totalClimbChartTv:Landroid/widget/TextView;

.field private totalClimbTv:Landroid/widget/TextView;

.field private totalDistanceTv:Landroid/widget/TextView;

.field private userNameTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 105
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mHandler:Landroid/os/Handler;

    .line 106
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    .line 107
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy/MM/dd HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->isMetric:Z

    const-wide v0, 0x3fe3df3b645a1cacL    # 0.621

    .line 111
    iput-wide v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->KM_TO_MILE:D

    return-void
.end method

.method private getDataSet(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/github/mikephil/charting/data/LineDataSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/github/mikephil/charting/data/Entry;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/github/mikephil/charting/data/LineDataSet;"
        }
    .end annotation

    .line 214
    new-instance v0, Lcom/github/mikephil/charting/data/LineDataSet;

    invoke-direct {v0, p1, p2}, Lcom/github/mikephil/charting/data/LineDataSet;-><init>(Ljava/util/List;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 215
    invoke-virtual {v0, p1}, Lcom/github/mikephil/charting/data/LineDataSet;->setDrawCircles(Z)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 216
    invoke-virtual {v0, p1}, Lcom/github/mikephil/charting/data/LineDataSet;->setLineWidth(F)V

    return-object v0
.end method

.method private initCadenceStrideChart()V
    .locals 6

    .line 221
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    sget v1, Lcom/lhzl/sportmodule/R$string;->summary_chart_no_data:I

    invoke-virtual {p0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setNoDataText(Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getDescription()Lcom/github/mikephil/charting/components/Description;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Description;->setEnabled(Z)V

    .line 225
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setTouchEnabled(Z)V

    .line 228
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    .line 231
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v0

    const/high16 v2, 0x41300000    # 11.0f

    .line 232
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setTextSize(F)V

    const/4 v2, -0x1

    .line 233
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setTextColor(I)V

    .line 234
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawGridLines(Z)V

    .line 235
    sget-object v3, Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;->BOTTOM:Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/XAxis;->setPosition(Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;)V

    .line 236
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawAxisLine(Z)V

    const/4 v3, 0x0

    .line 237
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/XAxis;->setAxisMinimum(F)V

    const/4 v4, 0x5

    .line 238
    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/XAxis;->setLabelCount(I)V

    .line 239
    new-instance v5, Lcom/lhzl/sportmodule/SportSummaryActivity$1;

    invoke-direct {v5, p0}, Lcom/lhzl/sportmodule/SportSummaryActivity$1;-><init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V

    invoke-virtual {v0, v5}, Lcom/github/mikephil/charting/components/XAxis;->setValueFormatter(Lcom/github/mikephil/charting/formatter/ValueFormatter;)V

    .line 247
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    .line 248
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/YAxis;->setTextColor(I)V

    .line 249
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/YAxis;->setAxisMinimum(F)V

    .line 250
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawGridLines(Z)V

    .line 251
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawBottomYLabelEntryEnabled(Z)V

    .line 252
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    const/4 v5, 0x1

    .line 253
    invoke-virtual {v0, v4, v5}, Lcom/github/mikephil/charting/components/YAxis;->setLabelCount(IZ)V

    .line 256
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    .line 257
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/YAxis;->setTextColor(I)V

    .line 258
    invoke-virtual {v0, v4, v5}, Lcom/github/mikephil/charting/components/YAxis;->setLabelCount(IZ)V

    .line 259
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/YAxis;->setAxisMinimum(F)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 260
    invoke-virtual {v0, v2, v2, v3}, Lcom/github/mikephil/charting/components/YAxis;->enableGridDashedLine(FFF)V

    .line 261
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    .line 262
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawBottomYLabelEntryEnabled(Z)V

    return-void
.end method

.method private initClimbSpeedChart()V
    .locals 9

    .line 266
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    sget v1, Lcom/lhzl/sportmodule/R$string;->summary_chart_no_data:I

    invoke-virtual {p0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setNoDataText(Ljava/lang/String;)V

    .line 267
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getDescription()Lcom/github/mikephil/charting/components/Description;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Description;->setEnabled(Z)V

    .line 270
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setTouchEnabled(Z)V

    .line 273
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    .line 276
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v0

    const/high16 v2, 0x41300000    # 11.0f

    .line 277
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setTextSize(F)V

    const/4 v3, -0x1

    .line 278
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/XAxis;->setTextColor(I)V

    .line 279
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawGridLines(Z)V

    .line 280
    sget-object v4, Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;->BOTTOM:Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;

    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/XAxis;->setPosition(Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;)V

    .line 281
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawAxisLine(Z)V

    const/4 v4, 0x5

    .line 282
    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/XAxis;->setLabelCount(I)V

    .line 283
    new-instance v5, Lcom/lhzl/sportmodule/SportSummaryActivity$2;

    invoke-direct {v5, p0}, Lcom/lhzl/sportmodule/SportSummaryActivity$2;-><init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V

    invoke-virtual {v0, v5}, Lcom/github/mikephil/charting/components/XAxis;->setValueFormatter(Lcom/github/mikephil/charting/formatter/ValueFormatter;)V

    .line 291
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    .line 292
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/YAxis;->setTextColor(I)V

    .line 293
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawBottomYLabelEntryEnabled(Z)V

    .line 294
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    const/high16 v5, 0x41200000    # 10.0f

    const/4 v6, 0x0

    .line 295
    invoke-virtual {v0, v5, v5, v6}, Lcom/github/mikephil/charting/components/YAxis;->enableGridDashedLine(FFF)V

    const/4 v7, 0x1

    .line 296
    invoke-virtual {v0, v4, v7}, Lcom/github/mikephil/charting/components/YAxis;->setLabelCount(IZ)V

    .line 298
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setEnabled(Z)V

    .line 300
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    sget v8, Lcom/lhzl/sportmodule/R$string;->summary_chart_no_data:I

    invoke-virtual {p0, v8}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/github/mikephil/charting/charts/LineChart;->setNoDataText(Ljava/lang/String;)V

    .line 301
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getDescription()Lcom/github/mikephil/charting/components/Description;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Description;->setEnabled(Z)V

    .line 303
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setTouchEnabled(Z)V

    .line 306
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    .line 309
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v0

    .line 310
    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setTextSize(F)V

    .line 311
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/XAxis;->setTextColor(I)V

    .line 312
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawGridLines(Z)V

    .line 313
    sget-object v2, Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;->BOTTOM:Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setPosition(Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;)V

    .line 314
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/XAxis;->setDrawAxisLine(Z)V

    .line 315
    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/XAxis;->setLabelCount(I)V

    .line 316
    invoke-virtual {v0, v6}, Lcom/github/mikephil/charting/components/XAxis;->setAxisMinimum(F)V

    .line 317
    new-instance v2, Lcom/lhzl/sportmodule/SportSummaryActivity$3;

    invoke-direct {v2, p0}, Lcom/lhzl/sportmodule/SportSummaryActivity$3;-><init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/components/XAxis;->setValueFormatter(Lcom/github/mikephil/charting/formatter/ValueFormatter;)V

    .line 325
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    .line 326
    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/components/YAxis;->setTextColor(I)V

    .line 327
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawBottomYLabelEntryEnabled(Z)V

    .line 328
    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setDrawAxisLine(Z)V

    .line 329
    invoke-virtual {v0, v5, v5, v6}, Lcom/github/mikephil/charting/components/YAxis;->enableGridDashedLine(FFF)V

    .line 330
    invoke-virtual {v0, v4, v7}, Lcom/github/mikephil/charting/components/YAxis;->setLabelCount(IZ)V

    .line 332
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/YAxis;->setEnabled(Z)V

    return-void
.end method

.method private initViews()V
    .locals 1

    .line 172
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_map:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/maps/MapView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    .line 173
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_back_img:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->backImg:Landroid/widget/ImageView;

    .line 174
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_cadence_stride_line:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/charts/LineChart;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    .line 175
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_climb_line:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/charts/LineChart;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    .line 176
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_distance_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalDistanceTv:Landroid/widget/TextView;

    .line 177
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_distance_unit_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->distanceUnitTv:Landroid/widget/TextView;

    .line 178
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_pace_info_km_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceInfoKmTv:Landroid/widget/TextView;

    .line 179
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_speed_fastest_unit_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->fastestUnitTv:Landroid/widget/TextView;

    .line 180
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_user_name_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->userNameTv:Landroid/widget/TextView;

    .line 181
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_date_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->dateTv:Landroid/widget/TextView;

    .line 182
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_aver_pace_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averPaceTv:Landroid/widget/TextView;

    .line 183
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_step_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepTv:Landroid/widget/TextView;

    .line 184
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_duration_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->durationTv:Landroid/widget/TextView;

    .line 185
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_total_climb_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbTv:Landroid/widget/TextView;

    .line 186
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_kcal_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->kcalTv:Landroid/widget/TextView;

    .line 187
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_aver_speed_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averSpeedTv:Landroid/widget/TextView;

    .line 188
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_pace_slowest_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceSlowestTv:Landroid/widget/TextView;

    .line 189
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_pace_aver_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceAverTv:Landroid/widget/TextView;

    .line 190
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_pace_fastest_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceFastestTv:Landroid/widget/TextView;

    .line 191
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_pace_list:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lhzl/sportmodule/view/NestedListView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceList:Lcom/lhzl/sportmodule/view/NestedListView;

    .line 192
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_aver_cadence_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averCadenceTv:Landroid/widget/TextView;

    .line 193
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_aver_stride_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averStrideTv:Landroid/widget/TextView;

    .line 194
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_total_climb_chart_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbChartTv:Landroid/widget/TextView;

    .line 195
    sget v0, Lcom/lhzl/sportmodule/R$id;->bottom_sheet:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/core/widget/NestedScrollView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->scrollView:Landroidx/core/widget/NestedScrollView;

    .line 196
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_altitude_ll:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->altitudeChartLl:Landroid/widget/LinearLayout;

    .line 197
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_sport_mode_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    .line 198
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_speed_ll:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLl:Landroid/widget/LinearLayout;

    .line 199
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_speed_fastest_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->fastestTv:Landroid/widget/TextView;

    .line 200
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_speed_line_chart:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/mikephil/charting/charts/LineChart;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    .line 201
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_cadence_stride_ll:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLl:Landroid/widget/LinearLayout;

    .line 202
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_head_img:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/SketchImageView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->headImg:Lme/panpf/sketch/SketchImageView;

    .line 203
    sget v0, Lcom/lhzl/sportmodule/R$id;->sport_summary_step_des_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepDesTv:Landroid/widget/TextView;

    .line 204
    sget v0, Lcom/lhzl/sportmodule/R$id;->summary_every_info_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->everyInfoTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-lhzl-sportmodule-SportSummaryActivity(Landroid/view/View;)V
    .locals 0

    .line 132
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onMapReady$1$com-lhzl-sportmodule-SportSummaryActivity()V
    .locals 14

    .line 384
    new-instance v0, Lcom/google/android/gms/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/google/android/gms/maps/model/PolylineOptions;-><init>()V

    .line 385
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lhzl/sportmodule/R$color;->poly_line:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->color(I)Lcom/google/android/gms/maps/model/PolylineOptions;

    const/high16 v1, 0x41700000    # 15.0f

    .line 386
    invoke-virtual {v0, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->width(F)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 389
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "selectRecordId"

    const-wide/16 v4, -0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v4, v2, v4

    if-eqz v4, :cond_18

    .line 391
    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    move-result-object v4

    invoke-virtual {v4}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;->query(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    if-eqz v2, :cond_18

    .line 393
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSportMode()I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_6

    if-eq v3, v6, :cond_4

    const/16 v8, 0x8

    if-eq v3, v4, :cond_2

    const/4 v9, 0x3

    if-eq v3, v9, :cond_0

    goto/16 :goto_4

    .line 421
    :cond_0
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    sget v10, Lcom/lhzl/sportmodule/R$string;->text_indoor_running:I

    invoke-virtual {p0, v10}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v3

    sget-object v10, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v3, v10, :cond_1

    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_indoor:I

    goto :goto_0

    :cond_1
    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_indoor_dark:I

    :goto_0
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 423
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v10

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v11

    invoke-virtual {v3, v7, v7, v10, v11}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 424
    iget-object v10, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    invoke-virtual {v10, v3, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 425
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v3, v8}, Lcom/google/android/gms/maps/MapView;->setVisibility(I)V

    .line 426
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->altitudeChartLl:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 427
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {v3, v7}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setDraggable(Z)V

    .line 428
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {v3, v9}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    goto/16 :goto_4

    .line 411
    :cond_2
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    sget v9, Lcom/lhzl/sportmodule/R$string;->text_cycling:I

    invoke-virtual {p0, v9}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v3

    sget-object v9, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v3, v9, :cond_3

    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_cycling:I

    goto :goto_1

    :cond_3
    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_cycling_dark:I

    :goto_1
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 413
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v10

    invoke-virtual {v3, v7, v7, v9, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 414
    iget-object v9, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    invoke-virtual {v9, v3, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 415
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLl:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 416
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLl:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_4

    .line 403
    :cond_4
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    sget v8, Lcom/lhzl/sportmodule/R$string;->text_run:I

    invoke-virtual {p0, v8}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v3

    sget-object v8, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v3, v8, :cond_5

    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_run:I

    goto :goto_2

    :cond_5
    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_run_dark:I

    :goto_2
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 405
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v8

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v9

    invoke-virtual {v3, v7, v7, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 406
    iget-object v8, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    invoke-virtual {v8, v3, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 395
    :cond_6
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    sget v8, Lcom/lhzl/sportmodule/R$string;->text_walking:I

    invoke-virtual {p0, v8}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v3

    sget-object v8, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v3, v8, :cond_7

    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_walking:I

    goto :goto_3

    :cond_7
    sget v3, Lcom/lhzl/skin/R$mipmap;->icon_sport_summary_walking_dark:I

    :goto_3
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 397
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v8

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v9

    invoke-virtual {v3, v7, v7, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 398
    iget-object v8, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->sportModeTv:Landroid/widget/TextView;

    invoke-virtual {v8, v3, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 436
    :goto_4
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartPoint()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 437
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartPoint()Ljava/lang/String;

    move-result-object v3

    const-string v5, ";"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 438
    new-instance v8, Lcom/google/android/gms/maps/model/LatLng;

    aget-object v9, v3, v7

    invoke-static {v9}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    invoke-direct {v8, v9, v10, v11, v12}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    .line 439
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getEndPoint()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 440
    new-instance v5, Lcom/google/android/gms/maps/model/LatLng;

    aget-object v9, v3, v7

    invoke-static {v9}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    invoke-direct {v5, v9, v10, v11, v12}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    .line 442
    new-instance v3, Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLat()D

    move-result-wide v9

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLng()D

    move-result-wide v11

    invoke-direct {v3, v9, v10, v11, v12}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    .line 443
    new-instance v9, Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLat()D

    move-result-wide v10

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLng()D

    move-result-wide v12

    invoke-direct {v9, v10, v11, v12, v13}, Lcom/google/android/gms/maps/model/LatLng;-><init>(DD)V

    .line 445
    iget-object v10, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    new-instance v11, Lcom/google/android/gms/maps/model/LatLngBounds;

    invoke-direct {v11, v9, v3}, Lcom/google/android/gms/maps/model/LatLngBounds;-><init>(Lcom/google/android/gms/maps/model/LatLng;Lcom/google/android/gms/maps/model/LatLng;)V

    const/16 v3, 0xc8

    invoke-static {v11, v3}, Lcom/google/android/gms/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/google/android/gms/maps/model/LatLngBounds;I)Lcom/google/android/gms/maps/CameraUpdate;

    move-result-object v3

    invoke-virtual {v10, v3}, Lcom/google/android/gms/maps/GoogleMap;->moveCamera(Lcom/google/android/gms/maps/CameraUpdate;)V

    .line 447
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_c

    .line 448
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v6, :cond_9

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v6, :cond_8

    goto :goto_5

    .line 478
    :cond_8
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->startBitmap:Landroid/graphics/Bitmap;

    invoke-static {v8, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    .line 479
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->endBitmap:Landroid/graphics/Bitmap;

    invoke-static {v5, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    .line 480
    invoke-virtual {v0, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->add(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 481
    invoke-virtual {v0, v5}, Lcom/google/android/gms/maps/model/PolylineOptions;->add(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 482
    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/maps/GoogleMap;->addPolyline(Lcom/google/android/gms/maps/model/PolylineOptions;)Lcom/google/android/gms/maps/model/Polyline;

    goto/16 :goto_8

    .line 449
    :cond_9
    :goto_5
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->startBitmap:Landroid/graphics/Bitmap;

    invoke-static {v8, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    .line 450
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->endBitmap:Landroid/graphics/Bitmap;

    invoke-static {v5, v3}, Lcom/lhzl/sportmodule/utils/SportUtils;->getMarkerOptions(Lcom/google/android/gms/maps/model/LatLng;Landroid/graphics/Bitmap;)Lcom/google/android/gms/maps/model/MarkerOptions;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/gms/maps/GoogleMap;->addMarker(Lcom/google/android/gms/maps/model/MarkerOptions;)Lcom/google/android/gms/maps/model/Marker;

    move v0, v7

    .line 452
    :goto_6
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_c

    .line 453
    new-instance v3, Lcom/google/android/gms/maps/model/PolylineOptions;

    invoke-direct {v3}, Lcom/google/android/gms/maps/model/PolylineOptions;-><init>()V

    .line 454
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v8, Lcom/lhzl/sportmodule/R$color;->poly_line:I

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/google/android/gms/maps/model/PolylineOptions;->color(I)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 455
    invoke-virtual {v3, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->width(F)Lcom/google/android/gms/maps/model/PolylineOptions;

    if-eqz v0, :cond_a

    .line 457
    new-instance v5, Lcom/google/android/gms/maps/model/PolylineOptions;

    invoke-direct {v5}, Lcom/google/android/gms/maps/model/PolylineOptions;-><init>()V

    .line 458
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/lhzl/sportmodule/R$color;->poly_line:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->color(I)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 459
    invoke-virtual {v5, v1}, Lcom/google/android/gms/maps/model/PolylineOptions;->width(F)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 462
    new-instance v8, Lcom/google/android/gms/maps/model/Dot;

    invoke-direct {v8}, Lcom/google/android/gms/maps/model/Dot;-><init>()V

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->pattern(Ljava/util/List;)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 464
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v8

    add-int/lit8 v9, v0, -0x1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 465
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    .line 466
    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v8

    .line 463
    invoke-virtual {v5, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->add(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 467
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 468
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    .line 469
    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v8

    .line 467
    invoke-virtual {v5, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->add(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/PolylineOptions;

    .line 470
    iget-object v8, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v8, v5}, Lcom/google/android/gms/maps/GoogleMap;->addPolyline(Lcom/google/android/gms/maps/model/PolylineOptions;)Lcom/google/android/gms/maps/model/Polyline;

    .line 472
    :cond_a
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;

    .line 473
    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;->getLatLng()Lcom/google/android/gms/maps/model/LatLng;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/google/android/gms/maps/model/PolylineOptions;->add(Lcom/google/android/gms/maps/model/LatLng;)Lcom/google/android/gms/maps/model/PolylineOptions;

    goto :goto_7

    .line 475
    :cond_b
    iget-object v5, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    invoke-virtual {v5, v3}, Lcom/google/android/gms/maps/GoogleMap;->addPolyline(Lcom/google/android/gms/maps/model/PolylineOptions;)Lcom/google/android/gms/maps/model/Polyline;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_6

    .line 487
    :cond_c
    :goto_8
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->isMetric:Z

    const-wide v8, 0x408f400000000000L    # 1000.0

    const-wide v10, 0x3fe3df3b645a1cacL    # 0.621

    if-eqz v0, :cond_d

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v0

    div-double/2addr v0, v8

    goto :goto_9

    :cond_d
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v0

    div-double/2addr v0, v8

    mul-double/2addr v0, v10

    .line 488
    :goto_9
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide v8

    .line 490
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->dateTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->dateFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartTime()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 491
    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalDistanceTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v5, v0, v1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averPaceTv:Landroid/widget/TextView;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v1

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPace()D

    move-result-wide v12

    if-eqz v1, :cond_e

    goto :goto_a

    :cond_e
    double-to-float v1, v12

    float-to-double v12, v1

    mul-double/2addr v12, v10

    :goto_a
    double-to-float v1, v12

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->durationTv:Landroid/widget/TextView;

    invoke-static {v8, v9}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->kcalTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCalorie()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 495
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStep()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 496
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimb()D

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averSpeedTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v3

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeed()D

    move-result-wide v8

    if-eqz v3, :cond_f

    goto :goto_b

    :cond_f
    mul-double/2addr v8, v10

    :goto_b
    invoke-virtual {v1, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceSlowestTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceSlowest()D

    move-result-wide v8

    double-to-float v1, v8

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceFastestTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceFastest()D

    move-result-wide v8

    double-to-float v1, v8

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceAverTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPace()D

    move-result-wide v8

    double-to-float v1, v8

    invoke-static {v1}, Lcom/lhzl/sportmodule/utils/SportUtils;->formatMinuteSecond(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 503
    iget-object v8, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceAdapter:Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceList()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceFastest()D

    move-result-wide v10

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceSlowest()D

    move-result-wide v12

    invoke-virtual/range {v8 .. v13}, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;->updateData(Ljava/util/List;DD)V

    .line 505
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averCadenceTv:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageCadence()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averStrideTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageStride()I

    move-result v3

    int-to-double v8, v3

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    invoke-virtual {v1, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 508
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v1, v7

    .line 509
    :goto_c
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v5, 0x42700000    # 60.0f

    if-ge v1, v3, :cond_11

    .line 510
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;

    invoke-virtual {v3}, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->getTime()J

    move-result-wide v8

    long-to-float v3, v8

    div-float/2addr v3, v5

    if-nez v1, :cond_10

    const/4 v5, 0x0

    goto :goto_d

    .line 511
    :cond_10
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;

    invoke-virtual {v5}, Lcom/lhzl/sportmodule/database/converter/bean/SportChartBean;->getValue()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    .line 512
    :goto_d
    new-instance v8, Lcom/github/mikephil/charting/data/Entry;

    invoke-direct {v8, v3, v5}, Lcom/github/mikephil/charting/data/Entry;-><init>(FF)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 514
    :cond_11
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getDataSet(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/github/mikephil/charting/data/LineDataSet;

    move-result-object v0

    .line 515
    sget-object v3, Lcom/github/mikephil/charting/components/YAxis$AxisDependency;->LEFT:Lcom/github/mikephil/charting/components/YAxis$AxisDependency;

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/data/LineDataSet;->setAxisDependency(Lcom/github/mikephil/charting/components/YAxis$AxisDependency;)V

    .line 516
    const-string v3, "#F62856"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/data/LineDataSet;->setColor(I)V

    .line 519
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v8, v7

    .line 520
    :goto_e
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_12

    .line 521
    new-instance v9, Lcom/github/mikephil/charting/data/Entry;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v10}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getTime()J

    move-result-wide v10

    long-to-float v10, v10

    div-float/2addr v10, v5

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v11}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getValue()D

    move-result-wide v11

    double-to-float v11, v11

    invoke-direct {v9, v10, v11}, Lcom/github/mikephil/charting/data/Entry;-><init>(FF)V

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_e

    .line 523
    :cond_12
    invoke-direct {p0, v3, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getDataSet(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/github/mikephil/charting/data/LineDataSet;

    move-result-object v3

    .line 524
    sget-object v8, Lcom/github/mikephil/charting/components/YAxis$AxisDependency;->RIGHT:Lcom/github/mikephil/charting/components/YAxis$AxisDependency;

    invoke-virtual {v3, v8}, Lcom/github/mikephil/charting/data/LineDataSet;->setAxisDependency(Lcom/github/mikephil/charting/components/YAxis$AxisDependency;)V

    .line 525
    const-string v8, "#80E2FE"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v3, v8}, Lcom/github/mikephil/charting/data/LineDataSet;->setColor(I)V

    .line 527
    new-instance v8, Lcom/github/mikephil/charting/data/LineData;

    new-array v9, v4, [Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;

    aput-object v0, v9, v7

    aput-object v3, v9, v6

    invoke-direct {v8, v9}, Lcom/github/mikephil/charting/data/LineData;-><init>([Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;)V

    .line 528
    invoke-virtual {v8, v7}, Lcom/github/mikephil/charting/data/LineData;->setDrawValues(Z)V

    .line 529
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v8}, Lcom/github/mikephil/charting/charts/LineChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    .line 530
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->cadenceStrideLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->invalidate()V

    .line 533
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_13

    .line 534
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    sget v3, Lcom/lhzl/sportmodule/R$string;->summary_chart_no_data:I

    invoke-virtual {p0, v3}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/charts/LineChart;->setNoDataText(Ljava/lang/String;)V

    goto :goto_10

    .line 537
    :cond_13
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbChartTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimb()D

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v3, v7

    .line 540
    :goto_f
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v3, v8, :cond_14

    .line 541
    new-instance v8, Lcom/github/mikephil/charting/data/Entry;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v9}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getTime()J

    move-result-wide v9

    long-to-float v9, v9

    div-float/2addr v9, v5

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v10}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getValue()D

    move-result-wide v10

    double-to-float v10, v10

    invoke-direct {v8, v9, v10}, Lcom/github/mikephil/charting/data/Entry;-><init>(FF)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 543
    :cond_14
    invoke-direct {p0, v0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getDataSet(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/github/mikephil/charting/data/LineDataSet;

    move-result-object v0

    .line 544
    sget-object v3, Lcom/github/mikephil/charting/components/YAxis$AxisDependency;->LEFT:Lcom/github/mikephil/charting/components/YAxis$AxisDependency;

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/data/LineDataSet;->setAxisDependency(Lcom/github/mikephil/charting/components/YAxis$AxisDependency;)V

    .line 545
    invoke-static {}, Lcom/github/mikephil/charting/utils/ColorTemplate;->getHoloBlue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/data/LineDataSet;->setColor(I)V

    .line 547
    new-instance v3, Lcom/github/mikephil/charting/data/LineData;

    new-array v8, v6, [Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;

    aput-object v0, v8, v7

    invoke-direct {v3, v8}, Lcom/github/mikephil/charting/data/LineData;-><init>([Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;)V

    .line 548
    invoke-virtual {v3, v7}, Lcom/github/mikephil/charting/data/LineData;->setDrawValues(Z)V

    .line 549
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/charts/LineChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    .line 550
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->climbLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->invalidate()V

    .line 553
    :goto_10
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSportMode()I

    move-result v0

    if-ne v0, v4, :cond_18

    .line 554
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepDesTv:Landroid/widget/TextView;

    sget v3, Lcom/lhzl/sportmodule/R$string;->text_speed_fastest:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 555
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getFastestSpeed()D

    move-result-wide v8

    const-wide v10, 0x400ccccccccccccdL    # 3.6

    mul-double/2addr v8, v10

    invoke-virtual {v3, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->fastestTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->decimalFormat:Ljava/text/DecimalFormat;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getFastestSpeed()D

    move-result-wide v8

    mul-double/2addr v8, v10

    invoke-virtual {v3, v8, v9}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_15

    goto :goto_12

    .line 560
    :cond_15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v3, v7

    .line 561
    :goto_11
    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_16

    .line 562
    new-instance v4, Lcom/github/mikephil/charting/data/Entry;

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v8}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getTime()J

    move-result-wide v8

    long-to-float v8, v8

    div-float/2addr v8, v5

    invoke-virtual {v2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;

    invoke-virtual {v9}, Lcom/lhzl/sportmodule/database/converter/bean/SportDoubleChartBean;->getValue()D

    move-result-wide v9

    double-to-float v9, v9

    invoke-direct {v4, v8, v9}, Lcom/github/mikephil/charting/data/Entry;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 564
    :cond_16
    invoke-direct {p0, v0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getDataSet(Ljava/util/ArrayList;Ljava/lang/String;)Lcom/github/mikephil/charting/data/LineDataSet;

    move-result-object v0

    .line 565
    sget-object v1, Lcom/github/mikephil/charting/components/YAxis$AxisDependency;->LEFT:Lcom/github/mikephil/charting/components/YAxis$AxisDependency;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/LineDataSet;->setAxisDependency(Lcom/github/mikephil/charting/components/YAxis$AxisDependency;)V

    .line 566
    invoke-static {}, Lcom/github/mikephil/charting/utils/ColorTemplate;->getHoloBlue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/LineDataSet;->setColor(I)V

    .line 568
    new-instance v1, Lcom/github/mikephil/charting/data/LineData;

    new-array v2, v6, [Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;

    aput-object v0, v2, v7

    invoke-direct {v1, v2}, Lcom/github/mikephil/charting/data/LineData;-><init>([Lcom/github/mikephil/charting/interfaces/datasets/ILineDataSet;)V

    .line 569
    invoke-virtual {v1, v7}, Lcom/github/mikephil/charting/data/LineData;->setDrawValues(Z)V

    .line 570
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    .line 571
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/LineChart;->invalidate()V

    goto :goto_13

    .line 558
    :cond_17
    :goto_12
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->speedLineChart:Lcom/github/mikephil/charting/charts/LineChart;

    sget v1, Lcom/lhzl/sportmodule/R$string;->summary_chart_no_data:I

    invoke-virtual {p0, v1}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/LineChart;->setNoDataText(Ljava/lang/String;)V

    :cond_18
    :goto_13
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 115
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 116
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v0

    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v0, v1, :cond_0

    .line 117
    sget v0, Lcom/lhzl/skin/R$style;->ThemeListLight:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->setTheme(I)V

    goto :goto_0

    .line 119
    :cond_0
    sget v0, Lcom/lhzl/skin/R$style;->ThemeListDark:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->setTheme(I)V

    .line 121
    :goto_0
    sget v0, Lcom/lhzl/sportmodule/R$layout;->activity_sport_summary:I

    invoke-virtual {p0, v0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->setContentView(I)V

    .line 122
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->initViews()V

    const/16 v0, 0xd

    .line 124
    new-array v0, v0, [Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalDistanceTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceAverTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->durationTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->kcalTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->stepTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averSpeedTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceSlowestTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averPaceTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceFastestTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averCadenceTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->averStrideTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    iget-object v2, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->totalClimbChartTv:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/lhzl/sportmodule/utils/SportTypefaceUtils;->setNumTypeface([Landroid/widget/TextView;)V

    .line 129
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 132
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->backImg:Landroid/widget/ImageView;

    new-instance v1, Lcom/lhzl/sportmodule/SportSummaryActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/lhzl/sportmodule/SportSummaryActivity$$ExternalSyntheticLambda1;-><init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/SportConfigure;->isMetric()Z

    move-result v0

    iput-boolean v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->isMetric:Z

    .line 134
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->scrollView:Landroidx/core/widget/NestedScrollView;

    invoke-static {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 136
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_start:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->startBitmap:Landroid/graphics/Bitmap;

    .line 137
    invoke-virtual {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/lhzl/sportmodule/R$mipmap;->icon_sport_end:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->endBitmap:Landroid/graphics/Bitmap;

    .line 138
    iget-boolean v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->isMetric:Z

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->distanceUnitTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_km:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 140
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceInfoKmTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_km:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 141
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->fastestUnitTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_speed_unit:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 142
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->everyInfoTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->summary_every_km_info:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 144
    :cond_1
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->distanceUnitTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_mile:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 145
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceInfoKmTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_mile:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 146
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->fastestUnitTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->text_speed_unit_mile:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 147
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->everyInfoTv:Landroid/widget/TextView;

    sget v1, Lcom/lhzl/sportmodule/R$string;->summary_every_mile_info:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :goto_1
    if-eqz p1, :cond_2

    .line 151
    const-string v0, "SummaryMapViewBundleKey"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    .line 153
    :goto_2
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 154
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {p1, p0}, Lcom/google/android/gms/maps/MapView;->getMapAsync(Lcom/google/android/gms/maps/OnMapReadyCallback;)V

    .line 156
    new-instance p1, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

    invoke-direct {p1, p0}, Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceAdapter:Lcom/lhzl/sportmodule/adapter/SummaryPaceAdapter;

    .line 157
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->paceList:Lcom/lhzl/sportmodule/view/NestedListView;

    invoke-virtual {v0, p1}, Lcom/lhzl/sportmodule/view/NestedListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 159
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->initCadenceStrideChart()V

    .line 160
    invoke-direct {p0}, Lcom/lhzl/sportmodule/SportSummaryActivity;->initClimbSpeedChart()V

    .line 162
    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/SportConfigure;->getUserInfo()Lcom/lhzl/sportmodule/bean/UserInfoBean;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 164
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->userNameTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getUserName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getHeadImgPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 166
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/bean/UserInfoBean;->getHeadImgPath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->headImg:Lme/panpf/sketch/SketchImageView;

    sget v1, Lcom/ys/module/R$mipmap;->ico_head_def:I

    invoke-static {p1, v0, v1}, Lcom/ys/module/utils/ImageUtils;->loadHead(Ljava/lang/String;Lme/panpf/sketch/SketchImageView;I)V

    :cond_3
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onDestroy()V

    .line 370
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 375
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onLowMemory()V

    .line 376
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onLowMemory()V

    return-void
.end method

.method public onMapReady(Lcom/google/android/gms/maps/GoogleMap;)V
    .locals 1

    .line 381
    iput-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->aMap:Lcom/google/android/gms/maps/GoogleMap;

    .line 382
    invoke-virtual {p1}, Lcom/google/android/gms/maps/GoogleMap;->getUiSettings()Lcom/google/android/gms/maps/UiSettings;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/maps/UiSettings;->setZoomControlsEnabled(Z)V

    .line 383
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/lhzl/sportmodule/SportSummaryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/lhzl/sportmodule/SportSummaryActivity$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/sportmodule/SportSummaryActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 350
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 352
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 343
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 345
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 357
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 358
    const-string v0, "SummaryMapViewBundleKey"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_0

    .line 360
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 361
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 364
    :cond_0
    iget-object p1, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 209
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 210
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 337
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 338
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportSummaryActivity;->mMapView:Lcom/google/android/gms/maps/MapView;

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->onStop()V

    return-void
.end method
