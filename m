Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161689;
	b=nWSpoVaDk3BPgOzhyajYPgPsdbt6vJXDRO5tEBsSqs/G2LmSsVwf5QSh0wGNrFAOsV74
	 bAf/OE+B1CghQzAITqIqe4+fLW0z5N/YEC93SzAJevQHLuF9WKLaUopTl4j1fjES9Biki
	 e3Wy6IkdrA6SroVcvqxVjOB8lTwvmpJ7Qf9zbOomKr13rW+6EIMe9FadEcXdSDP2lc4M5
	 RuiNS0BcqA14bVMGBepmsx9YFkmjcYAJnVKE8tjE469mP4j57Br2C4lWySLHhc71bIcXk
	 fdvsTLpOcW5JGzoL1czsyYsGAVbRgVn7TN8bwV+f4MtyTctmNsTEYUwqslxI/5eh/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=88FMjcmDxP/hmDOQUgIio0iqerjrJdQEYQp4WdIxM7Q=;
	b=SynAT7GrJpi34IIN2IHWTK60NnSuHr3nOdcBqZYLM7VUmLLa/VRkGJZMiueSZBSTk0ak
	 ECax/yxytvasxVfQqvTnBYPJmbHoMnE9rfb4Yu/gPOTzjZR7za8ppJ/DSf/mMNdNNWI6c
	 MsUhukBpkCaYi+/fk1yn+V72kBx1KDJjfW1xuk/MsGMa0wW8p4S3XYkHhiPO4uH1q178R
	 7DCaclXIe+H8oXVTi6YBRc7WbQbeKC5zMA3zbB80t99P0G84bPyCp/iSAMX3Onuq0sAHI
	 3zMCz2Wm6TIipYteS98J1qGRDICSsV93bqJcs04h2OsxF+GFZIYVk8FuRWkcTnqM8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so8nG5mP;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8022760A5BE9
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8022760A5BE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so8nG5mP
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a574bffso395630266b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161687; x=1797766487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88FMjcmDxP/hmDOQUgIio0iqerjrJdQEYQp4WdIxM7Q=;
        b=so8nG5mPJU5E1bTelM4L1OQslSuo8S0Z1CDSzlblfHf8qx+v7iEJyLLBwEKAQ/QO2Z
         8vDPNyKaa0ogPJ/T/QhBFPevDqs9xTC1uPpRD547OX78vvdAz3ZKiu9D1v2qdE2YRfQE
         j7ib+im+q2DDtzgyPmnD1w3u9k9Te7UVQngERtJHzKNFlom18mRohMKnAq5k6CzMmPUg
         5nfhulSI3jbbuNjn6oGgktP15vgX7uXyiAMGwCsYr8COgM+Su6eKqP/erElOrF/0j8qq
         TvFI6Scj7KLW3wb3TPGmLF0dB0Aaslcff5wxFp7uGaYZCXrXjrvfF1N4Gp1apw1iHXHl
         wQNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161687; x=1797766487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=88FMjcmDxP/hmDOQUgIio0iqerjrJdQEYQp4WdIxM7Q=;
        b=n3t+Fx+T/nEZ9vGYz37WrNB60DgQhDvLgAn2PdmV8i3kkZ5g1tPKSH6ZoX2R+KLE3d
         MUYC+8vm9J/H1fbL365nEdS6ZkzdDlVpZ5bempopt0ZAXlm13iH1mPTdhZ3nHXOSepqF
         CJy0DSHu0wTnmsVogcM7+fiH849eFnojqMGdKfxBxvsjtzuTHenAhBpXxE/RoV3jXsMC
         4488KJmrmvMla8Y+O4S5ZSXLqafcW9v4SD/EcN5LWhhZIFmJ2e7yHfM/iirkic+weioK
         /gOTmIPzOfpbLvP89rTDji4A3+i+2i1D3OQNLB5x6tiCIGgyurkcU+XX1wNP8ZY3wNoV
         caBw==
X-Forwarded-Encrypted: i=1; AL+hErEnteGkE4gKaZYkmOE6Ly0W0j+P/OYK+/4lXlIkROB2/O0XryNAgvz/UnHSlZxlIa6PXKQJv8Axb8WwBtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENcszKomMbxf2A9GaKujJXw/yHT2M4/5ER8voELbqouQiYjaPg
	ogjwb2fy/yvPt5NNJfaDZ0IWK9UUMfk6x/qxxGWQeBdTXycZAqz9/H2e
X-Gm-Gg: AZFdTZftfir3boVrLjIcH5NSvZTf+WfbsMp0s3LWnoknBSznF4fURo7Vu06NDb5epvN
	micQmM8/Skw9prxBPY0am7Maolo87oyaDNKiRPKNithJbDzNXi1Ix4wMkQmW5PM6LMb6Oo7Ta/b
	eCtUFM98p8kX6PbmbHgz3gpwCOoh0cT67oJXVWuRQ8boX29mI5fZkPuFjFw6WE+09gfGHtQ0/Fb
	cyMKV/VXi+QTabEZrqc284Vx8FtFl+EL6eOMoG2G2s4a75fYwXXwlcYHQPDEXoooEZtBhaZqJIK
	YnJMkp8NqoZ8i4sn/Vb2NIxly3HAzOjOC8Jw5AftRVwTKeHh819UuXDgQQDqOxQ5f5KYA6Mfrc4
	9nc0s8+RWTjKfjiHx15wYfz66SCTd7BJ12HZPKnKFjAZEJbe21/0loVJgMg2iPX+Oka166Z8hFP
	Rgv1MU9p6kwXSfwi5YdSKJV4rBRi2FM4mbBkdqCsTTCgti03SlZRDylc2vyB0koa9HZ4GazBcJC
	TUMVLkrmn2sVMacevGvzK67WnI99dqbGN0My6ead6f2+wTupQ2GlFbn9a3lDeFZUdCThin1WBvj
	PXkQtTzLMsYTBlZi5sBSDtMt4EEwhyUb3gzp2B5WyqGoKiyM
X-Received: by 2002:a05:6402:2742:b0:6bc:a8dc:54d9 with SMTP id 4fb4d7f45d1cf-6c3c5ddd163mr1501670a12.22.1797161686859;
        Sun, 13 Dec 2026 03:34:46 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031576a12.31.2026.12.13.03.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:46 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 17/25] wifi: brcmax: add core, firmware and microcode loading
Date: Sun, 13 Dec 2026 12:33:52 +0100
Message-ID: <20261213113411.2139181-18-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add the bcma driver, the firmware file parser, the microcode and SMC
download and the PHY op lists from the firmware file.

The firmware file brcm/bcm47622-d11.bin holds the microcode, the
initvals and the PHY and radio init data of the vendor driver. It has
a small header and typed sections, see ucode.c.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 ++
 .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++++++++++
 4 files changed, 774 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
new file mode 100644
index 000000000000..9657718b9c80
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Broadcom 802.11ax SoftMAC driver for the embedded d11 core of BCM47622.
+ */
+
+#include <linux/bitops.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+/* handled in NAPI, masked while it runs */
+#define BRCMAX_MI_NAPI	(MI_DMAINT | MI_TFS)
+
+u32 brcmax_r32(struct brcmax *bx, u16 off)
+{
+	return bcma_read32(bx->core, off);
+}
+
+void brcmax_w32(struct brcmax *bx, u16 off, u32 val)
+{
+	bcma_write32(bx->core, off, val);
+}
+
+u16 brcmax_r16(struct brcmax *bx, u16 off)
+{
+	return bcma_read16(bx->core, off);
+}
+
+void brcmax_w16(struct brcmax *bx, u16 off, u16 val)
+{
+	bcma_write16(bx->core, off, val);
+}
+
+void brcmax_cflags(struct brcmax *bx, u32 mask, u32 val)
+{
+	u32 v = bcma_aread32(bx->core, BCMA_IOCTL);
+
+	bcma_awrite32(bx->core, BCMA_IOCTL, (v & ~mask) | (val & mask));
+}
+
+static void brcmax_rx_mask(struct brcmax *bx, bool mask)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&bx->irq_lock, flags);
+	bx->rx_masked = mask;
+	brcmax_w32(bx, D11_MACINTMASK,
+		   mask ? bx->intmask & ~BRCMAX_MI_NAPI : bx->intmask);
+	spin_unlock_irqrestore(&bx->irq_lock, flags);
+}
+
+static irqreturn_t brcmax_isr(int irq, void *data)
+{
+	struct brcmax *bx = data;
+	unsigned long st;
+	unsigned int bit;
+
+	st = brcmax_r32(bx, D11_MACINTSTATUS) & bx->intmask;
+	if (!st)
+		return IRQ_NONE;
+	brcmax_w32(bx, D11_MACINTSTATUS, st);
+	for_each_set_bit(bit, &st, 32)
+		bx->irq_count[bit]++;
+	if (st & MI_MACSSPNDD)
+		complete(&bx->suspended);
+	if (st & MI_BG_NOISE)
+		brcmax_noise_irq(bx);
+	if (st & MI_DTIM_TBTT)
+		queue_work(system_highpri_wq, &bx->dtim_work);
+	if (st & MI_GP0) {
+		/* PSM watchdog: the ucode is dead until the next probe */
+		dev_err(&bx->core->dev, "ucode fatal error, pc %#x\n",
+			brcmax_r16(bx, D11_PSM_PC));
+		spin_lock(&bx->irq_lock);
+		bx->intmask &= ~MI_GP0;
+		brcmax_w32(bx, D11_MACINTMASK, bx->intmask);
+		spin_unlock(&bx->irq_lock);
+	}
+	if (st & MI_DMAINT) {
+		unsigned long fst = brcmax_r32(bx, D11_INTSTAT_FIFO0);
+
+		brcmax_w32(bx, D11_INTSTAT_FIFO0, fst);
+		for_each_set_bit(bit, &fst, 32)
+			bx->fifo0_count[bit]++;
+	}
+	if (st & BRCMAX_MI_NAPI) {
+		if (napi_schedule_prep(&bx->napi)) {
+			brcmax_rx_mask(bx, true);
+			__napi_schedule(&bx->napi);
+		}
+	}
+	return IRQ_HANDLED;
+}
+
+static void brcmax_irq_off(struct brcmax *bx)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&bx->irq_lock, flags);
+	bx->intmask = 0;
+	brcmax_w32(bx, D11_MACINTMASK, 0);
+	spin_unlock_irqrestore(&bx->irq_lock, flags);
+	free_irq(bx->core->irq, bx);
+	cancel_work_sync(&bx->dtim_work);
+}
+
+static int brcmax_napi_poll(struct napi_struct *napi, int budget)
+{
+	struct brcmax *bx = container_of(napi, struct brcmax, napi);
+	int n;
+
+	brcmax_tx_status_poll(bx);
+	n = brcmax_dma_rx_poll(bx, budget);
+	if (n < budget && napi_complete_done(napi, n))
+		brcmax_rx_mask(bx, false);
+	return n;
+}
+
+static int brcmax_probe(struct bcma_device *core)
+{
+	struct brcmax *bx;
+	int ret;
+
+	if (core->id.rev != 130) {
+		dev_err(&core->dev, "d11 rev %u not supported\n", core->id.rev);
+		return -ENODEV;
+	}
+
+	bx = brcmax_mac80211_alloc(&core->dev);
+	if (!bx)
+		return -ENOMEM;
+	bx->core = core;
+	mutex_init(&bx->lock);
+	spin_lock_init(&bx->irq_lock);
+	init_completion(&bx->suspended);
+	init_completion(&bx->noise_done);
+	bcma_set_drvdata(core, bx);
+
+	bx->napi_dev = alloc_netdev_dummy(0);
+	if (!bx->napi_dev) {
+		ret = -ENOMEM;
+		goto err_free;
+	}
+	netif_napi_add(bx->napi_dev, &bx->napi, brcmax_napi_poll);
+	napi_enable(&bx->napi);
+
+	ret = brcmax_hw_up(bx);
+	if (ret)
+		goto err_napi;
+
+	ret = brcmax_sts_init(bx);
+	if (ret)
+		dev_warn(&core->dev, "no PHY RX status (%d), no signal\n", ret);
+
+	ret = request_irq(core->irq, brcmax_isr, 0, dev_name(&core->dev), bx);
+	if (ret)
+		goto err_hw;
+	bx->intmask = MI_MACSSPNDD | MI_DMAINT | MI_TFS | MI_BG_NOISE | MI_GP0 |
+		      MI_DTIM_TBTT;
+	brcmax_w32(bx, D11_MACINTMASK, bx->intmask);
+	brcmax_debugfs_init(bx);
+
+	ret = brcmax_mac80211_register(bx);
+	if (ret) {
+		dev_err(&core->dev, "mac80211 register failed: %d\n", ret);
+		goto err_irq;
+	}
+	return 0;
+
+err_irq:
+	brcmax_debugfs_exit(bx);
+	brcmax_irq_off(bx);
+err_hw:
+	napi_disable(&bx->napi);
+	brcmax_sts_exit(bx);
+	brcmax_hw_down(bx);
+	goto err_del;
+err_napi:
+	napi_disable(&bx->napi);
+err_del:
+	netif_napi_del(&bx->napi);
+	free_netdev(bx->napi_dev);
+err_free:
+	brcmax_mac80211_free(bx);
+	return ret;
+}
+
+static void brcmax_remove(struct bcma_device *core)
+{
+	struct brcmax *bx = bcma_get_drvdata(core);
+
+	brcmax_mac80211_unregister(bx);
+	brcmax_debugfs_exit(bx);
+	brcmax_irq_off(bx);
+	napi_disable(&bx->napi);
+	brcmax_sts_exit(bx);
+	brcmax_hw_down(bx);
+	netif_napi_del(&bx->napi);
+	free_netdev(bx->napi_dev);
+	brcmax_mac80211_free(bx);
+}
+
+static const struct bcma_device_id brcmax_tbl[] = {
+	BCMA_CORE(BCMA_MANUF_BCM, BCMA_CORE_80211, 130, BCMA_ANY_CLASS),
+	{},
+};
+MODULE_DEVICE_TABLE(bcma, brcmax_tbl);
+
+static struct bcma_driver brcmax_driver = {
+	.name = KBUILD_MODNAME,
+	.id_table = brcmax_tbl,
+	.probe = brcmax_probe,
+	.remove = brcmax_remove,
+};
+
+static int __init brcmax_init(void)
+{
+	return bcma_driver_register(&brcmax_driver);
+}
+module_init(brcmax_init);
+
+static void __exit brcmax_exit(void)
+{
+	bcma_driver_unregister(&brcmax_driver);
+	brcmax_debugfs_cleanup();
+}
+module_exit(brcmax_exit);
+
+MODULE_DESCRIPTION("Broadcom 802.11ax SoftMAC driver for BCM47622");
+MODULE_LICENSE("GPL");
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
new file mode 100644
index 000000000000..4490f662f707
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
@@ -0,0 +1,313 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Interpreter for PHY/radio op lists. One op is 16 bytes, little endian:
+ * u8 op, u8 width, u16 a, u16 b, u16 reserved (0), u64 val.
+ *
+ * A mark op splits a list into parts: the driver does a native step
+ * (cal start, pulse, poll) at each mark and runs the parts one by one.
+ */
+
+#include <linux/delay.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+enum brcmax_op {
+	BRCMAX_OP_PHY_WRITE = 1,
+	BRCMAX_OP_PHY_MOD,
+	BRCMAX_OP_RADIO_WRITE,
+	BRCMAX_OP_RADIO_MOD,
+	BRCMAX_OP_TBL_WRITE,
+	BRCMAX_OP_DELAY,
+	BRCMAX_OP_MARK,
+};
+
+#define BRCMAX_OP_DELAY_MAX	10000
+#define BRCMAX_SEQ_DELAY_MAX	100000		/* per list, in us */
+#define BRCMAX_TBL_HANG		0x2e
+
+struct brcmax_seq_op {
+	u8 op;
+	u8 width;
+	u16 a;
+	u16 b;
+	u64 val;
+};
+
+static bool brcmax_seq_parse(const u8 *p, struct brcmax_seq_op *o)
+{
+	o->op = p[0];
+	o->width = p[1];
+	o->a = get_unaligned_le16(p + 2);
+	o->b = get_unaligned_le16(p + 4);
+	o->val = get_unaligned_le64(p + 8);
+
+	if (get_unaligned_le16(p + 6))
+		return false;
+
+	switch (o->op) {
+	case BRCMAX_OP_PHY_WRITE:
+	case BRCMAX_OP_RADIO_WRITE:
+		return o->width == 16 && !o->b && o->val <= U16_MAX;
+	case BRCMAX_OP_PHY_MOD:
+	case BRCMAX_OP_RADIO_MOD:
+		return o->width == 16 && o->val <= U16_MAX;
+	case BRCMAX_OP_TBL_WRITE:
+		return brcmax_tbl_width_ok(o->width) &&
+		       !(o->val >> (o->width - 1) >> 1);
+	case BRCMAX_OP_DELAY:
+		return !o->width && !o->a && !o->b &&
+		       o->val <= BRCMAX_OP_DELAY_MAX;
+	case BRCMAX_OP_MARK:
+		return !o->width && !o->a && !o->b && !o->val;
+	default:
+		return false;
+	}
+}
+
+/*
+ * Safety net for op lists: no access to registers that hang the bus
+ * (bits 0) and no bits that start a sequence or a cal.
+ */
+static const struct {
+	u8 op;
+	u16 addr;
+	u16 bits;
+} brcmax_seq_deny[] = {
+	{ BRCMAX_OP_PHY_WRITE, 0x400f, 0 },
+	{ BRCMAX_OP_PHY_WRITE, 0x1202, 0 },
+	{ BRCMAX_OP_PHY_WRITE, 0x4011, 0 },
+	{ BRCMAX_OP_PHY_WRITE, 0x5202, 0 },
+	/* RFSeq, TX-IQ/LO cal, RX-IQ estimate, PAPD cal, sample play */
+	{ BRCMAX_OP_PHY_WRITE, 0x0402, 0xffff },
+	{ BRCMAX_OP_PHY_WRITE, 0x0380, 0xffff },
+	{ BRCMAX_OP_PHY_WRITE, 0x0270, BIT(0) },
+	{ BRCMAX_OP_PHY_WRITE, 0x0124, 0xffff },
+	{ BRCMAX_OP_PHY_WRITE, 0x0460, BIT(1) | BIT(0) },
+	/* SMC reset and run, only in brcmax_smc_download() */
+	{ BRCMAX_OP_PHY_WRITE, ACPHY_SMC_CTL0, BIT(15) },
+	{ BRCMAX_OP_PHY_WRITE, ACPHY_SMC_CTL1, BIT(1) | BIT(0) },
+	{ BRCMAX_OP_PHY_WRITE, ACPHY_SMC_CTL2, BIT(1) },
+	/* AFE cal (both cores), VCO-Cal, R-Cal and RC-Cal start */
+	{ BRCMAX_OP_RADIO_WRITE, 0x0a2, BIT(3) | BIT(2) },
+	{ BRCMAX_OP_RADIO_WRITE, 0x2a2, BIT(3) | BIT(2) },
+	{ BRCMAX_OP_RADIO_WRITE, 0x82a, BIT(0) },
+	{ BRCMAX_OP_RADIO_WRITE, 0x87c, BIT(0) },
+	{ BRCMAX_OP_RADIO_WRITE, 0x2ee, BIT(0) },
+	{ BRCMAX_OP_RADIO_WRITE, 0x2f0, BIT(0) },
+	/* DC cal start, idacc and dcoe pulses (core 0 and 1) */
+	{ BRCMAX_OP_PHY_WRITE, 0x0164, BIT(15) },
+	{ BRCMAX_OP_PHY_WRITE, 0x0754, BIT(0) },
+	{ BRCMAX_OP_PHY_WRITE, 0x0954, BIT(0) },
+	{ BRCMAX_OP_PHY_WRITE, 0x07cd, BIT(15) },
+	{ BRCMAX_OP_PHY_WRITE, 0x09cd, BIT(15) },
+};
+
+static bool brcmax_seq_denied(const struct brcmax_seq_op *o)
+{
+	u16 bits = o->val;
+	unsigned int i;
+	u8 op;
+
+	switch (o->op) {
+	case BRCMAX_OP_PHY_MOD:
+		bits &= o->b;
+		op = BRCMAX_OP_PHY_WRITE;
+		break;
+	case BRCMAX_OP_RADIO_MOD:
+		bits &= o->b;
+		op = BRCMAX_OP_RADIO_WRITE;
+		break;
+	case BRCMAX_OP_PHY_WRITE:
+	case BRCMAX_OP_RADIO_WRITE:
+		op = o->op;
+		break;
+	case BRCMAX_OP_TBL_WRITE:
+		return o->a == BRCMAX_TBL_HANG;
+	default:
+		return false;
+	}
+	for (i = 0; i < ARRAY_SIZE(brcmax_seq_deny); i++)
+		if (brcmax_seq_deny[i].op == op &&
+		    brcmax_seq_deny[i].addr == o->a &&
+		    (!brcmax_seq_deny[i].bits || bits & brcmax_seq_deny[i].bits))
+			return true;
+	return false;
+}
+
+static void brcmax_seq_exec(struct brcmax *bx, const struct brcmax_seq_op *o)
+{
+	switch (o->op) {
+	case BRCMAX_OP_PHY_WRITE:
+		brcmax_phy_write(bx, o->a, o->val);
+		break;
+	case BRCMAX_OP_PHY_MOD:
+		brcmax_phy_mod(bx, o->a, o->b, o->val);
+		break;
+	case BRCMAX_OP_RADIO_WRITE:
+		brcmax_radio_write(bx, o->a, o->val);
+		break;
+	case BRCMAX_OP_RADIO_MOD:
+		brcmax_radio_mod(bx, o->a, o->b, o->val);
+		break;
+	case BRCMAX_OP_TBL_WRITE:
+		brcmax_tbl_write(bx, o->a, o->b, o->width, o->val);
+		break;
+	case BRCMAX_OP_DELAY:
+		fsleep(o->val);
+		break;
+	}
+}
+
+/* value of the register an op writes, for brcmax_seq_run_save() */
+static u16 brcmax_seq_read(struct brcmax *bx, const struct brcmax_seq_op *o)
+{
+	if (o->op == BRCMAX_OP_PHY_WRITE || o->op == BRCMAX_OP_PHY_MOD)
+		return brcmax_phy_read(bx, o->a);
+	return brcmax_radio_read(bx, o->a);
+}
+
+/* put back the bits an op changed */
+static void brcmax_seq_undo(struct brcmax *bx, const struct brcmax_seq_op *o,
+			    u16 val)
+{
+	u16 mask = U16_MAX;
+
+	if (o->op == BRCMAX_OP_PHY_MOD || o->op == BRCMAX_OP_RADIO_MOD)
+		mask = o->b;
+	if (o->op == BRCMAX_OP_PHY_WRITE || o->op == BRCMAX_OP_PHY_MOD)
+		brcmax_phy_mod(bx, o->a, mask, val);
+	else
+		brcmax_radio_mod(bx, o->a, mask, val);
+}
+
+static bool brcmax_seq_saveable(const struct brcmax_seq_op *o)
+{
+	switch (o->op) {
+	case BRCMAX_OP_PHY_WRITE:
+	case BRCMAX_OP_PHY_MOD:
+	case BRCMAX_OP_RADIO_WRITE:
+	case BRCMAX_OP_RADIO_MOD:
+	case BRCMAX_OP_MARK:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/*
+ * All ops are checked first, so a bad list does not run half way.
+ * part < 0 runs the whole list (marks do nothing), else only the ops
+ * after mark number part (part 0: before the first mark).
+ * With save, the list may only have PHY/radio ops and save[i] gets the
+ * register value before op i. With undo, the ops of the part are undone
+ * from undo[] in reverse order instead.
+ */
+static int __brcmax_seq_run(struct brcmax *bx, const u8 *ops, size_t len,
+			    int part, u16 *save, const u16 *undo)
+{
+	size_t i, n = len / BRCMAX_OP_LEN;
+	struct brcmax_seq_op o;
+	int marks = 0;
+	u64 delay = 0;
+
+	if (len % BRCMAX_OP_LEN) {
+		dev_err(&bx->core->dev, "seq length %zu invalid\n", len);
+		return -EINVAL;
+	}
+	for (i = 0; i < n; i++) {
+		if (!brcmax_seq_parse(ops + i * BRCMAX_OP_LEN, &o)) {
+			dev_err(&bx->core->dev, "seq op %zu invalid\n", i);
+			return -EINVAL;
+		}
+		if (brcmax_seq_denied(&o)) {
+			dev_err(&bx->core->dev, "seq op %zu: %#x not allowed\n",
+				i, o.a);
+			return -EPERM;
+		}
+		if ((save || undo) && !brcmax_seq_saveable(&o)) {
+			dev_err(&bx->core->dev, "seq op %zu: no undo\n", i);
+			return -EINVAL;
+		}
+		if (o.op == BRCMAX_OP_DELAY)
+			delay += o.val;
+		if (o.op == BRCMAX_OP_MARK)
+			marks++;
+	}
+	if (delay > BRCMAX_SEQ_DELAY_MAX) {
+		dev_err(&bx->core->dev, "seq delay %llu us too long\n", delay);
+		return -EINVAL;
+	}
+	if (part > marks) {
+		dev_err(&bx->core->dev, "seq part %d missing\n", part);
+		return -EINVAL;
+	}
+	if (undo) {
+		for (i = n; i-- > 0;) {
+			brcmax_seq_parse(ops + i * BRCMAX_OP_LEN, &o);
+			if (o.op == BRCMAX_OP_MARK)
+				marks--;
+			else if (marks == part)
+				brcmax_seq_undo(bx, &o, undo[i]);
+		}
+		return 0;
+	}
+	for (i = 0, marks = 0; i < n; i++) {
+		brcmax_seq_parse(ops + i * BRCMAX_OP_LEN, &o);
+		if (o.op == BRCMAX_OP_MARK) {
+			marks++;
+			continue;
+		}
+		if (part >= 0 && marks != part)
+			continue;
+		if (save)
+			save[i] = brcmax_seq_read(bx, &o);
+		brcmax_seq_exec(bx, &o);
+	}
+	return 0;
+}
+
+/* value of the last table write to id/off in a list, -ENOENT if none */
+int brcmax_seq_find_tbl(const struct brcmax_fw_sect *s, u16 id, u16 off,
+			u64 *val)
+{
+	struct brcmax_seq_op o;
+	int ret = -ENOENT;
+	size_t i;
+
+	for (i = 0; i + BRCMAX_OP_LEN <= s->len; i += BRCMAX_OP_LEN) {
+		if (!brcmax_seq_parse(s->data + i, &o))
+			return -EINVAL;
+		if (o.op == BRCMAX_OP_TBL_WRITE && o.a == id && o.b == off) {
+			*val = o.val;
+			ret = 0;
+		}
+	}
+	return ret;
+}
+
+int brcmax_seq_run(struct brcmax *bx, const u8 *ops, size_t len)
+{
+	return __brcmax_seq_run(bx, ops, len, -1, NULL, NULL);
+}
+
+int brcmax_seq_run_part(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			unsigned int part)
+{
+	return __brcmax_seq_run(bx, s->data, s->len, part, NULL, NULL);
+}
+
+/* like brcmax_seq_run_part(), save has s->len / BRCMAX_OP_LEN entries */
+int brcmax_seq_run_save(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			unsigned int part, u16 *save)
+{
+	return __brcmax_seq_run(bx, s->data, s->len, part, save, NULL);
+}
+
+/* undo a brcmax_seq_run_save() of the same part */
+int brcmax_seq_undo_part(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			 unsigned int part, const u16 *save)
+{
+	return __brcmax_seq_run(bx, s->data, s->len, part, NULL, save);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
new file mode 100644
index 000000000000..37723750a863
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include "brcmax.h"
+#include "regs.h"
+
+static void brcmax_objaddr(struct brcmax *bx, u32 sel, u16 off)
+{
+	brcmax_w32(bx, D11_OBJADDR, sel | (off >> 2));
+	brcmax_r32(bx, D11_OBJADDR);
+}
+
+u16 brcmax_shm_read(struct brcmax *bx, u32 sel, u16 off)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_objaddr(bx, sel, off);
+	return brcmax_r16(bx, D11_OBJDATA + (off & 2));
+}
+
+void brcmax_shm_write(struct brcmax *bx, u32 sel, u16 off, u16 val)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_objaddr(bx, sel, off);
+	brcmax_w16(bx, D11_OBJDATA + (off & 2), val);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
new file mode 100644
index 000000000000..129bf6624aa4
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Firmware file, all values little endian:
+ *
+ * header (48 bytes): u32 magic "BAXF", u16 format version, u16 number of
+ * sections, u16 d11 core rev, u16 minor rev, u32 reserved, 32 bytes
+ * SHA-256 of the vendor wl.ko the data comes from.
+ *
+ * section: u16 type (enum brcmax_fw_type), u16 reserved, u32 length,
+ * data, padded to 4 bytes. Ucode and SMC are raw words, initvals are
+ * {u16 addr, u16 size, u32 val} up to addr 0xffff, the PHY lists are
+ * ops for seq.c, the tune tables 16 byte entries, the PA parameters
+ * s16 values from the board NVRAM.
+ */
+
+#include <linux/firmware.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define BRCMAX_FW_MAGIC		0x46584142	/* "BAXF" */
+#define BRCMAX_FW_VERSION	5
+#define BRCMAX_FW_HDR_LEN	48
+#define BRCMAX_SECT_HDR_LEN	8
+
+static int brcmax_inits_check(const struct brcmax_fw_sect *s)
+{
+	size_t i;
+
+	if (s->len % 8)
+		return -EINVAL;
+	for (i = 0; i + 8 <= s->len; i += 8) {
+		u16 addr = get_unaligned_le16(s->data + i);
+		u16 size = get_unaligned_le16(s->data + i + 2);
+
+		if (addr == 0xffff)
+			return 0;
+		if (addr >= 0x1000 || addr == 0x0 || addr == 0x4 ||
+		    addr == 0xc || (size != 2 && size != 4) || addr % size)
+			return -EINVAL;
+	}
+	return -EINVAL;		/* no terminator */
+}
+
+static const char * const brcmax_seq_names[] = {
+	[BRCMAX_FW_SEQ_TBL] = "seq_tbl",
+	[BRCMAX_FW_SEQ_S0] = "seq_s0",
+	[BRCMAX_FW_SEQ_S1] = "seq_s1",
+	[BRCMAX_FW_SEQ_PWRON] = "seq_pwron",
+	[BRCMAX_FW_SEQ_RX_S0] = "seq_rx_s0",
+	[BRCMAX_FW_SEQ_RX_S1] = "seq_rx_s1",
+	[BRCMAX_FW_SEQ_IQ_S0] = "seq_iq_s0",
+	[BRCMAX_FW_SEQ_IQ_S1] = "seq_iq_s1",
+	[BRCMAX_FW_SEQ_S1_80] = "seq_s1_80",
+	[BRCMAX_FW_CHAN_S0] = "chan_s0",
+	[BRCMAX_FW_CHAN_S1] = "chan_s1",
+};
+
+static int brcmax_fw_parse(struct brcmax *bx, const u8 *d, size_t size)
+{
+	size_t off = BRCMAX_FW_HDR_LEN;
+	unsigned int i, nsect;
+	u16 ver;
+	int t;
+
+	if (size < BRCMAX_FW_HDR_LEN ||
+	    get_unaligned_le32(d) != BRCMAX_FW_MAGIC)
+		return -EINVAL;
+	ver = get_unaligned_le16(d + 4);
+	if (ver != BRCMAX_FW_VERSION) {
+		dev_err(&bx->core->dev, "firmware format %u, need %u\n",
+			ver, BRCMAX_FW_VERSION);
+		return -EINVAL;
+	}
+	if (get_unaligned_le16(d + 8) != bx->core->id.rev ||
+	    get_unaligned_le16(d + 10) != bx->minor)
+		return -EINVAL;
+
+	nsect = get_unaligned_le16(d + 6);
+	for (i = 0; i < nsect; i++) {
+		u16 type;
+		u32 len;
+
+		if (size - off < BRCMAX_SECT_HDR_LEN)
+			return -EINVAL;
+		type = get_unaligned_le16(d + off);
+		len = get_unaligned_le32(d + off + 4);
+		off += BRCMAX_SECT_HDR_LEN;
+		if (len > size - off || !type || type >= BRCMAX_FW_NUM ||
+		    bx->fw[type].data)
+			return -EINVAL;
+		bx->fw[type].data = d + off;
+		bx->fw[type].len = len;
+		off += ALIGN(len, 4);
+		if (off > size)
+			return -EINVAL;
+	}
+
+	for (t = BRCMAX_FW_UCODE; t < BRCMAX_FW_SEQ_S1_80; t++)
+		if (!bx->fw[t].data)
+			return -EINVAL;
+	if (!bx->fw[BRCMAX_FW_UCODE].len || bx->fw[BRCMAX_FW_UCODE].len % 4 ||
+	    !bx->fw[BRCMAX_FW_UCODEX].len || bx->fw[BRCMAX_FW_UCODEX].len % 4 ||
+	    !bx->fw[BRCMAX_FW_SMC].len || bx->fw[BRCMAX_FW_SMC].len % 6)
+		return -EINVAL;
+	for (t = BRCMAX_FW_INITVALS; t <= BRCMAX_FW_BSINITVALSX; t++)
+		if (brcmax_inits_check(&bx->fw[t]))
+			return -EINVAL;
+	if (bx->fw[BRCMAX_FW_PAPARAMS].data &&
+	    bx->fw[BRCMAX_FW_PAPARAMS].len != BRCMAX_PAPARAMS_LEN) {
+		dev_err(&bx->core->dev, "paparams length %zu invalid\n",
+			bx->fw[BRCMAX_FW_PAPARAMS].len);
+		return -EINVAL;
+	}
+	for (t = BRCMAX_FW_SEQ_TBL; t < BRCMAX_FW_PAPARAMS; t++) {
+		size_t n = t >= BRCMAX_FW_CHAN_S0 ? BRCMAX_CHAN_LEN :
+			   BRCMAX_OP_LEN;
+
+		if (t >= BRCMAX_FW_SEQ_S1_80 && !bx->fw[t].data)
+			continue;
+		if (!bx->fw[t].len || bx->fw[t].len % n) {
+			dev_err(&bx->core->dev, "%s length %zu invalid\n",
+				brcmax_seq_names[t], bx->fw[t].len);
+			return -EINVAL;
+		}
+	}
+	return 0;
+}
+
+int brcmax_fw_load(struct brcmax *bx)
+{
+	struct device *dev = &bx->core->dev;
+	int ret;
+
+	ret = request_firmware(&bx->blob, BRCMAX_FW_NAME, dev);
+	if (ret) {
+		dev_err(dev, "cannot load %s: %d\n", BRCMAX_FW_NAME, ret);
+		return ret;
+	}
+	ret = brcmax_fw_parse(bx, bx->blob->data, bx->blob->size);
+	if (ret) {
+		dev_err(dev, "invalid %s\n", BRCMAX_FW_NAME);
+		brcmax_fw_release(bx);
+	}
+	return ret;
+}
+
+void brcmax_fw_release(struct brcmax *bx)
+{
+	release_firmware(bx->blob);
+	bx->blob = NULL;
+	memset(bx->fw, 0, sizeof(bx->fw));
+}
+MODULE_FIRMWARE(BRCMAX_FW_NAME);
+
+void brcmax_ucode_write(struct brcmax *bx, u32 sel,
+			const struct brcmax_fw_sect *s)
+{
+	size_t i;
+
+	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AUTOINC | sel);
+	brcmax_r32(bx, D11_OBJADDR);
+	for (i = 0; i < s->len; i += 4)
+		brcmax_w32(bx, D11_OBJDATA, get_unaligned_le32(s->data + i));
+}
+
+int brcmax_ucode_verify(struct brcmax *bx, u32 sel,
+			const struct brcmax_fw_sect *s)
+{
+	size_t i;
+	u32 v;
+
+	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AUTOINC | sel);
+	brcmax_r32(bx, D11_OBJADDR);
+	for (i = 0; i < s->len; i += 4) {
+		v = brcmax_r32(bx, D11_OBJDATA);
+		if (v != get_unaligned_le32(s->data + i)) {
+			dev_err(&bx->core->dev,
+				"ucode %#x mismatch at word %zu: %#x\n",
+				sel, i / 4, v);
+			return -EIO;
+		}
+	}
+	return 0;
+}
+
+void brcmax_write_inits(struct brcmax *bx, const struct brcmax_fw_sect *s)
+{
+	size_t i;
+
+	for (i = 0; i + 8 <= s->len; i += 8) {
+		u16 addr = get_unaligned_le16(s->data + i);
+		u16 size = get_unaligned_le16(s->data + i + 2);
+		u32 val = get_unaligned_le32(s->data + i + 4);
+
+		if (addr == 0xffff)
+			break;
+		if (size == 2)
+			brcmax_w16(bx, addr, val);
+		else
+			brcmax_w32(bx, addr, val);
+	}
+}
-- 
2.56.1

