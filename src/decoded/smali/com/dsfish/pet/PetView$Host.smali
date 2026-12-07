.class public interface abstract Lcom/dsfish/pet/PetView$Host;
.super Ljava/lang/Object;
.source "PetView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dsfish/pet/PetView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract getScreen()[I
.end method

.method public abstract getWinPos()[I
.end method

.method public abstract getWinSizeH()I
.end method

.method public abstract getWinSizeW()I
.end method

.method public abstract moveWin(II)V
.end method

.method public abstract onLongPress()V
.end method

.method public abstract onTap()V
.end method
