Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892262;
	b=zCpmCNBzCgEW3E+ECNSJj8TLnU8VgsSb31dTMoJhdOoGtLyLioNmDV3WdakmbpB3meFu
	 Hz+ewOf8GPVIx/4Vhub0T8iS0vLEi0CiEM5e+U9ekGiAGOaTL3TokKvXIuH4YQGcl/ZLd
	 ykrGxk7xbIo1e6hOnKsugWGqIlvvqh/+jYw2MviWAmuhrMLpFNGqN+BFnuZygPMdEIlVg
	 43SiK8tenjLli64TksA1JFse3bJEXrrXOTUuoWzTUhHlHhdsweJY05ms3Ut/yncbj8fTH
	 cqVmqFHfHm9OdiN18oQzCcEJ1Y0w23YriYdBG32R+SKv5wrqy2/bCYonlje/dHoDsNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vcmdlyv2TtbfBQmD5M0vUvQYJhs/G4lvnjaQ/y9KHnk=;
	b=cSEhdcrNc6AjGpffGuH8nA0sw0lGuIE78kqcZvhDXq+9wA0Scd4+EN3RtB5cmjLkrZlF
	 /pZkKNJu5UycNXwnNJ79TKfoyS/XEuuPHAm1ktDAyFNgjscZ7MEXjWqa9pbDgdev41EQF
	 gRUm1fdKmsOXD0AThuzz5NUbLf5R8ZbbCNEzJTI0CWpkGSndWCi76v7SfFmh/QvuZ+YMt
	 8mY7K4pvImX8iqto5Ja05m/KnYwHGLSWkarXOARNhNdBK+YzwO/OrfCuSmu/W80B8x+W/
	 hIDAqw5Tx9dekbqoLF1DrOp4XPdkEJKGcYKeEr4HyKfmKyhpSBGUR/1/YTZzoAtKeVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq0A0BeC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECC2606A31D;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq0A0BeC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892261;
	b=TScatE4m7unqZK7XQkOhgggtEWR6XCI4kpta+dH38dxiNNMKaWjqV5v1OFIXpIoSKGPw
	 lC3IuoxYdBOk6cPvdDYcf1SSk/m6nlnEQzhUHD5pJAreO0/4X9WsezCYD6DDq7ykGqUUQ
	 +IeEA3YgIEAqk9ahPtk7zt9uAv9SvW7lXLtdEtpvfWCJiRxJA6ZOG6ZXl0bOYi6ounll6
	 loM2AmMiGVDsoYwjkJfb4EYJCQlkuibyEqo6Xt+214FgalnxjpWNNKdrkE3GFtAEtgvnf
	 PPXAYt6KUCUObV2LX9gvq1M0yv9vBAVCMLhxjndOmAcQyQS3ZGUT+nt4PmpQ3xIAodg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892261;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vcmdlyv2TtbfBQmD5M0vUvQYJhs/G4lvnjaQ/y9KHnk=;
	b=k5v9MN//i2UFL4Tvc729Wsamlny0dwYYReMQ2tMyE/Ogf2BJz42RwIHJ/oducka/457g
	 x1iVNytBIJvzHcv1BBEnuBu/0BYV6xQQfPR7Qn6NtvU1YAKwcG/VIyy/XYl2fILe5JXQ4
	 6Z/zlO73u3hx4auuq/VLGBQpfvhWrpP8hwawVNY157S6Va1JfV0lKmM18BfqBhPOYzXrT
	 kDw46+DEEiuH0as3i2XmGjRoetCIHH+NDSwsZYh9GSCMqZ2L1MVVfEZxmvlCfWVjpnnXG
	 P9piuP2VYmWoD+HyLnL8W1G5+33w3/u1fzGVqYK7GgSAW/R5DoP/5e/q3lfMDEKGLzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DD961F00A04;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892261;
	bh=vcmdlyv2TtbfBQmD5M0vUvQYJhs/G4lvnjaQ/y9KHnk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eq0A0BeC0S+8ZeMYZwAgeFpyrBjNM9LUnSHRi2XMoU6wf2AC+mwZe/JASoYKoG7G8
	 V0EtZPv4mblT5lgRZMme2a4sCoS7+HA1YiLAPVaxbYv3AzDI2bGqbvX1H5oi66I6Qp
	 KZsEybSSQe91piYyMW4lJ2CXPv0onSJ5sG+PUxtGKtEhsRonuqdH6V1jnUHt98tc1H
	 3uYfEQmrHmXDK/pC00g7KTF5TqRUGROPh7PMX75OAEGWFoQupuZYCepLvLraTFggzb
	 c9+VhJ8T7lsnQgvMbdxBQqjXY5FJQcgW6QgBjn6NRRKrmCOD29QX0i85B4S7bHmBzl
	 zjryo+Got4MNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABE4E51EA0;
	Thu, 10 Dec 2026 08:44:20 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:20 -0500
Subject: [PATCH wireless-next 1/5] wifi: mt76: mt792x: disable reset_work
 and mac_work before USB unregister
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
Message-Id: <20261210-b4-disp-8f62f040-v1-1-787a36f1a1dc@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=4288;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=DHpaMx4yXWxui2RuGhOJK7LqdvS+XzTyoXMvys+UlvI=;
 b=7Rt+V5/tbjos3aR5i6YTCQUxbgWcLhFHCYO6VgGZEP3qDK6jEAhd8u40s4KPVrWI7rPp0uCst
 5wGoCE/VBQxCCvnVV5DCRcpITlbI3KIeDvrrWT2E7wXCZ6IG1q9MC/5
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

An MCU command that times out queues a chip reset. One such command is
the BSS deactivation sent when the interface is removed during
mt792xu_disconnect(). mt792x_stop() cancels mac_work before it waits
for reset_work, so a reset that succeeds during that wait starts
mac_work again. Nothing cancels it after that, and mt76_free_device()
frees the device while mac_work's timer is still pending:

  BUG: KASAN: use-after-free in __run_timers+0x823/0x880
  workqueue: cannot queue mt792x_mac_work [mt792x_lib] on wq phy0

Disable reset_work and mac_work at the top of mt792xu_disconnect(), as
mt7921_unregister_device() does for PCIe and SDIO. Drop the two later
cancel_work_sync() calls on reset_work. Moving the mac_work cancel in
mt792x_stop() to after the wait would not be enough: on mt7921u, the
MAC disable that mt792x_stop() sends after the wait can time out and
queue another reset.

Fixes: 0d2afe09fad5 ("mt76: mt7921: add mt7921u driver")
Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Tests 1 and 2 in the cover letter, on wireless-next 59b2054f5e1d. The
    model stops answering MCU commands until a WFSYS reset, which the chip
    reset runs. Both tests give the splat above without the series. Neither
    gives it with this patch alone, or with the series. Without the patch:
    - test 1, unbind: the BSS deactivation sent on interface removal times
      out and queues the reset. mt792x_stop() cancels mac_work and then
      waits for that reset, which starts mac_work again;
    - test 2, ifdown, then unbind 8 s later: the same timeout, hit during
      the ifdown, queues the reset, which runs while the interface goes
      down. mac_work then runs until the unbind. Without the series,
      kprobes counted 43 runs of mac_work over all of test 2,
      compared with 12 to 17 in tests 3 to 11.
    Cost: in test 1 the unbind takes about 6.1 s with the patch and 3.5 s
    without, measured from the unbind to the end of the WFSYS reset in
    mt792xu_cleanup(), one run each. Without the patch, the first timeout
    queues a reset that runs during the unbind and makes the model answer
    again, so the MAC disable that follows gets an answer. With the patch,
    that reset is rejected and the MAC disable times out too: two 3 s
    timeouts instead of one.
    The two cancel_work_sync() calls that the patch drops were added by
    commit 3c334603f0ec ("wifi: mt76: mt792x: defer the MCU shutdown past
    unregister on USB").
    mt7925u goes through the same function: built for mt7925u, not run.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index d5a6fe33d09c..72c910973e91 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -501,6 +501,14 @@ void mt792xu_disconnect(struct usb_interface *usb_intf)
 	if (!dev)
 		return;
 
+	/* A chip reset that succeeds during the teardown would start mac_work
+	 * again, and nothing else would cancel it before the device is freed.
+	 * Wait for a running reset and reject the resets that an MCU timeout
+	 * queues from here on.
+	 */
+	disable_work_sync(&dev->reset_work);
+	disable_delayed_work_sync(&dev->mphy.mac_work);
+
 	mutex_lock(&dev->mt76.mutex);
 	set_bit(MT76_RESET, &dev->mphy.state);
 	mutex_unlock(&dev->mt76.mutex);
@@ -513,7 +521,6 @@ void mt792xu_disconnect(struct usb_interface *usb_intf)
 		set_bit(MT76_MCU_RESET, &dev->mphy.state);
 		wake_up(&dev->mt76.mcu.wait);
 		skb_queue_purge(&dev->mt76.mcu.res_q);
-		cancel_work_sync(&dev->reset_work);
 		set_bit(MT76_REMOVED, &dev->mphy.state);
 		return;
 	}
@@ -523,7 +530,6 @@ void mt792xu_disconnect(struct usb_interface *usb_intf)
 	set_bit(MT76_MCU_RESET, &dev->mphy.state);
 	wake_up(&dev->mt76.mcu.wait);
 	skb_queue_purge(&dev->mt76.mcu.res_q);
-	cancel_work_sync(&dev->reset_work);
 	if (!is_connac2(&dev->mt76))
 		mt792x_reset_vif_work_cancel(dev);
 	mt792xu_cleanup(dev);

-- 
2.56.1


