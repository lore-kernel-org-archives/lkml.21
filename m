Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951117;
	b=gMUUsUOo/H67fNF9tDPAoFXcEioKEDhE0DDCZs+80vtlCIdjRVxi0LR/U2Ncj3gtuCvc
	 Q5uDMnYdPrKnFL/4oxLf1ryDn+lZDc4c1q6jSDXohilTUeAvEhqPewyWtg22+vEavX3Oz
	 d8rBa3S3xgyDhn4V9gSx6LpH+c0D/OdVKz3/t/4+la05Kd1AK7xcooG+BL9BlOcUomIc2
	 v9e1Z+R7xsQmR/9d8l0mIh7FN/1uOUJ9c3m2ipNcLrBClzsPSvmUvvIIkvBVovejUMIaJ
	 MNmlPexUTpL7050yafrk0tddTfIldcKFOz+DBekdgG0WEUSL/O4vGbDfv7AIEmSO59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
	b=g1CIb2av2flhKlaBhUOo8foFViqUduAUFM5q9iYYHzbXJMjZzoumqsywH55P5bs3ifTO
	 AeJGGbDYjfWJfL6PmOTTNAR8CBvfNs0OS2lLzGhIcW0qLGXfyWzpAc8B1bqwDpZJO1faR
	 /9VMs2g5CZ6yqXc80agfwpccYux5i0fRJCUTa1L3cKuvNtcuEwByhl4ahCsBBIfRHBDDx
	 38kmz4w65QvAoOBNdQvUuIYdw2oKdfyMwclNOYpFCjGX5Ssg1GRsfaW/9GG8i8fv307x8
	 MGZ47K+4ZVerVbOf7DfluxCb7Z+WZY7hSIlp/55lhoA9QtVcQHsnbFHHouV9oOGbgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HVL/4K6z";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E06606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E06606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVL/4K6z
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so231195a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951115; x=1797555915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=HVL/4K6znRefiPHyCh80MG4rFslFvRqGmqkWv4UgL6RMDUZAFpUBE+7MHvyKWy3vv1
         ZSUHH77UL5rIRcKw3xb2gEsRznepnU2NSjWKeDh8YiPD0dT9lOj9Qhop8RsTQrPr5KB4
         ze7sTrw5dOdIx9Rf0CmGeu9uZsRGEu0f1b3Rg7j478KybipvCyPuOUzJH4LCKL/d3vpp
         vM00JgyOxD6i27fEdzcvQRwByNq4eUYQ2emV5KFTDycc3YM+f4CSSlwCi5Zhb0+T41mJ
         4ojbioy8/TTGOpn0XucN5WaZiB5kWe/3Uw5mqiiAdJSr8kTma10Wxh0IK5BvyjonN0ov
         /wcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951115; x=1797555915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=q/hF5Yo4ICLHBvL/Fy5pbEopFxB572342iscL4Hi/AmLWfdAycZir7+RnArWDfyjOJ
         1o5b8aXNPwGeK9Zv3j6AkpZLvHVku8mV8sYLY+GYTSc+f+51L29tSLg06Oz7znxP7h0K
         hHY6j/qJvpP6/BQwhbmKL5n94gswCz1z1nXfnVUa1ioUrrRYRqTuz927P/79iP9IkJHq
         g6OfMk11cqmcPNS60QxCp/ElGfB3opTQcVZwMEKw0i/u1Wf7VjkhIVwUYquKdJ71oTgu
         QjgQ3X2SrkhRubMe1JeO8C189KawUIzHtHYWDslbWzOkV/LPjwHMkDI5ZGsZmCCAFyQZ
         fpRQ==
X-Forwarded-Encrypted: i=1; AL+hErHj/OvBBfPxCoaptm2liLb2IbFpCTOHY7d8vbsBYZ/c3gmgIshVUjZ6vRRCA0yDNpCQF7Obv8Y+rOk9GcM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ovQ6eJ7TWIDla1ZPRUh1L127TLftlFsVlPslCcxTnYczwOMc2
	y1DwjOiredjr5c3qqRa2az537MFiwMGiWmqWSKCDtwnYbGuCkOJUmWNX
X-Gm-Gg: AZFdTZc42CMaZZ0Z7fIJoFpIOUodajjNJtNBy7dJBKfDeSla2lDqQmgNIrQgGixvXmz
	eGhbbhrrKnj5YEAkqdy+sC1HntoHz2gCeMbPuaAM8ZkRYv87Bx1rwsDCjxkg3/DvC5ASo5DwVhR
	rFvKuXA/vbc3vBpbNdKsI0vo+ppevYNOG687W11HkLJi9VhqcNox4i7GmxelwJbeZhRmo+BwV9s
	HT0XYnQIzqBrOfInSO/pwKad1gQ9HpX8y9kUXkOzUdBXy2jjkcqkalz7tGmItulYx5z2DT83Dty
	xPwZVC+AD3fCJNKlKlkfSJgpIDrobFrfWmZ7ZautFs0Vskg/gXzrGGQasLvrtUmvYc4GdP0BmOX
	WiocDVhFz8MtXOd1c6V7fglPpSQslWN1/XPg0Z1WuNj20+ZIAXU3xoXukA5yYcOY3tdCQbBs86u
	+Rc1Vmbc7/GQgug54OTo0PlEzDstVvrfOIS6CUz/bZaITZf6hGv6i0WqkTi9kfD3smhLN7hFSrK
	of/jRlwcAnBC+Ot5//WLWKjFamAZ5/PRH8HLnp2qDVXTZfWoyQHhIGOHP44OIZUmHfD5b2aqmMX
	LKRT+hR/e5+0GPcoPrnctSKXOInOtbn2y71/CZsKdOfdpFNNydGGk+BlRF743t+vFuEiW5JVY4+
	IOd1XkOTx4CYQDnodYeUpR5VnKCSv+sLqKmwjApy5Z9JqDQo5Vks0shXJs2IOwLXx3cq/TSOFO/
	6E3bt34xFEtwua4qK+ubSQQjtCWB3f9vp3Nnob/w==
X-Received: by 2002:a05:6a21:8285:b0:3fa:dce8:d914 with SMTP id adf61e73a8af0-41f32894d64mr1120733637.29.1796951115240;
        Thu, 10 Dec 2026 17:05:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:14 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 3/8] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Thu, 10 Dec 2026 17:05:00 -0800
Message-ID: <20261211010505.625785-4-rosenp@gmail.com>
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

When an MT7612U stops answering control requests, mt76x2u keeps issuing
them. Each register access then fails only after MT_VEND_REQ_MAX_RETRY
tries of MT_VEND_REQ_TOUT_MS, about 4 seconds, and the driver never
gives up on the device:

  mt76x2u 2-5.2:1.0: vendor request req:07 off:1718 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1798 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1134 failed:-110
  [... one every ~4 s for as long as the system stays up]

The periodic work keeps the device mutex busy with these accesses, so
the disconnect that follows blocks in mt76x02_ampdu_action() while it
holds the wiphy lock:

  INFO: task kworker/u129:39:9567 blocked for more than 122 seconds.
   mt76x02_ampdu_action+0x74/0x1f0 [mt76x02_lib]
   drv_ampdu_action+0xba/0x180 [mac80211]
   __ieee80211_stop_rx_ba_session+0xc7/0x1a0 [mac80211]
   __sta_info_destroy_part1+0x59/0x580 [mac80211]
   __sta_info_flush+0x134/0x270 [mac80211]
   ieee80211_set_disassoc+0x801/0x8f0 [mac80211]
   ieee80211_sta_connection_lost+0x5b/0xe0 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

Every nl80211 request for the wiphy then hangs too (iw, wpa_supplicant,
NetworkManager), and the desktop locks up until a reboot.

mt76u already has a way out: when a driver sets usb.ctrl_timeout, the
first request that times out on every retry marks the bus hung, and
later requests fail with -EIO at once. Only mt792x sets it so far, since
commit e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after
bus hang"). Set it for mt76x2u and mt76x0u too, to a handler that queues
a USB reset. The reset unbinds the driver and probes the device again,
or drops it if it is gone.

Like mt792x, the handler also switches the register accesses to ones
that read 0 and write nothing. A failed control request reads as ~0,
which sets every status bit: the tx status worker would spin on a tx
status FIFO that always looks valid, and keep the reset from unbinding
the driver, and the loops waiting for busy bits to clear would each run
until they time out. Also fail MCU messages early once the bus is hung:
they go over bulk endpoints, so they don't pass the check in
__mt76u_vendor_request(), and each one could otherwise wait up to two
seconds for its response. The handler is set only after the device is
registered, so a device that times out during probe still just fails
the probe instead of being reset in a loop; it is set under
usb_ctrl_mtx, as control requests can already run then.

Tested on an MT7612U AP sending TCP to a client by making one vendor
request report -ETIMEDOUT: the device was reset 0.2 seconds later and
probed again within 1.5 seconds, no iw call took longer than 0.25
seconds meanwhile, the kworkers stayed idle, and the AP worked again
afterwards. The real hang did not happen again in 40
reassociations under load after the adapter was moved to another USB
port, so this was not tested against a real hang. mt76x0u is not
tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   |  2 +
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 86 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   |  2 +
 5 files changed, 96 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 2acce121fb14..8b7a5d883551 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -279,6 +279,8 @@ static int mt76x0u_probe(struct usb_interface *usb_intf,
 	if (ret < 0)
 		goto err;
 
+	mt76x02u_set_ctrl_timeout(mdev);
+
 	return 0;
 
 err:
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
index 49ab05c1fe73..df612b38884f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
@@ -22,4 +22,5 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 void mt76x02u_tx_complete_skb(struct mt76_dev *mdev, struct mt76_queue_entry *e);
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev);
 void mt76x02u_exit_beacon_config(struct mt76x02_dev *dev);
+void mt76x02u_set_ctrl_timeout(struct mt76_dev *mdev);
 #endif /* __MT76x02_USB_H */
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..3a3c5ad5b57d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -254,6 +254,92 @@ static void mt76x02u_beacon_enable(struct mt76x02_dev *dev, bool en)
 		mt76x02u_start_pre_tbtt_timer(dev);
 }
 
+/* Register accesses of a hung device: reads return 0, writes do nothing.
+ * A failed control request reads as ~0, which would set every status bit:
+ * the tx status FIFO would always look valid, and loops waiting for busy
+ * bits to clear would run until they time out.
+ */
+static u32 mt76x02u_bus_hung_rr(struct mt76_dev *mdev, u32 offset)
+{
+	return 0;
+}
+
+static void mt76x02u_bus_hung_wr(struct mt76_dev *mdev, u32 offset, u32 val)
+{
+}
+
+static u32 mt76x02u_bus_hung_rmw(struct mt76_dev *mdev, u32 offset,
+				 u32 mask, u32 val)
+{
+	return 0;
+}
+
+static void mt76x02u_bus_hung_write_copy(struct mt76_dev *mdev, u32 offset,
+					 const void *data, int len)
+{
+}
+
+static void mt76x02u_bus_hung_read_copy(struct mt76_dev *mdev, u32 offset,
+					void *data, int len)
+{
+	memset(data, 0, len);
+}
+
+static int mt76x02u_bus_hung_wr_rp(struct mt76_dev *mdev, u32 base,
+				   const struct mt76_reg_pair *rp, int len)
+{
+	return 0;
+}
+
+static int mt76x02u_bus_hung_rd_rp(struct mt76_dev *mdev, u32 base,
+				   struct mt76_reg_pair *rp, int len)
+{
+	int i;
+
+	for (i = 0; i < len; i++)
+		rp[i].value = 0;
+
+	return 0;
+}
+
+static const struct mt76_bus_ops mt76x02u_bus_hung_ops = {
+	.rr = mt76x02u_bus_hung_rr,
+	.wr = mt76x02u_bus_hung_wr,
+	.rmw = mt76x02u_bus_hung_rmw,
+	.write_copy = mt76x02u_bus_hung_write_copy,
+	.read_copy = mt76x02u_bus_hung_read_copy,
+	.wr_rp = mt76x02u_bus_hung_wr_rp,
+	.rd_rp = mt76x02u_bus_hung_rd_rp,
+	.type = MT76_BUS_USB,
+};
+
+/* Called with usb_ctrl_mtx held when a control request has timed out on
+ * every retry. mt76u has already set bus_hung, so MCU messages fail at
+ * once; switch the register accesses off too, instead of letting each one
+ * fail after seconds while the driver and wiphy locks are held. Then reset
+ * the device: that unbinds and probes it again, or drops it if it is gone
+ * for good.
+ */
+static void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	WRITE_ONCE(mdev->bus, &mt76x02u_bus_hung_ops);
+
+	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
+		 err);
+	usb_queue_reset_device(to_usb_interface(mdev->dev));
+}
+
+/* Set the handler under usb_ctrl_mtx, which control requests run under: the
+ * device is already registered, so they can run concurrently.
+ */
+void mt76x02u_set_ctrl_timeout(struct mt76_dev *mdev)
+{
+	mutex_lock(&mdev->usb.usb_ctrl_mtx);
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+	mutex_unlock(&mdev->usb.usb_ctrl_mtx);
+}
+EXPORT_SYMBOL_GPL(mt76x02u_set_ctrl_timeout);
+
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev)
 {
 	static const struct mt76x02_beacon_ops beacon_ops = {
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
index 6f931d483bd6..8a729569e99c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
@@ -79,6 +79,11 @@ __mt76x02u_mcu_send_msg(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 	}
 
+	if (atomic_read(&dev->bus_hung)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (wait_resp) {
 		seq = ++dev->mcu.msg_seq & 0xf;
 		if (!seq)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 3e53b357858c..d92c6f3be983 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -102,6 +102,8 @@ static int mt76x2u_probe(struct usb_interface *intf,
 	if (err < 0)
 		goto err;
 
+	mt76x02u_set_ctrl_timeout(mdev);
+
 	return 0;
 
 err:
-- 
2.56.1

