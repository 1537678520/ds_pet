.class Lcom/dsfish/pet/PetService$1;
.super Ljava/lang/Object;
.source "PetService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsfish/pet/PetService;->startBrain()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsfish/pet/PetService;


# direct methods
.method constructor <init>(Lcom/dsfish/pet/PetService;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 132
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$000(Lcom/dsfish/pet/PetService;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 133
    :cond_0
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 134
    const/16 v1, 0x1e

    if-ge v0, v1, :cond_2

    .line 135
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;

    move-result-object v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    const/high16 v1, -0x40800000    # -1.0f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {v0, v1}, Lcom/dsfish/pet/PetView;->walkTo(F)V

    .line 136
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$200(Lcom/dsfish/pet/PetService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/dsfish/pet/PetService$1$1;

    invoke-direct {v1, p0}, Lcom/dsfish/pet/PetService$1$1;-><init>(Lcom/dsfish/pet/PetService$1;)V

    .line 138
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide v4, 0x40a3880000000000L    # 2500.0

    mul-double/2addr v2, v4

    double-to-long v2, v2

    const-wide/16 v4, 0x708

    add-long/2addr v2, v4

    .line 136
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 139
    :cond_2
    const/16 v1, 0x37

    if-ge v0, v1, :cond_3

    .line 140
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->startFloat()V

    goto :goto_1

    .line 141
    :cond_3
    const/16 v1, 0x4b

    if-ge v0, v1, :cond_4

    .line 142
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->startLie()V

    goto :goto_1

    .line 143
    :cond_4
    const/16 v1, 0x58

    if-ge v0, v1, :cond_5

    .line 144
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->teleport()V

    goto :goto_1

    .line 146
    :cond_5
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->idle()V

    .line 148
    :goto_1
    iget-object v0, p0, Lcom/dsfish/pet/PetService$1;->this$0:Lcom/dsfish/pet/PetService;

    invoke-static {v0}, Lcom/dsfish/pet/PetService;->access$200(Lcom/dsfish/pet/PetService;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v3, 0x40bb580000000000L    # 7000.0

    mul-double/2addr v1, v3

    double-to-long v1, v1

    const-wide/16 v3, 0xfa0

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 149
    return-void
.end method
