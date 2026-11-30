Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041743;
	b=uJoberj1pMUoAhtU4scI/V5+0VZHBrRz37HFQMK+LqkuZmosSN6NmssBIL43eo5juQy1
	 yYhWT2UXsW1CHhHn9b1Gsy2h6ckm/K9Ccorxd01+qkT1MqPsrPiCq3Idu9qZGLL+ILKyh
	 0qgJBfHMbqoY1yBrOeYkO9l2jW80jkePaL3qUbdSbRTP4IZzyYUymCVn9b1nLCsPR6lvL
	 MvO7/0fiWE/1DbTV34FksTDcyDZ4u/MaT9RNwU063wwmKL06FvCmDm/K44euSezemoPNP
	 kpFwbm67UNDzHK4d2OC1j9f3Ez+QfVdmtL87Pe6XwvLiCFVcfPXR/LP5uUGN4DGAeKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041743;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=TibLvA7bNfWtCmuf9GlDDSmbMckui4JZeUmIUIupxCc=;
	b=wu0PTcAI6ODiFrB0AuzAncRJrJvgdInDGxK3UPSnRf0YcBpU2ZNriKOcJjgZXjYIsXM2
	 oUC1wZhDSUmw2hUvKboIuJkl21dLeul1YF0LCoZEKx4iAtUzlabXNsiykG3BrocrpmpZo
	 DTMO4YstWwRgKJ6IVE0RDs547xopDUrE0ThhB7dkxiJM7f5zI1DQfDYiYFaEq+16SFrZq
	 niyRf1q8c6GxoGQxA0eGV6jV2ksPoPWei7BjwWlj4HzHY/UHbt9LNHrhZ/iPHy7o3pAMy
	 Eni+gd1/T/VCzkoP/Rr4nLPRsQoX9HzcFx1WujKfvCw3cRNiaNv7LSeviraDPA4AZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1KbAUYgB;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55469606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55469606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1KbAUYgB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 385CB1A1888;
	Mon, 30 Nov 2026 12:29:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0DFC46007C;
	Mon, 30 Nov 2026 12:29:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D9FB11EA021B;
	Mon, 30 Nov 2026 13:28:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796041737; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=TibLvA7bNfWtCmuf9GlDDSmbMckui4JZeUmIUIupxCc=;
	b=1KbAUYgBQUkuW1xBBgmR0eQvxQI9KfU20CcPDD6CiIg6Fxj13JJrO88u1sSSYdmSKb9r/v
	PULbjT4fOfcwykOO5XNMvTlabZgpSBUm21hJIVQ+N2Cu8v/MvWxPCBV9loM5QYgrH+6wX1
	DKVwQKzulbrhnxO45mdZYLxXZj/JuWjBAX/dddwzNBIC9EoUIWxENoXegjYqCoML0BzARS
	lBdLeh4L4EgdClQopde5TQddZ+2YEWc0Dxz4OTmFl3jtvhiWyQwA73VFE7T5Qw38GavUpg
	z9UhQhaASH4mC4yVcImVek5bJWaKpF/LYJjIJppaZfd1IvBniWybmwgJtFtrUg==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v6 2/2] clk: Search clocks of ACPI device with its companion device
Date: Mon, 30 Nov 2026 13:28:27 +0100
Message-ID: <20261130122827.157946-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130122827.157946-1-paul.cercueil@bootlin.com>
References: <20261130122827.157946-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

If the device passed as argument to clk_get() has a companion ACPI
device, use it to search the clocks. If we can't find our clock there,
fall back to the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v6: New patch
---
 drivers/clk/clkdev.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..396715f30ff0 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -6,6 +6,7 @@
  *
  * Helper for the clk API to assist looking up a struct clk.
  */
+#include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -100,7 +101,9 @@ EXPORT_SYMBOL(clk_get_sys);
 struct clk *clk_get(struct device *dev, const char *con_id)
 {
 	const char *dev_id = dev ? dev_name(dev) : NULL;
+	struct acpi_device *adev;
 	struct clk_hw *hw;
+	struct clk *clk;
 
 	if (dev && dev->of_node) {
 		hw = of_clk_get_hw(dev->of_node, 0, con_id);
@@ -108,6 +111,13 @@ struct clk *clk_get(struct device *dev, const char *con_id)
 			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 	}
 
+	if (dev && has_acpi_companion(dev)) {
+		adev = ACPI_COMPANION(dev);
+		clk = clk_get(&adev->dev, con_id);
+		if (!IS_ERR(clk) || PTR_ERR(clk) != -ENOENT)
+			return clk;
+	}
+
 	return __clk_get_sys(dev, dev_id, con_id);
 }
 EXPORT_SYMBOL(clk_get);
-- 
2.47.3

