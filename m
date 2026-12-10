Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892262;
	b=Lg6YV/evL7lWGEeIcl01LoWxxjdfIdm65wqG5x5QAAEtqx1r9xHyJCT9lnUESpx1LzLG
	 dLWy4D82/ql8GXpo+3+4c7FHcnUeMEJZH/j303K47DvoJlXnhaAPa6J8Te0AwCzLu6w8N
	 7zc8RDZ7OaKB2OlcpwZ4UMN8Msy36MUWwPZHjjDLtO2GSt8ak4LP9UMma3zpq7jEI72Nd
	 knw4z2N3M1RxjnL5rTYoq/T6xXhIybteDWT+/poNzL0qTLfr81FnetfaXF+3nx4OA9gPN
	 +HZVOEOH39XpwrXK7WBeXknrvn63rvgTXItTZ3qOnhEzVnlofC7AlRWOghPGT46AlHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nNjQBL7Fp5kqSnITyysCT80BlDzg2eVlp/EGx9JYHYY=;
	b=TZf+vJ2leWb4YJJnfYvkgrqTil5PkWyVbvBM3isYDEBXGi82dLxuTdAxsHwinByVXtIx
	 j3RNlXFhzpOAnWQ/wBT26v6dIGYPlJGozeRG4BLnwEUXqzxECj1CZKFVnRShkVuZlqnQ0
	 hSLExBfBfbZyhH34uFhv76/fhYrcXP60vljZ9k80OmHkpKP65SskXS3aboLSHv53qiwDY
	 NAAjB35FJ0qp87dwR6Rlkibmc3aHbbocow2Z7YsOLRcGhjlywjnBS8L1Foe/qmc2AtHPj
	 YEqBoONmNAg5C5m61XouEZqKPgbvLIECtKOFLySDyMEwGz0RiSwWUzPBNJldVcPa9Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFB18sCM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF25606A32E;
	Thu, 10 Dec 2026 08:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFB18sCM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892262;
	b=gtEKhCfSij9w9D2cuQ1ByZ7uhggOPGWjq/cTF5g0pZZNC9+LtAlvXgKCgZ0I7vclURN3
	 Zjme45mWGUCV1m7Te+1Suf3NshI6TnLa/cHf7HksRNdQwvYMdGBtKiz3rW0Byc7B+ggSM
	 nkOH1km2zPyMcNwNkWhJSnWUF5MpOMkpYAhDyluZ4RBd6sAIkdP1ckMwovp3ltVHSsxV9
	 VaJc/vwTdpTMN50PK5HgxkofR51oF6hd1B7lahKZyBTHos/psiSqFVVd26thCtFNIZ740
	 1iMoucx/FMPrcE8NyM6WXoBGvy8rPEPGvEqO49Gh5jxKKCK8mgJtAtLJNA9aHJ0Rfag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nNjQBL7Fp5kqSnITyysCT80BlDzg2eVlp/EGx9JYHYY=;
	b=PlsClL0dumaTFdks649DGZyvixPGSVN+1XcfU22FaWxSqmSm2zkgh17zQMwM+H0pLIGZ
	 8oziLW8n7thUdL1I8unlzHEsqL3sQhL72B1ASJQicMtaThGevp8xJ9S0vcF06xgaJu9Is
	 hXYn3IxTEESW4OfQXVOUcdZKJgBTmSxe4PqUiZ9OT/zwc26RBXob0H9w99Zwi0DOec9dz
	 QHL/CRl37aHvYJCERhDxEGJRb62++ea+nE6Hy8gOrUPAcBup/wCqXDg1Af6I7M7rGqc9g
	 uF7se8lgvgzY7EgZoaEu5bca3zzY20tQZPbK7fxJfn+awqKnx0TRgQ/b+p0MUQPI4Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F7EB1F0092B;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892262;
	bh=nNjQBL7Fp5kqSnITyysCT80BlDzg2eVlp/EGx9JYHYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cFB18sCMt34SpHL2y4auTNbdlP8KKi6UKVRE01rhitXAXmyx957lWSEnzOOz2X1C0
	 0jCGRkUVh+jrFzQXRjlueRcXzXekiwzp5oV5sqPTWjPd2hjSOL+nz+2FtMNwDyVzfx
	 Ra3NlFWALw6FLCTgcGtmVQmuzrulwsOEzGo6ukGgqcrc2o9jMhK37/ZXZJEHynBDE1
	 y/Q4N2ML6xLI5rof7G1qwmOyBR3PzM5jEWg+7CudNVrbZLY0GzD8EZw7FJHkelH1zX
	 LW5a+R4IMaRAk4BytwoapN0qQoscXe/sivmGi2I4wWimTNuD1y25AXeJuksY93OOGI
	 Xakcikf6+YH0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DCDB351EBB;
	Thu, 10 Dec 2026 08:44:20 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:21 -0500
Subject: [PATCH wireless-next 2/5] wifi: mt76: mt792x: cancel the coredump
 work on USB disconnect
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
Message-Id: <20261210-b4-disp-8f62f040-v1-2-787a36f1a1dc@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=3033;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=+5Ljp3plSypRmVb4rBuch7JyofwvcJ+pQDR/IlkAyuI=;
 b=Don58Qjl2JCCWHG2g/pB/dz3c5kzyv5aYITU/iTrWnXVzCp08PvoSubj1pFkeOrwF3sBoHZXd
 4o5fQkdlEpbAAxgWMxdOngJxf2Rqw+F8K3J+uNLhqH6+Irr1b6GTcuQ
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A coredump event queues coredump.work. The work queues itself again
while events keep arriving. mt7921e and mt7921s cancel it on removal.
USB does not. When the driver is unbound during a coredump,
mt76_free_device() frees the device while the work's timer is still
pending:

  BUG: KASAN: use-after-free in __run_timers+0x823/0x880
  workqueue: cannot queue mt7921_coredump_work [mt7921_common] on wq mt76

In mt792xu_disconnect(), after the RX path is stopped, cancel the work
and free the queued events, which leak today. The work ends by calling
mt792x_reset(), which queues reset_work. reset_work is already disabled
at the top of mt792xu_disconnect(), so that call queues nothing.

Fixes: 0d2afe09fad5 ("mt76: mt7921: add mt7921u driver")
Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Tests 3, 4 and 9 in the cover letter. Test 4 (about 50 coredump events
    in 1 s, then unbind) gives the splat above without the series and none
    with it. So does test 9 (fw assert, then unbind). Test 3 (the same
    events as test 4, then unplug) gives no splat without the series: the
    unplug spends about 2 s in the wait for UDMA idle in mt792xu_cleanup(),
    and AFAICT the work's timer expires during that wait. With the wait
    gone (5/5 alone), test 3 gives this UAF: see the note under 5/5.
    Without the series, tests 4 and 9 also leave pages in an rx page pool.
    60 s after the unbind, page_pool_release_retry() reports 52 or 53 pages
    in flight in test 4 and 261 to 263 in test 9. That happened in 24 of 24
    runs without the series (12 per test). With only 1/5 applied, it
    happened in 4 of 4 runs; with 1/5 and 2/5, in 0 of 4; with 1/5 to 4/5,
    in 0 of 24. In the 24 runs without the series, the pages in flight
    equal the number of coredump events that the driver queued, counted
    with a kprobe on mt76_connac_mcu_coredump_event(). Test 4: 52 in 9
    runs, 53 in 3. Test 9: 261 in 5 runs, 262 in 4, 263 in 3. The pages
    belong to the event skbs left on coredump.msg_list, which the USB
    teardown does not free.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 72c910973e91..d1979c461d43 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -533,6 +533,13 @@ void mt792xu_disconnect(struct usb_interface *usb_intf)
 	if (!is_connac2(&dev->mt76))
 		mt792x_reset_vif_work_cancel(dev);
 	mt792xu_cleanup(dev);
+
+	/* The RX path is stopped, so no coredump event can queue the work
+	 * again.
+	 */
+	cancel_delayed_work_sync(&dev->coredump.work);
+	skb_queue_purge(&dev->coredump.msg_list);
+
 	set_bit(MT76_REMOVED, &dev->mphy.state);
 
 	usb_set_intfdata(usb_intf, NULL);

-- 
2.56.1


