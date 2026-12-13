Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169736;
	b=bkojpi4gZ+7HTHvhbYD7nQnk7mGW5wXmRIpQXtkACsZbVqxOIUX4Ev9+ImNZgVoAwidY
	 85IBArf64B0b0qVW4fWHI4eFx9x9R9x+rZSMN/MvVTyUGXa9tr8AAUzoRjKVkWmH0AC9L
	 ynLK7P3ghEP9uEOEoXgBCxBoxLI0I5VRsJ6BvUmEQZMVa+2JR0YNfKl/yRBWD6M30LklK
	 9WuEPCKiF6YviKufO9tvATcyhGByk/cFGWLtw2jmkxEbcE6Sd8owMRCO0kgMZU20BDOjs
	 uRzx7E8QlCf3zfG8SJvnmqsIVEPtowVa2XaDSBs0sdIETXvYiIkvAGO7zwc+JuLnqDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169736;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=smgvsZesGFhSLwHQx/qnbkWxhMDP91ykp5yXSALN2No=;
	b=en5L7BqCzmfSBsrFBWrdVntgz1BLCf8zPk/jAEskZuwHNMF1Qsb+ad3FPhH8p6HxkEJn
	 JE3ti8Z7tQblbSRlzFvbxQvla6HHZHF5LpExUzhLOGC3bi2eyXB1tLjXDve6Hixiqvaht
	 LizbrvW1TwYGl6v/zpxaPmNdYmxHxz2UAObhrf+2qGdNOgpSbdMZI2wnqZD+5x/WM3DTD
	 oURMQgDG+1emhuhT47GKpbc63+KKJdw4Y1z1XUdi8y/Y9ByrnAamTTQ82sG0T1KrPHOuW
	 5TjN2cGLp8yUbjsp6eJ/+/XXeQCZu2lHl/vbr6vgSbOOt6RwxBd/B2Gc165U9MB1AEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATLDjpfG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D62606A68E;
	Sun, 13 Dec 2026 13:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATLDjpfG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169736;
	b=2AKC2bF69zihlnhDioT194sLJLtuBc8Le4Su6wdKrfE8W7g/iRhTbWaizM2E4DbvWz3z
	 UeQvrUb433GAPNfx3i36o7f/m/2ERZYo7T1BRZk94pQ9f+U0tO+O4QFrHvFkBiDodKCNA
	 O8n3zMvNHvZiJ3kFE2d123483Qo8UpGfb66FUilFPxOvX16XMotKviuOLTLsH+pMh55v0
	 jw0FXqSOfDYeccq128GYuD6wGdFzpwOmZHvFTbdpSX02KAVEPPw9jBdndKX6NFC/3Hom6
	 MMf5BW9aH4FZI+jPCMrnVkCDwT0kAzZjIpVF8tDy9/Tg7LUdFvAOUzU8mkdtQ4wwHEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169736;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=smgvsZesGFhSLwHQx/qnbkWxhMDP91ykp5yXSALN2No=;
	b=VIO3XZJE7P8vbuMBZuUeha1KRX1jdH93uD1BzSD/p0dwgXoBd+/CRE63/2h5VIjRI0uj
	 N24lcG/vZrtdLf+Pzj3SuqanSphc0pan7e2f0mu4WcACqgcPx7jhsBU/RPIrg774ATdlM
	 pl8g8Yv3AMKChIiQLFJ6V171CUTnvJilertN3A9vaXbyNGdEL8mo3S4TzmeLl118c+STD
	 ZTI0B07/zYUx5UiL4JFFm57nlnD/QRgtZvH+hYxWarsVM/JxUin6jIn3qKb4Tlgyxwa77
	 pFAqQy6MuLJM2iDqXe/djDvMRAzsqVlGgc4iStbBPYQ7iXhjkND/2L+dkX+ioB+3WlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDBDC1F01567;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169736;
	bh=smgvsZesGFhSLwHQx/qnbkWxhMDP91ykp5yXSALN2No=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ATLDjpfGmxIIQXbUQYLjBT3dFWjQC6BB9mDHH9kkBi1wIdLGfCGloSUZ0rcEizvx2
	 nMyUoXkgX3N/9236HApSZta9pUYW1K+7SqkxZreKrF2rXaBqeuKpcHntDgq+wMvtBI
	 CKKDYUBfcfsszberyJVwNKHy/AgyYsWAyiOglDK2IOD1KNDn0KU7wbCJuhFihvpbEO
	 hPvxXig9EOMO4nsH3uIYgsg9ts4SXRQrA8dKtGfz8W0yEZNPKj57RhDkofLckIEfVf
	 OrbNf0dm13gjVn/ihYT1KrrkOl39VTxFh+sToDzd2uGTEDeg87iR58QDM2kSlWrE/n
	 a6XT2+ARGxxyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D163534E3;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:55 -0500
Subject: [PATCH wireless 4/6] wifi: mt76: usb: retry a refused RX submit
 from a timer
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
Message-Id: <20261213-b4-disp-dc649372-v1-4-3dd14fffb92b@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=5669;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=jh/auE67zyNIRtG60uFf3CvD1AifxNeZo5Yzxiv1W0Y=;
 b=mMwJ9Tuoc5pQ73QGNza1UoSWaWOd9BH1dRiBusCaRd3Kq8+akObWMh6snAqy++NBJ+zFaUKPj
 WyMaJK7lAWDDObiOXLZZz3xpbo01Zxrij3Q1AWMZGMDZVNn8Xwz4ZFb
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

An RX URB that usb_submit_urb() refused waits at the tail of its queue
for the next completion, and so do the completed URBs behind it. On a
quiet link that can be long. On a busy one the error may outlast the
URBs in flight: there is then no next completion, and RX stops until
mt76u_resume_rx() runs, on a chip reset or a resume. A queue has 128
URBs with one frame each: at 20000 frames per second the other 127 have
all completed after about 6 ms.

After -ENOMEM or -EAGAIN, which can go away, arm a timer for the next
tick to run the RX queues again. mt76u_stop_rx() shuts the timer down
before waiting for the poll, so a poll that is still running cannot
arm it again, and mt76u_resume_rx() sets it up again.

Fixes: b40b15e1521f ("mt76: add usb support to mt76 layer")
Cc: stable@vger.kernel.org # 7.3.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, HZ=1000.

One submit refused with -ENOMEM and no traffic after it: with 1/6 to
3/6, the URB is still waiting 200 ms later (127 in flight); with this
patch, it is in flight again (128). Five -EAGAIN in a row: five
retries, 128 in flight 200 ms later. On the MCU queue the timer wakes
the rx worker, with the same result. 300 submits refused during 300
frames: with 1/6 to 3/6, RX stops and the chip is reset; with this
patch, 300 of 300 are delivered and there is no reset. -EPERM and
-ENODEV arm nothing.

Stop and resume while the error lasts: after mt76u_stop_rx() returns,
the queue is not run again (the count of refused submits is the same
300 ms later), and after mt76u_resume_rx() the timer works again. With
the timer_shutdown_sync() taken out, the count keeps rising after the
stop. With the timer_setup() in mt76u_resume_rx() taken out, the timer
is dead after the first stop. An unbind while every submit is refused
returns at once.

An error that does not go away, held for 10 s: 4866 retries (about one
every two ticks), 21 "rx urb submit failed: -11" lines and 2 "callbacks
suppressed" lines, 20 ms of CPU for the NAPI thread (0.20%), no stall
warning, mt76u_stop_rx() in that state takes 20 ms, and when the error
ends, every frame the device had sent is delivered. So the patch adds
no backoff.

The stable tag names 7.3.x because the timer schedules the USB NAPI,
which is new in v7.3 (5323d3e50c20). Before that the rx worker runs
both queues and usb.c has no NAPI to schedule.
---
 drivers/net/wireless/mediatek/mt76/mt76.h |  1 +
 drivers/net/wireless/mediatek/mt76/usb.c  | 26 +++++++++++++++++++++++---
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 9e851dea71d9..9e7a1a583c91 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -668,6 +668,7 @@ struct mt76_usb {
 
 	struct mt76_worker status_worker;
 	struct mt76_worker rx_worker;
+	struct timer_list rx_retry;
 
 	struct work_struct stat_work;
 
diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 7dda45ed5cbc..007e804c8292 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -675,9 +675,19 @@ mt76u_submit_rx_buf(struct mt76_dev *dev, enum mt76_rxq_id qid,
 	return usb_submit_urb(urb, GFP_ATOMIC);
 }
 
+static void mt76u_rx_retry(struct timer_list *t)
+{
+	struct mt76_usb *usb = timer_container_of(usb, t, rx_retry);
+	struct mt76_dev *dev = container_of(usb, struct mt76_dev, usb);
+
+	napi_schedule(&dev->napi[MT_RXQ_MAIN]);
+	mt76_worker_schedule(&usb->rx_worker);
+}
+
 /* q->head waits for a URB that was not submitted, so it has to go out before
  * the ones behind it. Put it back at the tail with nothing left to parse; the
- * next completion runs the queue again.
+ * next completion runs the queue again, or the timer when the error is one
+ * that can go away.
  */
 static void
 mt76u_requeue_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
@@ -696,6 +706,9 @@ mt76u_requeue_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
 	q->tail = (q->tail + q->ndesc - 1) % q->ndesc;
 	q->queued++;
 	spin_unlock_irqrestore(&q->lock, flags);
+
+	if (err == -ENOMEM || err == -EAGAIN)
+		mod_timer(&dev->usb.rx_retry, jiffies + 1);
 }
 
 static void
@@ -846,9 +859,12 @@ void mt76u_stop_rx(struct mt76_dev *dev)
 	}
 
 	/* The MAIN queue napi stays enabled for the device lifetime. The URBs
-	 * are now poisoned, so mt76u_complete_rx() can no longer reschedule it;
-	 * just drain any in-flight poll before the caller frees or resets.
+	 * are now poisoned, so mt76u_complete_rx() can no longer reschedule it,
+	 * and after the shutdown the retry timer cannot either, nor can a poll
+	 * arm the timer again; just drain any in-flight poll before the caller
+	 * frees or resets.
 	 */
+	timer_shutdown_sync(&dev->usb.rx_retry);
 	if (dev->napi_dev)
 		napi_synchronize(&dev->napi[MT_RXQ_MAIN]);
 }
@@ -858,6 +874,9 @@ int mt76u_resume_rx(struct mt76_dev *dev)
 {
 	int i;
 
+	/* mt76u_stop_rx() shut the timer down */
+	timer_setup(&dev->usb.rx_retry, mt76u_rx_retry, 0);
+
 	mt76_for_each_q_rx(dev, i) {
 		struct mt76_queue *q = &dev->q_rx[i];
 		int err, j;
@@ -1229,6 +1248,7 @@ int __mt76u_init(struct mt76_dev *dev, struct usb_interface *intf,
 	int err;
 
 	INIT_WORK(&usb->stat_work, mt76u_tx_status_data);
+	timer_setup(&usb->rx_retry, mt76u_rx_retry, 0);
 
 	usb->data_len = usb_maxpacket(udev, usb_sndctrlpipe(udev, 0));
 	if (usb->data_len < 32)

-- 
2.56.1


