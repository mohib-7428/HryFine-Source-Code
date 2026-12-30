.class public Lcom/lhzl/skin/SkinAttr;
.super Ljava/lang/Object;
.source "SkinAttr.java"


# instance fields
.field public attrType:Lcom/lhzl/skin/SkinAttrType;

.field public resName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lhzl/skin/SkinAttrType;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p2, p0, Lcom/lhzl/skin/SkinAttr;->resName:Ljava/lang/String;

    .line 15
    iput-object p1, p0, Lcom/lhzl/skin/SkinAttr;->attrType:Lcom/lhzl/skin/SkinAttrType;

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;)V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/lhzl/skin/SkinAttr;->attrType:Lcom/lhzl/skin/SkinAttrType;

    iget-object v1, p0, Lcom/lhzl/skin/SkinAttr;->resName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/lhzl/skin/SkinAttrType;->apply(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
