Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612485;
	b=dTvpydAEvqnq1GnILZKjEIgMYCBF2lmYIoGOiFl1KOfziZDkNIEyO73L0KLR7gQsAnfO
	 6xln8AuCceyY513AlbEtwv7MQ1KcPgQjBXCv6lKzBEiBegHCmCalLTJdmRaZFvAKtsq93
	 j94fqRcIWNON93P+RGWisIZEIqOdNaRhJKM07BHfjf2oaZT7rUaerKz0V3OmNE0zmw3R7
	 9kIcVxp2GPZZNFxQGROVBop6DUyJ4EvVjDRNfM/hfbp3WU4rymF95HD7wVoe/0KnPuCx0
	 iGxJfQekjAU3vbW5cQKwEFk3ES/1jBCcEG2pU7S8ReeQiosVlQc1NN/Stmq9KwxmQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVQAtXujW0SqTYtYi/FdIdfItTs1OySInjuwY2gnIw0=;
	b=qb9PG6qnhs069MCwiSvD9wKM2C5uByuDPIOtfVvv2vx0W9i6/xSFZJeAMBrC8T7Tp1Q8
	 JfRQbkqBYLHtJbUHYrN/eQqSehNf0bo5pBxu6echNo7Zg3iZRbd5ohnACEVKF5JjdQt6U
	 J65uRC/P1qFXBdit/HmQYBLwVSbwkyUwEIRPI4azX+pfvSz/GA3wr/7QhjzqXKouqaF5F
	 Lu2ck4U/aBuHSEy5qFGviGb2OKBCXqG+/mJ8HkCaRLB+Twx1o9uaZJzV8LpMZeRy+jTf0
	 U4tAuqs4YVR8RaWpJm/av+6ri9jco9j78iYCZXNjG4wmnbt54GMaP5sik3/m+AeEOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0XXekwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74C7606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0XXekwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CB51F000DD;
	Fri, 18 Dec 2026 16:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612485;
	bh=dVQAtXujW0SqTYtYi/FdIdfItTs1OySInjuwY2gnIw0=;
	h=From:To:Cc:Subject:Date;
	b=G0XXekwgKFePp9aA2uhiILiJ5pF8y2fhYBqvx1PDGUZOrsRumzLTjYvko052kRANT
	 KuyPA/ApoMB+O8wGT1Ycf3AQz3w8dh/56iCiVkDL63JgZTSqlNS+tAWsMrbM6UlFUx
	 BpUKCaP3Rww8c5soO4ZbJdyD3VXe1kL86PlH86sxnCV2Q1xG4m4m69xZi18O4aJf9P
	 rOiSCVvMAvEccU7FzjDrAee/cfH3ZaGiQN6C7sJDJRJhvBtqsYT/gbhsYJvEKGqxdA
	 GQERfhxMgT17/yVIMjWDh3FMTcaAbCYEbRQUfnBUXWa/si0lRLbq6fysykauHAQddg
	 laFumBecHpKzA==
From: Sasha Levin <sashal@kernel.org>
To: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] rapidio/tsi721_dma: call terminate_all callbacks without the channel lock
Date: Fri, 18 Dec 2026 11:48:02 -0500
Message-ID: <20261218164803.3544305-1-sashal@kernel.org>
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

tsi721_terminate_all() calls the callback of each aborted descriptor
with bdma_chan->lock held. The rio_mport_cdev callback,
dma_xfer_callback(), calls dma_async_is_tx_complete(), which ends up in
tsi721_tx_status() and takes the same lock again, so unbinding the
device while a transfer is outstanding deadlocks.

Collect the descriptors under the lock, run their callbacks after
dropping it, then put them back on the free list. Also clear active_tx
so a later call doesn't pick up the same descriptor again.

Found with slockdep.

Fixes: e680b672a2b4 ("rapidio/tsi721_dma: fix synchronization issues")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/rapidio/devices/tsi721_dma.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/rapidio/devices/tsi721_dma.c b/drivers/rapidio/devices/tsi721_dma.c
index 52749f1d2a11a..4bd14fd660eaf 100644
--- a/drivers/rapidio/devices/tsi721_dma.c
+++ b/drivers/rapidio/devices/tsi721_dma.c
@@ -894,7 +894,7 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 static int tsi721_terminate_all(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
-	struct tsi721_tx_desc *desc, *_d;
+	struct tsi721_tx_desc *desc;
 	LIST_HEAD(list);
 
 	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
@@ -921,10 +921,17 @@ static int tsi721_terminate_all(struct dma_chan *dchan)
 	if (bdma_chan->active_tx)
 		list_add(&bdma_chan->active_tx->desc_node, &list);
 	list_splice_init(&bdma_chan->queue, &list);
+	bdma_chan->active_tx = NULL;
 
-	list_for_each_entry_safe(desc, _d, &list, desc_node)
-		tsi721_dma_tx_err(bdma_chan, desc);
+	spin_unlock_bh(&bdma_chan->lock);
 
+	list_for_each_entry(desc, &list, desc_node) {
+		if (desc->txd.callback)
+			desc->txd.callback(desc->txd.callback_param);
+	}
+
+	spin_lock_bh(&bdma_chan->lock);
+	list_splice(&list, &bdma_chan->free_list);
 	spin_unlock_bh(&bdma_chan->lock);
 
 	return 0;
-- 
2.53.0

