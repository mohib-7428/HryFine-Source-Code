.class public Lcom/lhzl/sportmodule/bean/UserInfoBean;
.super Ljava/lang/Object;
.source "UserInfoBean.java"


# instance fields
.field private age:I

.field private gender:I

.field private headImgPath:Ljava/lang/String;

.field private height:I

.field private userName:Ljava/lang/String;

.field private weight:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->userName:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->headImgPath:Ljava/lang/String;

    .line 24
    iput p3, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->gender:I

    .line 25
    iput p4, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->height:I

    .line 26
    iput p5, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->weight:I

    return-void
.end method


# virtual methods
.method public getAge()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->age:I

    return v0
.end method

.method public getGender()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->gender:I

    return v0
.end method

.method public getHeadImgPath()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->headImgPath:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->height:I

    return v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->weight:I

    return v0
.end method

.method public setAge(I)V
    .locals 0

    .line 50
    iput p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->age:I

    return-void
.end method

.method public setGender(I)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->gender:I

    return-void
.end method

.method public setHeadImgPath(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->headImgPath:Ljava/lang/String;

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->height:I

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->userName:Ljava/lang/String;

    return-void
.end method

.method public setWeight(I)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/lhzl/sportmodule/bean/UserInfoBean;->weight:I

    return-void
.end method
