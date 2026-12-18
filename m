Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612486;
	b=HBRgdFZpiWoVTpUM8n1zqG7hRBDfkuGOX03xLxU82Iu1fkDzDpee/MtQ45zuiRWUNwqK
	 hSwxp7IoGzO2+dyJEkgMNonXTlp3kbHoAJRhxEKZ5mMQpefl/YohHFljDEXMUsZXMzzKb
	 tT/3cIGA04e8HytJ4E8hGW/1LSgWZsW0OBsWrI9afVMo5/2/KX+irfQYroMMQYg5TN6jt
	 ohH5rfd8ycpDmLc4D7hSbYRDXORfLRCdEO0wHwgijbFalwX81TlzMAUboU8SkmcvZYbHv
	 fWBIH43YdyIRCHxSZipVS6rYjs31l1CStXJIxxxsogH7whLUr3q5kqhMqyBekCSDH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5rjji9+1mBtS01lP//td7qPzEHd+Y3/K3Pk3fBMB3e4=;
	b=micqOHkIzgeEYJK1vyAfGbd/HPxCwtB3Qk/pSZyMZBzLH28ZIymN6apihzwBPzEkfTTw
	 F60o4hYcpzobQcRFcEiy4pXi8wG5vW3ZskJdsuZHoI8DMjKP2NSyDS6LqG9cmbrxvgcbk
	 k4OUdpIG4NVBgwWX7oS8Fv0ghgDjBAAPytfmy/8ZUzwtIm0ctq/m7yOegg58spU8uqJTV
	 C36Jaabr+td0Q31rGzXCIqdpLDl5Z/O0jJngBX33HeIehykdPASzZc8i9om5aSynSKH6q
	 0Y5q5NABGQKChI1um7HtGWmqXBQpxtUAdESYjOm0WSzg2LyKqX3K2kjvTrk/g0TqTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoShkgvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739E2606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoShkgvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6B81F000DB;
	Fri, 18 Dec 2026 16:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612486;
	bh=5rjji9+1mBtS01lP//td7qPzEHd+Y3/K3Pk3fBMB3e4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eoShkgvUhaJviXiWam4Cfvn0HHbS7/0VhIYLH5wFvox/Ddvqdp3HeTO/VqWARcn0W
	 vEibinSP6UKFwJt/AnJTIWuGLXyNyzpAcppWKv83Dm26TWKiRUVgYNSaRhpKcuUfJ3
	 oooLgBp6M665sHsFHlERAej/J45PcOv0x/tQLXczVsuHggRWgNAwM9fhynWrmUrZb4
	 3/VRS9HvjzCOycIkT5/aLafpFQCLC8RLt+6slgV+zv/clHuPKfFH+4M85yAPBmiFX7
	 AeaMZfvWf+ROKUl832QNyoqd8RUiTKrtl0mtxv9P9z8EIW8xrTnUiBTXCvsRgPxQZa
	 wJ0DDuR8C4few==
From: Sasha Levin <sashal@kernel.org>
To: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] rapidio/tsi721_dma: reject oversized SG entries in prep
Date: Fri, 18 Dec 2026 11:48:03 -0500
Message-ID: <20261218164803.3544305-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164803.3544305-1-sashal@kernel.org>
References: <20261218164803.3544305-1-sashal@kernel.org>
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

tsi721_submit_sg() fails a descriptor with an SG entry larger than
TSI721_BDMA_MAX_BCOUNT, and tsi721_advance_work() then calls
tsi721_dma_tx_err() with bdma_chan->lock held. That runs the client
callback, and rio_mport_cdev's dma_xfer_callback() takes the same lock
again in tsi721_tx_status(). A RIO_TRANSFER on a buffer that maps to a
single entry over 64 MiB, such as one in a 1 GiB huge page, deadlocks
this way in tsi721_tx_submit().

Check the entry sizes in tsi721_prep_rio_sg() too, so such a transfer
fails with -EINVAL before it is submitted.

Found with slockdep.

Fixes: e680b672a2b4 ("rapidio/tsi721_dma: fix synchronization issues")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/rapidio/devices/tsi721_dma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/rapidio/devices/tsi721_dma.c b/drivers/rapidio/devices/tsi721_dma.c
index 4bd14fd660eaf..c6c787b00ffba 100644
--- a/drivers/rapidio/devices/tsi721_dma.c
+++ b/drivers/rapidio/devices/tsi721_dma.c
@@ -832,6 +832,8 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 	struct rio_dma_ext *rext = tinfo;
 	enum dma_rtype rtype;
 	struct dma_async_tx_descriptor *txd = NULL;
+	struct scatterlist *sg;
+	unsigned int i;
 
 	if (!sgl || !sg_len) {
 		tsi_err(&dchan->dev->device, "DMAC%d No SG list",
@@ -839,6 +841,15 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 		return ERR_PTR(-EINVAL);
 	}
 
+	for_each_sg(sgl, sg, sg_len, i) {
+		if (sg_dma_len(sg) > TSI721_BDMA_MAX_BCOUNT) {
+			tsi_err(&dchan->dev->device,
+				"DMAC%d SG entry %d is too large",
+				bdma_chan->id, i);
+			return ERR_PTR(-EINVAL);
+		}
+	}
+
 	tsi_debug(DMA, &dchan->dev->device, "DMAC%d %s", bdma_chan->id,
 		  (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
-- 
2.53.0

