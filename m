Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659163;
	b=AlK8jDsMXw8zqq3pERf6krnq1Th90jXpzMFEjW521W+cfSbtMg1pvk5AVEYx8udIx8Db
	 wn+RKuHjx1IGcZYaXKLSvS+AKgtpIdVWGwt+uIT3XcFayiOnhfwoTW4KOERsc+7OMJHk8
	 7du7zmz7ojY5FUurpmxslCr0nyzKG4jheL5tZJBPtqrqbibTCVSk7GTLVdI458ra//8l8
	 D84/czeDpdA+HkpgfjPUBdIFoiLILEJdFvQkSoiL6pDJY4XmnS+M9qKz6TfChew54xRfk
	 OOJSK95s01cbN4BYN48fKNpawZx62e11Ff4ZL/TYU5ZhaVN736qTRYhmCmi3Bk95Ryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
	b=jQEP0DzmJdZ/35wHqVnzR6NtVrtl1vVYssb8d+hbsuW4DkiM2kbWFTKZaZPFhh6ZCaEd
	 ryG7pRV/w6BqBZ6xRHNEpDwYB5mv3HZInp/1q6He0LzobNiNY40nCEXsbbAdlBIZrBZIl
	 iVZUJOZdXFiBoKJCvWIp/is1Cpvc4QeFV8+bdcKTf+4gRhXzs6LFNjr6WuaTP2MMzIDVC
	 WlNO7eA3C8KSJJvQ7FC4OZRJHkH+wB2lbxx/e+AwBIjnkAIK+bJIdo96VySxffKThfc0o
	 o1OaexwD2RymfpPule7pBi5JaaQwAzUdHmQn3GCIt/86pmiuBe71kQnbPQwAmLHXtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhhSFslK;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50681606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhhSFslK
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14f644f55so505353a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659162; x=1797263962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
        b=lhhSFslKH1SX/Onum6iHqyeLIEFqFDMKqDnA6TLozE4iGh3g10NojgJ/vWb0Xq3esx
         hXUVheTErANtOL9le/Pye8XR50979WPUiSqD84k5sAA4rmJ7dZSLazUYMlUETIjIyGke
         U2L2tjq+ujTLY2ZU1d8wMUHrPoEkyhBc9u2IpCWVc7xYDhA+x8jZSUK+Z0Z6jqlB4YvB
         D+tz3loqF0pmrBqHBRzBo/YSjpWW9I2Hq4RboAGRTsCLCzK4uiZXoWcg4EJhf78QMbS4
         AiKkI1yf8KDltdSYUmBQEQhZ7E64Z2PSLHHaY+ITUtFFrH3i5QVoqJxleTQ5jDwZQ5FK
         rYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659162; x=1797263962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
        b=DtVvg405gvGYhogQMuRz5YyXZQndwOXMw/WhLbxompP72ueg5NBARTzZfTspYrCLlS
         ycWB4ZB3N3i/QuiqjMuUePrUrKo1oxiEzp4VmjPpuZLBKODPU2aXo5fzaWjIEwyb4YnM
         Axq/N04B6zKoI1vGMaaKwB/5YSHJdIZkhYdU3QXytFmb2rxOShxpHNFlmFB14Gndd4te
         tpEIzLehpP8s8OA+9lzYr58URwoQqaxUxRKtKEwBERcPB1VfDeSraSOEbwjLP2xsoYW8
         07LrntCXFLsOYXHR1Xm8Z4+gJYO/y9f8Eb79nBAw61RNYfKjN2aTCQw8OZDtVuiLauxG
         BH7g==
X-Forwarded-Encrypted: i=1; AL+hErGtP97+UeyduuUrtZbo3uuFvNqpkm9FvXj6i7n4bkFnwJ0XJrVrbHlIF4J+T43gep0WRQ2XzaI6vJ8zeJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uETGkuHk1hZ3Q0mfNOpiT+Zv7iVsgKoRw/rN4IUvZM8O2kgCSiL
	cW+H0HTcH0mG2MLv6Wz3xhFMgw7egDXhMX/f2JC2CI+K8/1aSkhKYnOk
X-Gm-Gg: AZFdTZc6yr8noWsZxHyU3NiXAtyG4IltNrrb06uwPhp8Y70fqPwS2IEixXqFycbaZWw
	eu1wqCuQUUCyRiUgBETGjanVSR1THL4TF1UPEyA+19u1x97GICY0JNmQnXWMEjXl5+j8VYklri5
	WPJe4yTRRu4bvDp/K0Yc/G857FEsuPD5h7QTvaoi1hJVEFQE023Yes4QUz+d6o/bYyhGIOyVSup
	ezZsGswkSX0HmLScP8/+/ZR67ApDkwaC6dskAqoSBtyvHHGptCyyk10S6nI5W5Bn7L+9/zQg8Lj
	Cv3/XcG/n7K/q1eLQN3ACVTYUgcv+8EUK9qnbIwo8MzHB6cHgbYXNFrpQJvSMuCJEDoivFaCCl4
	4RdQHN82dTd/bPo+o7qgbWztiTqCsQZCG+rfBeBpwXfFzqqgVGHUqGznTjYfaoe1iFMaPJpqFuv
	/VVuorInDE1RKt8ucUcsN2rV92JN/5MO+U7ImLCxWAZHW4YM1NjWi4CT0TH2MLoofSH0OQgxw8H
	k68DtWFBoUUPwHJLBX3dRA3/yFwg5lkc+kLd44w1Iqf9UfV0YSFR/OnIIbq5YF/NViD4qtKhAml
	5PaMavuPuUBrWb4BDqkgEV40xKY5Z0U118N/cGOFhXnnLVDaiSn2sjDYRP4=
X-Received: by 2002:a17:90b:4d81:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b5e06590c2mr10610119a91.18.1796659162476;
        Mon, 07 Dec 2026 07:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm23224040a91.0.2026.12.07.07.59.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 07:59:22 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Mon,  7 Dec 2026 23:59:16 +0800
Message-ID: <20261207155916.60538-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

In macb_tx_restart(), the hardware TBQP register holds the lower 32 bits
of the current TX descriptor's DMA address, not a byte offset from the
start of the ring. Dividing the raw TBQP register value directly by the
descriptor size shifts the derived slot index whenever
(lower_32_bits(txq->ring_dma) / desc_size) % tx_ring_size is non-zero --
for instance with 24-byte descriptors (64-bit DMA + PTP), where 512 * 24
= 12288 is not a power of two (at a low-32-bit ring base of 0x4000,
hardware slot 0 yields (0x4000 / 24) & 511 = 170), or on multi-queue
rings with per-queue descriptor-prefetch padding.

This constant offset breaks the head comparison in both directions: when
the shifted index happens to match head_idx while hardware is still
lagging, macb_tx_restart() can skip setting NCR.TSTART and leave queued
TX descriptors idle; conversely, when hardware has already caught up
with unreaped completions, the shifted index can cause a redundant
TSTART and spurious TXUBR interrupt.

Subtract lower_32_bits(txq->ring_dma) from the TBQP register value
before dividing by the descriptor size so tbqp reflects the actual
ring-relative descriptor index.

Found by code inspection while bringing up Phytium PE2204 GEM (64-bit
DMA + PTP, 24-byte descriptors). Compile-tested on arm64.

Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagging")
Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 5ad0e32e2b..3b3af01e00 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -2058,7 +2058,8 @@ static void macb_tx_restart(struct macb_queue *queue)
 	if (txq->head == txq->tail)
 		goto out_unlock;
 
-	tbqp = queue_readl(queue, TBQP) / macb_dma_desc_get_size(ctx->info);
+	tbqp = (queue_readl(queue, TBQP) - lower_32_bits(txq->ring_dma)) /
+	       macb_dma_desc_get_size(ctx->info);
 	tbqp = macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, tbqp));
 	head_idx = macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, txq->head));
 
-- 
2.54.0 (Apple Git-157)

