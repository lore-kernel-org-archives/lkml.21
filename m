Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028765;
	b=VEcbZyTu4vzBRjnkanYHCq3fUCvWAtLdm9zhG7ZCxNr7mT7D1t6utSCxTNRbA2W45DNx
	 D50TB+VLwygdEqPqVeqL2dbO7hYkFTIilgRf0bjbDNHJxDfQwarpP66R3D6vcv9nzG9wV
	 Fk8asY5+39qfgDMBu7d2pewdKYlKNtrhrLDcORQgp0yGa3c8ujFlNLfLGry5lnzz6eCTh
	 d85yks05HnRoAmaI0mmjBgX6QI1RPr9ejPIErqoz2KvKYbv28kKmBkTQfuNH597TjCNSh
	 1+zfSVSaCLKRVIb1mLaO+0GPYaV0ZoEG76t9SGT92sTplijxwK2hA9APL8K0e2verGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3KyiXkxbtJNmiEwEhEdrRPt0AMPcC9+CMfFFTmquqg8=;
	b=UK6o5jFFvRxOgsGJoIHvnfTYdK5HzMEbGDY+L69ytwh/2CA5GaJwcvt/47aMGvdEphBN
	 CiipMOAx1cWwkDyj5lJPBH9YCVKMMxsc1AZU65Zm02HVVnKzMvbsl2KKmubohlV4sopCM
	 KBNiXgc5nJJjxiZ7uaQihzZcsnfD7pbhHrWLqVKuvBG/tppdYjD982N/iY+prudWaAs0+
	 y2pOJapqkSiWnuk3fTctH+FkdR5ERAc61IqsVP/GCe+Y9/0WMYLLh793pW6IzpK8cDUl1
	 lwMPz+LSyMXuvHO/VYRGFRPmtMxq8DCz3UoHAzVt2HLJJtAyBdHPCyTI0hLu8mps9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6NsLt8j;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3971606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3971606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6NsLt8j
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so898416a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028764; x=1797633564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KyiXkxbtJNmiEwEhEdrRPt0AMPcC9+CMfFFTmquqg8=;
        b=b6NsLt8jhXj5EthpFE1g+oRTC17jkZ/zE4Ubuh7cUSNSavC8aRttIiWLaheo3Nust5
         aPy6EEIC8pQTaFXJMlUIHoOMdmrJSYPsEBvwiHlEQI+iCxCXcLRMYqpiYw1Mes31X0vw
         romAFuHT5n2tS9fH9kx+55DhypAAXccie/YGtNiUI/8VnUhO0g1uvIY9RstAxNzDQC1p
         gdeqN7/ZozBTFiC19tffnvtXwEQ/VbNZHztNgeZ+aOArcUda6kg/BcXfdKdYAoLuqUqb
         gRpyoOHf/OKVvkMZLTsieshbXNVtbzldD+t8R2bXGkbqy+Igicl1m3LsjakWM0cUSBzV
         WaGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028764; x=1797633564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3KyiXkxbtJNmiEwEhEdrRPt0AMPcC9+CMfFFTmquqg8=;
        b=QdXCAyjubO23H2x/eM0YntPgvdS0GPJm7YM5xLhroG8sL6fZySD7pjXYXZnWBJT7Dr
         ThdeNWIwULXQqUKdnNQQncKiXTAruld4TQoex3CR7FBPxhZjcAsF0ygnxreMelOTvMoA
         QYvj+4PuMGEcUr0uWfWP4YODcRmyAqYwOqxhEn1YvUZ/T5ZfnngbVdnKVDe+QPavanbY
         ENoVJ05prsDwxwx+N+TVyuy/7Ao04Zo2qe1nH+U7qZJNTYqIA7Lc+1a5DwY2dpo0PxJa
         lv9xNchaqYMRb9txfYeGz0XTWMqdPCSEXsVXQu9SX+sgGP1Zuc/8Wky9CZXg+la+WhBf
         7Ukw==
X-Forwarded-Encrypted: i=1; AL+hErF7JnjZknXABz+AoURWkHYaWUgta8v7LTUHSOWGcdrF3CauCnQgamLMiBCm2A+5XukwvPM4brKPJeiqqbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn8UFueLHaSRWZNDyV/OR+IU6fxKNcArfQKeUcxuaxiheKvDfS
	sEM4qBaifmf8XqwYOqfafXhue5+MlhIp7ja5I3Cb5reWhHbx8+jIxbnS
X-Gm-Gg: AZFdTZdb05TZxCH4H45Or39LvvD/E8qtdeUTjNwXOWgonHVb5/KXChD6sjitaE3A9Cf
	TStUXaIW6jZmi66GUTUnEEQk7KyhkPMG48tJHHBt2YcDdJThhLoL60aJZTQ4Da1PHCQvcP06v0h
	/q13feSGz60CiDA7zpSdGye4BxKMFuYIICb/RLBZR1D6AGhHaKxnYUizFuSNkIryVeMTB3/Sfe0
	RMR9Ftn95T13kyUYN/ny9L5iJFNlhmqg1AEIqehyVoUguoprNa0ULQ/ImySUo6RI0FPATeF1RCw
	0UPqSGcBdjYdG/c0QlvTLRez6tL3br/G4O0mpjbkWMf/rxJqU7emVe9Xb/6fyfqiOmxaf8+RlFY
	VfD6+SNwBfdfLg0Bv4CvqyW9ndEcnntluk3qNQ4UcwNoZAsjgpIUq6V8LWzEnRElt58hAcUtgQ7
	eLbczQveNZ8oVHHUKKAP7sXR2fZKKnDXu94AS5dpldCuQJFf12c8IDwFXOb6FOtKykCfAnIgRw4
	fkJAGPuzHZa8yFkKLJmXAK5LdYEHN/ZMN+NwpYrqVe3LjsZJzx0PXl4EUo5qZHPez7FQSCJndmz
	BLTU7x0WpK0+FPFfCUmio3bTbmiIYy8/qIebFiTLzh3TQkzi2MgyoaEC
X-Received: by 2002:a17:90b:4acd:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b8e0624563mr36413a91.15.1797028764253;
        Fri, 11 Dec 2026 14:39:24 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:23 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:38:45 +0800
Message-ID: <20261211223853.1543818-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/watchdog/Kconfig     |   8 +
 drivers/watchdog/Makefile    |   1 +
 drivers/watchdog/histb_wdt.c | 305 +++++++++++++++++++++++++++++++++++
 3 files changed, 314 insertions(+)
 create mode 100644 drivers/watchdog/histb_wdt.c

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9123f72b2fae..1d5a91e21c40 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1183,6 +1183,14 @@ config SUNPLUS_WATCHDOG
 	  To compile this driver as a module, choose M here: the
 	  module will be called sunplus_wdt.
 
+config HISTB_WATCHDOG
+	tristate "HiSilicon STB Watchdog"
+	depends on (ARCH_HISI || COMPILE_TEST) && OF
+	select WATCHDOG_CORE
+	help
+	  Say Y here to include support for the watchdog timer in HiSilicon STB
+	  SoCs.
+
 # X86 (i386 + ia64 + x86_64) Architecture
 
 config ACQUIRE_WDT
diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
index 9ac406677aba..d2455e54ab23 100644
--- a/drivers/watchdog/Makefile
+++ b/drivers/watchdog/Makefile
@@ -106,6 +106,7 @@ obj-$(CONFIG_SUNPLUS_WATCHDOG) += sunplus_wdt.o
 obj-$(CONFIG_MARVELL_GTI_WDT) += marvell_gti_wdt.o
 obj-$(CONFIG_GUNYAH_WATCHDOG) += gunyah_wdt.o
 obj-$(CONFIG_MA35D1_WDT) += ma35d1_wdt.o
+obj-$(CONFIG_HISTB_WATCHDOG) += histb_wdt.o
 
 # X86 (i386 + ia64 + x86_64) Architecture
 obj-$(CONFIG_ACQUIRE_WDT) += acquirewdt.o
diff --git a/drivers/watchdog/histb_wdt.c b/drivers/watchdog/histb_wdt.c
new file mode 100644
index 000000000000..3a6789be8287
--- /dev/null
+++ b/drivers/watchdog/histb_wdt.c
@@ -0,0 +1,305 @@
+// SPDX-License-Identifier: GPL-2.0+ OR MIT
+/*
+ * HiSilicon STB Watchdog Driver
+ *
+ * The watchdog integrated on HiSilicon STB SoCs reuses the register layout of
+ * sp805, but deviates from the standard sp805 in several ways that make the
+ * existing sp805 driver unusable on these SoCs:
+ *   - The ID registers at 0xfe0..0xffc are unimplemented and read zero,
+ *     requiring a platform device driver rather than AMBA probe;
+ *   - Writing WDTLOCK freezes the counter instead of only blocking register
+ *     writes, so the block must remain unlocked while running;
+ *   - Writing WDTLOAD never reloads the running counter; the counter takes
+ *     WDTLOAD when re-armed by WDTINTCLR or by enabling WDTCONTROL;
+ *   - Writing WDTLOAD with 0 results in a counter starting at 0xffffffff,
+ *     resetting after 2*179s (~6min) at 24 MHz;
+ *   - The counter only advances while unlocked and INT_ENABLE is set.
+ *
+ * Copyright (c) 2026 David Yang
+ */
+
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/spinlock.h>
+#include <linux/watchdog.h>
+
+#define HISTB_WDT_LOAD			0x000
+#define HISTB_WDT_VALUE			0x004
+#define HISTB_WDT_CONTROL		0x008
+#define  HISTB_WDT_RESET_ENABLE			BIT(1)
+#define  HISTB_WDT_INT_ENABLE			BIT(0)
+#define HISTB_WDT_INTCLR		0x00c
+#define HISTB_WDT_RIS			0x010
+#define HISTB_WDT_MIS			0x014
+#define  HISTB_WDT_INT_MASK			BIT(0)
+#define HISTB_WDT_LOCK			0xc00
+#define  HISTB_WDT_UNLOCK_KEY			0x1acce551
+#define  HISTB_WDT_LOCK_KEY			0x00000001
+
+#define MHz 1000000
+
+/* default timeout in seconds */
+#define HISTB_WDT_DEFAULT_TIMEOUT	60
+
+struct histb_wdt {
+	struct watchdog_device wdd;
+
+	void __iomem *base;
+	struct clk *clk;
+	spinlock_t lock;
+	u32 rate;
+	u32 load_val;
+};
+
+/* load cannot be 0, see documentation */
+static void histb_wdt_arm(struct histb_wdt *wdt, u32 load)
+{
+	void __iomem *base = wdt->base;
+
+	writel_relaxed(HISTB_WDT_UNLOCK_KEY, base + HISTB_WDT_LOCK);
+	writel_relaxed(0, base + HISTB_WDT_CONTROL);
+	writel_relaxed(HISTB_WDT_INT_MASK, base + HISTB_WDT_INTCLR);
+	writel_relaxed(load, base + HISTB_WDT_LOAD);
+	writel_relaxed(HISTB_WDT_INT_ENABLE | HISTB_WDT_RESET_ENABLE,
+		       base + HISTB_WDT_CONTROL);
+
+	/* Flush posted writes. */
+	readl_relaxed(base + HISTB_WDT_LOCK);
+}
+
+static int histb_wdt_start(struct watchdog_device *wdd)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+	int res;
+
+	res = clk_enable(wdt->clk);
+	if (res)
+		return res;
+
+	spin_lock(&wdt->lock);
+	histb_wdt_arm(wdt, wdt->load_val);
+	spin_unlock(&wdt->lock);
+
+	return 0;
+}
+
+static int histb_wdt_stop(struct watchdog_device *wdd)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+	void __iomem *base = wdt->base;
+
+	spin_lock(&wdt->lock);
+	writel_relaxed(HISTB_WDT_UNLOCK_KEY, base + HISTB_WDT_LOCK);
+	writel_relaxed(0, base + HISTB_WDT_CONTROL);
+	writel_relaxed(HISTB_WDT_LOCK_KEY, base + HISTB_WDT_LOCK);
+	readl_relaxed(base + HISTB_WDT_LOCK);
+	spin_unlock(&wdt->lock);
+
+	clk_disable(wdt->clk);
+
+	return 0;
+}
+
+static int histb_wdt_ping(struct watchdog_device *wdd)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+	void __iomem *base = wdt->base;
+
+	spin_lock(&wdt->lock);
+	writel_relaxed(HISTB_WDT_INT_MASK, base + HISTB_WDT_INTCLR);
+	writel_relaxed(wdt->load_val, base + HISTB_WDT_LOAD);
+	readl_relaxed(base + HISTB_WDT_LOCK);
+	spin_unlock(&wdt->lock);
+
+	return 0;
+}
+
+static int
+histb_wdt_set_timeout(struct watchdog_device *wdd, unsigned int timeout)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+	u64 rate = wdt->rate;
+	u64 load;
+
+	/*
+	 * histb-wdt runs counter with given value twice, after the end of first
+	 * counter it gives an interrupt and then starts counter again. If
+	 * interrupt already occurred then it resets the system. This is why
+	 * load is half of what should be required.
+	 */
+	load = div_u64(rate * timeout, 2) - 1;
+	load = clamp_val(load, 1, U32_MAX);
+
+	wdt->load_val = load;
+	/* roundup timeout to closest positive integer value */
+	wdd->timeout = div_u64((load + 1) * 2 + (rate / 2), rate);
+
+	if (watchdog_active(wdd)) {
+		spin_lock(&wdt->lock);
+		histb_wdt_arm(wdt, wdt->load_val);
+		spin_unlock(&wdt->lock);
+	}
+
+	return 0;
+}
+
+static unsigned int histb_wdt_get_timeleft(struct watchdog_device *wdd)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+	u64 value;
+
+	spin_lock(&wdt->lock);
+	value = readl_relaxed(wdt->base + HISTB_WDT_VALUE);
+	if (!(readl_relaxed(wdt->base + HISTB_WDT_RIS) & HISTB_WDT_INT_MASK))
+		value += (u64)wdt->load_val + 1;
+	spin_unlock(&wdt->lock);
+
+	return div_u64(value, wdt->rate);
+}
+
+static int
+histb_wdt_restart(struct watchdog_device *wdd, unsigned long mode, void *cmd)
+{
+	struct histb_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	/*
+	 * For reset, we start the WDT clock and leave it running.
+	 * The clock was prepared at probe time; only clk_enable() is
+	 * safe in this atomic (restart notifier) context.
+	 */
+	clk_enable(wdt->clk);
+	/*
+	 * Other CPUs may have been stopped while holding wdt->lock, arm without
+	 * taking it.
+	 */
+	histb_wdt_arm(wdt, 1);
+
+	mdelay(1);
+
+	return 0;
+}
+
+static const struct watchdog_info histb_wdt_info = {
+	.options = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_MAGICCLOSE,
+	.identity = "HiSilicon STB Watchdog",
+};
+
+static const struct watchdog_ops histb_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = histb_wdt_start,
+	.stop = histb_wdt_stop,
+	.ping = histb_wdt_ping,
+	.set_timeout = histb_wdt_set_timeout,
+	.get_timeleft = histb_wdt_get_timeleft,
+	.restart = histb_wdt_restart,
+};
+
+static int histb_wdt_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct histb_wdt *wdt;
+	struct watchdog_device *wdd;
+	int res;
+
+	wdt = devm_kzalloc_obj(dev, *wdt);
+	if (!wdt)
+		return -ENOMEM;
+
+	wdt->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wdt->base))
+		return PTR_ERR(wdt->base);
+
+	/*
+	 * Keep the clock prepared for the lifetime of the driver:
+	 * .restart() runs in atomic context and may only call clk_enable().
+	 */
+	wdt->clk = devm_clk_get_optional_prepared(dev, NULL);
+	if (IS_ERR(wdt->clk))
+		return dev_err_probe(dev, PTR_ERR(wdt->clk),
+				     "Failed to get clock\n");
+
+	if (wdt->clk)
+		wdt->rate = clk_get_rate(wdt->clk);
+	if (!wdt->rate)
+		device_property_read_u32(dev, "clock-frequency", &wdt->rate);
+	if (!wdt->rate)
+		/* 24 MHz crystal clock default on HiSTB */
+		wdt->rate = 24 * MHz;
+
+	wdd = &wdt->wdd;
+	wdd->parent = dev;
+	wdd->info = &histb_wdt_info;
+	wdd->ops = &histb_wdt_ops;
+	wdd->timeout = HISTB_WDT_DEFAULT_TIMEOUT;
+	wdd->min_timeout = 1;
+	wdd->max_timeout = div_u64(((u64)U32_MAX + 1) * 2, wdt->rate);
+	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_on_unregister(wdd);
+	watchdog_init_timeout(wdd, 0, dev);
+	watchdog_set_drvdata(wdd, wdt);
+
+	spin_lock_init(&wdt->lock);
+
+	histb_wdt_set_timeout(wdd, wdd->timeout);
+
+	platform_set_drvdata(pdev, wdt);
+
+	res = devm_watchdog_register_device(dev, wdd);
+	if (res)
+		return dev_err_probe(dev, res,
+				     "Failed to register watchdog device\n");
+
+	return 0;
+}
+
+static int __maybe_unused histb_wdt_suspend(struct device *dev)
+{
+	struct histb_wdt *wdt = dev_get_drvdata(dev);
+
+	if (watchdog_active(&wdt->wdd))
+		histb_wdt_stop(&wdt->wdd);
+
+	return 0;
+}
+
+static int __maybe_unused histb_wdt_resume(struct device *dev)
+{
+	struct histb_wdt *wdt = dev_get_drvdata(dev);
+
+	if (watchdog_active(&wdt->wdd))
+		return histb_wdt_start(&wdt->wdd);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(histb_wdt_pm_ops, histb_wdt_suspend,
+				histb_wdt_resume);
+
+static const struct of_device_id histb_wdt_match[] = {
+	{ .compatible = "hisilicon,hi3798cv200-wdt" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, histb_wdt_match);
+
+static struct platform_driver histb_wdt_driver = {
+	.probe = histb_wdt_probe,
+	.driver = {
+		.name = "histb-wdt",
+		.pm = &histb_wdt_pm_ops,
+		.of_match_table = histb_wdt_match,
+	},
+};
+module_platform_driver(histb_wdt_driver);
+
+MODULE_AUTHOR("David Yang <mmyangfl@gmail.com>");
+MODULE_DESCRIPTION("HiSilicon STB Watchdog Driver");
+MODULE_LICENSE("Dual MIT/GPL");
-- 
2.53.0

