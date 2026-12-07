Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608245;
	b=oGfB/rt2BfnWQQLdo1XPP3v4Z3bMh+/zFjUGYV5ZTlb61CH1/C7SVn11/FaxCMBWzEM2
	 ioweK6a2I/OHeeqB5Nyt0t3nF33fz1b+2hvY3Hi07H/ZnYMS5sGkFg63YUuIf7vDZPyiM
	 UhVGiOZMSVEh/wY0ZVjMBHxRxVFu1ZH3L6qDBYBDUGYneCrY0vtzbKJy5HMetzccKb47M
	 PXQhPARnkpm0V6rS4LiSer+T51SzNiNZ4AFXsTdQFSGZYWtDIoJNT2YYvRBMja88edVOJ
	 kgjVpxDrMEoCqp0y8V5NPR6RkTOM7c+b6MUBfBPiP9pYTJrfja4vUlVf4scGUFmZjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608245;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=sTJDjNoizduKjNYhsS3Ui75eGX1K+QnmKrW+tphAc0AB0nOII1HYAIfJ+FKjRRo/J4cS
	 /lKV1ud3vt+fsVyOCqUZvfXC/HHSTOFPkHO+ICeygTG0OUUdZevWNKmbZPakYpO9EVK/h
	 lHrIWqu4giBbPm8OfnWR4u9Ddee4H36V2FCvERPZ6H4lM2OOIecsSZ5Aagw5aTbn7u/aQ
	 K9X4hIj3U7GY/oEiOeePnOWCz27Z6gdclJqgGkbSY4b6M9C/LCk8BWwwDYdALxHHd+KSR
	 YhkzaeT3HofB3J4up0bkU26VFZUYq8REsJIzXGBRG5koTMbdFTxt/0xtopAv939aFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fyeCa3oU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519DA606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fyeCa3oU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=LVXx3qOzDARACrfn2omyuPKjzNtZxNtTHKzuis2Wa6eUsNiL5d6W3Dh0lG19z/VCi+GU3X
	FqXIvPqHks+6zM0kg8mDPjmRyQYJRxyDui1inOdQJG+lVZjPcEU5pL/FBPF6YHSulivJS8
	edzwgLSaLb3ejuhMOgdV/8rOxcpTWsc=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-L3Mz0gD1PzaPsAhBIGSi9A-1; Mon, 7 Dec 2026 01:50:42 +0000
X-MC-Unique: L3Mz0gD1PzaPsAhBIGSi9A-1
X-Mimecast-MFC-AGG-ID: L3Mz0gD1PzaPsAhBIGSi9A_1796608242
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so307869985a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608242; x=1797213042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=fyeCa3oUMfP4C1Njrvsw3w899gPBJUSrFg9hvQ7tijHgF+tgUeD+rC8sNeAFtZX6Z7
         AKyI8NHQAXSr42IzEct62jKAYbPH10cuPWWM6vMIIO5WVg6yTPUewsbSQ56apgPTLu0a
         Qs0HlmfJ2sGve646q4RJegzaYi8ZFOWuGbF4/XDCPhFMdMim4UZqMFxq4WJPoy3z5o2u
         IOekm04z4qvLT2kmVRXk7bkljx9GT6OgT2zVNmsd44xFtsIh27new71hnXC7ZbENKqAJ
         uzNxOM/U1KI6NGfH5J/KbNG3HkoOJOTJZLXqx4gBVEU6IuHF/GaAZWWFdnElcT/owfNd
         Rckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608242; x=1797213042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=cr9Duas31GzdY62qhOW/4XNTAlwnjMFuwbvZpY4IYN1i6H2XVMFq+RgrhAFFzQEr6Y
         5EEPcN1uwMMeV1jNK50qgMsYwK+UiqKTqOAwb3un1wOEq7hBUOQpk1do8w6/ENsiMi0t
         zmPhkpeHiAoW03iQ5FNaifhHvwFehE7dtagL45JneRhonjswgdIxo+DXSdFryiCDHtcC
         Pva2AJslw1hmro6YPXgdfIUtlQOEN9knr+g5mvYs5QP2/2DvpRocqikbgq47M2e0aRu1
         QEKURThdHiRccpB5ztUYzMhfNyM/Vdplc5AJFkap6Squ18xwnsY2g4Qp9Kc7HfT6/6oJ
         Ge6Q==
X-Forwarded-Encrypted: i=1; AL+hErGJWVG0rBbL9YoYpWKT8F0p8YSu0vg8wxZZdk9S7MTOuXpQ5RerNXLS2zqJFC5wdpoulbPIfbC+jq7SokE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cX3tEPxOH4yEJltSoJaaayH6B0QN4qUzB6xlAjsXvG7jMhZ+w
	7MpKrZHQkV11CET/meVP+Qdnn7sdQkqH5mXLXbP7bCk9oKlZwJBzeG97AaTJdeXVLzMhXHh/i7e
	1ZlWhnELdFRL5+khUwkiDbQciM1FNcu0A3JbaO6lvMgZtKFEJ8EZJy52yoveGZD79Yw==
X-Gm-Gg: AZFdTZd5mqqKGtjH3UHv6NYC7SLq8TzX5JFKOXKsMhH2ZYcNKEsxuCrSFe7xVRhkyr+
	nuoaiWQzEz/IbyMp5aY54gq/4xOVFw3ietXvhvvYDED85zQ891oKv56KL4l9VH1XeJaEJ9DHh83
	EAg5DOU1qX06BhNtv/1icCBAB80VVKekcX4LvFXqe8HkYph5BeM3XXHw+pEE5jULpHlIWZ7MsOR
	gU+9SY4WGBcl5Oyh0CSJvK95sD38DGyjzfVDw6zOYKZvHHFOCmOXilJvqVV9jO2eh14QQEitSsS
	EhaofaYgqDituCx9AN+OZ/WA44LfNTXdObFf+SyI3N2etWxEn8Slv4c7SuI9Smrys8G0qx3dBjp
	GLS6QpXfdlPgVWhjcjJ+F35SPCxeImg7LL+BClW98OsgYhps6xxasL4C+fwzd1okVdf/6YqWQB1
	EtrJQ//DkKtWdIcK/u4l7L7glc0w6ij9oxBk1b81NDnkToftILjUkvFSPQ
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386383985a.20.1796608242006;
        Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386381985a.20.1796608241497;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:40 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:37 -0500
Subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=3428; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=xrWBZXfoyjbD1oK5y04fQonlH6Uh78aUN4QC68b3dhk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5+vZAXJN/51VezWWLvCb+QAzHal+59snQ/wNSvx
 Phze7loRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJYWZk2NBcse4sX2mayqoj
 FRtihQ2k70tIel6w22Wrs3dr8oGaSEaGza/TVu/aycj0guPouwOv9Y3fOnGuFyy4FLgp6TUTl7s
 cBwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
 include/linux/device.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..3d35becbc076 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -11,12 +11,14 @@
 #include <linux/acpi.h>
 #include <linux/blkdev.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/cpufreq.h>
 #include <linux/device.h>
 #include <linux/dma-map-ops.h> /* for dma_default_coherent */
 #include <linux/err.h>
 #include <linux/fwnode.h>
 #include <linux/init.h>
+#include <linux/interconnect-provider.h>
 #include <linux/kdev_t.h>
 #include <linux/kstrtox.h>
 #include <linux/module.h>
@@ -25,6 +27,7 @@
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
@@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(device_initialize);
 
+/**
+ * dev_shared_sync_state - shared sync_state callback for multi-resource devices
+ * @dev: device whose consumers have all probed
+ *
+ * A single device node can be a provider for several kinds of resources at
+ * once (clocks, interconnects, power domains, ...), but the driver core only
+ * allows a single sync_state callback per device.  Rather than have each
+ * framework install its own (mutually exclusive) callback, the clk, icc and
+ * genpd subsystems all install this one shared callback via
+ * dev_set_drv_sync_state().  Because they install the same function pointer,
+ * there is no collision, and every relevant framework gets a chance to run its
+ * sync_state handling once all consumers of @dev have probed.
+ */
+void dev_shared_sync_state(struct device *dev)
+{
+#if IS_ENABLED(CONFIG_COMMON_CLK)
+	clk_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_INTERCONNECT)
+	icc_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
+	genpd_sync_state(dev);
+#endif
+}
+EXPORT_SYMBOL_GPL(dev_shared_sync_state);
+
 struct kobject *virtual_device_parent(void)
 {
 	static struct kobject *virtual_dir = NULL;
diff --git a/include/linux/device.h b/include/linux/device.h
index 429e39f647cf..6303c99763ba 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct device *dev,
 	return 0;
 }
 
+void dev_shared_sync_state(struct device *dev);
+
 static inline void dev_set_removable(struct device *dev,
 				     enum device_removable removable)
 {

-- 
2.56.1

