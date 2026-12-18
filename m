Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573180;
	b=d6oKB4bU+0AVARSuFVaCX6nVKulHnctfJjmavfGZy+0mgPyrjXpPCWNsQrdxEvIwfYFD
	 dNWU8DmMPmIZh2rpLlzcdDk0VLqtwqW5uys7L3ZDR1bVY+xygO3fcj7ya70BHkn0Y4aYE
	 Qm+w40nlo4MIq60bte4IVOJoDbCGq9Nw0ogy1c+nK/+Y29jjrhELtw4gftZAUaSooubLj
	 ncRqv94IyG0TRUiLlZPqbUVK+v/swTaJqe1DUWZgklWKLYPQiAO2pIIhRUWyr24vkGKzx
	 Z9eGeO1kgrc6a45XX6GJxoyxDILI3/xDbGq3EkHGg85kUq7hm7tsco0sE8XqEZywE4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573180;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mz+f1ci8I+vzRr9U+cSG1LRwu1CKOlBGOWw5VFAHsJM=;
	b=QemMPz+DgWCXf2BMLGH1Qi7AFpp+s2aL4JLKDaYFbaEwnItAtyd4pqK8o4kiLJQ/bKAB
	 yzEfNzFJD2vBK6npQPaDtkeHZb3wBZS7TMWRbjPS+WyggTuDKm2U4+v5Uc7WoPZHGZg2N
	 R52P75I1jJaB44GyGbyUIIJ13jhgf2AUx2UHeswp4/vhl0joKHHQqYZRcmuEJ2FDk+VTQ
	 yFBizVcNldXB6tZHHJiiBL+VJ601IWklVCRgCT3uQ4LCk6OICrYnJwXDxMznEEbkZH1Ml
	 8zwlTyT6zVLviQSH8onJ9BFZ7UjR+cwj3MqYOtTmqjW9EIjlBeAGemrRQmokAzOIfjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Blc5iYUZ;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF76606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Blc5iYUZ
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so683611a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573179; x=1798177979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz+f1ci8I+vzRr9U+cSG1LRwu1CKOlBGOWw5VFAHsJM=;
        b=j59SZYZA7rv1HwgRfMbbXGw0LIWhWpgSO2S00qsG+ejv5IEECeI47oEE0Z9gkMscg6
         kUP8PJNYiv2NBfKQp27wzfwcU7ekTFxguNE1tTp3zB7/8H+Lkou6PxYm/p3ScQ9kfaDN
         uluHMSt1/vDQ/NNuovUWnS7wX+oHPa76qGrgKnoF792BlKnakP8cGoO/zMmUpgjyBzEt
         KMJX3NGW5+pXvyKXj4K4um5ruam/m4AxgrYSyyN7FosABP0m0Pd63jtZ1wJbzBXucCyf
         nk5YhxCV/wwi4/1aCvodkRpJHZxKbATUpKCOxgbVcFnn95Vm3ZiUAr78P3BDq7GmFtvk
         Z+yQ==
X-Forwarded-Encrypted: i=1; AL+hErEGnTE5UZ03Y9sqrK1SLpgmHERQks63C0sDALnKpDWUaJFjfCKr2Cy8iXHj40rwAe7x7q3E2BqjbqXmQ+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb7Xe0Dd5fPofrb7Ic24pSp9J+749SVQTehxgbQevZuBHvQ5vJ
	Ox9kBuCb8pa4zs4j/Bo4p/hSuEnrcf3OKKur0xcJDawBfOdrCGnsdg6iAlviQGNB0o8DwVM1THY
	a4+Hz1zHgmiwlGKybJDpeEpLuG1rKrHosBgqZUXasMxvgep7fquyPulGlMeSsZeA3N9h+NgoWYz
	Nx8X8mu+ODxzknrmfd3XoLTahdUk3ArO3zcgiEuIX39QaHlrWYQenWGTmClH3/yMwUrQ2+/CJY/
	08bf3cmZ0WjeffobA==
X-Gm-Gg: AZFdTZeNO61JvAZyIMwFdZ0P3oTrT01JcJgBKvJwms+LkSFYQNosgw1RxP2/alxORWb
	Xvblzo0oaIa4OhpyPsX0+fu3rj3pzqJEBDEcoPBB//0+iTY32UoEqfQIdw1dJgHt+ZVZJUf648G
	+EYmqOK74TpWgwTjY6pBYzdMuSXx9MAS2XJ1Fc9n3BFP2sqRw3nCfvUPunz/F3BdLBes9F7cdw+
	Buws18ZQU0D8iHdvv6EtYVO30ydrwsOeuPlNUx+jzOWTjbKmcXZvcaCcknd/EplyQswfES2XfyA
	0ngYLOmE2SQKmz0cBiShBHgUrHBLn9VwtKupuyruA4XD7n/9cSfPCa8lfrZsrtJbz6hfIbaGMHE
	2lI2YnlcsuXe5deU5XsKpwXfZIJYNu+k7/IPsM22gyvkJGra622ZK5K2js0MMWZYOF0EJ6NGHhC
	cG2Mjl8Sp4oWv2KmOTjTZvuPYFchdcftMoGc/K/uZ+Tix8
X-Received: by 2002:a05:6a20:734a:b0:402:13e6:58b with SMTP id adf61e73a8af0-42b448d6855mr973450637.37.1797573179275;
        Thu, 17 Dec 2026 21:52:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef7a2b14a9sm320579b3a.3.2026.12.17.21.52.58
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so15935485ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573177; x=1798177977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mz+f1ci8I+vzRr9U+cSG1LRwu1CKOlBGOWw5VFAHsJM=;
        b=Blc5iYUZSxRYbtlk1eTvBHd3y038OF4tbyT7yml13fAKjD6zyqXci/uui6ApAcIF8e
         P2qcmgsud2iojLZs70HnV28VrtA6AVzrXbHvhGmHVfGWaBeRTsJwGWNwIilgJlal8d72
         x+Ui8RtgyxG8ZI9Z64a1XiJoci4WDvMPMBd2I=
X-Forwarded-Encrypted: i=1; AL+hErEWDtAByj18AAcGEmCzYYxUJoRGjj+880C9ZzRX7lGglnwjF4M3zi01C3CnTEnKk5CuhB0xwhAT8FAGMcc=@vger.kernel.org
X-Received: by 2002:a17:902:d505:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f56b6db8ebmr10208285ad.68.1797573177240;
        Thu, 17 Dec 2026 21:52:57 -0800 (PST)
X-Received: by 2002:a17:902:d505:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f56b6db8ebmr10208195ad.68.1797573176672;
        Thu, 17 Dec 2026 21:52:56 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:56 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 4/8] bnge: rework NQ IRQ handler and naming
Date: Fri, 18 Dec 2026 11:22:21 +0530
Message-ID: <20261218055227.1230321-5-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Select the NQ handler (bnge_nq0_msix or bnge_msix) and set the IRQ name
inside bnge_nq_request_irq() via bnge_irq_set_nq_name(), instead of
stamping the handler and name into irq_tbl up front with
bnge_setup_msix(). Fold the rest of bnge_setup_interrupts()
(netif_set_real_num_queues() and the aRFS rmap alloc) into
bnge_request_irq() and drop the two now-empty helpers; the per-IRQ
'handler' and 'requested' fields of struct bnge_irq go away with them.

The IRQ names in /proc/interrupts change. bnge_setup_msix() named the
data IRQs <ifname>-<TxRx|rx|tx>-<n> and NQ0 <pci>-nq0. It is removed:
bnge_irq_set_nq_name() names every IRQ, NQ0 and the data NQs alike,
bnge_<pci>_nq<n>, from the PCI function and the NQ number. The name does
not depend on the netdev, so it is the same at probe and at open, it
does not change when the interface is renamed, and two functions never
share a name. The interface name and the role tag are no longer part of
the IRQ names. Scripts that match the old names must be updated.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 128 +++++++-----------
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  11 ++
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |  12 +-
 3 files changed, 64 insertions(+), 87 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 55908c10b5d0..c70716d540a5 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -2513,58 +2513,6 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	}
 }
 
-static void bnge_setup_msix(struct bnge_net *bn)
-{
-	struct net_device *dev = bn->netdev;
-	struct bnge_dev *bd = bn->bd;
-	int len, i;
-
-	len = sizeof(bd->irq_tbl[0].name);
-	bnge_for_each_open_nq(i, bd) {
-		int map_idx = bnge_cp_num_to_irq_num(bn, i);
-		char *attr;
-
-		if (bd->flags & BNGE_EN_SHARED_CHNL)
-			attr = "TxRx";
-		else if (i < bd->rx_nr_rings)
-			attr = "rx";
-		else
-			attr = "tx";
-
-		snprintf(bd->irq_tbl[map_idx].name, len, "%s-%s-%d", dev->name,
-			 attr, i);
-		bd->irq_tbl[map_idx].handler = bnge_msix;
-	}
-}
-
-static int bnge_setup_interrupts(struct bnge_net *bn)
-{
-	struct net_device *dev = bn->netdev;
-	struct bnge_dev *bd = bn->bd;
-	int rc;
-
-	bnge_setup_msix(bn);
-
-	rc = netif_set_real_num_queues(dev, bd->tx_nr_rings, bd->rx_nr_rings);
-	if (rc)
-		return rc;
-
-#ifdef CONFIG_RFS_ACCEL
-	if (bn->priv_flags & BNGE_NET_EN_NTUPLE) {
-		struct cpu_rmap *rmap = alloc_irq_cpu_rmap(bd->rx_nr_rings);
-
-		if (!rmap)
-			netdev_warn(dev, "Unable to allocate the CPU rmap, aRFS disabled\n");
-		/* Publish under rmap_lock: the NQ0 notifier reads it. */
-		mutex_lock(&bn->rmap_lock);
-		dev->rx_cpu_rmap = rmap;
-		mutex_unlock(&bn->rmap_lock);
-	}
-#endif
-
-	return rc;
-}
-
 static void bnge_hwrm_resource_free(struct bnge_net *bn, bool close_path)
 {
 	bnge_clear_vnic(bn);
@@ -2740,47 +2688,51 @@ static void bnge_irq_set_affinity(struct bnge_dev *bd, struct bnge_irq *irq,
 		bnge_warn(bd, "Set affinity failed, IRQ = %d\n", irq->vector);
 }
 
+/* Release a successfully requested NQ IRQ and drop its affinity hint.
+ * Called during close, remove, and error unwind. free_irq() waits for
+ * any running handler.
+ */
 static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	struct bnge_irq *irq;
-	int map_idx;
-
-	map_idx = bnq->nq_ring.ring_struct.map_idx;
-	irq = &bn->bd->irq_tbl[map_idx];
 
-	if (irq->requested) {
-		/* Drop the affinity notifier before freeing the IRQ and the
-		 * rmap.
-		 */
-		bnge_release_irq_notifier(irq);
-		bnge_irq_clear_affinity(irq);
-		free_irq(irq->vector, bnq);
-	}
+	irq = &bn->bd->irq_tbl[bnq->nq_ring.ring_struct.map_idx];
 
-	irq->requested = 0;
+	/* Drop the affinity notifier before freeing the IRQ and the rmap. */
+	bnge_release_irq_notifier(irq);
+	bnge_irq_clear_affinity(irq);
+	free_irq(irq->vector, bnq);
 }
 
+/* Register the handler of @bnq on the IRQ reserved for it. The NQ is its own
+ * dev_id and its structure exists before this runs. The NAPI context of a data
+ * NQ is added before this runs too. NQ0 is the exception: it is requested at
+ * probe and has no NAPI context while the interface is down, so
+ * BNGE_STATE_NQ0_NAPI tells bnge_nq0_msix() whether it may use NAPI.
+ */
 static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	int map_idx = bnq->nq_ring.ring_struct.map_idx;
 	struct bnge_dev *bd = bn->bd;
+	irq_handler_t handler;
 	struct bnge_irq *irq;
 	int rc;
 
 	irq = &bd->irq_tbl[map_idx];
-
-	rc = request_irq(irq->vector, irq->handler, 0, irq->name, bnq);
-	if (rc)
+	handler = bnq == bn->nq0 ? bnge_nq0_msix : bnge_msix;
+	bnge_irq_set_nq_name(bd, irq, bnq->index);
+	rc = request_irq(irq->vector, handler, 0, irq->name, bnq);
+	if (rc) {
+		bnge_err(bd, "request_irq failed for NQ %d: %d\n", bnq->index,
+			 rc);
 		return rc;
+	}
 
-	irq->requested = 1;
 	irq->ring_nr = bnq->index;
 
-	/* The affinity notifier keeps the aRFS rmap entry of this ring
-	 * current. It does not use cpu_mask, so install it independent of
-	 * the allocation of the hint mask below. NQ0 is requested at probe,
-	 * when it has no rx_ring yet, and its notifier must exist from then
-	 * on.
+	/* The affinity notifier keeps the aRFS rmap entry of this ring current.
+	 * NQ0 is requested at probe, when it has no rx_ring yet, and its
+	 * notifier must exist from then on.
 	 */
 	if (bnq->rx_ring || bnq == bn->nq0)
 		bnge_register_irq_notifier(bn, irq);
@@ -2809,12 +2761,27 @@ static int bnge_request_irq(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i, rc;
 
-	rc = bnge_setup_interrupts(bn);
+	rc = netif_set_real_num_queues(bn->netdev, bd->tx_nr_rings,
+				       bd->rx_nr_rings);
 	if (rc) {
-		netdev_err(bn->netdev, "bnge_setup_interrupts err: %d\n", rc);
+		netdev_err(bn->netdev, "set real num queues err: %d\n", rc);
 		return rc;
 	}
 
+#ifdef CONFIG_RFS_ACCEL
+	if (bn->priv_flags & BNGE_NET_EN_NTUPLE) {
+		struct cpu_rmap *rmap = alloc_irq_cpu_rmap(bd->rx_nr_rings);
+
+		if (!rmap)
+			netdev_warn(bn->netdev,
+				    "Unable to allocate the CPU rmap, aRFS disabled\n");
+		/* Publish under rmap_lock: the NQ0 notifier reads it. */
+		mutex_lock(&bn->rmap_lock);
+		bn->netdev->rx_cpu_rmap = rmap;
+		mutex_unlock(&bn->rmap_lock);
+	}
+#endif
+
 	/* NQ0 is persistent (requested at probe) and is not one of the open NQs
 	 * below, so it is not re-requested here and its affinity is left
 	 * untouched. Seed the freshly allocated rmap entry of RX ring 0 from
@@ -2830,7 +2797,9 @@ static int bnge_request_irq(struct bnge_net *bn)
 	return 0;
 
 err_free_irq:
-	bnge_free_irq(bn);
+	while (--i >= BNGE_FIRST_OPEN_NQ)
+		bnge_nq_free_irq(bn, bn->bnq_array[i]);
+	bnge_free_cpu_rmap(bn);
 	return rc;
 }
 
@@ -2982,7 +2951,6 @@ static int bnge_nq0_init(struct bnge_net *bn)
 	struct bnge_nq_ring_info *nqr;
 	struct bnge_dev *bd = bn->bd;
 	struct bnge_nq_info *bnq;
-	struct bnge_irq *irq;
 	int rc;
 
 	/* NQ0 helpers hard-code NQ index 0 */
@@ -3005,10 +2973,6 @@ static int bnge_nq0_init(struct bnge_net *bn)
 	if (rc)
 		goto err_free_bnq;
 
-	irq = &bd->irq_tbl[nqr->ring_struct.map_idx];
-	irq->handler = bnge_nq0_msix;
-	snprintf(irq->name, sizeof(irq->name), "%s-nq0", pci_name(bd->pdev));
-
 	rc = bnge_nq_request_irq(bn, bnq);
 	if (rc)
 		goto err_free_nq;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index f92a15d6c2f5..d13af85147a9 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -375,6 +375,17 @@ int bnge_alloc_irqs(struct bnge_dev *bd)
 	return 0;
 }
 
+/* Name shown in /proc/interrupts for NQ @nq_id: bnge_<pci>_nq<nq_id>. It only
+ * depends on the PCI function and the NQ number, so NQ0, requested at probe
+ * before the netdev has a name, and the data NQs, requested at open, are named
+ * alike, and the name stays when the interface is renamed.
+ */
+void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id)
+{
+	snprintf(irq->name, sizeof(irq->name), "bnge_%s_nq%d",
+		 pci_name(bd->pdev), nq_id);
+}
+
 void bnge_free_irqs(struct bnge_dev *bd)
 {
 	pci_free_irq_vectors(bd->pdev);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index 440be416059c..476cb7b699d0 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -50,14 +50,15 @@ struct bnge_hw_rings {
 	u16 rss_ctx;
 };
 
-/* "TXRX", 2 hypens, plus maximum integer */
-#define BNGE_IRQ_NAME_EXTRA	17
+/* "bnge_<pci>_nq<n>", for example "bnge_0000:81:00.1_nq63". The longest name
+ * is "bnge_", 16 characters of pci_name(), "_nq", 5 digits and the
+ * terminating NUL: 30 bytes.
+ */
+#define BNGE_IRQ_NAME_LEN	32
 struct bnge_irq {
-	irq_handler_t	handler;
 	unsigned int	vector;
-	u8		requested:1;
 	u8		have_cpumask:1;
-	char		name[IFNAMSIZ + BNGE_IRQ_NAME_EXTRA];
+	char		name[BNGE_IRQ_NAME_LEN];
 	cpumask_var_t	cpu_mask;
 	/* aRFS IRQ affinity notifier state. @cpu_mask above only holds the
 	 * affinity hint of the IRQ. @bn and @ring_nr are used by the notifier:
@@ -81,6 +82,7 @@ bool bnge_rss_ctx_capable(struct bnge_dev *bd);
 int bnge_reserve_nq(struct bnge_dev *bd);
 int bnge_reserve_resources(struct bnge_dev *bd);
 void bnge_disable_roce(struct bnge_dev *bd);
+void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id);
 int bnge_aux_alloc_msix(struct bnge_dev *bd);
 
 static inline u32
-- 
2.52.0

