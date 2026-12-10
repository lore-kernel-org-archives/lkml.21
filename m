Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892262;
	b=cyYSHsV5q3mXfI/OfT+fC/1QcBVF8JlJQ2/dh1Syi4iNgpAHOzw9OB57GdbHqn/gUaR8
	 pUPEWbR1xmtNWo2Ko3ONUhoZuAFPYPMgR1H5iqIsvmnXqy8j2Yavg/ReCljHqMvpyYeEc
	 thsTqCBKnhxGaI7EbWRs4ZG2s+AP6t8S8B9WJS1AssCw3+W0vsIvUR8RKFrMWSzdaeoGF
	 OG9O4JwApPSPW6JFV+tquCtk9fhqScrDu81R60aYdo+TPxAs7k4Tr6nro53Aw0+YQM1CM
	 ZFCyC8r0NuMqMfwXPPnO+5CkNk1C2q0VB673udGWZUs8PhRRpps+zd/F7lO9DbuyXZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=;
	b=KSG0SVuo8d75xvDEsmg+5Oh57/gBxXMtAuWC2LYD3APOxEA4eZGeTunyI0dYzERrzEAe
	 gK6SfDNDQuTC1pyQYZDwALChaHsJmzTeq0tqrNl2BHnPP8KjP2rJgnPlhNfmf3+G2cqS7
	 Qu8Cwq0d8+3IrNqGuNRT1Ddsr4kgb63HyhQm0y0RbaBXgu4PBxTVeWP+G/nS8chg0dZlH
	 o8EYs5q0UJegLDBc7XSBPuRmNXCPylxFfJaIJUFkjHbbxvgQgK1Z/eDMtRAaqz7nPQelr
	 SeqW8SYxQabjP4xf/vjZykCfRQfDKNv6icICru3eU8Nr9aJerAW5AJfE7AW2NQJXcTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JObFokhc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28A5606A335;
	Thu, 10 Dec 2026 08:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JObFokhc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892262;
	b=UVFo+Osp9dQKk9682aSg4N7jbJUknHGu2GWHV4dxlU/wmrulEOOd+GSETF74EtxlmRvY
	 Fz9ENXTI1XeBDqvJrqQNxwHfSQfNHKrJwPxqmTTNz4Pznv6c3vjqKJdWvXAeVlmHVEi8h
	 H0GPpJqElxS14aYQEixdLrtV3kAXbI/m2wzQUp3Yx3CiRv6oCLxCYxAUQ9QBhpw5FdCNG
	 VEqPvOf0Jd5xa4AnTnTMH9/PXE6/oDETc4SqBLlbjoyVg25TbkW8sYG/z6E0qcA3cT+SB
	 tidq4Mq4nx5qqNkjoCHbfmfIVYdhmCNItnCyioRZenNVTtEhSjRpRhXVG3ALWrx22WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=;
	b=r3wDaKPOA+BP9JIQkLS/uJDhv3Jv+RiWPS05hhjrkNtehNs863ciWCiDfuiYLdlBSgqx
	 5PDC1HKmFtBll3A6l1BuYB9SjO4vJqRxdUO33q0zLMerDE+YBy8FIo51YkWyW27p27q3H
	 rXcA8ayQKp/Qm0naeqRR2emfzqZNNXTJm/ONjYYAQRmiBMWOsuXvImD+1PKpi4cDOi3kz
	 AbWKMEt+UTqLmJJ9Nmp1nMqTiV1MbYnvRH5dQO6Ht7LQq9NlESLqGr1HiubvGtWWzULHZ
	 UoddX8mu4Rkwx/M6r+YvXrob1AF6QyZiEsiwRU+E+KSAQBCPXm/J3Mtc9OZVOu/ACbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6B2E1F00A10;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892262;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JObFokhcCyYFFro6Y3fXyDaEHdB0Tu7r4gOf6+T1VpEdX8isIOzOdb2HWsa3MZjEV
	 zhoA4BlAe6+GHyCNgeme8HoVnRnAPC79Lvrdx29nNFgqA+bx9DOQAMRyFG4MmKooRx
	 KqxKAZkAXxVvI/byRNSt2xO55GC8P9NnqQLQ2wvGdo3OHMeuur/19uEkLyGf3DXkeU
	 PmjjABqeoJ1qT0Q4bOMpA4Av45OsGryBNKI1XqSnzs632RZgnE2aVWpNm4pyE5DgJT
	 X2CN6VYyFUtB75/+uVhOyO5jGwPArz9znwT4tyCCZkBDBYIPO9M0/JGisULmH0omlc
	 Q3GxM2CyAb9Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4078351EC3;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:23 -0500
Subject: [PATCH wireless-next 4/5] wifi: mt76: mt792x: disable the USB
 reset work before the device is freed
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
Message-Id: <20261210-b4-disp-8f62f040-v1-4-787a36f1a1dc@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=3288;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=7kXZsYXSN/xw/NQoQpfgF/4fsCXjz+gmLWJfAYwbu5g=;
 b=rKh3WkRy6TPMEMvccfeENvQO6xnIT/QyeOKiP8B2Ck2mTYSVScqrPTVSFXYTsUGsCdkvAJVs7
 /EVOjESDR7IAAVBzm2bOGh3A6Dyc2XfUqgpUkoSthu6Ser0N8iIGoTU
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt792xu_reset_work_cleanup() cancels usb_reset_work, but a control
request that fails later queues it again through the ctrl_timeout hook.
mt792xu_disconnect() still sends control requests after that call: in
mt76_unregister_device() and in the WFSYS reset that mt792xu_cleanup()
runs. If the work has not run by the time mt76_free_device() returns,
it runs on a freed device.

Disable the work instead of canceling it. No caller needs a USB reset
after mt792xu_reset_work_cleanup() runs: the two probe error paths and
mt792xu_disconnect() are tearing the device down. Print the "queueing
device reset" line only when the work was queued.

The work normally runs at once. The use-after-free was seen only with
a delay added to the work.

Fixes: e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after bus hang")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Test 12 in the cover letter. The test delays the work with a 3 s
    msleep() (test only) before mt792xu_reset_work() first reads the device
    structure. Right before an unbind, the model stops answering the UHW
    requests (mt792xu_uhw_rr(), mt792xu_uhw_wr()). The WFSYS reset in the
    teardown sends the first such request. On wireless-next this gives
    "BUG: KASAN: use-after-free in mt792xu_reset_work+0xdd/0xf0". With 1/5
    to 4/5 and the same delay, the work does not run (kprobe on the work:
    0 hits, 1 without the series), there is no splat, and the log has
    "marking bus hung" without the "queueing device reset" line. One run
    each.
    A chip reset that is still running can also queue the work, from
    mt792xu_reset_on_bus_error(). 1/5 waits for that reset before
    mt792xu_reset_work_cleanup() runs. 1/5 also rejects later resets, so
    that path does not need this patch.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index d1979c461d43..46d04f22428a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -36,13 +36,12 @@ static void mt792xu_reset_work(struct work_struct *work)
 
 static void mt792xu_queue_usb_reset(struct mt792x_dev *dev, int err)
 {
-	if (!atomic_xchg(&dev->usb_reset_pending, 1)) {
+	/* schedule_work() fails once the teardown has disabled the work */
+	if (!atomic_xchg(&dev->usb_reset_pending, 1) &&
+	    schedule_work(&dev->usb_reset_work))
 		dev_warn(dev->mt76.dev,
 			 "USB transport access failed (%d), queueing device reset\n",
 			 err);
-
-		schedule_work(&dev->usb_reset_work);
-	}
 }
 
 static u32 mt792xu_bus_hung_rr(struct mt76_dev *mdev, u32 offset)
@@ -108,7 +107,10 @@ EXPORT_SYMBOL_GPL(mt792xu_reset_work_init);
 
 void mt792xu_reset_work_cleanup(struct mt792x_dev *dev)
 {
-	cancel_work_sync(&dev->usb_reset_work);
+	/* Every caller is tearing the device down. A control request that
+	 * fails from here on must not queue the work again.
+	 */
+	disable_work_sync(&dev->usb_reset_work);
 	atomic_set(&dev->usb_reset_pending, 0);
 }
 EXPORT_SYMBOL_GPL(mt792xu_reset_work_cleanup);

-- 
2.56.1


