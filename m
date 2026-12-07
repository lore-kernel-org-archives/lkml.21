Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657550;
	b=J2NCiMtXRqNzT/MGazlyO2+/DIP/t5g3QRl0jwzY1r4k/cPnAIQrHp3htpafF/lX3P4N
	 XNInsoIH5xPh/rGphXHKNGK+Aqm2j41jGAnts4UQ3j6g5zwDxT6ffraUyy1Wi9UMbcWLm
	 vpkP6kxgtTklF5in3Tn++qvCOdv3GCOfIEE7GU6UroPKKAs9bvqDfjalz23mfU68oYp8z
	 jqpYOYO3WoNIwgqfxVrbI3yFRLJZQUXtFBxCWsxSAaib1oIsO0qOAP+TlqmUtT3WsBa+e
	 BC4YbqnVapR9iZ2iN44VOKkj/aQ2E1ZaUjS0Y9h7WmG8b04ZxqfLwUFIwBZqKToXbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
	b=tUSkfPqBVgFqo1yTpQRpkZvSmfzkBMUll35cDa5+gLBf4LgkZmPCO6ypu3/D32IhAIM6
	 dcDCu4FrZgWNBbaNnP5erMbH9riBygLlXlGYRGAIxWxhEtodVBFbOLKVs7r2aiUxrYouA
	 umfTv9A8L+k2Ty3YHvXrf/1LMmvTa9q/d1EUvStufK8Z/uA0xiRNszooW1iKYi0bXITtN
	 84FW3/eDDQ++gb0FBKSjjESz/ndJaI745Ju6z6oXcTGepZi+e6iDfk5WqK1AFfAwIxGiT
	 Laf8ZL157dSxmu5A9Ju5+IKsp6JzUT1gZ4hChZtG3cfiy/t0h05tXNEZd4xyfYinlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VZfXAZgQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD7D606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD7D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VZfXAZgQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2308641f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796657547; x=1797262347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
        b=VZfXAZgQQ8KS5yduo5VkpX6yRLzKsZuoy/ac+a6EP5FqonNFquEjyDpY5i0RRcDxJi
         PpaHHq6jCPCWnoP/cVNQJo9s41+P4thn3RRmUmupYzJ2Q6DvAykqtByelu5s0aaaLNBU
         UEL/uurZrfypXOSItUrzLxTjyNtXry1XqaBe8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657547; x=1797262347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
        b=t+pO1OSx4f1eIFWH7fLhG0C8BTnQW1wVmetQbxU4GOwKN/6ftqDVe4lxSUoKdroPVj
         pL3NHxB7v/msYf1Q31yLusHgJTIwioEYERpKwWQW22do3SPsmSavDPDy/Bo3y5OPUPFX
         5INbw01SxCZIWhThkJXzHFcKn8x69U1WjDawxIPypzgF40wRzHsQgZg0VoQ6RktQh6o5
         Xvv5vnxcKNSKZGgtzrwUQjYIfyR71jxsmrZ6uyJu9cuyZYeMHZ2qyFZksAKo0WJcDruy
         uE80f8sYtLt+uC2OSfhNC5c1bJ9r6VpDzPpJmZ6fbq9g5iifXvR05ngSMVW/mKw+ohBW
         1QQQ==
X-Forwarded-Encrypted: i=1; AL+hErHybYQqncaGW0wPlE2zAbTprVf2ny6djVxgbbtXKWp1PLbgrvohnoVe9XeJVBUfouWhFMt2Frr6i5o+68s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aGJya08kDoZJstqmAxpuyKlV9pAqBCQUHT8lH1zkOg5VCIbm+
	GC/n14ypdVB9nIVmpHWaeJ00RJODVWHn5A2YNxitrQQJkZPO/lzImK6hHthjiO3t7WM=
X-Gm-Gg: AZFdTZftZsjMCl0Lc8VR6UDn3MDWPqxBaBO8L071adypwA6SIBFKT92mvjx7T0hsVht
	d2/B2CsnAATfyDQy7u+rp4JoIUg/5Fo/o1XLPUE+s3j4Ty3umSr05ZvOjCeE10je1NM6Rmwn8DY
	v8VjwJVa4MnuPsa0AAP7lHbGzR64fg86i+gPGAjSWDx9lojt4WdScB55H81QR8zS0FmNC0hIAQw
	KRKntjgLeD9f+ZyKmALl1v83QI9wnOv8EJPoaPQvzB/JRjcw6dmu6FmwkbUdK4kYRu3WW2iesni
	yAaZ/OLRVMW6u9q1k7l0WEtugJJ/zVDVru//A/PpflMb1ofCdYGNAMigkc2DnOCJujs5ZtfX7T2
	5+8RRxxJa3zx4uQ6q61IChQ80/HjktcLdUgud7fSGWsyWySE0SAFwkKGfldQbP21e9yBkSRYWHR
	RRrDhmCpfTGgie7JYmBXtTCZ6TDGQp9Q2AEgJeTtxS4xuClwtnJBsdmwwgGnFVhnnjzEUxuzW54
	iHWrWm+x9OG4JZI/e5wGJEW3+ajy5qHz6K87ffYYyzcsjBZV/MGNk2eUCXkJ0grHH37FCHjQTzM
	caO/pdInv660p+5pmcIV6gjtf8rzmFgYqfTCETEZffJerppJTrg4MMm/13aTKU5xbeIlpI33CA6
	wkT4lUY8HT17C8afZlIgLwgcz4pHh2yVp68hSu3FkJaQyKSVsBA8crDM6bq0inCC0M9tUxi9xjl
	PthmD4+C56YFcCaOyouMxfR/r+QA==
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbeb8fd385mr205298995e9.30.1796657547243;
        Mon, 07 Dec 2026 07:32:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm22898006f8f.14.2026.12.07.07.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:26 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Yannick Fertre <yannick.fertre@foss.st.com>,
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Philippe Cornu <philippe.cornu@foss.st.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the bootloader
Date: Mon,  7 Dec 2026 16:32:13 +0100
Message-ID: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

Removing the firmware framebuffer releases the LTDC clocks. If the
bootloader left the LTDC enabled, they are gated while it is still
fetching the framebuffer, which may hang the system, as seen on the
Engicam MicroGEA-STM32MP257D-RMM.

Disable the LTDC before removing the firmware framebuffer and give
it time to stop, as gating the clocks right after disabling it is
not safe either.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam MicroGEA-STM32MP257D-RMM with the display left
on by U-Boot. Without the patch the board hung in 4 of about 780 cold
boots, with the patch in none of 639.

I do not know why gating the clocks of a running LTDC hangs this
board, hence the RFC. The ST downstream tree keeps the LTDC clocks
enabled across the removal of the firmware framebuffer instead. Would
you rather have that approach in mainline?

 drivers/gpu/drm/stm/drv.c  |  4 +++
 drivers/gpu/drm/stm/ltdc.c | 62 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h |  3 ++
 3 files changed, 69 insertions(+)

diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
index 0967b9b3451d..97a65e978a9b 100644
--- a/drivers/gpu/drm/stm/drv.c
+++ b/drivers/gpu/drm/stm/drv.c
@@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_device *pdev)
 
 	DRM_DEBUG("%s\n", __func__);
 
+	ret = ltdc_stop(pdev);
+	if (ret)
+		return ret;
+
 	ret = aperture_remove_all_conflicting_devices(drv_driver.name);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..c6b1c59a7c5e 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -12,6 +12,7 @@
 #include <linux/component.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
 	return ret;
 }
 
+/*
+ * The clocks of an LTDC left enabled by the bootloader must not be gated while
+ * it is fetching the framebuffer, so disable it before they are released.
+ */
+int ltdc_stop(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk *pixel_clk, *bus_clk;
+	struct resource *res;
+	void __iomem *regs;
+	int ret;
+	u32 gcr;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	pixel_clk = clk_get(dev, "lcd");
+	if (IS_ERR(pixel_clk))
+		return PTR_ERR(pixel_clk);
+
+	bus_clk = clk_get_optional(dev, "bus");
+	if (IS_ERR(bus_clk)) {
+		ret = PTR_ERR(bus_clk);
+		goto put_pixel_clk;
+	}
+
+	ret = clk_prepare_enable(pixel_clk);
+	if (ret)
+		goto put_bus_clk;
+
+	ret = clk_prepare_enable(bus_clk);
+	if (ret)
+		goto disable_pixel_clk;
+
+	regs = ioremap(res->start, resource_size(res));
+	if (!regs) {
+		ret = -ENOMEM;
+		goto disable_bus_clk;
+	}
+
+	gcr = readl(regs + LTDC_GCR);
+	if (gcr & GCR_LTDCEN) {
+		writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
+		/* Let the LTDC stop before its clocks can be gated */
+		usleep_range(5000, 6000);
+	}
+
+	iounmap(regs);
+disable_bus_clk:
+	clk_disable_unprepare(bus_clk);
+disable_pixel_clk:
+	clk_disable_unprepare(pixel_clk);
+put_bus_clk:
+	clk_put(bus_clk);
+put_pixel_clk:
+	clk_put(pixel_clk);
+
+	return ret;
+}
+
 int ltdc_load(struct drm_device *ddev)
 {
 	struct platform_device *pdev = to_platform_device(ddev->dev);
diff --git a/drivers/gpu/drm/stm/ltdc.h b/drivers/gpu/drm/stm/ltdc.h
index 452352e645d7..d319fc054372 100644
--- a/drivers/gpu/drm/stm/ltdc.h
+++ b/drivers/gpu/drm/stm/ltdc.h
@@ -63,6 +63,9 @@ struct ltdc_device {
 	bool crc_active;
 };
 
+struct platform_device;
+
+int ltdc_stop(struct platform_device *pdev);
 int ltdc_load(struct drm_device *ddev);
 void ltdc_unload(struct drm_device *ddev);
 void ltdc_suspend(struct drm_device *ddev);
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
branch: drm-stm-ltdc-stop

-- 
2.43.0

