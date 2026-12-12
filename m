Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051347;
	b=LuiopmREh15ketPlvks5erjjPx6q4Y+cH3wPSoLuVRtZAmFvNHE63A7HRREVmmeNElyq
	 6OdYVvDfMviSbu8HCamJj6HhwmwM53i/kujY0cRxmJpoBB2dHc3tpSRQmEPgAUxxSdHI6
	 ISbcFx1kSCDdb7/hQqRqOthYq31HBptaj1LAhEY8DKtqashV3LKUqYJzSbERM+D4p1p6d
	 VKunI+fj+pi+NdAlOG2ciJHC0P/Vje2wZU3UcqwmYbzkzLHWSEdrAwYL+sSw+PbfnO/NE
	 +srZJQ3dNFdSV+olSTWge2Kzp1BXNnBpvglR3ANoFPv49dX2GzeEut5sWktI1sIE31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=;
	b=GL+sN1A9EHLOXUKhuDBQODTg5eMEmcxVkLEFET4KkmWQnrmYyq69O8mKpvhzrLyYUlVk
	 oE9wVeTh7v+y8vW9YuQhp9/axA7H0c0lKJX32RX7zFhsVlnF4L4mxXr8UmUXiL7+uwhf5
	 qP4dTJaY4FpzQMMXKyRJgarfGYX+mfkvS6BWjz5T3muncOhoZvvoxxDhbMJ7MMPLUjoM1
	 KfQ2V1/hk3ek6lwOvSpcKfoy3HgZOAHG+oW/O72AcXtq0pHiXJC08HwcpF5T7AV62zauW
	 BZ1IduXxN3kB+biCm0HI92fpjYHM1cqkSxmun1rHYwPVf7U+wP/ZCMpUsmqXRRTbqZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzxE4Srb;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BE860A2615
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BE860A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzxE4Srb
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04e3bf46dso13532685ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051346; x=1797656146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=;
        b=JzxE4Srbhea+sBxBJ/Ipa42GqF0M92z4k/jDnQSHPsgwOVIbPgNHV/p2xy9qgj663P
         B4wzgbwNfNIZvldT8Atarv+w96RBkSx97k4bUEnQJ/kVm/EFCt2yuF60vYYXNXU34JzG
         WwdPTaAYLCFO91vrtF8zu+LCdj9PIvG7i1QyeB91JRR8JFm8Y88CRhhAyzjaIaMEtt3H
         R3LYHk6outTgvlxwbPtUu44fM0gojaCdEd1Rc+e80PCoeO80+VO7O3axHSbZyEdDtk/S
         F6uccaF9IGnvGDoyg/TOPc/iWCUF8g1rt6nvpu8uYAD1COc9BMcP4T/tPaJcwgwbgGF0
         eR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051346; x=1797656146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=;
        b=HuxnVFATsbI1JPp/WfJjSPXNZmynz6dCmfsch9qHTQwPexWWLiPt/1dc3CKQ7r6vSo
         02etNd42StUEoDoGYeIgrxWyXUmCtyKAl4jP9CZGfFiWAuXha0O34+do/HZcf/lPn/rh
         B5TrQz/bMSifEXkT9ERukOHxyfWLTs9ovNAQLM5iUr72GgNOhdzDNOp3OF9D4KLpqX3y
         hOpYlwovw8lIBV3dIWV8DpdQ+3Y6WDtoDYQbYk9cFSVAsWgR4G0HI2nabgomZCBMgnia
         mXLSNXnqVda1dMbFsKy1e2oXRa7QTW+Lpj1xj/XPeDo7BVufT/Qeq4CdtEBNbSz9LIyv
         SLJw==
X-Forwarded-Encrypted: i=1; AL+hErEk7Av3IYO8HPN/N0zWhVuSgqnbr+3l60r4LhiuW8WBgYP09FzNEw4IKQQTooje8o7gCRCosPwbVxM2BtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC2alzMsmisM7m4C1jgT2a5xMr+VTrLcM32+xpZpGLfIwggqFO
	O+fdTXXgIM56WE2x4loO8rz2qXfDSZUxirzLFqURCh+l+TWuOkX+FtqL
X-Gm-Gg: AZFdTZchwmpSzY0wR/Q+OvdsCevf1xh2PFYJWjaVBPdZlQlFRfR2XpV1l9zPNfHIy4s
	sgYosIMJXAGknnrzVknykig4OLn2p6pKU4DkkEIJ1OEs8nvdaV50exvsC0HjVRANxbE2/2MuaJB
	vaRV5XzB39ZaWTWPDLogABdFnO1Fq7POewpsn6LxNs5qi4rZyTZRT/NLZLsSTMK6KZvKu1VK6o2
	M7OaCFdSIWLTv7YyNbL05TOOPfPL0p6UzkLAEvjylHvYJ4JqHse5bE3hzaloB0rmKHC2V1Fd0ct
	mEAxctlAoNRFxbqewkUevoXoYmHnE5vM4nshKTOEoFGGcBcctY4vcxN4jm1orGfUnZp/+hDSP2+
	JTwZMBj4z4irhnUpYLZBp8TEev4EfKG0mokO4xc4CpjG6fgzfbIoCZ2yLGHSWQ6SbupRCKDlysO
	o1ZrBw5JhWG8/A6YEiTZ8QwvHunPXhPkczYTbLDWOFPKLJXb09rL3ThcxBxF/zOQrMVIK6kwLVr
	r5rrlfBvmKizAAJKAgH9EQyHNXUCaIEiQSWQV3Y797t4UZgM+R0KKsrPsKO21GmtUOry/S7PiM3
	O4FdTckQnpL+ZXAfXBcpqXm6l0oKE1DQBadAyjH4v9hIkHcl1GlI7BJcz59qT9k3mPylIyQqw78
	8WKNbNlS9DGw5dkRGgkE2lVROLXlhATeJH34jQY24SPU9DPh5UPrae5DM2obDhfcPO4JSfHgBIp
	3KYHud1LBtycQJfiNaG8+TUneLAD7Bb9yAL2aD+Bsfc9xvqKtl4bLXuUuhnKO0
X-Received: by 2002:a17:903:32c8:b0:2f1:7883:53fd with SMTP id d9443c01a7336-2f4a951792fmr28245ad.34.1797051346471;
        Fri, 11 Dec 2026 20:55:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 08/10] wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
Date: Fri, 11 Dec 2026 20:55:25 -0800
Message-ID: <20261212045527.1437149-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and set needs_binding on the interface
instead, like usb-serial does when it can't reset_resume. The USB core
then unbinds the driver right after resuming the interfaces, which
frees the queues while unregistering, before mac80211 resumes the
device, and probes it again in the PM complete phase. A reset queued
from the resume callback would instead race with the resume of the
wiphy device: the reset's unbind takes the RTNL lock and then, in
device_del(), the wiphy device lock, which the PM core holds while
wiphy_resume() waits for the RTNL lock. Treat a bus hang during the
init as a failure too, and have the control request timeout handler
leave the device to the USB core during resume instead of queueing a
reset: the reset would race with the wiphy resume the same way, and if
it ran after the device was probed again, it would reset the new
instance.

Tested on an MT7612U AP with a connected client by making the init fail
during a pm_test=devices suspend cycle: the driver was unbound right
after the failed resume and probed again in the complete phase, with no
oops or warning, and the new instance worked as an AP once hostapd was
started on it again (cfg80211 stops APs on suspend without WoWLAN).
With a control request timeout simulated during the resume instead, no
reset was queued, the driver was unbound and probed once, and the new
instance worked as an AP the same way. A timeout injected after a
successful resume still reset the device. mt76x0u is not tested.

Fixes: 9b2fd48d36e2 ("mt76x2u: run device cleanup routine if resume fails")
Fixes: e30a655ef138 ("mt76x0: move mt76x0_init_hardware in mt76x0_register_device")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x0/usb.c    | 18 +++++++++++++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_core.c  |  6 ++++++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c    | 18 +++++++++++++++++-
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 8b7a5d883551..23017eaaafff 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -324,17 +324,33 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 	struct mt76x02_dev *dev = usb_get_intfdata(usb_intf);
 	int ret;
 
+	/* Have mt76x02u_ctrl_timeout() leave a hung device to the USB core,
+	 * which unbinds and probes it again for a failed resume.
+	 */
+	set_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+
 	ret = mt76u_resume_rx(&dev->mt76);
 	if (ret < 0)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
+	if (!ret && atomic_read(&dev->mt76.bus_hung))
+		ret = -EIO;
 	if (ret)
 		goto err;
 
+	clear_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		ret);
+	usb_intf->needs_binding = 1;
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a3c5ad5b57d..38432067e54e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -324,6 +324,12 @@ static void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
 {
 	WRITE_ONCE(mdev->bus, &mt76x02u_bus_hung_ops);
 
+	/* A failed resume has the USB core probe the device again. A reset
+	 * queued here could run after that and reset the new instance.
+	 */
+	if (test_bit(MT76_STATE_SUSPEND, &mdev->phy.state))
+		return;
+
 	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
 		 err);
 	usb_queue_reset_device(to_usb_interface(mdev->dev));
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d92c6f3be983..8cdedab6587b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -141,18 +141,34 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	struct mt76x02_dev *dev = usb_get_intfdata(intf);
 	int err;
 
+	/* Have mt76x02u_ctrl_timeout() leave a hung device to the USB core,
+	 * which unbinds and probes it again for a failed resume.
+	 */
+	set_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+
 	err = mt76u_resume_rx(&dev->mt76);
 	if (err < 0)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
+	if (!err && atomic_read(&dev->mt76.bus_hung))
+		err = -EIO;
 	if (err < 0)
 		goto err;
 
+	clear_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		err);
+	intf->needs_binding = 1;
 	return err;
 }
 
-- 
2.56.1

