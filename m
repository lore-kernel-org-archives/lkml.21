Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357033;
	b=bXCM4/+Cls9q331a1XJf20ndTJm8VTeHbF2H1YoCE2iUiHadhGWbRM/PEAFVoyGb9Em+
	 Zqp1D/agq9YUbN+Z9AHiKot3lsK9Rv8KdjLGYKvz4wqmNqlO1qgIvhwfBZ003SECweYXq
	 QwlI5EKxznv7Ys34BFqv7ycm42+oqNPLP0Ia5DAcUOrJE6gjNMquAFLjM1mpdTAk88M2a
	 V3wMAMBAvHioSNkjnpxE7psFnAazBELZYWVDgF34HpPm7HvfxkWjj/e+JhvsXe6mJtyTD
	 R99ZlXPcAjCEz4tog0fWO30phoOpmrHOT3ZbVguLW42+Z2HP2bho52Vo5lrUcrLQaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357033;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0BUuBzPGjvGOWwILGwtjmfaljIMqUzN8m2KvjiKP5RQ=;
	b=s9M3gLHYRnNJsUYStPoLRCJ8mbJws2nvLCvfbJ6NDi55rTflvrY6hFXUegjUeT7/0scV
	 +SWZ7c811vFVa5LW/NYeV70wccb7OGPRsx9v4gTElyyPlC9wRwbZWAEQaebkPaw3bIzDe
	 I4vT+lhJ3OyrkP8W2rmWzsdm9aoGP2yUfESOJfq+zEPJqHSWcoEui7lZOEVzfDiXkLitU
	 ymwb0yT1lq78BV5q7LJ7i/CeajOfOA0KoDsa89w5i7zV0DI7uJoEj184nSD4AbsprgcLW
	 HC2nMANMPWWKg02y9njeLGxqwqLhfr4V7u0RhQhfB/x+KK2dTfKwu8CTSxxhA36AQCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kxUcPEVO;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B468606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B468606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kxUcPEVO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=0BUuBzPGjv
	GOWwILGwtjmfaljIMqUzN8m2KvjiKP5RQ=; b=kxUcPEVOyO9EFOaBBDxoUU/jrk
	Jr2Xe4m6zPB4rwe100tt6IlRsC6InYb69R1gSsnTXUiaidJRT+71NdHayZiBgwt6
	1uNJ+IPnLcYgihcV4m7bQnJW3tgCIm45PL6HHcGFtzwGsf4hRYzcWplVrBviQANB
	PlAwHqvsf07Sngd38=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.180.187])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3ZSqVOxJrfhwnAQ--.1565S2;
	Fri, 04 Dec 2026 12:03:33 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/panel: skip enable after a failed prepare
Date: Fri,  4 Dec 2026 12:03:32 +0800
Message-ID: <20261204040332.175830-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgD3ZSqVOxJrfhwnAQ--.1565S2
X-Coremail-Antispam: 1UD129KBjvJXoW3AF17ZF47GFyxXF4fJrW3trb_yoW7GrWxpF
	ZxJryayrWrXr1Skw12yF4DA3W5tws7KF1xtF95G3W5Zw13AFnFk3ykG397ZFWfJr18AF45
	tr13XFn3Ww4DurJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
	c2xSY4AK67AK6r45MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	tVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU5pMNUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AA0sM

drm_panel_prepare() cannot report a failure to its caller, so a panel
whose prepare callback failed is left unprepared while the bridge enable
chain still calls drm_panel_enable(). enable() cannot rely on the
prepared flag for this, as some drivers call it without preparing first
(sti_dvo_pre_enable()), so record the failure separately.

Set prepare_failed when the callback fails and skip the enable callback,
its backlight and the followers while it is set. unprepare() clears it,
as none of them ran, and disable() only uses it to stay quiet about
disabling a panel that was never enabled: a panel that was enabled before
the failed prepare is still disabled.

All reads and writes of prepared, enabled and the flag happen with
follower_lock held, which all four helpers now take before looking at
the panel state. This keeps a concurrent prepare() from leaving the
panel both prepared and marked as failed, which would make unprepare()
skip the whole unprepare chain and leak the prepared state.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.
---
 drivers/gpu/drm/drm_panel.c | 49 +++++++++++++++++++++++++++----------
 include/drm/drm_panel.h     |  8 ++++++
 2 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d937856..1e1d9e5ed 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -581,17 +581,20 @@ void drm_panel_prepare(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	mutex_lock(&panel->follower_lock);
+
 	if (panel->prepared) {
 		dev_warn(panel->dev, "Skipping prepare of already prepared panel\n");
-		return;
+		goto exit;
 	}
 
-	mutex_lock(&panel->follower_lock);
-
+	panel->prepare_failed = false;
 	if (panel->funcs && panel->funcs->prepare) {
 		ret = panel->funcs->prepare(panel);
-		if (ret < 0)
+		if (ret < 0) {
+			panel->prepare_failed = true;
 			goto exit;
+		}
 	}
 	panel->prepared = true;
 
@@ -627,6 +630,18 @@ void drm_panel_unprepare(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	mutex_lock(&panel->follower_lock);
+
+	/*
+	 * A failed prepare() returned before the panel callbacks and the
+	 * followers ran, so there is nothing to undo here. Drop the failure
+	 * so that the check below does not report it as a driver bug.
+	 */
+	if (panel->prepare_failed) {
+		panel->prepare_failed = false;
+		goto exit;
+	}
+
 	/*
 	 * If you are seeing the warning below it likely means one of two things:
 	 * - Your panel driver incorrectly calls drm_panel_unprepare() in its
@@ -638,11 +653,9 @@ void drm_panel_unprepare(struct drm_panel *panel)
 	 */
 	if (!panel->prepared) {
 		dev_warn(panel->dev, "Skipping unprepare of already unprepared panel\n");
-		return;
+		goto exit;
 	}
 
-	mutex_lock(&panel->follower_lock);
-
 	list_for_each_entry(follower, &panel->followers, list) {
 		if (!follower->funcs->panel_unpreparing)
 			continue;
@@ -683,12 +696,17 @@ void drm_panel_enable(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	mutex_lock(&panel->follower_lock);
+
 	if (panel->enabled) {
 		dev_warn(panel->dev, "Skipping enable of already enabled panel\n");
-		return;
+		goto exit;
 	}
 
-	mutex_lock(&panel->follower_lock);
+	if (panel->prepare_failed) {
+		dev_warn(panel->dev, "Skipping enable of panel that failed to prepare\n");
+		goto exit;
+	}
 
 	if (panel->funcs && panel->funcs->enable) {
 		ret = panel->funcs->enable(panel);
@@ -733,6 +751,8 @@ void drm_panel_disable(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	mutex_lock(&panel->follower_lock);
+
 	/*
 	 * If you are seeing the warning below it likely means one of two things:
 	 * - Your panel driver incorrectly calls drm_panel_disable() in its
@@ -743,12 +763,15 @@ void drm_panel_disable(struct drm_panel *panel)
 	 *   figure out how to reverse the order of the shutdown() callbacks.
 	 */
 	if (!panel->enabled) {
-		dev_warn(panel->dev, "Skipping disable of already disabled panel\n");
-		return;
+		/*
+		 * A failed prepare() is an expected reason for getting here,
+		 * so only the warning is dropped.
+		 */
+		if (!panel->prepare_failed)
+			dev_warn(panel->dev, "Skipping disable of already disabled panel\n");
+		goto exit;
 	}
 
-	mutex_lock(&panel->follower_lock);
-
 	list_for_each_entry(follower, &panel->followers, list) {
 		if (!follower->funcs->panel_disabling)
 			continue;
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a960..f21845257 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -280,6 +280,14 @@ struct drm_panel {
 	 * If true then the panel has been enabled.
 	 */
 	bool enabled;
+
+	/**
+	 * @prepare_failed:
+	 *
+	 * Set when the panel's prepare() callback failed. enable() is skipped
+	 * while it is set. A later prepare() or unprepare() clears it.
+	 */
+	bool prepare_failed;
 };
 
 void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
-- 
2.53.0

