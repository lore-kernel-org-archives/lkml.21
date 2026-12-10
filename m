Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936308;
	b=Fxxrbj3rAReqmBkMptNTtCTZHTDZDaR1ogPDbrXlcVkIdBr5wo+7EQJMCN2a7UfYn/HO
	 NHMMk8/Bvi9aEMLbnbNkCaZVnWlrJKCYYtPaQNM4/FjuSx2Q70LpHAUaofffcYbFU6YS5
	 BgGC9UXPgbrmlOI7yNQOaHuKJ2rO5A53mYPTUrNJESxPafECtK1h9BeKxPCcNZlbxOQjZ
	 5tpIIU4LS+MHMxNRz7DtpgQbPtDpfLuEDw+2KnCJ3NJwaiYtmKzH1IKEeGSx7V8GhOB8I
	 76Zt6fzj7rAJ1eCRhA7j3pF6/+F1lRzibSKxcUwMA0tj2xUZk/3HhAMbinv2PxQecxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
	b=MlF/4yQNYby8Qq3ny1v45DEXp4+rleVcpiOPdgzs6NfyMW/+ghRrKTnK7bZ+nSw68JQI
	 XhSJxYriSC+0tw+Ow6zNk9Txao/AErIEfmynU8PtFeigHY7p4/IAxyLrtR/QwA5KOW+/H
	 wJVW5BhSJqAyoTBa2UuGQQjdteADROUo4LvvXVPO9IVj+gFaUnSuWLJUtAuMPVZ3cOiE0
	 NzIOBsjX1TC+aYkTWYhLyhuxKeQn0QBBH6Fyy6nfozCyN0LW+jlTE8sNS1InVLp3SK/nN
	 fMMVSyYTv+cNeNhuRGPmO1t8kkesOYRzkelrVS85bhC2UiS4w8Yr4L7pWW+Rj0Yze4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUBdJkNP;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73816606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73816606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUBdJkNP
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso192676a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936307; x=1797541107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
        b=NUBdJkNPMB5zevwBsmqXBSIqpXFblnIWgx8uXBKYG4KHtBycX4dZ6kgPA/O5nsEEM+
         q/faOPWs8avJhV5y+CtmMvaVswvtlz3R+QIbcv1dAkCfzlz363y0D/y/4jLEm9mEuM6f
         Q1ftY1V7hANcGz6PpE+cwF2KUWWlUOyIgj0jb7YO32VCvHDp0PkKVwAITSxrRx2+eCa5
         77BDfazTPO0puyB3toT6Q4V3aonqAp+PZCnGMpCGyPKVuMtOZeM7OU3oDajRVbascceK
         tOMjgexWac6LxWDD0SCEC3sggI7qhGNQ3j5RLh68IlICmzRxmWi6WAPFwJDTbwmlDodX
         B6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936307; x=1797541107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
        b=wx6zJokGqywO1BmCJtodbyQ3LzNZ5u+lWjnx4vHXM8JUV+007dM7QJSHCsYvqxFj/m
         QlsWD0+pGBYD/MRT2jlkD6F7byjU35PDnKrQNqoU4YdZC9gCdg8XyPLXL2hXRptVnHFr
         9HkULi+05oYPstGcFXO0YB3gdmmgvEueCB5Ie+gn6Jo5foJ1jAJU2hA6tOgIQsURsAWe
         jI/RB4NQRXj9Q2HIwuObl2GtMd6P3h7GRYeAMsm+S8Z2zN2cV6In21g0mpCDmt/NpUEF
         deAv5F7Ud1ll7Si80Ph5BgXoCmx4WDcqlOrzUAaf6B9ROcYhPoaSfK1Y7GDG08qSNSZK
         5rYw==
X-Forwarded-Encrypted: i=1; AL+hErFFKrnYc9GCSzZsnEvqhY4f2lT1WFvYsqjenumGKwFh6sbq+VFI6UxWC/dG5QT1tdfzaVeqJtGjhkt073Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlMzg3TMyC1zKFEo0xofaGSoLPwWKha1HH1/KzlO76hJtzObpT
	XkXsAii8YSt/mMq+/vXRmx52HvRTdP2Y/mXY17USddtqCSxaCvaTtKrM
X-Gm-Gg: AZFdTZdROjaZvqn7BLoQSdEMXlLsI+RK9E2qX3gVc9oW2YFLM7Pbie6iRPtk1xnQLIM
	VrGs/xeje6MKhJyIuk6cAey86baWfKUYa4m8hB/IP6STXmwnHmeF+Nsvn6t/Yp0A8wmjQaA4YQL
	XgyXS5QQdaYun92GaoWbbdz2/H/h7dahCThxEKZDFG9o2YdBLSAtoPN0mMqrNuW6UC7IsnJmQi4
	k0rTdYXTfnN7/Bdrbgc6Hzt/sV1NrgVHHz4oNZg6HmLuiqa4TwCjJf+LCY/C3xOwdWDbEnevlDs
	VYOCAF1dESmZU1ZMrM+/Sez1/aymzfuXWAwVXpR+FNaxrY7zBJpesFoitid22QkltHdCyM4TWf/
	Er4zoq62ioZe9AfpJ/TzDLJO+KJxyMIpk0qxXZZER4Im+FeNlJyP5OY/gUn/49PjJ66k6vk6rdG
	/LwBWAy5960hkMiLTigVLb41Q6o8iJGGPns33KZ2mIcZuHJLSu19Mk1N3uiCGBpsNK+9eZlGfP7
	5ZMp5bm8e2aSLgkhqVw6mF/x0Tj9CzMqeLdFL1hiYH33SZ8yhJxFP4ggernT/K94Oem4Hxuk5zY
	nvcqe+J+pqbv5n7Z7JY7l6T3SYzZqIdZa63XSFYz
X-Received: by 2002:a17:907:3e0a:b0:c50:4983:5d8c with SMTP id a640c23a62f3a-c55d1183346mr31263266b.34.1796936306644;
        Thu, 10 Dec 2026 12:58:26 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:26 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX ring
Date: Thu, 10 Dec 2026 21:58:22 +0100
Message-ID: <20261210205822.701768-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205822.701768-1-kudzo51@gmail.com>
References: <20261210205822.701768-1-kudzo51@gmail.com>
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

bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
napi_alloc_frag(), which takes them from a per-CPU cache meant for
softirq context. NAPI calls it that way, but open() fills the whole ring
through bcm4908_enet_dma_init() in process context with BH enabled, so
a softirq that allocates from the same cache on the same CPU can
interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
such a call.

Let the callers say whether they run in NAPI, and use netdev_alloc_frag()
when open() fills the ring, as bcm63xx_enet does. Called from open(),
netdev_alloc_frag() disables BH around each allocation.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Suggested-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 21b228c197b1..124f15a5adaa 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -284,7 +284,7 @@ static void bcm4908_enet_dma_rx_desc_arm(struct bcm4908_enet *enet,
 }
 
 static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
-					 unsigned int idx)
+					 unsigned int idx, bool napi_mode)
 {
 	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
 	struct device *dev = enet->dev;
@@ -292,7 +292,10 @@ static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
 	void *buf;
 	int err;
 
-	buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	if (napi_mode)
+		buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	else
+		buf = netdev_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
 	if (!buf)
 		return -ENOMEM;
 
@@ -377,7 +380,7 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 	int i;
 
 	for (i = 0; i < rx_ring->length; i++) {
-		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);
+		err = bcm4908_enet_dma_alloc_rx_buf(enet, i, false);
 		if (err) {
 			dev_err(dev, "Failed to alloc RX buffer: %d\n", err);
 			bcm4908_enet_dma_uninit(enet);
@@ -707,7 +710,9 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 		slot = enet->rx_ring.slots[enet->rx_ring.read_idx];
 
 		/* Provide new buffer before unpinning the old one */
-		err = bcm4908_enet_dma_alloc_rx_buf(enet, enet->rx_ring.read_idx);
+		err = bcm4908_enet_dma_alloc_rx_buf(enet,
+						    enet->rx_ring.read_idx,
+						    true);
 		if (err) {
 			/* Drop the frame and give its buffer back to the DMA */
 			bcm4908_enet_dma_rx_desc_arm(enet,
-- 
2.56.1

