Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892263;
	b=avuIu1gOr7XVBumrxwHk21thBBrztl8VVphn8FpZ3lHcKUYtIBB08p2hDG/V8VVijNj5
	 SjNJ/fe0wdctAzK+9ufgUk2yiCX1MFjFb5qDKwXIqfv9f/L0+UdnpTs72n8hYC/G1Du5t
	 bdEvbWXghkf/H/NyqrWNQ64amr0x6mdigmLyIPoChCNoyzZlDyXtpVAZHSVQ8/7ZFPmio
	 rlBwTl99HSYOBI1Ihy6EwRhxnEdQdgrlhexG8mXoh+51jV+Kj47shWTAmyb/5c8/B8UDT
	 OyV5nOL8+tQ5/K8tbDsJB1E3oXd0P3JH6hAfu1fe55upSw1TNkJWzERctt26Jjd/RHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zTOqYCI/flDNxCygJD6mrQj0rFF7HODBGBw2LbwyjhA=;
	b=mbWsErB0Kk33SkruQIVTsPrXRvklegYPbXHvwHchCIs7S/++Odnu9oW2+v+jSJ5oBb29
	 qqwJIoDBmgb8xNRgLM3Zq/6bNfrgF6Ntq32QHif/9Q2vQl2si3PiikJaDaNTal0y1nt2r
	 Z2QWOasAp2VROzUXu8U16g2XqI5Jf2AvbcyNW75N0oN7ZXrhgjYWXDXlCF57LMjOGovQR
	 4cM6XUkRBOMoT4t8Sm2OTGazMWi2SDIaqNbVorkcHNO+oBdc7EQ9AygVwpbX4ahCAW3Pu
	 Yocj4LVEGRO5M7BiIcbPTuXSTjQeBkn1hSHqr5kxu1DZlDd1D5xyc+opFktACSQYqKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zr83iL/z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EBC606A6A5;
	Thu, 10 Dec 2026 08:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zr83iL/z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892263;
	b=SQkdU1UtYqVvT5iBqOC7mCI0y4mof1mO336PilRF0r5EPIn+gbRMxAkYmBMCEcAA4fRw
	 SDGz2LSYQn6bRcXXMCoWDbPxKJIITFG0EQK00NIGIKlxH506GesZu69lprC4MYjBQBfwi
	 +IQyOQpwecmmCDY/UJ4i2cYD27P6LG49f+cMZDJOpDSuP9p8fe2kagQUgpvKe/j2+EURM
	 wmlcFMa/wPBIHHSpi0IFGcz/EuDmDFOhMMYZQ3JJyYkq3OFDVTamY/qBfLrMBKmBZzb1F
	 4vL+xXrPgMxmZxPzyryDdIDCXff6Fn02/p0rvE4rQWw04eOV9S00kED2oqX5VidSRTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zTOqYCI/flDNxCygJD6mrQj0rFF7HODBGBw2LbwyjhA=;
	b=RJvwJYU52JwjfRtJsS01CzGfvpF8vccFYlEtMGH5Qa1xvFUzlxsuX7US7/m5smRXlFZN
	 yiTv00+VgeAjUX5CEHFysh9hgvm1hLMeoV7DcyLJGEELPjKRhN9ZT9JmBb097icK+QOaE
	 xIfbF5Ap0U6KletT1wkPMy6/JkD9t940R6ejs5eB/ifJheaK+0DO2PiFJacSY4TlbZjDD
	 +AadPredJZW+FxZjp3aoG8a97+PBdZQP/T/dMjFoCuuQ4nvmGGVRlxTAUaSAmqXTPI+SK
	 3F3tlnfRT7JhRZ8saYqIoehB7R3z17qd6nBMoaDSa1MaHlxglniLlwiOfRZtXiXs1nA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 320A11F00936;
	Thu, 10 Dec 2026 08:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892263;
	bh=zTOqYCI/flDNxCygJD6mrQj0rFF7HODBGBw2LbwyjhA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zr83iL/z9UXsqWRh3D+3H8BM4fRGafTpwHAZt2TS+0T3cgYLMaDCIhX0XTNcm54eq
	 owSxFkxegeyifAckta7cXfGRWf7/VVQSovDbuUN4JO/sykZ11+2Kw9mx12HLaCOiLS
	 AFookud+J+9Q6UYrm5vzdxTi+RPKl4N8IZd71l3IrpcooKfMTtoM3c8voXuhNDInI9
	 wBlKcCwNT76mQd+afYk+QtoPIn5icIxD0Lxu+gnLaQYZg8XR47tGFcxnzPasU054x1
	 kGLyHwyr0tvkSV6bMyyyvquX1IYHG7s0Ge7D42Dd6DRN/Ymoimj3wQIM2Dh3UrgUO5
	 AStNjhY8h5wew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7233D51EC7;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:24 -0500
Subject: [PATCH wireless-next 5/5] wifi: mt76: mt792x: do not wait for UDMA
 idle on a device that is gone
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
Message-Id: <20261210-b4-disp-8f62f040-v1-5-787a36f1a1dc@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=2922;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=oVEcJvXoocDE6n/9sojPsbYZ6pTYkouZGY+UnKnnreE=;
 b=xcjnXiHwSuVHaHYrTaulMwEGEpFvfTmJ9usRm1PMZbC8S6wkaWbHKX6j4XYTr3QjPN4kFDpzD
 XcGhNrgU008CVVuQLLJKBgtEzrEKLSd/MiNWFcZRWIM9ua7DOsUGzKg
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt792xu_wait_udma_idle() sets the flush bit and then polls the busy
bits. Once the USB core has disconnected the adapter, the first vendor
request fails with -ENODEV and marks the device removed. Every read in
the poll then returns ~0, and the poll runs to its timeout. So
unplugging a running adapter blocks mt792xu_disconnect() for 1 to 2 s,
and the driver prints

  UDMA busy before WFSYS reset: WLCFG0=0xffffffff

for a device that is no longer there.

Return before the poll if the device was marked removed. mt76 sends no
vendor request to it after that.

This has to follow "wifi: mt76: mt792x: cancel the coredump work on USB
disconnect". Without that patch and without this wait, an unplug during
a coredump frees the device with the coredump work still pending.

Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Not a UAF fix, and after 2/5 on purpose. With this patch alone on
    wireless-next 59b2054f5e1d, tests 3 and 10 in the cover letter
    (coredump events or fw assert, then unplug) each give a KASAN UAF
    report in __run_timers() and "cannot queue mt7921_coredump_work",
    within 0.12 s of the unplug. Without the series, the same tests give no
    splat: AFAICT the coredump work's timer expires during the wait. Test 5
    (scan done events, then unplug) gives no splat with this patch alone,
    as without it. One run each, each the first test of a fresh boot. With
    1/5 to 4/5 and this patch, tests 1 to 11 give no KASAN report (test 12
    needs a test-only delay and was not run with this patch).
    A tree that has this patch without 2/5 is worse off, so there is no
    Fixes tag. The wait was added by commit a4803d1801c7 ("wifi: mt76:
    mt792x: drain USB UDMA before WFSYS reset").
    The poll is up to 101 reads with a sleep of 10 to 20 ms after each, so
    1 to 2 s. In a plain unplug of a running adapter on the model (not one
    of the 12 tests), the WFSYS reset in mt792xu_cleanup() ends 2.07 s
    after the "USB disconnect" line on wireless-next and 0.07 s after it
    with the series. The "UDMA busy" line is gone with the series. One run
    each.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 46d04f22428a..a897d9f4807f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -355,6 +355,10 @@ static void mt792xu_wait_udma_idle(struct mt792x_dev *dev)
 
 	mt76_set(dev, MT_UDMA_WLCFG_0, MT_WL_RX_FLUSH);
 
+	/* after mt76_set() above, a device that is gone is marked removed */
+	if (test_bit(MT76_REMOVED, &dev->mphy.state))
+		return;
+
 	if (mt76_poll_msec(dev, MT_UDMA_WLCFG_0, mask, 0,
 			   MT792X_USB_UDMA_IDLE_TIMEOUT))
 		return;

-- 
2.56.1


