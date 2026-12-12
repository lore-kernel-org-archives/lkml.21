Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051342;
	b=sdjcLoN1ay9dyyFH1M++E0EYYoqLEIMtgVtMlrqbNSWkV8rDVko5RogJtkKEp42VYOtz
	 KEcFahJVDTXn8qvBl5Z81TvpBf6Atu3nD6JkCfr1hD5d4jU+vdQzbSAYb4jynsynMgpAt
	 PBZd765bGc782cZCOKhpPOhKfLLyms+QBA5+KZVUoqczGgk+P+qB6HnRymFo8km97fk8V
	 51s40QMD2BLz2S6ZsvxgnIOE7em/oW9z+zXSnCP9fxq2iAS4mvENCuC1kNd3MxbsA84we
	 9gEqyV121jh0vkZHC1OQ0FOoC0u1BcCnRP85KYNL+A1+sWX6T5SJaggba2LmpRj2w5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
	b=i7JisjnbsxLYFjjEChndu7lWxxapwrfAvEcVrtcfsl9DiGW5rfYPi1n1PbFkftov++wp
	 L3e5sBELlJgyC7sCx/z6rHRx1dzaugsnikIkK5EtHsUyGdzfys9Tg7UmD/Wr1P2UlZ2mc
	 uI6Tb95IXE6XY4UyAxk4B603jdvfbTC/TlSH7iaNCYUJU53skgKS9UQtxY0lWb0MON43u
	 wxytrvYrswZ/bGoIQtoBUzUfgwhM+u9rXTgHvpP7YM6ST0/6Wx183XN3cl/siLQhZflh3
	 sOVQoLcXS84GmW+qjancX9hGGp0nRQ0XFRuzSuEmCfdXgJDIJHKHPwchSY4wo2Kyi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKc+xxSA;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F58606A688
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F58606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKc+xxSA
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a869962so6693695ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051341; x=1797656141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=NKc+xxSAzdNDS8Unl4wAXlpNN3YFpOFrq2mmew8/hoUAXAnATBY9fKnJ+DgW522Zhd
         wW4mNkZEWpcz6PZwpdgH2UnCqwL3ZazDc28WvMhbRyRcM5ODDpnv5jADwexbtcfimCdX
         +Ramkjd558EOjG9YaMclaqkbrd7XsaColHIAPkd0sinBJOxlyRdfRjG4PuIRbOe4b5hP
         OgxC5BRAWEgBsjiZEWLgSSDiWlGTR1fxsUI14r7JXh0mHtAF13DsqVDw1FR9mqn9ZCJK
         EwYRklFFGYNaAPRx5kZgAYbMK9nHzf2VDIP1SUNOfA6uZUaEJRSFvA6gzMDbaiPXKHjW
         9Tbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051341; x=1797656141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrHI7YNNvyDaOaRWyodE/ptH+oc7j8656A6Z+TXL8U0=;
        b=Y24qHMyiZauioaEBkZjGlbDDzeJmh2b7eGavPkEKKqpgNbzpjqLZpzA0uaWm9rn/Ke
         TlrXuXjOPtpgWSOir5nW5cM65m1Jpaywv3brFeu2EfQjWkiSgX2m9GjXbAt4LOsejpKz
         RHb1yuCUpZSgK5/mqpjEgeGr9tSoKZuFdFFW+WpIZwHVdTkl1l/4sEmqFZjY/xHHq4OO
         VdQZcOwl6qSs69OSac/s7JjcqjHMLhypjQp2EllHPXkN56ou8Hc5WhZM5h51oQHg/1gB
         3i11jW6W+lhA4R4LSfnAQvoBAYXqzJRcp7ztehJQEANci/IvoQPjUGNyxippGmr7q+7B
         PHoQ==
X-Forwarded-Encrypted: i=1; AL+hErGYklEkTI18xR1GRHyfuLyPj2OKKwPf6WmmlmlrbfX4CEd5nYgqKXdb7ecnhbOQmOxXC++J2bVHw/uyVv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgSc8nGqhOZWbyvk9nACRE78b5XmvKa0Z+u8XqIziWLRF1XJHv
	I4aubcZbYD0J4gLrB9CI43KhSbzMcpWcW/lNfVaK4t/OkdiRBfsfO9B0HIdpwg==
X-Gm-Gg: AZFdTZfOlvgpy/M5MfGlsw2WIuUamZJm2V1iLsUQDpislgEdvEdHoKhFqfSe+SlSy8W
	9PYgu2UEyk9lmWQ5i/eNcdwTIRooF/Yq4difY2bXEtJGeZ78IACMym6vH3rP0p24Qe3uPHVmuUk
	XpxjG69xvlabub7aKyjg5YMIG29Ss5zFuWIBeYW/DdFv9YAUidqDmDqt7La4tm6N8/U2GMUGbB+
	X2cikpSKFZw7aUm1nL1Im6+iHwTZmlppXAtjLPPz2h8UA3KH40cKbGyWgOUa6w8ue8DFngONux0
	ej8P35oIxui0EXZP9rRzlX63q1crjaHxz/nEC1b90QfCGZ86PyBsdB67SUByvhYMa09JJGysqWS
	i7WuD35PVN2V0pAtmB8gvQaOY7FT/ozYu6udkOYlIhdhuZsilPHEPgBEbM4Gu6xLMg6MfJSjMbl
	xR76Wy8T2V8r6xXWqK2GdPywkjI/LqXIkN0zRs3sk4JKAaEUevQvrpnmyORkwsps8H0yCJAAfZL
	707aC8bP8EG8XdNRQpEgiqJGfr9uU87ErnRsP8jrgJmHeCdF/5kF4jgZJqiWHgQNUVTeJlxm//H
	w3C9dmTxJ/K1Wf8h7pF6Ldi441HrLV/1SC/jBnFPQWydCFmh53ju5OC5Cmp4tTaKsQ5bn3zHsm5
	j0hdTUB3HwR/YxBLebsdkZ7aQm6sxOakbymUAdjFqHQkp84n1T2L/xDWfWhECS7VNJVCtL/0vGm
	GCYBQ1MBSuHMWNMDGOELtEkXYIF/041F5sPLtEa4423DNtEt1Ivy680/AQGyA=
X-Received: by 2002:a17:903:41c2:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f4a92b99f2mr91005ad.28.1797051341161;
        Fri, 11 Dec 2026 20:55:41 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:40 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 04/10] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Fri, 11 Dec 2026 20:55:21 -0800
Message-ID: <20261212045527.1437149-5-rosenp@gmail.com>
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

