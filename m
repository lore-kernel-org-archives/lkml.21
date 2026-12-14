Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270115;
	b=SVzbi6x32IhSrC4RLOvGi3o1akCeFFlCRClSTSvwgHg10sTU28Q7XZOyirWrwk7r33Uz
	 LbIHcGs8nmcSsFK8EY+jngWj9Ly8n6y3I1zZYHAQ4D7APLoLy0s2qGq3K/zYtc8d1zZDu
	 X44m4pXcFBVKjc1rEypJK1KMVJRifh1NcInhHGj3S+2ztEjnQOUDMHh2ryngNpbHvXmYm
	 Wry94irHwM9+1GlRlFBiQNx3XqN0HmztFXzToSeOet3vxk+6I3uFQpW85Vxx5HD59zwuC
	 hWfbKE23dlmnKYq2bCAvAov2jem+Z+5sdW9uGSCw3Jb3B9HInmr1fR6PI3Fp1PUeKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270115;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Q4ilGViegLsCagXbFAcwKJ0hbVTe0zQQ/eJZxZBUxIA=;
	b=OyKc5KLkzEYH72TIV31wq+NH4JmJgTXD1ILC3LXby5xI3gDKJpe1xA7GZmZDekLsW3pL
	 ee4lfvzXSrGFTBKPzO2mMY1/mFLgZmSmUiQ3wmy/uvBGQZm9th45hafC+PbmJEPmNF5Wh
	 EETJameK9V6n9ILsJ8UcZ8zBjCIy4HEgBJPg2gv5k1pcr69/xZBkhqUIAtdonta4ln2gz
	 cflMd9ZKe2CBfa9JPQ/KIWiFvDhGG/GPZbR3I5Cg4DHiEH2e9T+ORSWFPZP3Dln/iKFAJ
	 r3wHWqzLMp9HXtJr8t7reIA8GRcq+5frDQdh/6RhlQ8j/MPVSO1yE7adAOD7VXRw3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SkQmTPAb;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06395606A31D;
	Mon, 14 Dec 2026 17:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06395606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SkQmTPAb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Q4ilGViegLsCagXbFAcwKJ0hbVTe0zQQ/e
	JZxZBUxIA=; b=SkQmTPAbs8O3MPmxiCQO5dgrottJUAB7x9HtNeWEEpR6V0rZj0
	ASCJz757tDh4taRq4fs8qHffY/AnGHvMyjP99etNSJVhbTfC+q1S6OxJVz52eGpz
	vAksBLS0w/dGij4sYnVkGnw87AsHMHKfXNRzE8XY8vkIdvZXhNarBr1sM=
Received: from jbt.. (unknown [59.66.223.33])
	by web1 (Coremail) with SMTP id yAQGZQBn3T1EKiBrqZyFAw--.37455S3;
	Tue, 15 Dec 2026 01:41:35 +0800 (CST)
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
Subject: [PATCH net 1/2] net: nixge: clear ring pointers in nixge_hw_dma_bd_release()
Date: Tue, 15 Dec 2026 01:41:22 +0800
Message-ID: <20261214174123.3822696-2-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQBn3T1EKiBrqZyFAw--.37455S3
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4xuFW5Ar13Xr18KFyUKFg_yoW5Gr13p3
	y8CaykKFyqyrZ8K3ykAw4rXFy5ta1fGFy3WFy8Ww4Yv3sIyFy8tr1vyayjvrykWFW8KF4F
	qw4DCF1SyF1DZa7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErc
	IFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU5l19UUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQUBDGsfrIm1kwABs-

nixge_hw_dma_bd_release() frees priv->rx_bd_v, priv->tx_skb, and
priv->tx_bd_v without setting them to NULL.

After a normal nixge_open() / nixge_stop() cycle, all three fields still
hold dangling pointers to freed memory. If a subsequent nixge_open() ->
nixge_hw_dma_bd_init() fails its first dma_alloc_coherent() for
priv->tx_bd_v (or the following allocation for priv->tx_skb) and jumps
to the out label, nixge_hw_dma_bd_release() walks the freed
priv->rx_bd_v ring, double-unmaps stale RX DMA addresses, double-frees
stale RX skbs, and calls dma_free_coherent() / devm_kfree() a second
time on priv->rx_bd_v and priv->tx_skb.

Reset priv->rx_bd_v, priv->tx_skb, and priv->tx_bd_v to NULL after
releasing each buffer so nixge_hw_dma_bd_release() is safe to call on
partial initialization or re-initialization failures.

Found by AI-assisted code inspection. Validated against unmodified
nixge.c via an out-of-tree ARCH=um KUnit + KASAN test reproducing
nixge_stop() followed by a failed reopen in nixge_hw_dma_bd_init()
using allocation error injection (triggering KASAN slab-use-after-free
and double-free before the fix and passing after). Compile-tested with
W=1 on i386 and sparc64; no physical NI XGE hardware is available for
runtime testing. AI tools also assisted with the local KUnit test and
drafting this commit message; I reviewed the driver code, the fix, and
the test results.

Fixes: 492caffa8a1a ("net: ethernet: nixge: Add support for National Instruments XGE netdev")
Cc: stable@vger.kernel.org
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/ni/nixge.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ni/nixge.c b/drivers/net/ethernet/ni/nixge.c
index d59a5ab7ef..255f649de2 100644
--- a/drivers/net/ethernet/ni/nixge.c
+++ b/drivers/net/ethernet/ni/nixge.c
@@ -267,16 +267,21 @@ static void nixge_hw_dma_bd_release(struct net_device *ndev)
 				  sizeof(*priv->rx_bd_v) * RX_BD_NUM,
 				  priv->rx_bd_v,
 				  priv->rx_bd_p);
+		priv->rx_bd_v = NULL;
 	}
 
-	if (priv->tx_skb)
+	if (priv->tx_skb) {
 		devm_kfree(ndev->dev.parent, priv->tx_skb);
+		priv->tx_skb = NULL;
+	}
 
-	if (priv->tx_bd_v)
+	if (priv->tx_bd_v) {
 		dma_free_coherent(ndev->dev.parent,
 				  sizeof(*priv->tx_bd_v) * TX_BD_NUM,
 				  priv->tx_bd_v,
 				  priv->tx_bd_p);
+		priv->tx_bd_v = NULL;
+	}
 }
 
 static int nixge_hw_dma_bd_init(struct net_device *ndev)
-- 
2.43.0

