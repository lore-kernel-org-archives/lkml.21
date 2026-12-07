Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640902;
	b=e/3BwbPEkULnrbN/jUgE56GIVv/IVgwYI93OFvw003zfoRDa6cEPDjIZd3ZpyUbwirSh
	 BPUBrl+KQ/M1jRk7TaVav30g6i0FmsUGopjWfbShXEfukoHYg8hKBL3JsfVcX6wE7YHA2
	 9EEyVssKUrPy4p1Dqso1+GOz13/VbdPGqBAUqKHuFjbhVN6EWrEf/P7aEH9eqClKEZn4b
	 HUba2pH7crd1l/7/H6Ba1ENaMrqoEmfgMQ+JJS3BWL9Vy81Yxs+vnL5pLk2jtwKC27Uof
	 IstHzk4jx9V795LusaDiOwDOW2RNQxvabAZbhnC2+wT6D/ytemKwEgPx1J5aLnFbiDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xY3jFcUc2+AAZOoEVWh6dMTjhTvrUATKqgb02PL9fM0=;
	b=er1IsknrKY0IijhCahvD1KHTLlyaGOyxztQDzmyVIbKjz1UNKdH9TaNC/MO59/XU9XFd
	 H/kOs7Dl4Ozt51Y/PDuyOhSlZubp6vobL+OyAWMYJaX+9n4qCPb89e3XNMgyfBWPdCmSL
	 /2UX136C4z0zdoyT9d/HvLT0wVQW1Ejcqy0rCKqfCfEKPoCqKRmwl4xFWvWGuUhkU5HZl
	 pDTuplzqX1OE5A3iv6IVY7GFD+MvR6Gt/R5t1j/feRBSxEWvyAOrocYtXBF/DNSeRMAYu
	 ZeER5rQipsL+aMmBXrQ6lPd3GGMapV8GjHIM9Kap5FQQVMLPf9DvXp5JknkwIMm8eYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3H4qkuZ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F962606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3H4qkuZ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso18009285ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640901; x=1797245701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xY3jFcUc2+AAZOoEVWh6dMTjhTvrUATKqgb02PL9fM0=;
        b=k3H4qkuZmZ4llJ3gQOnfqs0tQKrvEYH0pIq8lmVtvt013w0F6//o55U6Owf0hW/HYw
         lP9BM6SKMYFtvOsBSfN/RCz5g1Ulcd4EaH5uu5/Ow/uh1R+didyPMali4ogsgjtvQA8a
         hGqLdnd3dAhoplv7sXHCEvkkqKg3d2iws6JGGrCsxvxRIao8T5HfXf35PI7soklI/3Rq
         AipwBmwmICTQeurXUZuPSBgJoKhKgu/xSFQTdIqMH1Sts6DAEXmBRgLT4ZbP4UgsBnHI
         n0WjQR7deqcK0nbp95+upH48fgfGoYVR/KpDJTarJm+Cwk/xVmIrXy1d44wTv0pRDa1O
         1YdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640901; x=1797245701;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xY3jFcUc2+AAZOoEVWh6dMTjhTvrUATKqgb02PL9fM0=;
        b=a8dlc55cxiUK7ZFT2oajHVU8qT1X+WmteANbtr1YUe4pqc+4D5rRRjiElCIg3a0s8O
         DS0lzwHZwLBU5Dww5EhwylnBH01oZxHsPPJbbV4dYWEO5PgbMc3Dh2eCiVjYnx/ircAJ
         B/YA0nLhUSaBQjnMYFA3RixqVjde8J+ER9pXnCc1FtXjy60uEQog3iL+ZjheHa4GPjBj
         n2tm7f2IDlzHI0rejyvDziIyNyUjXoo/vPBpVF54Fp5YxwSs/oAvkPJoTSjnk+WHA+VN
         AjgL7k4kMZFTVOJqH/9KCqOsh3u1moq6MYvs173KteunsX7pRJLBRWHJT8mLiQqKiJLG
         eChg==
X-Forwarded-Encrypted: i=1; AL+hErG2cDXnvNnN0QLygiaskylg+II6qCf7RXe7R91zomT6lMvkWL5QPN59B8YYNOI5vaHQcbB/sW4XCgU7W9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHlyJAaFBuI8gaO49tkjRluQ0tMdGqO1LSOFTwroo0RBuoWqBb
	O4dXrzYV7CQnk0WuCYTfXGFSYsAZY7VSKTFtFJrMo1oxzjzhT+MHQNex
X-Gm-Gg: AZFdTZcV4uT+U7Mn2qDhmjaVeNujZf6mFlMiGYmAuEpej7EjwPh7+BaZGkGPrwStkbf
	Iu15/pf9XCbSFR+7GZ68GUq2PduulXdE/0LR0rWv+n5cv6TOnCAZmcknbhEOMmx8Uk/ISKp4PJG
	6H7fWnapS6aKyeA3VIWgKwbHPaXCqRJHrY2uSfaQ3DzrPAGRxdyi5lTJTVWfhicLdiscTzSmISZ
	huqe+suPSlud9VwFQ4savcoMTthVYdjPxznWw8+5gFVxuxrnwhlbRrVdoPgGR/1xJM5TOJ6UYUm
	exEka+cTJxevEiK6TPacdHDgze9YA/f8M2nPrt754xUPgz6LMPGQKi82DiA9pc8QSbROd5SW+9T
	7hWRIEYP2XR3u24Rd2ATVfdp/0rXKzKW+CFrL3Zoh/8N/Yloj5/VJSXg4C1HoxIw8/YOvk1cMnZ
	Z22S5v2CA/i1/TrHl+2S/cZ9hbzvIWI6rAb/WSDRqVi/u6THJYDvi/VlvzC+yrjViiBzjM3VKoI
	bWSN9o8kcXH/q1meaKYO9KymrbFigkrJf11FJEJ7WnZ/BSTSYnfR1ueZSRgAaUKz0AWelrVNxcb
	2NSqrAChMWmKomVRozqqliLMZng+OPszSgdCptKOsIYz44JSXur62fvyQ5WtvpEISg5kWOXQ90o
	SOxXy9eh3DZaJlUpbshNc2mCkMWRD0piPjhyIDgpiKyE2i7g=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr8506693a91.31.1796640900793;
        Mon, 07 Dec 2026 02:55:00 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65000sm21823432a91.11.2026.12.07.02.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:00 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/bridge: lt9611uxc: enable IRQ only after drm_bridge_add()
Date: Mon,  7 Dec 2026 18:54:52 +0800
Message-Id: <20261207105452.2827244-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

lt9611uxc_probe() requests and auto-enables client->irq before calling
drm_bridge_add().  Since bridge->hpd_mutex is only initialized in
drm_bridge_add(), an early interrupt can schedule lt9611uxc_hpd_work()
and hit an uninitialized mutex in drm_bridge_hpd_notify().

Request the IRQ with IRQF_NO_AUTOEN, then enable it right after
drm_bridge_add() and before attaching the DSI host(s).  Enabling before
lt9611uxc_attach_dsi() is important because devm_mipi_dsi_attach() can
synchronously bind the DRM device (for example via Qualcomm MSM
component_add()) and call lt9611uxc_bridge_edid_read() ->
lt9611uxc_wait_for_edid() during probe.  If DSI attachment fails later,
err_remove_bridge already calls free_irq() and cancel_work_sync() before
drm_bridge_remove().

Because the IRQ is falling-edge triggered and some interrupt controllers
drop edges while masked, split the status read/clear logic into
lt9611uxc_process_irq() and call it once right after enable_irq().  This
drains any HPD or EDID event latched in 0xb022 before DSI attach runs
and updates cached edid_read/hdmi_connected; both paths serialize under
lt9611uxc_lock() and only clear 0xb022 when non-zero.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Move enable_irq() and lt9611uxc_process_irq() to right after
  drm_bridge_add() (before lt9611uxc_attach_dsi()), rather than at the
  end of lt9611uxc_probe().  Sashiko review noted that
  devm_mipi_dsi_attach() can synchronously bind the DRM device and call
  lt9611uxc_bridge_edid_read() -> lt9611uxc_wait_for_edid(), which would
  time out if the IRQ were still masked.
- Link to v1: https://lore.kernel.org/all/20261207071227.2606341-1-shunsheng1218@gmail.com/
- Link to Sashiko review: https://lore.kernel.org/all/sashiko-outbox-253490@kernel.org/

Compile-tested with W=1 on x86_64 and arm64; applies cleanly to
drm-misc-fixes and drm-misc-next.  No physical LT9611UXC hardware is
available; verified in x86_64 QEMU (KASAN + lockdep + DEBUG_MUTEXES)
against real drm_bridge and genirq with mocked ocm_lock and 0xb022/0xb023
state, including a synchronous DSI-attach EDID read (times out 500 ms on
v1; returns immediately on v2) and live-IRQ DSI0/DSI1 attach failure
unwind (0 warnings/panics).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index b3bb7f2cebb3b..b2d7d723ffd07 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -132,9 +132,8 @@ static void lt9611uxc_unlock(struct lt9611uxc *lt9611uxc)
 	mutex_unlock(&lt9611uxc->ocm_lock);
 }
 
-static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+static void lt9611uxc_process_irq(struct lt9611uxc *lt9611uxc)
 {
-	struct lt9611uxc *lt9611uxc = dev_id;
 	unsigned int irq_status = 0;
 	unsigned int hpd_status = 0;
 
@@ -156,6 +155,11 @@ static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
 	}
 
 	lt9611uxc_unlock(lt9611uxc);
+}
+
+static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+{
+	lt9611uxc_process_irq(dev_id);
 
 	return IRQ_HANDLED;
 }
@@ -827,7 +831,8 @@ static int lt9611uxc_probe(struct i2c_client *client)
 
 	ret = request_threaded_irq(client->irq, NULL,
 				   lt9611uxc_irq_thread_handler,
-				   IRQF_ONESHOT, "lt9611uxc", lt9611uxc);
+				   IRQF_ONESHOT | IRQF_NO_AUTOEN,
+				   "lt9611uxc", lt9611uxc);
 	if (ret) {
 		dev_err(dev, "failed to request irq\n");
 		goto err_disable_regulators;
@@ -849,6 +854,9 @@ static int lt9611uxc_probe(struct i2c_client *client)
 
 	drm_bridge_add(&lt9611uxc->bridge);
 
+	enable_irq(client->irq);
+	lt9611uxc_process_irq(lt9611uxc);
+
 	/* Attach primary DSI */
 	lt9611uxc->dsi0 = lt9611uxc_attach_dsi(lt9611uxc, lt9611uxc->dsi0_node);
 	if (IS_ERR(lt9611uxc->dsi0)) {
-- 
2.34.1

