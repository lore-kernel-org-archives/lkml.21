Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892262;
	b=lUPsm2JinMkKh1VqGyQnapylORLWqqwiRRE1Wa5i/O5BrwvNhBcoT0OqWpRI9nq3Kplt
	 ccIHgWCf/m0d4Oent4EY+PBe3SOTATNqrEIhdawrDEHA8yLfNe85TJwjEKx/h5aLl/AO1
	 MVmXeVobcHxX0cbUg9V/Oq5+1h1lxeEqhCM8T4PN6EuZ4EoFxRm1zAQHgsfcV4OazHi5S
	 y5jkYhT74SvDnjrczs0P844ksMMvFQjrziiDkx37UCt6nf29C6DI/jTMOnHUFip83xpsa
	 4kZbmv1Zm9x0gi8cxI09rwntHxK4tT+LFbOEjc6vNxb4T2dJH+qShhnhgGLoydPtnWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mEidabZ46EWEQT0YMptey8fO6XspplvgOp7CklpX7hU=;
	b=gy05fWqvsReA0xb4R+0lANW0u0CWJLMrpOSHW9Vw6lVi9m9f8Z9ACWP/w99VtVyC7lzd
	 jPESVoWTrFSen7FTlanIytB6OWAPLVOPpyZPHmAbt3SruNzRab/UCJboKxB0CXzPbVGCx
	 QBaslH6ODpQLZyB4ZulY1uhR7E/5QqjfYzJ9XEMsmLb/JbQPU9lNMFqp+XGVx2xmCy/7h
	 Dj7f6uaGDroynysDJonK2nWKgGGiaG9sedYygFYDIxyjruIL0+MfTD/SKjheEV1zgrThD
	 i+1kj51Zbwe7yKIiNk732u8sMFn9NPDj6sl6+IqCxejH+CJWGrv0Ll+iSX4JNFT5S8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIsjsYEV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774FB606A31A;
	Thu, 10 Dec 2026 08:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIsjsYEV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892262;
	b=20rN8sneeEjDjjgl7GJ5AOZnQkwEqVyuAIYcUxhkSnFu5Yq6/mRuR+G5NVjCU9CmPnPd
	 BQV7GzNjd3x1NoObLoBiqCoMn/RhfYSY1KQm9iVxQlQCEJl8NcGJpY1LHdPfWwagG6QV0
	 dq+N70631I0No6biXq3p3C7F7zO19elTfKeWlWfEX5g9PBZV7aRM7OUytID4SSFO4g4Pp
	 tSAeorE2vLphKKjn0Fz5I5FEYiXABHNSAZCtYxvcFxtwgsIw2z/po8txVoz3gdX8OjPl9
	 v5xywAY3A6FouWo+DzRgxpGWQreRn8qRAe1gPNfkduH1+pCbK6iFWCghkI5Lx639KqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mEidabZ46EWEQT0YMptey8fO6XspplvgOp7CklpX7hU=;
	b=V4DRjVkVlx1MpRXCZh363S1we6dw6rllBbK9CYzijmB5SS9Vg1YtEWzZzht4Cun8paV/
	 U8Qrp7gyv2CpqsnoB2tAGXmFqlLp30Yd6/5CuNTyz7GrOkJeSTrBjjPELeYgQNXz59rBX
	 eLbg5/HME+0uqGU9LoXaIYnALGUfbnRU6eGOFrtoT+LCUrq4IB8uQCYIM0oNWhwLDC3xC
	 HSrofj1AOe1+OPcthSAvyiMc54ngCGO4NZysqz5l7DUWftCnjzpbjWOKSl4NLluANdlJU
	 LnL+MvsQxPW4Tsou1liudsweNvN2XsuK57qrm//t32PGTbpUlA0tk3dgx86jW6ctorw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CA111F00A06;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892262;
	bh=mEidabZ46EWEQT0YMptey8fO6XspplvgOp7CklpX7hU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YIsjsYEVnaFZC9k0+HfZeNZl3lS5xBQGyQf/SynHG7o4pveFJiMbCVzXZBJ5MqW6g
	 pDvYE8UTU/xbsQe3YpKeFXZsk5ljovTH6E8kKGC8N4vz3WDLedOKT+mIvacZ6KtBfE
	 oONvzc/n5Zhouy/3ID/GFH1Da4m9AFSkCwh8MOlbku1PkuQW7I54uslGmHdIKKT/0Q
	 qAPkh0VbYyA2feDIYdYuuqUm/54rEty+rqMI+0BCTJebb+PhgILfxrZWtJYtEullWg
	 moq2CtcbqgOk/PBU4M7p30BaoMkKAlkX2fnjfC2V7vWU4pqktg0DwaI+s6YYkugjzp
	 9yUsyzYYxCSlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1528A51EBF;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:22 -0500
Subject: [PATCH wireless-next 3/5] wifi: mt76: mt7921u: stop scan_work and
 the ROC timer before unregister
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
Message-Id: <20261210-b4-disp-8f62f040-v1-3-787a36f1a1dc@proton.me>
References: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
In-Reply-To: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Hao Zhang <hao.zhang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Rong Yan <rong.yan@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, Leon Yen <leon.yen@mediatek.com>, 
 linux-kernel@vger.kernel.org, Nelson Yu <nelson.yu@mediatek.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, 
 Devin Wittmayer <lucid_duck@justthetip.ca>, 
 Quan Zhou <quan.zhou@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=4342;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=cRLyVAnwVEjFPHDAhaFPS7YN5UfSrRlLssmUl5KhQGY=;
 b=VfsgPFuwjBNbb2X+LdJ434mK96iuZnGHId1Z9M16AJwdoiFSmsEjGwi1bwc3cqCHp6EnOxvhm
 2XfOl+djs8vCWFSxqhuj9BAJUr2qpAsB5ofzfDq+/nVZNZ3NGbKmYl/
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

Unsolicited MCU events arm scan_work and the remain-on-channel (ROC)
timer. Both queue work on the mac80211 workqueue. On USB, nothing in
the teardown stops either one: nothing cancels scan_work, and the ROC
timer is stopped only when a ROC that mac80211 asked for is aborted. On
unbind, RX also runs until mt792xu_cleanup(), so events keep arming
them. A timer then fires after the workqueue, or the device, is gone:

  BUG: KASAN: slab-use-after-free in __queue_work+0xf03/0x15b0
  workqueue: cannot queue mt7921_roc_work [mt7921_common] on wq phy0

Before mt792xu_disconnect() runs, set mcu_events_stopped, stop
scan_work, the ROC timer and roc_work, and free the queued scan events.
mcu_events_stopped comes from commit c5e22045ee33 ("wifi: mt76: mt7921:
quiesce work before unregistering"). PCIe and SDIO stop the same work
on removal.

Fixes: 0d2afe09fad5 ("mt76: mt7921: add mt7921u driver")
Fixes: 034ae28b56f1 ("wifi: mt76: mt7921: introduce remain_on_channel support")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Tests 5 to 8 in the cover letter. The model sends unsolicited events up
    to the teardown (on unplug, the USB core stops rx before it calls the
    disconnect):
    - SCHED_SCAN_DONE every 20 ms, then unbind (test 6): KASAN UAF in
      __run_timers and "cannot queue mt7921_scan_work" without the series;
      with the series, neither line. With an unplug (test 5) there is no
      splat without the series either;
    - ROC grants of 150 ms each, which no ROC request asked for, then
      unplug (test 7): the splat above without the series. With an unbind
      (test 8): the same workqueue line, and KASAN UAF in __run_timers.
      With the series, neither test gives a splat.
    A kprobe on mt76_free_device() read the length of scan_event_list.
    With this patch minus its skb_queue_purge() call, it read 5 in test 5
    and 4 in test 6; with the call, 0.
    Test 6 also leaves 1 to 3 pages in an rx page pool
    (page_pool_release_retry()). That happened in 6 of 8 runs without the
    series, 1 of 2 with only 1/5 applied, 1 of 2 with 1/5 and 2/5, 0 of 2
    with 1/5 to 3/5 and 0 of 8 with 1/5 to 4/5.
    mt7921_unregister_device() itself cannot be called from the USB
    disconnect. Its PM wake step schedules NAPI on every rx queue, and USB
    has no NAPI on the MCU queue. It also unregisters from mac80211 before
    the USB steps that mt792xu_disconnect() runs.
    The mcu_events_stopped step and the three cancels are the same as in
    mt7921_unregister_device(). They are repeated here, not moved to a
    shared helper, to keep this fix inside the USB driver.
---
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
index 90b9bdf15e9a..41bce4802e5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
@@ -328,6 +328,28 @@ static int mt7921u_resume(struct usb_interface *intf)
 }
 #endif /* CONFIG_PM */
 
+static void mt7921u_disconnect(struct usb_interface *usb_intf)
+{
+	struct mt792x_dev *dev = usb_get_intfdata(usb_intf);
+
+	if (dev) {
+		/* Same steps as PCIe and SDIO on removal. Reject unsolicited
+		 * MCU events, then stop the work and the timer that earlier
+		 * events armed. Free the scan events still queued.
+		 */
+		spin_lock_bh(&dev->mcu_event_lock);
+		dev->mcu_events_stopped = true;
+		spin_unlock_bh(&dev->mcu_event_lock);
+
+		cancel_delayed_work_sync(&dev->phy.scan_work);
+		skb_queue_purge(&dev->phy.scan_event_list);
+		timer_shutdown_sync(&dev->phy.roc_timer);
+		cancel_work_sync(&dev->phy.roc_work);
+	}
+
+	mt792xu_disconnect(usb_intf);
+}
+
 MODULE_DEVICE_TABLE(usb, mt7921u_device_table);
 MODULE_FIRMWARE(MT7921_FIRMWARE_WM);
 MODULE_FIRMWARE(MT7921_ROM_PATCH);
@@ -336,7 +358,7 @@ static struct usb_driver mt7921u_driver = {
 	.name		= KBUILD_MODNAME,
 	.id_table	= mt7921u_device_table,
 	.probe		= mt7921u_probe,
-	.disconnect	= mt792xu_disconnect,
+	.disconnect	= mt7921u_disconnect,
 #ifdef CONFIG_PM
 	.suspend	= mt7921u_suspend,
 	.resume		= mt7921u_resume,

-- 
2.56.1


