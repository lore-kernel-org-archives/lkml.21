Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346747;
	b=23Ck9J8CvAyBh4j2iqXw9ZlDyI9UMJHvWMLkps8M77IHj02isSxiedCmLIT/q1ft3GJb
	 BnvBn3FkuQwR7Jhpmx7fKdFW1BpRvldtBXfbOweYn6Mt0H/6/oa83RZcdzQRQxarhWOWH
	 alUUm+U1fi4cChLWCMRAKTFsncnvbtpjlq/OytBxsqLDAbElBo4bTDMg203Epj6PAQ/OW
	 pnydzsOtMbnJzNRWRTnTXTQlyalx2iltjoEWCqxd6FzJyiTMJpi1LrEqW8cPWBCb5QHoO
	 pZ/7YxmO18152bhegpRGVnc7E4s0d2hDxLX9ZgxYc0k2muR+ccYhiot45rgcr0kE8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346747;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bgoY2gfkCcg+9CJsVxCi2R1Spdm4fAcVuWu/jrGXnMo=;
	b=Bue0TtY19cy3zZUP+rhFgwBG9QAGdyKAM26tanvI9+ycUdPx7IMDZTEkHhCeD2vHNso4
	 8MVqYShk9i+aLIMeMjRIbNPQm0YvVLxIrjiLbZCDYxqtgVBDjGGNv8PB3Y6248syQVYkm
	 h2qhglaH1f4e5UPg3FtTERyB3hXgN/hQ4lKEwpLo0aPiUvCUQhuwt3hMxKDmV3zGQIXIA
	 cz2sfNOCpsXGOXNabESveLvvUTWMHfC7YP7d+IfzIHFgInqOcU0Un5mSqORZh/Bh2bB88
	 RGUAiZ68kL/+nzO8fyaReevP3socIXkMBmgv7I+IaDqMiLGSxrVoA1Xc5V22n2jufxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=u3mTyEVg;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0458A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0458A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=u3mTyEVg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=bgoY2gfkCc
	g+9CJsVxCi2R1Spdm4fAcVuWu/jrGXnMo=; b=u3mTyEVgPEHio1UZ+xU0ngsKCM
	+5lxjXMV2vCd0RU9zGhVU2hu77j49K6yTm6ud0NaDVpBbj4SH6n4cbrQCmAOlbw6
	/PzyxyCvDBCYCsetUwnQT92sHYb9gWDvmAzXSY49Aoa56g5A0HX9ZQZjFk4r1bNY
	pCsEfdCd2641wpsKE=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.180.187])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHKyBqExJr4WMmAQ--.1235S2;
	Fri, 04 Dec 2026 09:12:10 +0800 (CST)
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
Subject: [PATCH v2] drm/panel: skip enable after a failed prepare
Date: Fri,  4 Dec 2026 09:12:10 +0800
Message-ID: <20261204011210.2494057-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDHKyBqExJr4WMmAQ--.1235S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJw1rGr43CFWDKF4DWFy8Zrb_yoWrZFy8pF
	Z3JryayrWrXr1Ska1ayF4DA3W5tws7KF1xtF93G3W5Zw13AFnFk3ykG3yxZFWfJr18AFs8
	trnxJFn3Ww4DurJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8
	ZwCY02Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU5sJ53UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAnsf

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

All reads and writes of the flag happen with follower_lock held, which
unprepare() and disable() now take before looking at the panel state.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

 drivers/gpu/drm/drm_panel.c | 39 +++++++++++++++++++++++++++++--------
 include/drm/drm_panel.h     |  8 ++++++++
 2 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d9378..71ff02c 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -588,10 +588,13 @@ void drm_panel_prepare(struct drm_panel *panel)
 
 	mutex_lock(&panel->follower_lock);
 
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
@@ -690,6 +703,11 @@ void drm_panel_enable(struct drm_panel *panel)
 
 	mutex_lock(&panel->follower_lock);
 
+	if (panel->prepare_failed) {
+		dev_warn(panel->dev, "Skipping enable of panel that failed to prepare\n");
+		goto exit;
+	}
+
 	if (panel->funcs && panel->funcs->enable) {
 		ret = panel->funcs->enable(panel);
 		if (ret < 0)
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
index d9059a9..f218452 100644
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

