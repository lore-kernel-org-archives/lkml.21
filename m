Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951121;
	b=203xtQfigZZ++rup10Z0EuXutY3ia/GOrmwGACl9yG3iuHaQI6idWeDUYyrLBms3S4Eh
	 IFnAbt0g5Q8spLpJj+WE499QgLb111OZAKNfBcPoASt4EPmDfUGpOLdnCWi6Vd6W43Xd+
	 6KIjT4pdsNqw25fhaGISRQRhjz8cuQAk255tmsVqDXgdQVvz7P84huAA3F29R+eBOTMY8
	 bhL3W89PROUc1ET7yuIqK1pSDUGz8+AYgAOJi7JaKUqdewIoXvIhULTdEsqRgqQpZnnWc
	 C0IyTlS4WGPGJyrK7jr6ZUWjB4TQZhDvAxoEYO3jdD0ggTKh9+ZoOm+iGqwn/2SJOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
	b=INq1vFv+wIUWHc+M8j3ZmWMbahs4IlIqKiWb/xTQMhbCRTCImN3HbqSqXzTjkYP107/1
	 lKkqs5lLcoX32m8y0ELefvRjc4Bs/ZTF80mYuJtL5Q0PPgs4Fk2pIy9ju52TkJ1/NcG9s
	 2bE1RvJxin8g18exIsz1QGARNhmXlIOnNMmF9fBdF2GKmN/ry9Om7oS06BvQV9VV2LE/w
	 6yZR6tqONmFU5vRBSK/1PaoaH+MbQxqUVokcPOJxiB+6BcuHKEw6b+eL/uTP4fHe2vzCj
	 ILe61YwpSv0XDgAMfiOK5PyPmCsAB3afmu0C1ROuwtwiRQFOawYWlRv3LpMQzDArzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEVC9mp;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D0A606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D0A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEVC9mp
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so175520b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951121; x=1797555921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=ilEVC9mpN2Nti+/jtrF+IrMiuXXs0bd3tRAP301Oo2I2b1LPXxIBk7pTqPT0dk55Jh
         XH1GWEk/eu9kwXkTnOV0GizDeuZkyhGNCZ/Fr7w+IqmRgXgRa2Y5e/G2bQ6TWwa16uZc
         r2N5DIaf/tYA8s5kkJuFqLEMqI+snPEUAu8hTakBcfKRAYerj7h59Q6wCfxlQLUH3Ch7
         Lh/vwa4ZB2i/9zBcws2WPzXICFlgUjyc5reW9Y+5hDPf3HjHeaQhhMWQTuWsOWBLncOp
         wPaau3z1rGizI1eslegMSmN21Prb7nzA+FTo8t6qV86CgAh8Jla+XAkzzlFK8cu9BN0Q
         z4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951121; x=1797555921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=TU0ZKdD1wvD3tlI1eQX+d7EOMpMN+qkTJvpUpE2kTfqtBOMMG29bmcHuTK1o/eEUqM
         gV9m3cKdY4cSmvptbYELARrhc1K9NgQYR5who0njLa9vchbN33wJxw+20xG1JfX1ISbv
         VHwfn02Q8dUWhTI8tLnLH0NyjIUknLotZ0dhypYvNnAXCKkkd+YznZlvS+MeO5pScCjb
         LHKkVAEX2dNWJoNSGZupfixZltG6dvRzf2abkZf9hyzDWmXvWlk+2DQv7AfJ+ZIA7WY5
         eRe2tUz5rs5nFEuh6GOh4VvT8hB7gtdrVrzBFQy5S0b9aYj7JzA+9VtNiu08bRfcdBki
         cEEQ==
X-Forwarded-Encrypted: i=1; AL+hErG1DQLw+N08UCqUSbmY9AaBkfBI/BpSrl+xrny39LT1b2djPy2FHb0ORP+AwA03uCKaoG18osso1q5L5dQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o7jNVrTibbeC8QVomtxaN9vhsb7VTIT8y96KMDGKVjTeQR5vP
	urtPSgZF237B7roNzR2xUFbjp58RfiC/T/p0rpIxo67jL45YDoE3zIPw
X-Gm-Gg: AZFdTZcQch3m7HtP3He9qbEsWrMBVAZfTghvRKgjgvI3EaEn5mjkIAWXVHxQtPFceTQ
	hv5ijMFogii8DItH50GYDDoobo/DWki5Me4xL7AlLIEMYJreW+vereXtE0oiY5xK5cOPW+HVET2
	yIC7D+P9ONG+1oYlBDDJeI6ki4oc6nX8kGr+isT2UVhx332Pg+bj70/oMFkfMyjPYGXEoz7u8Ke
	Kn2Jm6KopcH+1KayKluOIiREVGCzVscPyg0eFdmWeP8BRjs2Mx+TsCv6Kpoo208sviZYhjg3jQy
	iNZpkbcvbEM096ZbNaNgYwdvFoXaj4yMvH9ZVUbeYCLIDcWL0ZZntiyjc/2OUlvzGCj29o4xgbl
	vjrjHn60hTKOaNOOn1XWvSzLt7ar1yOZTVkTWbxqOKTlx16QMPRezrc3LWUGb9uZ5s0rIqwwgFN
	NE5rCFj/iMBAtL68Vgs9+H83IiQfKc8p7F09e5eG6NE12OHm8Kuh519e3fRcai+UHY4PAMAzbDV
	qkdeHOfuwgMWJB1HjcKZTwlr2MawnvREeNxXWw7IvCXKJCu/IIdfprc76d/vhv4X/30/a20P8Mx
	rRVYX9SwiJ/nnaWHTqlnAPBN+jN5xlplWhCOnzMs2JD8TqsVvz5nXpFcCy97c3SGST7Nk+oar6H
	49R2WU2Siot4rzv7bKemu2W0RYdtUFHih9ah6jlJzku/DQ8pPkeErcbgDvN/tF/mB3P/u/rDmx7
	vMcX6XVMpEhOCDZsOa0+j7E0uRkfv4edG44BjZIA==
X-Received: by 2002:a05:6300:210f:b0:41e:acf5:af0 with SMTP id adf61e73a8af0-41f336c55f1mr910620637.67.1796951120648;
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 7/8] wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
Date: Thu, 10 Dec 2026 17:05:04 -0800
Message-ID: <20261211010505.625785-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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
init as a failure too, so that a reset queued by the control request
timeout handler finds the driver unbound.

Tested on an MT7612U AP with a connected client by making the init fail
during a pm_test=devices suspend cycle: the driver was unbound right
after the failed resume, probed again in the complete phase, and the
AP worked again, with no oops or warning. mt76x0u is not tested.

Fixes: 9b2fd48d36e2 ("mt76x2u: run device cleanup routine if resume fails")
Fixes: e30a655ef138 ("mt76x0: move mt76x0_init_hardware in mt76x0_register_device")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 12 +++++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 12 +++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 8b7a5d883551..894c9ffc84e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -329,12 +329,22 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
+	if (!ret && atomic_read(&dev->mt76.bus_hung))
+		ret = -EIO;
 	if (ret)
 		goto err;
 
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
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d92c6f3be983..0b6c410ba690 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -146,13 +146,23 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
+	if (!err && atomic_read(&dev->mt76.bus_hung))
+		err = -EIO;
 	if (err < 0)
 		goto err;
 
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

