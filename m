Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627556;
	b=BITJ49ZDvd8EHz1ifcx4UGvPsEGfmxLYsSXEPy2U+tj5pF0shmSFMihsTyk7asRCOmhn
	 FyMmDHEFAKwt0Pfuw5nKlLoV25r35AF8ZslokFnPks3LOThmi5qlebxdEmvwEa1V6hMxn
	 Ti1f5zvb7+7hzbhIXhImQdzlOauacnyZooruIunNUv+5M/teBG/iU7qv1Ds2FaLKojNdZ
	 GjtXqB1ghxCpyhyrZMKoe1VzvRHP1HLi43QNKOVJxB1hnsddbNcadvaT4hI2AD6JdgKSf
	 Xq1cHwQMbeZfoROP72AUWZclUaFXadbVU74x8XGQUokpXXyJnnJfY3PPf0+ixgkz2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EziDOwaria52+MyKp/hLaSwOIAcMEoHNKDxMe8QY6GA=;
	b=dyVju/DCCUqnLkcTn/2HNrbkPGA6Vavj2vnU4bU6HBF5/PwNLz6raDkipUh8fL2SJUZ6
	 3ECFgmpZZJppT1VHUuwSC+SvcZzVgngXhHPdUAvZEF4aS4k4l98ljhVQSgwd7FEytuGPv
	 qSHH2qBkfyXP3jFmlBTtoI2Ftk8kw5MpV3olbW4PUMMqWYock/djDrHBqFlEfJO5yOxzF
	 LQf5oUODf2gmLDOl9dskUcphFsPiNJY9SkgIMG/g7lWiPbvGYn4wkR2/7wHXYTHO+DA2M
	 bJnX6kFp3i65lHr5HBFVRtM9xhQofSPk904AGH8YKD30z++5cjl4s8WBkM5QnrNq3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOkaKb2C;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7964606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7964606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOkaKb2C
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb684859cbso1779508a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627555; x=1797232355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EziDOwaria52+MyKp/hLaSwOIAcMEoHNKDxMe8QY6GA=;
        b=jOkaKb2CY9M9QEMMZ6vkybA5uLaSipCX5fRZDkkurbXUolvbEP7MtQZk+LOyUFXntL
         CWVE1OlSnFWgeFTM16+WJ2MHaFnM9kBT9RvTG7skcWB7biEA5pW1FFBeN8DCCx68qU1W
         CrFCm2djHs5RvlR9wKfiP8Z4eXPJf1mlQvWBLIInlqd65jGkZ4IUWYVPxT+A3MABKxWG
         DBoCKGdT8HMa0HqBklnOYCPp2rUbaLCRkokXKMwUDrbYsOqaTkYIdHFFr2fs42tvnEKt
         FsbjoKvovObPq9Je5YKJALcsKkmjP4w2A1Mp2uK/5FFCpP6PxZJvZZu+auLhXMJIfNUL
         F/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627555; x=1797232355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EziDOwaria52+MyKp/hLaSwOIAcMEoHNKDxMe8QY6GA=;
        b=oyEa9WFbBuO2Lmvux8pJ0aHzt9DxewjHEBwd8baoUChYKDkp+92BxtPC2ZelQXSkFB
         vJebrfCC4EE8gI48vMAcWKSrVhHwVkaRCZJzONnU8jp6rROV0LjGl7qDX/rTgtNJKnfx
         PQPHZpxLmakOxAejBo+0C4oL47ILEbJ1BqwLKngj8mgvPrKUkyJ1T7JDK9LKa4r/t9Ys
         klvnc23rpH1oEw5uO/TO3CbRhhKc80ci/sCUUm8EbBZudst+tkDIlI5z5VgD+ivfX4GO
         xRVJQGbbQ6ZS8txkHYx6zwz/wZI7MZfbJ/Ol8BGqymG+Qv6nCMbcbuL0cy12jx6yoXtr
         kQBA==
X-Forwarded-Encrypted: i=1; AL+hErGrgsLZTaJr3mY+kLyd2TgJ0Pvik4pg/Dsbf9Z/cpQLokV5BQrICPaC1dhB4HvHSnot1r9gBv+3J7Rj9/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwTVoHtP858uJ78Vq76DHtuR6+RoC+z5znZdGWftmx0Rt9JEf6
	bbl1Yhoy4GsBGlGEU3Zl2vbe1AALYQSBcbIVv0JaCW8yTNZJcSbWSCk7
X-Gm-Gg: AZFdTZfxJLn4SS2jz6qhJ1tM8+7q8HCwooxmQO7y8wit58WdZSBqP/4PhVU89h+XCCo
	2OYTNvE+OHK037VAmmLpMiOPCbZeADfKDR/W9XG3+YAYPuqWfCFz1395hT1lKQHkf7UTmLkG06b
	EW1u3705nmcNm6HG5HEjhDw2LueOPkCalxMbFsV9vdtCtdCERbIKDi6Hmb0OByfpsTe/NCeytWk
	bCgDMazzGWA0DWdi+cZDdZMDN9TzQYyBCYL4LMjePT/JONejtf+uuleTBMGsnLWPEZClqxs2Vat
	gMFPm6TkXLeBZ41lLjKv2VvK5iq01UoGZz4RriPC3lB3CMYuS/4AwP4iFAnIHEMoZp0ERrylhAB
	v7Srin0XQYXJ3lTTQ9YQOb8ObmAC+twcGXcF4aQ5r7/nditTJUMdIxYpV8OfU67Db8lCJSD+OyX
	y5s9WbGcBksSLm8uaFTRPMB5jRy63cwvbTwv0A/1gM5xVLWoBUaVsy/cj3BAi8OAVxzmyqGTYxk
	DeXcqHhx/F2Vbm2YTlgwsyPfiTKYaOEu7Mxd0e7VbtmmWMRj2sP2/XbqkUGs08GVztt9yAkSOqA
	dGFtnGtucYPtw9hJ2MMJNu5Yt8xmt9Zsl6XAXd0Py6SrKQwbutaqfBOk/LNWkqau0sOTxabQxq4
	CYS41zxgXMaQC5nDcFoULbDqrdYWgIY+9sgNNhDz6bVxZ98s=
X-Received: by 2002:a17:90b:4c4d:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b5e067af16mr8757830a91.28.1796627555096;
        Sun, 06 Dec 2026 23:12:35 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm15433460a91.1.2026.12.06.23.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:12:34 -0800 (PST)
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
Subject: [PATCH] drm/bridge: lt9611uxc: enable IRQ only after probe finishes
Date: Mon,  7 Dec 2026 15:12:27 +0800
Message-Id: <20261207071227.2606341-1-shunsheng1218@gmail.com>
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
drm_bridge_add() and attaching the DSI host(s).  Since bridge->hpd_mutex
is only initialized in drm_bridge_add(), an early interrupt can schedule
lt9611uxc_hpd_work() and hit an uninitialized mutex in
drm_bridge_hpd_notify(), or run while DSI attach is still in progress or
failing.

Request the IRQ with IRQF_NO_AUTOEN and enable it at the end of
lt9611uxc_probe() once bridge registration and DSI attach succeed.  If
probe fails earlier, err_remove_bridge frees the disabled IRQ cleanly.

Because the IRQ is falling-edge triggered and some interrupt controllers
drop edges while masked, split the status read/clear logic into
lt9611uxc_process_irq() and call it once after enable_irq().  This
drains any HPD or EDID event latched in 0xb022 during probe and updates
cached edid_read/hdmi_connected; both paths serialize under
lt9611uxc_lock() and only clear 0xb022 when non-zero.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64, arm64, and drm-misc-fixes.  No
physical LT9611UXC hardware is available; tested in x86_64 QEMU (KASAN +
DEBUG_MUTEXES + lockdep) using real drm_bridge and genirq core with
simulated ocm_lock and 0xb022/0xb023 registers (unpatched triggers
DEBUG_LOCKS_WARN_ON on hpd_mutex; patched passes replaying/non-replaying
edge models, concurrent IRQ races, probe unwinds, and late
drm_bridge_hpd_enable() where detect() reads 0xb023 and wait_for_edid()
uses cached edid_read).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index b3bb7f2cebb3b..ffd23be9a0bee 100644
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
@@ -865,6 +870,9 @@ static int lt9611uxc_probe(struct i2c_client *client)
 		}
 	}
 
+	enable_irq(client->irq);
+	lt9611uxc_process_irq(lt9611uxc);
+
 	return 0;
 
 err_remove_bridge:
-- 
2.34.1

