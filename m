Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.38.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080640;
	b=Tzx4NivQjlttbPuze41jqLHECqIFR2FM3Q7qyVbLgg9rThndUtO9hsLsF2DEjD8Qdyke
	 4iQfc3qXFsYCWGV0m907VL8xuaYRZtcqs+JAPtDSjUcWrCtLNfCyVat5I48oIohsRMxWY
	 F7mj6XlktktA6iN6ZMAUZSFRepTpWBncIJOCVBh28J83XIuUk7TfrSpN58021pa1YLOxH
	 UGpLtPU8MigPum0gitU8B+qVEwEmwjWzdI+QSiof+1K8t6vUHCzehi+U+o5LvVjde7Awk
	 ydAgmUqZV5Swg47ZikCycfBwUubuapgoPV/fH3iJTnmV69WGYSd/kA3fYJQppGDU08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Avr8eKTu3j5mTnVWFgKmGakZ8gqFBKuKwjClbF66t4k=;
	b=F3Prx2A0hbnqHUGGKJqEk8ACrsgHMbKP1iTLpsAtDrooMEMGTysdst/6FpqUwSytGBcy
	 4vMVufe64JgOfgoT3K6NmEylD6ru8eVbDiwXVsBpSfePOnxwbl8AeMof1ACRy/8PauXd4
	 nlj+pdT+yw/w5jobpNuVdy2uw3uzl5JqGxTJnhipabz8qX6vcbo8rLepO9E/yN7VLOk8D
	 8OecXDondKWFicYh24JVMKja5C3IiRnj+GFpZndg5cXdN/8Soq2fR69rpRAEe1WyYeeOj
	 jyegbRMWYUk9foWJ2F6VTyVXoqL3VQN3+uJojIWzPBUUvYR82g7QKwNsZlfGGDU/0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=loljews.com;
	spf=pass smtp.mailfrom=loljews.com;
	dkim=pass header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=lLfC+mVE;
	arc=none smtp.remote-ip=54.38.221.178
Received: from mnc015mcc432.ss7-reroute.local (unknown [54.38.221.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC88606A329;
	Mon, 30 Nov 2026 23:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC88606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=loljews.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loljews.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=lLfC+mVE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=loljews.com; s=mail;
	t=1796080627; bh=Avr8eKTu3j5mTnVWFgKmGakZ8gqFBKuKwjClbF66t4k=;
	h=From:To:Cc:Subject:Date;
	b=lLfC+mVEJkP0EIPENS/KNiPeCY6DXt+mhEYwb6VYY039YRK4l4rWNjyuimRZ9NZ3v
	 b91u6OZ0mbsoAYqQbKSJMnfdxKBy/5ZUcNfJy9t//61zvFaoz2xvmGnFviJyd+m1aE
	 FOYr7QpHQu6e/i3PQoKOxjdE/R6vptJZvFWSyBF/t5KofiObP0Nf6/o5C9PX1Mombu
	 GbcF4aJvLADsCGXiQzfCcILy1eyS0GbQCma/vymqZIUousSl1/9jbJkGtq+XLt7VCv
	 QAcwH0w92nvpbfFUTfLb8hihT2sEAkEx8hcP1pP9MvHvi7G+ittrz7ZVIgSDPA4V+N
	 l8nS6GaGmfG1A==
Received: from loljews.com (localhost [127.0.0.1])
	by postfix (Postfix) with ESMTP id C74DD27A3214;
	Tue, 01 Dec 2026 01:17:07 +0200 (EET)
From: Sandeep Haemoon <sandeeph@loljews.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Golle <daniel@makrotopia.org>, Eugene Markus <eugene@fiftyone-percent.net>, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
Date: Tue, 01 Dec 2026 01:16:10 +0200
Message-Id: <patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

mtk_poll_rx() keeps one dma_addr_t across the whole poll loop and only
refreshes it when a replacement buffer was mapped for the descriptor
being processed.  The paths that jump straight to release_desc (no
netdev for the source port, MTK_RESETTING set, or a refill allocation
failure) re-arm the descriptor with the buffer it still holds.  The
address written back must therefore come from the descriptor's own
rxd2, and the release path relies on dma_addr being DMA_MAPPING_ERROR
to select those bits.

The declaration was moved to function scope and initialised to
DMA_MAPPING_ERROR by commit e10a35abb3da ("net: ethernet: mtk_eth_soc:
fix uninitialized variable"), which also added the first check for
that sentinel on the release path.  The check was later replaced with
the FIELD_GET(rxd2) fallback below by commit 6e0490fc36cd ("net:
ethernet: mtk_eth_soc: fix SER panic with 4GB+ RAM").  Because the
sentinel is
only still true before the first successful mapping in a poll, that
fallback has only ever been taken before that point.  From the
second iteration on, the previous descriptor's high address bits are
combined with the current descriptor's low bits in rxd1.  With
MTK_36BIT_DMA and DRAM above 4 GiB the hardware then DMAs the next
frame into kernel memory the driver does not own, silently corrupting
it, and the driver passes the stale contents of the untouched buffer up
the stack.  mtk_rx_clean() unmaps the same mismatched address during a
SER, which is the panic that commit was fixing.

Eugene Markus reports that on an MT7988 board with 8 GiB of RAM,
misdirected frames corrupted page-cache and page-table pages.

Reset dma_addr to DMA_MAPPING_ERROR at the start of every iteration,
so a descriptor that is released without a new mapping keeps its own
address bits.

This change depends on the FIELD_GET(rxd2) fallback, so that commit or
its stable backport has to be present: on a tree without it the
release path would clear the high bits instead of preserving them.

Fixes: 2d75891ebc09 ("net: ethernet: mtk_eth_soc: support 36-bit DMA addressing on MT7988")
Cc: stable@vger.kernel.org
Reported-by: Eugene Markus <eugene@fiftyone-percent.net>
Link: https://lore.kernel.org/all/17e86b6f-25af-43fc-b0ca-a0eb982e6cf4@fiftyone-percent.net/
Tested-by: Eugene Markus <eugene@fiftyone-percent.net>
Signed-off-by: Sandeep Haemoon <sandeeph@loljews.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..6c8b039fad 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2210,7 +2210,7 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 	u8 *data, *new_data;
 	struct mtk_rx_dma_v2 *rxd, trxd;
 	int done = 0, bytes = 0;
-	dma_addr_t dma_addr = DMA_MAPPING_ERROR;
+	dma_addr_t dma_addr;
 	int ppe_idx = 0;
 
 	while (done < budget) {
@@ -2219,6 +2219,12 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 		u32 hash, reason;
 		int mac = 0;
 
+		/* The release paths below hand the descriptor back with the
+		 * buffer it still holds, so only overwrite its address when
+		 * a new buffer was actually mapped for it.
+		 */
+		dma_addr = DMA_MAPPING_ERROR;
+
 		ring = mtk_get_rx_ring(eth);
 		if (unlikely(!ring))
 			goto rx_done;

base-commit: 76fca30e8d34eb151fcf4f363b51c21b7e8c4709
-- 
2.53.0

