.class Lcom/dsfish/pet/PetView$1;
.super Ljava/lang/Object;
.source "PetView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsfish/pet/PetView;-><init>(Landroid/content/Context;Lcom/dsfish/pet/PetView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsfish/pet/PetView;


# direct methods
.method constructor <init>(Lcom/dsfish/pet/PetView;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/dsfish/pet/PetView$1;->this$0:Lcom/dsfish/pet/PetView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/dsfish/pet/PetView$1;->this$0:Lcom/dsfish/pet/PetView;

    invoke-static {v0}, Lcom/dsfish/pet/PetView;->access$000(Lcom/dsfish/pet/PetView;)V

    .line 63
    iget-object v0, p0, Lcom/dsfish/pet/PetView$1;->this$0:Lcom/dsfish/pet/PetView;

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->invalidate()V

    .line 64
    iget-object v0, p0, Lcom/dsfish/pet/PetView$1;->this$0:Lcom/dsfish/pet/PetView;

    invoke-static {v0}, Lcom/dsfish/pet/PetView;->access$100(Lcom/dsfish/pet/PetView;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    return-void
.end method
