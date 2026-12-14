Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270115;
	b=N/Fa9WSbKfX5j2PY7RGJF3pR6cC4nHZ5TTOgm/pU++CSOoigHmdyIu4jHa8JmNAVsYjU
	 68MTg/bNCGsd/u25kOLHGJLjQKGGhxzakdbY1dymUEbpq3ypua/PJVsKhENDNIL9nafLS
	 eHUN2aHltSc6ZeXEweZY2Ez99gGJiOYpZ+2vRFYNaGaFY6WAbRyWtp+y0W0ij+ZmbbVKP
	 Wfx+zLvIuuN5CnLK6cmFAMC6597DDYLa0u/9cXVH/ICVO+hf95t5VvE7N/scyXfpKvhgN
	 aKOhFrcyqa+iwZBZjpJLx4b3BaSuCVHXhfHp3y3XuTTM+qDOpenbmo8KhAl8MK+teXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270115;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fCt2NAXQJWMcvzkegCFdI/7JH/3/HfNpIkrS1d9i1Yo=;
	b=FBf+8aqQdeQPFv3YBKcAziZt+0ULQyZOyLVxA44i4DdhJH4kqqRdBK1beLgTP8lPV/KO
	 Dx+FLPE7eNKS+fRuweSTIiekK4Q6+FVFc3aJUGGU/W0NZCnP8TMgy5fcEBAJ/V5PLjQUD
	 A293mnUtGIiX6/9IU/b7UQwCVGBvoFk3MiBUt5qt2WCADBhQ6hTBnUu0641D0HsDEjlJD
	 l76vQuGWdmFExYds+2Y6XfHo+UVRokrqiZJMPRYr377D1JuGx0wPui93Q7z/+BQXNnbjk
	 xBXycGbBhwlutwHVMgBaB+aQ5he/Z1KDEfj4bHnoI0xtuXQMwLEFr0l6RHPUxA6lYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Mc+9Ozp3;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 068A9606A327;
	Mon, 14 Dec 2026 17:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Mc+9Ozp3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=fCt2NAXQJWMcvzkegCFdI/7JH/3/HfNpIk
	rS1d9i1Yo=; b=Mc+9Ozp3ICypBuA6dHgN8HJ+JjKoBCWb3lYwylWxhJYbr/54m2
	6vJtHhoyh9Vn5vIucXJhm43zP0EQnLYrtipBNKfn7QkQLucBu8Bs9fzltMOdsHch
	5OaxqQ+cdXGZlB/iNl2HHAoD7o3W5JQjnd4jbGj4ewFUXqd5amczJ/B8c=
Received: from jbt.. (unknown [59.66.223.33])
	by web1 (Coremail) with SMTP id yAQGZQBn3T1EKiBrqZyFAw--.37455S4;
	Tue, 15 Dec 2026 01:41:36 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Moritz Fischer <mdf@kernel.org>,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net 2/2] net: nixge: unmap and free in-flight TX skbs on ring release
Date: Tue, 15 Dec 2026 01:41:23 +0800
Message-ID: <20261214174123.3822696-3-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214174123.3822696-1-jbt24@mails.tsinghua.edu.cn>
References: <20261214174123.3822696-1-jbt24@mails.tsinghua.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQBn3T1EKiBrqZyFAw--.37455S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCw45Jw47XrWxZF47Ar15CFg_yoWrXFW3pF
	yUAayFkFWxtr45uF1kXr40qa43Za1fJry3WFy8Gw4Fvr1akF18trW0kay2vrZ8XrZ5WF4f
	tr4q9F43KF4UJFDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErc
	IFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0pRXJ57UUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgMBDGsfrQiyCwAAsk

In nixge_stop(), the driver stops the TX queue, halts the AXI DMA
channels, kills dma_err_tasklet, frees the TX/RX IRQs, and calls
nixge_hw_dma_bd_release().

However, nixge_hw_dma_bd_release() immediately calls devm_kfree() on
priv->tx_skb without walking the TX ring to release active entries. Any
linear or multi-fragment TX packet still in flight when nixge_stop()
runs leaks its sk_buff and streaming DMA mappings.

Move nixge_tx_skb_unmap() above nixge_hw_dma_bd_release() and iterate
over all TX_BD_NUM slots in cyclic order starting from priv->tx_bd_ci
before freeing priv->tx_skb. Walking from priv->tx_bd_ci ensures that
for any multi-fragment TX frame wrapping across the ring boundary, all
of its DMA mappings are unmapped before the final descriptor frees the
skb with dev_kfree_skb_any(). On the nixge_hw_dma_bd_init() error path,
priv->tx_skb is zero-initialized and priv->tx_bd_ci is 0, so every
iteration is a safe no-op.

Found by a formal verification tool under development and confirmed by
code inspection. Validated against unmodified nixge.c via an out-of-tree
ARCH=um KUnit + KASAN test reproducing linear, multi-fragment SG,
ring-wrapping SG, and partially completed TX frames on nixge_stop()
(all passing with zero leaked skbs, DMA mappings, or KASAN errors after
the fix). Compile-tested with W=1 on i386 and sparc64; no physical NI
XGE hardware is available for runtime testing. AI tools assisted with
the local KUnit test and drafting this commit message; I reviewed the
driver code, the fix, and the test results.

Fixes: 492caffa8a1a ("net: ethernet: nixge: Add support for National Instruments XGE netdev")
Cc: stable@vger.kernel.org
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/ni/nixge.c | 46 +++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/ni/nixge.c b/drivers/net/ethernet/ni/nixge.c
index 255f649de2..dcd543b74c 100644
--- a/drivers/net/ethernet/ni/nixge.c
+++ b/drivers/net/ethernet/ni/nixge.c
@@ -241,6 +241,26 @@ static u32 nixge_ctrl_read_reg(struct nixge_priv *priv, off_t offset)
 	readl_poll_timeout((priv)->dma_regs + (addr), (val), (cond), \
 			   (sleep_us), (timeout_us))
 
+static void nixge_tx_skb_unmap(struct nixge_priv *priv,
+			       struct nixge_tx_skb *tx_skb)
+{
+	if (tx_skb->mapping) {
+		if (tx_skb->mapped_as_page)
+			dma_unmap_page(priv->ndev->dev.parent, tx_skb->mapping,
+				       tx_skb->size, DMA_TO_DEVICE);
+		else
+			dma_unmap_single(priv->ndev->dev.parent,
+					 tx_skb->mapping,
+					 tx_skb->size, DMA_TO_DEVICE);
+		tx_skb->mapping = 0;
+	}
+
+	if (tx_skb->skb) {
+		dev_kfree_skb_any(tx_skb->skb);
+		tx_skb->skb = NULL;
+	}
+}
+
 static void nixge_hw_dma_bd_release(struct net_device *ndev)
 {
 	struct nixge_priv *priv = netdev_priv(ndev);
@@ -271,6 +291,12 @@ static void nixge_hw_dma_bd_release(struct net_device *ndev)
 	}
 
 	if (priv->tx_skb) {
+		for (i = 0; i < TX_BD_NUM; i++) {
+			u32 idx = (priv->tx_bd_ci + i) % TX_BD_NUM;
+
+			nixge_tx_skb_unmap(priv, &priv->tx_skb[idx]);
+		}
+
 		devm_kfree(ndev->dev.parent, priv->tx_skb);
 		priv->tx_skb = NULL;
 	}
@@ -441,26 +467,6 @@ static void nixge_handle_link_change(struct net_device *ndev)
 	}
 }
 
-static void nixge_tx_skb_unmap(struct nixge_priv *priv,
-			       struct nixge_tx_skb *tx_skb)
-{
-	if (tx_skb->mapping) {
-		if (tx_skb->mapped_as_page)
-			dma_unmap_page(priv->ndev->dev.parent, tx_skb->mapping,
-				       tx_skb->size, DMA_TO_DEVICE);
-		else
-			dma_unmap_single(priv->ndev->dev.parent,
-					 tx_skb->mapping,
-					 tx_skb->size, DMA_TO_DEVICE);
-		tx_skb->mapping = 0;
-	}
-
-	if (tx_skb->skb) {
-		dev_kfree_skb_any(tx_skb->skb);
-		tx_skb->skb = NULL;
-	}
-}
-
 static void nixge_start_xmit_done(struct net_device *ndev)
 {
 	struct nixge_priv *priv = netdev_priv(ndev);
-- 
2.43.0

