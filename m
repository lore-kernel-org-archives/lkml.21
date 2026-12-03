Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310618;
	b=Dau6Bul5dERF0yswdJeHQUM+nWga2paqGruCHfHSBRBvVlnnPowA2IhvfNE4TyXzwZXM
	 RBTkqgpfrgzZa/CAuGOsC0nwna4AWpClwo3ikQIaXiH1V5TfEb978xvt40V8CA5UA1IrQ
	 mFUa0PrG+hP8tw3cdtjj/MGHKHYPR7gn9gyeG4OAl9GL/sQx+43ysS2ujObKkla780KGo
	 4NHp78csmCtQDSN6+UCzcIbMrq0PB+YixowbgR8/iYtSzXkGp72p1hLIPv9bTzJOlJ2YI
	 H0hy8ojNhuWSYHnGivf9FwK5Aan6hyB8MTNMBZudbMGfESsarxG4vanMMvzy1qKpBjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310618;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NyMzBn29Q8yATvob2rDFA9tVB+UHJE+jL7HKT71BbzE=;
	b=jutEnm1sMxAK9tZY9/EvDx2hsblLrrWIzUpgyzy5xwAwnOYKoE507l0lIsdazWdftW88
	 RfXMtRe6icPmbWCkNLxfs7H7/UPI5Y2b0mWhKpwEZEu44UcWpbBBCyKO/OSgSgfrnYVNo
	 DJGOkRQcqPjqsqFylF+R7dnUAVy8a/4kkUdaAI9a+IV1W75JaAACfLSKtwdLuJj8bqSyy
	 vjeRQ+cqU/t3xCu7jS8lJziTcc47H2SlJgt34UsQ+rU060+GXzU8ZMHPmylICc3382hab
	 X8urmNKgpFtAUVmCB4P9WQFeTHp2oWX9b/4Ovn+zIrMkDniIBJnUy+YY5hKoyFrKp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ncwyflfE;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960C1606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960C1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ncwyflfE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=NyMzBn29Q8
	yATvob2rDFA9tVB+UHJE+jL7HKT71BbzE=; b=ncwyflfEOEcjD1Ov1uqPpuyJ4N
	vKOtaWiOZEl3hcvmxn4OK7XwH6MHxW0GbMolPMh4VQetX+xoZq6xmax0FxyJdPfT
	yA+Z3zDLnYskCZKR5bfZ4lGydAoaYguDNFAd+XU0n6d0WdplHSUkCJdvLUt8O/YT
	ZzR+ZJBYQ0XRuuKJQ=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.181.162])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBnxRk_hhFrD6IjAQ--.710S2;
	Thu, 03 Dec 2026 23:09:51 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panel: skip enable after a failed prepare
Date: Thu,  3 Dec 2026 23:09:51 +0800
Message-ID: <20261203150951.261099-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBnxRk_hhFrD6IjAQ--.710S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAw4UXF48ur4xWFW5trWDArb_yoW5ZF1fpF
	Z3JFW3trWktF1Sk3ZxZF4DA3W5tws7Kr1xtasxG3Z8Zw13ArnxA3ykWrZ7ZF4fJr48AFs8
	trnrJF93uw4DC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAYsg

drm_panel_prepare() cannot report a failure to its caller, so a panel
whose prepare callback failed is left unprepared while the bridge enable
chain still calls drm_panel_enable(). The core already knows the panel
was not prepared, since panel->prepared stays false, but that is
indistinguishable from a panel that never had a prepare callback.

Record the failure in drm_panel_prepare() and skip the enable callback
while it is set. unprepare() clears it, as the panel callbacks and
followers were never run, and disable() returns early for the same
reason. A later prepare() starts from a clean state, so a retry can
recover.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

 drivers/gpu/drm/drm_panel.c | 24 +++++++++++++++++++++++-
 include/drm/drm_panel.h     |  8 ++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d9378..0f22d45 100644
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
 
@@ -627,6 +630,16 @@ void drm_panel_unprepare(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	/*
+	 * A failed prepare() left the panel unprepared. Drop the failure state
+	 * so that a later prepare() starts from a clean slate; the panel
+	 * callbacks and followers were never run.
+	 */
+	if (panel->prepare_failed) {
+		panel->prepare_failed = false;
+		return;
+	}
+
 	/*
 	 * If you are seeing the warning below it likely means one of two things:
 	 * - Your panel driver incorrectly calls drm_panel_unprepare() in its
@@ -683,6 +696,11 @@ void drm_panel_enable(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	if (panel->prepare_failed) {
+		dev_warn(panel->dev, "Skipping enable of panel that failed to prepare\n");
+		return;
+	}
+
 	if (panel->enabled) {
 		dev_warn(panel->dev, "Skipping enable of already enabled panel\n");
 		return;
@@ -733,6 +751,10 @@ void drm_panel_disable(struct drm_panel *panel)
 	if (!panel)
 		return;
 
+	/* The panel was never enabled after the failed prepare(). */
+	if (panel->prepare_failed)
+		return;
+
 	/*
 	 * If you are seeing the warning below it likely means one of two things:
 	 * - Your panel driver incorrectly calls drm_panel_disable() in its
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9..60bcc3f 100644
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
+	 * If true then the last call to prepare() failed. The panel is not
+	 * prepared, and enable() will be skipped until prepare() succeeds.
+	 */
+	bool prepare_failed;
 };
 
 void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
-- 
2.53.0

