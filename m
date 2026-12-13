Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169735;
	b=1r2xg12R442GZ7DzdyEYTSxnxp31kUBh3RzrjH2WK5CQbna8UOjwHn3LaFUIDUwVfi4P
	 BI+cTXiDAAu4NpDbv9h/IT4dd1cGMIYQZVEQi0/CmGujpYdk0qHj/UR6kJaYmuOKwj9nA
	 3/20bATUTN/gVbun4Anbyme7mUaSeyxKqFi4VkphNNIdFvJTtuxTzqIf490czhIoX82fz
	 aqT6PZSErlPBSkO0qYoh2P0i5PMgXE7RWwE3eMfGpLLmYuc5HOyO+2xn+WWLzQu6LxtoS
	 BtViU34S1iGJc0UvTe0SLI/NNbCQJelZgC8mprxrfcRRY9eWr8oPVDtOHbWRwaDJdHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=;
	b=fBqu1/N04m4iLiB0vd6h2mvL9N+x96Vf1wC1IcwLm+Fz1WTV4Lw7rhkZjIR1dIDnKHlY
	 u1yPjEGcx0RX6MWJhaN8Vq1B6iIvHMXbUCmpX9YXXki71zem7vGFT5Qd9HSC8+vhIMAeQ
	 smMjXtPOEFgbFt8h/pL5cs0Py982r7SjfyRBe67TKp/V+wjuU9tbkLOeHUkXdLdS/u7xa
	 V7nWmy8/mLPIqAWYuWCOaDYTr0mx0GOPPB4svy3ZX+OzYQ2lbqq5AAFkODHtkEO2nus4f
	 xByTLGKS6Te4+f7THZof2+dHRKaJehVgvDulJq0wNvVo92J0SneOeILFfCcGCH6ODRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS1aFtDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB92606A33B;
	Sun, 13 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS1aFtDx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169735;
	b=y21D9QnUoZaQvhByAsYAXKl2OOtt3lOsWmZ4kxMtkOeninNIMr7xeZ/c4+g1Bt/URAX4
	 DQUxUMQR24vVn0XWBF5f3GqF35D/hL0YD/iBvaCvv2YZ7v5kBTeKoltaOKpIP/zPdhfpp
	 flcpDBC4TKvGncA1PKMjAUjZfbI/VHczQxupYA+ZGJxr757UEGktg1z4M6mt7yyfP0U33
	 8hgpz6KPc9orB3YzVwREpRPl+xRPFn3vmBw6hHskhNtFlQ6+9Idi3Boch1GUN8PfYAoga
	 +X9FBXkSYO1v8YSPFn/q3Xz6/PbiiF8snTHNm2Bm5EPOeJX8Vr+HXfwwUUIFvS2BBkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=;
	b=2YArCPQ9QUJd0obYN9DlqtpPq7HCyq8NPqkmclMb4jgeMdI0PXIMX5RdS6Qr9TfpJMS+
	 9ETUDsFdsnfl61Azpx1fA82ly3RB4xbk/e083DHZtD5jAhmI5zLmrgkSqFFVizu/74S6W
	 N/mMPiiQXIehbUufTOt5xTLGQ7Xe48BmdKhnUTO829xlZp/6/2cU1BRPMos8hxIwb9/tE
	 46CKIeTdMl9iqCtYSHjaSabvpkFPEmc9o/nX64ebXqoTaNK3Rf+5QYiKRbv2SQ4uNO/9S
	 7fhMImZfeZfC6NiccxDtNtbjFZw8YIF0fMLs5mC52xeknmYHfsXq5ZJLpSKfHUAGJUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AABD81F01565;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169734;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XS1aFtDxhgoXWXcbf24W/S9ZPMMXXo1r9TkbLx4d3k0mnQ/U1RCSF6oT/Jmz8VJm9
	 F5AP4ZNQ3eIth2ClaIC+ae/6WE7xmb3kz/IiGSA+WSCtAkiYa/zeRaZDOITit1syIO
	 X5Vy1f44BaPnHUGpt3UgmXY/8mqFJ8n8HXXphPHgXfAxOHwazcXgrZdBM+jDVWtWII
	 ke3CuWyRalUwNt5nVTBeroSGm627E066K+XIeotSBfesm6zVSVVZO8pPdtPfONBHON
	 kez4eUfB1UgTovThDOAe52Z2la/ymB2uSPrYuthIS404IQjHFgVv6sMNowg/M4oesw
	 qZBwOB44Lq7Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B3AA534DF;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:54 -0500
Subject: [PATCH wireless 3/6] wifi: mt76: usb: do not go past an RX URB
 that was not submitted
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-disp-dc649372-v1-3-3dd14fffb92b@proton.me>
References: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
In-Reply-To: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Peter Chiu <chui-hao.chiu@mediatek.com>, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org, 
 linux-wireless@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=4808;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=q7uvEVCreiIaXVFr3jhdBtg7oUqES50tYuSyCb9VqIY=;
 b=cL+sSVjwPPPwL+H1aIjOz5SjPXHrHCrhkq+h0ODyy8LLyfk10zFtT8SA+l9miVoed0ce461H1
 QA9zMvc6jGrBUWOd6+bhBT1/7bA2aIZac8IGCUtgMd6WDc1DpwH7GvX
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt76u_process_rx_queue() ignores the result of mt76u_submit_rx_buf().
When usb_submit_urb() refuses the URB, for example because the host
controller has no memory for it, the URB is off the queue and not in
flight. The next completion that reaches its slot triggers the warning
"rx urb mismatch", and that URB and every later one are dropped. RX is
dead until mt76u_resume_rx() runs, on a chip reset or a resume.

Put the URB back at the tail of the queue and stop, so the URBs behind
it are not submitted before it. Log the error, unless mt76u_stop_rx()
poisoned the URB or the device is gone. A later completion tries that
submit first. The URB is marked as holding no data, and a URB with no
data is not parsed. That also skips a zero-length transfer, which the
drivers with MT_DRV_RX_DMA_HDR parsed from what the buffer held before.

Fixes: b40b15e1521f ("mt76: add usb support to mt76 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, with a hook that returns an error
in place of usb_submit_urb() for chosen RX URBs, and once with failslab
on the host controller's own allocation in dummy_urb_enqueue().

Before (1/6 and 2/6 applied), one refused submit: 127 URBs in flight,
"rx urb mismatch" once after 127 more completions, 128 frames delivered
and then none, the next MCU command times out and the chip is reset.

After, one refused submit: one "rx urb submit failed: -12" line, the
URB goes out at the next completion, 600 of 600 frames delivered, 128
URBs in flight afterwards, no "rx urb mismatch", no reset. The same
with 50 refused submits in a row (ten log lines, then the ratelimit),
with scatter-gather (300 two-buffer frames, each with its full length)
and on the MCU queue. The failslab refusal was run with 1/6 and 2/6
(the dead queue above) and with 1/6 to 4/6 (one log line, 600 of 600
delivered, no reset).

After, every submit refused: 128 URBs waiting, none in flight, no
"rx urb mismatch". If the error lasts until every other URB of the
queue has completed, nothing runs the queue again and RX stops until
mt76u_resume_rx(). Before this patch, a single refused submit did
that. 4/6 is for that case.

With the check for "no data" taken out, the refused URB is parsed a
second time: 301 frames handed up for 300 sent. With only the mark
taken out, the same happens, but only because the hook does not call
usb_submit_urb(), which clears actual_length itself before a host
controller can refuse. The mark is for the error returns in
usb_submit_urb() that come before that point.

-EPERM and -ENODEV put the URB back the same way and print nothing.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 34 ++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 670f525be5f2..7dda45ed5cbc 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -580,6 +580,9 @@ mt76u_process_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
 	if (!test_bit(MT76_STATE_INITIALIZED, &dev->phy.state))
 		return;
 
+	if (!urb->actual_length)
+		return;
+
 	len = mt76u_get_rx_entry_len(dev, data, urb->actual_length);
 	if (len < 0)
 		return;
@@ -672,10 +675,33 @@ mt76u_submit_rx_buf(struct mt76_dev *dev, enum mt76_rxq_id qid,
 	return usb_submit_urb(urb, GFP_ATOMIC);
 }
 
+/* q->head waits for a URB that was not submitted, so it has to go out before
+ * the ones behind it. Put it back at the tail with nothing left to parse; the
+ * next completion runs the queue again.
+ */
+static void
+mt76u_requeue_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
+		       struct urb *urb, int err)
+{
+	unsigned long flags;
+
+	/* -EPERM: poisoned by mt76u_stop_rx(); -ENODEV: the device is gone */
+	if (err != -EPERM && err != -ENODEV)
+		dev_err_ratelimited(dev->dev, "rx urb submit failed: %d\n",
+				    err);
+
+	urb->actual_length = 0;
+
+	spin_lock_irqsave(&q->lock, flags);
+	q->tail = (q->tail + q->ndesc - 1) % q->ndesc;
+	q->queued++;
+	spin_unlock_irqrestore(&q->lock, flags);
+}
+
 static void
 mt76u_process_rx_queue(struct mt76_dev *dev, struct mt76_queue *q)
 {
-	int qid = q - &dev->q_rx[MT_RXQ_MAIN];
+	int err, qid = q - &dev->q_rx[MT_RXQ_MAIN];
 	struct urb *urb;
 
 	while (true) {
@@ -684,7 +710,11 @@ mt76u_process_rx_queue(struct mt76_dev *dev, struct mt76_queue *q)
 			break;
 
 		mt76u_process_rx_entry(dev, q, urb);
-		mt76u_submit_rx_buf(dev, qid, urb);
+		err = mt76u_submit_rx_buf(dev, qid, urb);
+		if (err) {
+			mt76u_requeue_rx_entry(dev, q, urb, err);
+			break;
+		}
 	}
 }
 

-- 
2.56.1


