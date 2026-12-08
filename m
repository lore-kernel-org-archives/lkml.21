Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745846;
	b=fkUYsVwp6XniVE47ZyO8jSeTryLp8kpcO4IlIZ1lnGj2VyMlivXYVZ2OgyoaOBqqZvL7
	 Saizdrfehw90kMZHxkML7ZA0gujtfl5jgalUDYyLVSn/zx/mCLfnxOP60h/o+Y3EVRdfP
	 iOVmBPTIuazDPeLDw2dOZRv5Y0BJJTguUsYcfIxqO85o9gZAk1E2rWo5VIDlCsvyREs/o
	 29ee9sutweMpoUWKSNhFNbB9Rp84N12sWVXl/AbfJYD1P6KHPXRLWLqGjegqi9Qkr6t+B
	 hH/ptn0wo4FoIJmPuGMuJgziDDw8x6aRoY7ZvEN2IFgG6UtF2vr8yzL6Oru6W4TsNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
	b=0zUM3dVOhnAP+jxwIUbBpHEoPTMw4wJ2luraP+Q6DNmhtEf8ehEhmxmJPikIL/OBddUs
	 foj2sbSEBgZxtUzPzXM1JmpR0IVMzpR+gov7hoSbYdrPQ2Nw6F265mrz3aaLxRU5u9yQO
	 w8hxS2dTeYY1PN6zhJXFEvzV3IEP5jALfgpl7hbJWBoNWQejSfgX2hlWH+o87mJlUKYSS
	 Qt0ttEK7tyl43IM/H8x26j2l4I+1ln/DObDEBabbKNCZ5En4BnqyJUz5l3F4vn7nNyGqg
	 t8gM3dNHmV0Lnr00MvDKLFl5k+ECvFKfikmpoRhwMaEW8zCM6Hpx7t7I1Qwwq8PQXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPQBYRT+;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A287A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A287A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPQBYRT+
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso3365ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745845; x=1797350645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
        b=ZPQBYRT+cwt89bfmuHV1CNeXMu5UpjZU2OgkcAKthlNA/Wy5eR2S/9sjxrWeihR/4o
         MU1i3ERy+oPhY5b7Xk2EY+ueaNGwYD1cpKSEkEObsTQSf0YPyEi0JR+VMeFgZTm+0dY0
         cCrqKMFrApjNFMtN3HHgnP8fKOJmcgRq2A03WTvHPLzM04yIcppQbTgF/pMqpA/XuuaY
         7+YKg09b1gmR+G3gETrZR5J9TPBEY7wy+zIsTP4jxo8GF+QfEYmBv0g8/H2sDM55FjhN
         gxngNhT/lXu1Q37hK4A3sXqpeYTzbNENjdqZfMwKxRDLlwoorPjbjNHBcuhxSibeAzGy
         tXpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745845; x=1797350645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
        b=FaI8RRviQtzgilOwDOKqEj9SNZXqXeBf67+4EQN7abv0sRL4zb8RR8bJdC9IVovBxA
         Y4JZlFa3MoDBb1jSdaJpfxTwWEBiE8PxFKzr1/+95dUJuNOd8bWUQ+Gu1sMfAEWIh5x+
         CmF8c4xMikqKABPNNW/KdYkdDxTF74Sbz2Hj9v5cii8IPR8QcYK10IyUJJ7Brx9H+wtM
         hUqKn381hSMRQrhUPZ2L1Q/Tps4ODvWkTCEvRPHGKR4LyOPkIR4+SiW567Qt+OrO5NR0
         0trvMY2SGjGY6+zQqrV8xhGjamg5VoLTEfJ95COPDmIm5jyxkOjP+1w0intI0mGtVPGU
         Rx6Q==
X-Forwarded-Encrypted: i=1; AL+hErH4qECCwXjJlyrwNgTqdSqVmWbJGGuw5jH4S+pF7z6BDzrks+fhiZIgNQh+XInTJuUmquKemCGsHHn0YAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6rb9WBtr09dFoSjJ/VK+yy9ve0nvFvfKkn7sYbfKS0EqY/ZIS
	8hsWo2QMlFbLAmMLO4DLJ1EtoX0fwQNVRDI/lwxwQ3EH1Qq0IVRXAXFA
X-Gm-Gg: AZFdTZe3Vq/sJwGvJkSsGJOn1dSQrM7yY7yRpBw1vaeJ/s5IwncB0NagNic9HnAHvuv
	kgXy52USHD+i0PZynX7yzSoLvskOgeb/UgZhId3DjNJjIAAeLr4GZuPtcLqDPPUR9oYKM84KI6a
	hK0VZEah418QrMQB85taGZ7o62RNCfKOlDzemdArGxpAc4hmbSGUzRGzYhdsIYGnKAn1jUB6GnK
	rfPHx4C5MiEIGhYJSTBcG3D4TBjJ/0m/yaUjrLsnNRNIopidpMA/UvQVeX3AxoIx0U7IwCnzN76
	yQJfKHUT10PmHScCtj20GTQQCt9eMheeXLIQo0wh6QNR2bGnXfxY4TkcO7+oQ4Z/caS1xR67kkI
	nitGDo6dRXbRYlTOxUPjEvp3Oop+95JHcTASAPDhxErj+0CErZJ+9XqSJa10QtHnWqIoT9w6IQG
	ASwfX1Pw0WPeE3zcC2P50lVknfFQsX8U3LVwDzUXAJOjNeeX2IRwwcbW6ZQGArmJT7jiAApVUyV
	gUBJvKPWJ5ro9bB/Bu2s9LVswmGQe2gWJA9sbKAQ98x79599mGvLW+gO24Aw0k3aUYK6hI+Pb+Z
	wSLf4sP8hUrxZz6irBsKtMMTHka9SJRZHbyu0g==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f1b9ffe9ebmr138854485ad.3.1796745844911;
        Tue, 08 Dec 2026 08:04:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3bdbc4a8esm37056085ad.28.2026.12.08.08.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:04:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Wed,  9 Dec 2026 00:03:57 +0800
Message-ID: <20261208160357.61923-1-idleassetsd@gmail.com>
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

In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
descriptor DMA address, not a ring offset. Dividing it directly by the
descriptor size gives the wrong index unless the ring base is aligned
to the ring byte size.

For example, with ring_dma = 0x4000, slot = 8, desc_size = 24, and
tx_ring_size = 512:
  queue_readl(queue, TBQP) = 0x4000 + 8 * 24 = 0x40c0
  tbqp = 0x40c0 / 24 = 690
  macb_tx_ring_wrap(ctx, 690) = 178 (expected 8)

Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.

Found by code inspection while bringing up Phytium PE2204 GEM (not hit
on hardware). Compile-tested on arm64.

Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagging")
Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
Changes in v2:
- Shorten and simplify the commit message, add a concrete value example,
  and note that the issue was not hit on hardware.
- Link to v1: https://lore.kernel.org/netdev/20261207155916.60538-1-idleassetsd@gmail.com/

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

