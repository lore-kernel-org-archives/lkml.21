Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538015;
	b=vLHXGLhqr1YnambjnEo33ygCVQhi4cvjSs2kij9NVe24LIes+Ykkh0qByc+KkaD+8Ogk
	 hAvjLWGGhIHrX5XEwqpDBvB4TMufVoxZzMiyXXI3U3Is0MytDj49g5nipk1fsRsofUEom
	 0Qn5JabR0DodJf3olAuOqlr6w8qmImULrt/BCTEfVRyG3kqd5k0xZaidAySx04pL5R5DL
	 ODb4iUIq2qh21ga5oTVOFZPbekOgCBICHVJgIM1FuUQ0YsuyRSNdRfY728DLKHuCStArx
	 3O/KxKNQGxwGwQ8Kr07c5KY0356sSGtginl2h0VrZiY1fxS+uI4ZNixzEwZT9YHDiZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
	b=QBpHp0gmox/ix7L7GsgXZrNcq4/Rq8KXodslkGh/oC0gbzj/doVUlc7Et3VQsTHxEPG9
	 GNR3N303r0tHv4svSsQfnQ2f6b48e5llqTjiJ7d2yhQvu9ZpL45DAY47odBZRVTeor5bs
	 bFOnv88iWHDyaUElTvyLeSp2bI/WsfZxtnUvod8DDw1YvDEqBltXmZ0gdMFk+NuMpMkBT
	 1RE9qIHHsAcgIumzBD0y/ZvHISVYj2QJvwI/lB9IZN+CsXD82p6MsW8tgf7d9qk1C8+d3
	 L0KVnu8kLcQ8ECGhmw8NjWpVvgRuLJZB173/E+3DnNSzlxiI+R3xMaRHRf6MM/ccjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79858606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79858606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2517920a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538015; x=1799142815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=BidaSqTxWV/LxElPnQMDOSzu5joPpOHxSdYva5avqVZ0QqLs9/iLWqdpfafjTIVhaQ
         gQFmQ1j+37SRyu2GVH3lNRiEJTlz3bH3kN5GoY5mhQGrQChh9f+oyGXmMcjXvnObuADs
         gONCNTo64R7kAnCuwcPHvc3HUXqt6mdBodgfTKKrcyealcNg//BQF7Y+pG+nAMe1dYGG
         26Idc+Pz5lxWt0AcVPcrhfTptN754fFk62/kc4HceSiYCbPKFGWqVkJe9i4Ue/voKeqk
         ZgS+tCBQY1SArfK0OWy6BgzLftFSWsqu8okXxdxBzVaSPwBaUCTvKmxqCitu3AveENUx
         OYow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538015; x=1799142815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=mIQqsWy7QRVHbjQX8tqPxnk2NFK5XVa2/1djSx5ukRYwe0fn7xj1/RnsXKOcSWEkf+
         kJbRZEFpp9cp8znNoUfy5dw9op2RY+3VAxDcBEwLYIb71e2goLXH0lgNPvNe+SgdgTKs
         nrmKyJ+5tcbHpo+Knr/8PWVemQBQu6b63mPPTgLPlw/lbhjD24oUShUVdLxFbHQqAS3Y
         uk3OIDCyckL/5su73eg6IeBpsAX37P7rvG5IyJ45YXcYvPbhdR6NVScB50KRwa3oGnfs
         5JPS/Ppcg7WOqDx541H5GN6qWS8rbVVxN+6BjTW5522OGdd6riWemWaWqA+jaYFMVlDd
         ALDQ==
X-Forwarded-Encrypted: i=1; AL+hErEgA85MWVYhseJGCap3gaYJJBD71XrvLdZAvISGCKwd7ZhY5xO7vtmhKaXCd7gf2eGGclmRLHz5UszzklI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXthw26vBD0mLELv3RfBqIOuO7AvrCAjYcgHFE/uBfYH91aIiS
	o9LDROPJiLvWba9AUG1CFF1tcy8qdiRnJy5mvwTjzVcdVnSERMx9u6Tc
X-Gm-Gg: AZFdTZdeuawxpfgLrhCp7aVWuJo+4RRnhxBBasXa7FHvLk0n2PCSZkk7cQbz1Qc8fN8
	8CCxbbCnkE8k8mMPjIGGeeF10Jsy1HNRc7L6tux2bYi/cI8Kw+I91ElIwVWE2qnd84y0DvlvWD+
	3cM+LUhnEn9CCR0GAFw2UEmjmjm0qAe3otHf+IYK7RUlekJKXifA9Fz0sK434x/V48iONu0Jpr0
	1slPr4HwcQ1QW39mc4Kbes20KA2Fmwz4M6yfRVs6tB8S3+NGyqph3RSQ+bPvOldsojmdRZMUUZx
	sUt3AgH69PkYHO7bLrTUafM5aGlWcsv9hMv+5PX5ghMyQ4It0003iadgaHK4n5kfDAct08KsetX
	fQYXDAAQeDxBG45DFILdlKNv2pHz1+BSiwqW3sdYp0xTCw0FYaUE+2IrgOJXbYNAXQNvpbkGac5
	jAYulw1M9uT8z193cQxoCWLlKzApTW/O2Ok79OwrpXQnwU5w6VxSGrK5KSNMIPaAvtWlAVvBsEj
	mOdJBItn6bGK8vov8NfZsDfAKOzwp0gtJg6kGXzrd/uRIs1RxqAtWdFfSpdTM5TB+/hF1UmzuRH
	j1HoE80CZjaD7u2euBoQJro8+8gJDB9atVftQJbZsrOYvtffoGjFai8PUVaHTTSkEA==
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b93b:93cc with SMTP id 98e67ed59e1d1-3bbbb7bf457mr17775420a91.32.1798538014631;
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm22208048a91.0.2026.12.29.01.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 17:53:30 +0800
Message-ID: <20261229095330.2923135-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

safexcel_request_ring_irq() registers per-ring threaded IRQ handlers via
devm_request_threaded_irq(), and safexcel_irq_ring_thread() queues work
onto priv->ring[ring].workqueue (and safexcel_handle_inv_result() can
also queue onto any other ring's workqueue via safexcel_select_ring()).
Because the IRQs are devm-managed, they remain active until after the
remove callback returns.

safexcel_remove() resets the ring base addresses, disables clocks, and
destroys the ring workqueues without disabling or synchronizing the ring
IRQs first, allowing an active ring IRQ thread to queue work onto a
freed workqueue:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  safexcel_irq_ring_thread
  irq_thread_fn

safexcel_pci_remove() likewise destroys the ring workqueues without
disabling ring IRQs or clearing their affinity hints.

Add a two-pass safexcel_cleanup_rings() helper that first disables all
ring IRQs and clears their affinity hints across all rings before
cancelling pending dequeue work and destroying the ring workqueues,
closing both the same-ring and cross-ring UAF windows. Reset the
hardware rings (also disabling the DFE/DSE ring threads and ring AIC
interrupts) only after all ring workqueues have been torn down and
before disabling clocks, so drained or running dequeue work cannot
trigger DMA against zeroed ring base addresses. Use the same teardown
helper in safexcel_probe_generic()'s error paths.

The issue was found with an experimental static analysis tool we are
developing, confirmed by manual code review, and reproduced under KASAN
in QEMU with mocked hardware registers.

Fixes: 1b44c5a60c13 ("crypto: inside-secure - add SafeXcel EIP197 crypto engine driver")
Fixes: 625f269a5a7a ("crypto: inside-secure - add support for PCI based FPGA development board")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split ring teardown into a two-loop safexcel_cleanup_rings() helper so
  all ring IRQs are disabled and synchronized before any ring workqueue
  is destroyed, preventing cross-ring queue_work() UAF via
  safexcel_handle_inv_result() -> safexcel_select_ring().
- Cancel pending dequeue work with cancel_work_sync() before
  destroy_workqueue() and call safexcel_hw_reset_rings() (also disabling
  DFE/DSE threads and ring AIC interrupts) only after all ring
  workqueues are destroyed and before disabling clocks, avoiding DMA to
  address 0 when ring base addresses are zeroed.
- Describe how the issue was found and verified.

v1: https://lore.kernel.org/r/20261229044835.2617900-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/crypto/inside-secure/safexcel.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with v2 applied. Not tested on
  physical EIP97/EIP197 hardware.

 drivers/crypto/inside-secure/safexcel.c | 63 ++++++++++++++++---------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf084f..4665b0c42e63 100644
--- a/drivers/crypto/inside-secure/safexcel.c
+++ b/drivers/crypto/inside-secure/safexcel.c
@@ -1381,6 +1381,27 @@ static void safexcel_init_register_offsets(struct safexcel_crypto_priv *priv)
 	}
 }
 
+static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv);
+
+static void safexcel_cleanup_rings(struct safexcel_crypto_priv *priv)
+{
+	int i;
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].irq) {
+			disable_irq(priv->ring[i].irq);
+			irq_set_affinity_hint(priv->ring[i].irq, NULL);
+		}
+	}
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].workqueue) {
+			cancel_work_sync(&priv->ring[i].work_data.work);
+			destroy_workqueue(priv->ring[i].workqueue);
+		}
+	}
+}
+
 /*
  * Generic part of probe routine, shared by platform and PCI driver
  *
@@ -1685,33 +1706,42 @@ static int safexcel_probe_generic(void *pdev,
 	ret = safexcel_hw_init(priv);
 	if (ret) {
 		dev_err(dev, "HW init failed (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	ret = safexcel_register_algorithms(priv);
 	if (ret) {
 		dev_err(dev, "Failed to register algorithms (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	return 0;
 
-err_cleanup_rings:
-	for (i = 0; i < priv->config.rings; i++) {
-		if (priv->ring[i].irq)
-			irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		if (priv->ring[i].workqueue)
-			destroy_workqueue(priv->ring[i].workqueue);
-	}
+err_reset_rings:
+	safexcel_cleanup_rings(priv);
+	safexcel_hw_reset_rings(priv);
+	return ret;
 
+err_cleanup_rings:
+	safexcel_cleanup_rings(priv);
 	return ret;
 }
 
 static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv)
 {
-	int i;
+	int i, pe;
+
+	for (pe = 0; pe < priv->config.pes; pe++) {
+		/* Disable command and result descriptor ring threads */
+		writel(0, EIP197_HIA_DFE_THR(priv) + EIP197_HIA_DFE_THR_CTRL(pe));
+		writel(0, EIP197_HIA_DSE_THR(priv) + EIP197_HIA_DSE_THR_CTRL(pe));
+	}
 
 	for (i = 0; i < priv->config.rings; i++) {
+		/* Disable ring interrupts */
+		writel(GENMASK(31, 0),
+		       EIP197_HIA_AIC_R(priv) + EIP197_HIA_AIC_R_ENABLE_CLR(i));
+
 		/* clear any pending interrupt */
 		writel(GENMASK(5, 0), EIP197_HIA_CDR(priv, i) + EIP197_HIA_xDR_STAT);
 		writel(GENMASK(7, 0), EIP197_HIA_RDR(priv, i) + EIP197_HIA_xDR_STAT);
@@ -1798,18 +1828,13 @@ err_core_clk:
 static void safexcel_remove(struct platform_device *pdev)
 {
 	struct safexcel_crypto_priv *priv = platform_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 
 	clk_disable_unprepare(priv->reg_clk);
 	clk_disable_unprepare(priv->clk);
-
-	for (i = 0; i < priv->config.rings; i++) {
-		irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		destroy_workqueue(priv->ring[i].workqueue);
-	}
 }
 
 static const struct safexcel_priv_data eip97ies_mrvl_data = {
@@ -1966,13 +1991,9 @@ static int safexcel_pci_probe(struct pci_dev *pdev,
 static void safexcel_pci_remove(struct pci_dev *pdev)
 {
 	struct safexcel_crypto_priv *priv = pci_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
-
-	for (i = 0; i < priv->config.rings; i++)
-		destroy_workqueue(priv->ring[i].workqueue);
-
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

