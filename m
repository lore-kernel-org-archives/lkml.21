Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546224;
	b=mvs7fXjMd8lKeP/vR3XunGL6feoNe/k2b/6W8l7fcMTOg7ucU2y61iC454D4s3GSAUYm
	 uiiJUbKwJ1YnIJQFRsZN4DhnlBwTIRSQwh4sjUYAjVftExOd5JIfIC+eNSJaVpz2xSmOL
	 pGnATmt7ynP+99Q48vooZO4Sh4n89iR77QxeTzMwuwI7n3lNUn75SFnHCyNEvrIWInYwb
	 /fbACHfsOSBj2SIZ2I3vsgeK62maiqashKZqlm8KokwffIVj6fyfr+M8bX1LVUM7P/SHB
	 JEJV0be5lwSgKBroYN3EkoRxBnnK9w1y9uA6Wf2aJusSAVmcXzUiTI5iu3yOkLtPL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
	b=ZBtB7NsMRsvzxJTVNHCwADqXQAoFUiJNTb9Fsrxw2Nzfu6BAG8OZ/FK7MOHL1SHb8VA/
	 g0ADPvzLxm4TR2zBhtOPEYbfoWLGK3LeO6TKYUfsfKtBJVJ0ADG4+jjiVvQXz0gpFgyJx
	 WWHt5ZCXeGM730qzD4QHDTM/6+X+formmklN5N9fg3B91THo3Nau4EY8aY5dYQL/Fa7Q2
	 N6BrrgfrWrVIFxIh87WEuf1stuT+wG0mZC6s1dBzJ/no36nvVKObTevSJEGf61QMcExlU
	 wYG8LoPxgZ2hc3sT8VrOUQ50882qW0+waFxonq/zKr3ttqjLrtYaMYvzuvWvSp0wIDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StCL0EoW;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F140606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F140606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StCL0EoW
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1235875a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546223; x=1798151023; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
        b=StCL0EoWd2evUWTqxd2R3zwXCOn/rAk+N/+0cV4vb1GsDMTK50wN4SuCPUlrMk4vqa
         wdBWQCjpJTKHSnWSvAOAl6TKbimaC+VjDBVhP9Ydudzu2kGZ3FmP5eeZj7J6WnvNHCYk
         J60HYLZlw28legtzlJWpJykkk13ugrfI0uNIEHEeHJYw6J8Zi9XvJIBVjmrHXAg2qEta
         AxXR4oDyhWDq1vfOMa6egBzqZYcZCXM+7997Pcr9A3O5hlhzIbuVU/CypCChE6LRJtG4
         tZqlea6ALX1KE3gIauHhMO3et5s5xFJYLL2MVzhayQ+aKJdBQG1e0ufpkCb6FErJjqPk
         37wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546223; x=1798151023;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
        b=1mwv6ySvp3JD7V+AeE2ycZfQlYmwZUAcDbGJCKnKwa4Dy4YWjJ7j9YX3EpYzRSy9LP
         0GqYhI+bwgWr1U6W2DLGpBIJpW21AgC73qbV10prRWfpxdFh0JBzhRgo2n4MG68HkVWq
         dQT2CKPwDBMfXlPIKV9se2Q6cr10+n7qa+SImrsniz0TuVPKGIGhQ/Gx+bbOR3HAJlk5
         5UX+EdMCtTw5GGPgW61GgBdXMHa3PWBgfsD0s85ekGdvvSBF3aLuAET3cz/CNsNpJzkx
         BM/6vwc5+NWheN3WZFSc1vmNu0FhlClAax3kfJaJ3Ol/MN5mGzkWGLSbE6iTi3DI4ofp
         jscw==
X-Forwarded-Encrypted: i=1; AL+hErEwGZcorijExwa7FSDU3rOejInKd12mABdkHu5mYJ1dvCt5f95kQRzPQjF37J+3hvBxYqRlleo7qOPPAuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiCJQEBCkfHYftiTy1hm5PL/ZxzMlQ1jASb4mWeafWaXAJc6/9
	G+s7tSvAHkwNEZZjltSl+aRllSyMKO/FCCDL1nuKjJCvZ7GD5MYmtLJXozXl3WLtI6qE83x7faU
	AfIybLg6LmYdG3BCoBexGHvDajA==
X-Received: from pjbiu18.prod.google.com ([2002:a17:90b:4512:b0:3b8:cf9:88fd])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:f945:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b98f6ad5bemr79122a91.36.1797546223445;
 Thu, 17 Dec 2026 14:23:43 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:33 +0000
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-4-hramamurthy@google.com>
Subject: [PATCH net-next 3/6] gve: allocate mailbox receive buffers and post them
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Allocate and post receive buffers of size 4k to the mailbox
RX queue.

Allocate the receive buffers from a DMA pool which lives as long as
the mailbox. The buffers are allocated once in gve_mbx_init() and
re-posted to the ring by gve_mbx_start(). The TX buffers added later
use the same pool.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve_mailbox.c | 105 +++++++++++++++++-
 drivers/net/ethernet/google/gve/gve_mailbox.h |   9 ++
 2 files changed, 113 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
index 1f153f732f32..bb95e11810eb 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.c
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -9,6 +9,14 @@
 #include "gve.h"
 #include "gve_mailbox.h"
 
+static struct gve_mbx_desc *gve_mbx_get_desc(struct gve_mbx_queue *mbx_q,
+					     u16 idx)
+{
+	struct gve_mbx_desc *desc_ring = mbx_q->desc_ring.va;
+
+	return &desc_ring[idx];
+}
+
 static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
 {
 	iowrite32(tail, &mbx_q->reg->queue_tail);
@@ -23,6 +31,79 @@ static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
 		  &mbx_q->reg->queue_len);
 }
 
+static void gve_mbx_prep_rx_desc(struct gve_mailbox *mailbox, u16 idx)
+{
+	struct gve_mbx_desc *desc = gve_mbx_get_desc(&mailbox->mbx_rx, idx);
+	dma_addr_t pa = mailbox->rx_bufs[idx].pa;
+
+	memset(desc, 0, sizeof(*desc));
+	desc->flags = cpu_to_le16(GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD);
+	desc->buf_len = cpu_to_le16(GVE_MBX_BUF_SIZE);
+	desc->addr_high = cpu_to_le32(upper_32_bits(pa));
+	desc->addr_low = cpu_to_le32(lower_32_bits(pa));
+}
+
+static void gve_mbx_post_rx_bufs(struct gve_mailbox *mailbox)
+{
+	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
+	u16 ntc = mbx_rx->next_to_clean;
+	u16 ntp = mbx_rx->next_to_post;
+	u16 last;
+
+	if (ntc == 0)
+		last = mbx_rx->ring_size - 1;
+	else
+		last = ntc - 1;
+
+	while (ntp != last) {
+		gve_mbx_prep_rx_desc(mailbox, ntp);
+		if (++ntp == mbx_rx->ring_size)
+			ntp = 0;
+	}
+	mbx_rx->next_to_post = ntp;
+
+	dma_wmb();
+	iowrite32(ntp, &mbx_rx->reg->queue_tail);
+}
+
+static void gve_mbx_free_bufs(struct gve_mailbox *mailbox,
+			      struct gve_dma_mem *bufs, u16 count)
+{
+	int i;
+
+	if (!bufs)
+		return;
+
+	for (i = 0; i < count; i++)
+		if (bufs[i].va)
+			dma_pool_free(mailbox->buf_pool, bufs[i].va,
+				      bufs[i].pa);
+	kfree(bufs);
+}
+
+static struct gve_dma_mem *gve_mbx_alloc_bufs(struct gve_mailbox *mailbox,
+					      u16 count)
+{
+	struct gve_dma_mem *bufs;
+	int i;
+
+	bufs = kcalloc(count, sizeof(*bufs), GFP_KERNEL);
+	if (!bufs)
+		return NULL;
+
+	for (i = 0; i < count; i++) {
+		bufs[i].va = dma_pool_zalloc(mailbox->buf_pool, GFP_KERNEL,
+					     &bufs[i].pa);
+		if (!bufs[i].va) {
+			gve_mbx_free_bufs(mailbox, bufs, count);
+			return NULL;
+		}
+		bufs[i].size = GVE_MBX_BUF_SIZE;
+	}
+
+	return bufs;
+}
+
 static int gve_mbx_alloc_desc_ring(struct gve_mailbox *mailbox,
 				   struct gve_mbx_queue *mbx_q,
 				   u32 reg_offset)
@@ -57,6 +138,8 @@ static void gve_mbx_free_desc_ring(struct gve_mailbox *mailbox,
 
 static void gve_mbx_free_rings(struct gve_mailbox *mailbox)
 {
+	gve_mbx_free_bufs(mailbox, mailbox->rx_bufs, mailbox->mbx_rx.ring_size);
+	mailbox->rx_bufs = NULL;
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
 }
@@ -83,8 +166,17 @@ static int gve_mbx_alloc_rings(struct gve_mailbox *mailbox)
 	if (err)
 		goto free_mbx_tx_desc_ring;
 
+	mailbox->rx_bufs = gve_mbx_alloc_bufs(mailbox,
+					      mailbox->mbx_rx.ring_size);
+	if (!mailbox->rx_bufs) {
+		err = -ENOMEM;
+		goto free_mbx_rx_desc_ring;
+	}
+
 	return 0;
 
+free_mbx_rx_desc_ring:
+	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 free_mbx_tx_desc_ring:
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
 	return err;
@@ -142,8 +234,10 @@ int gve_mbx_start(struct gve_mailbox *mailbox)
 {
 	gve_mbx_reset_queue(&mailbox->mbx_tx);
 	gve_mbx_reset_queue(&mailbox->mbx_rx);
+	gve_mbx_post_rx_bufs(mailbox);
 
 	gve_mbx_enable_queue(&mailbox->mbx_tx, 0);
+	gve_mbx_enable_queue(&mailbox->mbx_rx, mailbox->mbx_rx.ring_size - 1);
 	return 0;
 }
 
@@ -166,10 +260,16 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 	mailbox->pdev = pdev;
 	mailbox->reg_bar0 = reg_bar0;
 
+	mailbox->buf_pool = dma_pool_create("gve_mbx", &pdev->dev,
+					    GVE_MBX_BUF_SIZE, GVE_MBX_BUF_SIZE,
+					    0);
+	if (!mailbox->buf_pool)
+		return -ENOMEM;
+
 	err = gve_mbx_alloc_rings(mailbox);
 	if (err) {
 		dev_err(&pdev->dev, "Failed to alloc mailbox queues\n");
-		return err;
+		goto destroy_buf_pool;
 	}
 
 	/* The device must be reset before the mailbox is started */
@@ -185,6 +285,8 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 
 free_rings:
 	gve_mbx_free_rings(mailbox);
+destroy_buf_pool:
+	dma_pool_destroy(mailbox->buf_pool);
 	return err;
 }
 
@@ -201,4 +303,5 @@ void gve_mbx_teardown(struct gve_mailbox *mailbox)
 		return;
 
 	gve_mbx_free_rings(mailbox);
+	dma_pool_destroy(mailbox->buf_pool);
 }
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
index 2b795b2e7e50..e8530a184242 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.h
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -25,6 +25,13 @@
 
 /* No. of descriptors in the MBX queue, max the HW supports is 1023 */
 #define GVE_MBX_RING_SIZE		64
+#define GVE_MBX_BUF_SIZE		4096
+
+#define GVE_MBX_FLAG_RD_S		10
+#define GVE_MBX_FLAG_BUF_S		12
+
+#define GVE_MBX_FLAG_RD			BIT(GVE_MBX_FLAG_RD_S)
+#define GVE_MBX_FLAG_BUF		BIT(GVE_MBX_FLAG_BUF_S)
 
 struct gve_mailbox;
 
@@ -79,6 +86,8 @@ struct gve_mailbox {
 	void __iomem *reg_bar0;
 	struct gve_mbx_queue mbx_rx;
 	struct gve_mbx_queue mbx_tx;
+	struct dma_pool *buf_pool;
+	struct gve_dma_mem *rx_bufs;
 };
 
 static_assert(sizeof(struct gve_mbx_desc) == 32);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

