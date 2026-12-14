Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267445;
	b=IynrEHIr66yZEICmMOtzGmyhCigkeeEI5s04alV4Cxl6QSueQrb6Tad7VXrgWskGocFh
	 0cAnkC8yeXYg/eSCJ2ym95TmsWYCqbBS3wy9YhBGrov1/xl07ehDDFjHK/xMdO7zIQmd/
	 mUsl5HpXKOv0kOFxajOBBVQleVeM6lvEoRKI2jOtqJTr+MWxxV09KvZY7G+RbxXhnYtWw
	 Hr0gufvf+Qj1oXESJHKXkphhpU14RGfQUFp67FSWgZqKBJRUN3pGsZwX2Objlz/kvq/Ww
	 ESRoYvo+e3jMnis3IOJY9sC/I7pp1ThFGtVMITCTUWEvcA0OTTtsspc7dwCPUBH398w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267445;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GGygBqahhgp9TCS7VFoV+aURBFwtOEdP1ovalPDyC3c=;
	b=32jyNCykpW88U4eIFLBZ0V4UYyCzWoEafwd8CjqFWGsBiP7h+QWshtAZPNSjwscqs3o7
	 K+JBm8nMN5x76s2qxzVJvORDfLmBTyt97RKqwscKtp5lmplFXrFF0dH+H6Xf3sf+EJCi8
	 6O/W5D0L7bfIxp7VWl8L9IfglASDpRlwky2STrKARC9FLj918MOmyc/D7q0Qn37pcMQdp
	 8C7dlfoXFJtOmMYgD16yGptPYyj85Dj6wcyjod5gu52RyCiFuiXQzNDJWUivN1oi0LQtj
	 VQDraz5ZLqNY5i6joar1FgjHergyoJdijtmE/TaRwWB5NEEFHzqOCRl/FX0K5TEDgNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZlwZbn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF44606A684;
	Mon, 14 Dec 2026 16:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZlwZbn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267444;
	b=QdeRGVQ5GgR9oUSpq9e+T5TCIO93nzr8ndp1V8KazzqFsZ2A5iPrQZavLisyxraiqHvl
	 PGAzKBlcNGMhHKZLIYu/Y/Kd3cZZJVZ52VvLLfrzLZGvrTEVc3YaBSkQUdHjNJ28Rw6Il
	 P05enOGLF0NSUvQHMFUB0NFEj+LpWlnHFjSzlwzNBPcNk6OoiCbmbdC/QQu7c9n9ddDQV
	 LSCTgoxLCz7Om9VeSsXH4eMSXZjDUElvLErOo/XIATJJfm2fKvGjKrZEezTD7sH6AUEb5
	 ucheiNBuSp0ZiaabhHzu8jY5Htr2NfOLLnZCxdoDxArsL53uyt1RyAD0V+ps3dbUgjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GGygBqahhgp9TCS7VFoV+aURBFwtOEdP1ovalPDyC3c=;
	b=bnbEJMJjot0nRpSctV0q7vYWlI7xXflc0I0RGYGETwmUbP+lBrkdpm6k4Xy+etKQ1UQT
	 Dp3F6r6tV7Q6sZms1QH8MhJJOGmXnkDjKT6IUjfbFDCCDop9Xz+VOW83aW7nWkOzl5AjG
	 9cyesLhPqcfbi/9VwjDrOcl1nN2F+8mOZ2Qq9NWt8cretecBl10MFXwTgY4sl+bfxpJPD
	 36b0mO6bmESLSx3q01oyTiSOpnPsXRjkYfJfDrMHqOXZ1X3TsLxverspVwut16Qwy2H/r
	 l9uA1Gwz3WV3PbWQXXaxAmOIdyVEbsWDIcNZZHoB7X3xz1XTUgNGmR1xN9ZrkLGXY/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29D9F1F01564;
	Mon, 14 Dec 2026 16:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267444;
	bh=GGygBqahhgp9TCS7VFoV+aURBFwtOEdP1ovalPDyC3c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LwZlwZbnZosOm6MgHtxPqPByDXtzi8G5xJ87iE3QiYOkxmAx1ReziW6i/KuFKLxfm
	 7zp4MxNY65/uiL1m0yqwgVnihmyMJiEHidohWkE5gKT6oYShPibAyKJziMfCCQT5oB
	 ZFfV1g0t0T2IxcC8PT6TnUiJiJiB1XvPXNeBAVB5ss22b7WZDk0sJtX9UraC+99d5b
	 w6InzWIgVE2IDW3GN3OTCEVU8Vf1ZkCB9/8plRRgxpLK3mtV7Ll4PKOugtHrZCk1Cg
	 18Uvml9k67aCF76QknxhCyMqL+SUD3tG5/zQXGaDQTIRp5ZTv2owCAAW44vny9Y15F
	 glTo3k/r5jxAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B034453C1C;
	Mon, 14 Dec 2026 16:57:23 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:24 -0500
Subject: [PATCH mt76] wifi: mt76: usb: keep MCU queue frames off the main
 RX list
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
Message-Id: <20261214-b4-disp-c4227468-v1-1-f1c97e5d19e4@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CQAwAv0J6tglbyiJ+xXhglwI1EckWDQnh7
 656nElmdjBJKgaXYockbzV9zhncqYA4dfMoqH1moJK8I8cYGHu1BSMTNezPGOq6kthWLG2AnC1
 JBt1+yys81sbD7W/tFe4S1+8NjuMD2LaKknoAAAA=
X-Change-ID: 20261214-b4-disp-c4227468-b553ec934e9b
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-mediatek@lists.infradead.org, Filip Bakreski <phial@phiality.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, linux-wireless@vger.kernel.org, 
 Sean Wang <sean.wang@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267443; l=5706;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=kHdBEGPZddLepQ54Vs0R022bSBf3DVMPjRSJdzJHdKc=;
 b=CNGIoejb9j5u/BIoZEfOmx+eZA+ynZc7Eh5nhQJJQvqfA7oG9nhE+OikoQrqGNP/Q0E2ZKzig
 sXE3ueGfpBMBOGFagNDwjnw/p37KoM7sZsLuKXbYbPPYVCpfoElLIav
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

The main RX queue is now run by a threaded NAPI and the MCU RX queue
by the rx worker, but mt76u_process_rx_entry() still hands every frame
to the driver as a main-queue frame. When the driver passes a frame
from the MCU endpoint on to mt76_rx(), the rx worker adds it to
rx_skb[MT_RXQ_MAIN] while the NAPI thread takes frames off that list
in mt76_rx_poll_complete(). The two share no lock. The frame also
stays on that list until the next poll of the main queue, past the end
of the RCU section in which its wcid was looked up. Before the
threaded NAPI, it stayed there until the next run of the rx worker.

Hand each frame to the driver with the id of its own queue, and deliver
the frames on the MCU queue's list from the rx worker.

Fixes: 5323d3e50c20 ("wifi: mt76: mt76u: use a threaded NAPI for the RX path")
Cc: stable@vger.kernel.org # 7.3.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Tested on mt76 0519add28b3a, with a software model of the MT7921U
(raw_gadget on dummy_hcd) under KASAN. The model sends data frames
(PKT_TYPE_NORMAL) on the data endpoint, on the MCU endpoint, or on
both at once. A test-only counter wraps the append in
mt76_rx_release_amsdu() and the dequeue loop in
mt76_rx_poll_complete(). It counts each time a task enters one of the
two while another task is inside one of them for the same list (an
"overlap" below). The counter takes a spinlock of its own at each
entry. "Delivered" below means taken off the list in
mt76_rx_poll_complete(); mac80211 drops these frames after that.

  10 frames on the MCU endpoint while the main queue is idle, then one
  frame on the data endpoint:
      before:  300 ms later, none of the 10 is delivered and the main
               queue's NAPI has not polled. After the data frame, all
               11 are delivered
      after:   300 ms later, the 10 are delivered, from the MCU
               queue's list
  20000 frames on each endpoint at once, three runs:
      before:  462 overlaps, and 5719 of the 40000 frames delivered;
               644 overlaps, and 12718 delivered; in the third run,
               45 ms after sending starts, "BUG: KASAN:
               slab-out-of-bounds in mt76_rx_complete" in the NAPI
               thread, with the first line of a general protection
               fault printed inside that report
      after:   no overlap, 40000 of 40000 delivered and no kernel
               report, in each of the three runs

Two test builds each undo one half of the patch. With MT_RXQ_MAIN
passed to the driver again, the overlaps come back: 611 with 2000
frames on each endpoint and a 200 us delay in the append. Under that
load, "before" has 478 and "after" none. With the delivery taken out
of the rx worker, the 10 frames from the first case stay on the MCU
queue's list.

With the model's MCU responses on the MCU endpoint, probe and an MCU
command work as before.

The tests ran before the mt76 tree moved to b46b0a6506b6. The patch is
rebased on it with no change, and the cases were run again there,
without the two test builds. After: the same results, with three runs
of the 20000-frame case, one of them stacked with six other mt76
fixes. Before: the 10 frames wait as above. Of two 20000-frame runs,
one had 498 overlaps and 19455 of the 40000 frames delivered. The
other ended with "BUG: KASAN: use-after-free in mt76_rx_complete" in
the NAPI thread, 0.58 s after sending started.

The wcid part of the commit message comes from reading the code: the
test frames have no station.

Not tested: a real adapter. I worked out which adapters send such
frames by reading the code, plus one read of a register and of debugfs
on one adapter. The three USB drivers with an MCU RX queue (mt7663u,
mt7921u, mt7925u) pass a normal frame, and an RX event that carries a
frame, on to mt76_rx() from either queue. mt7921u and mt7925u set
MT_WFDMA_HOST_CONFIG_USB_RXEVT_EP4_EN at probe and in the chip reset,
which moves the events to the data endpoint. It is not set again after
a failed init attempt (mt792xu_init_reset()) or in the resume
callback; I do not know whether the chip keeps it then. On the one
MT7921AU I could read, the bit was set and no URB on the MCU queue had
completed since the queue was last started. mt7663u has no
such setting: the MCU RX queue was added for it (94e1cfa890b7), and
the rule that turns an RX event with flag 1 into a frame came in
with mt7663 support (f40ac0f3d3c0). I have no mt7663u to test.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index a8e4fcdf893c..9e32bd0c0723 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -641,7 +641,7 @@ mt76u_process_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
 	mt76u_rx_set_bufs(q, urb, bufs, nsgs);
 
 	skb_mark_for_recycle(skb);
-	dev->drv->rx_skb(dev, MT_RXQ_MAIN, skb, NULL);
+	dev->drv->rx_skb(dev, q - dev->q_rx, skb, NULL);
 }
 
 static void mt76u_complete_rx(struct urb *urb)
@@ -780,6 +780,11 @@ static void mt76u_rx_worker(struct mt76_worker *w)
 			continue;
 
 		mt76u_process_rx_queue(dev, &dev->q_rx[i]);
+
+		/* The NAPI poll takes frames off the main queue's list only */
+		local_bh_disable();
+		mt76_rx_poll_complete(dev, i, NULL);
+		local_bh_enable();
 	}
 	rcu_read_unlock();
 }

---
base-commit: b46b0a6506b6880c791b38c115ee236fcba2d65d
change-id: 20261214-b4-disp-c4227468-b553ec934e9b

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


