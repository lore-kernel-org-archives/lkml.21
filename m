Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999741;
	b=1vVW+uL06RvRAtgetWO1K13tGZaA5gzGbyhXQpO013w+XS3t99Tvv2ZSW62X2w1RSTAg
	 XbIm9HH/MxdzI2dqFPnJ32F5YPy3wwI7Wjkn2RUQP1ENh0YpLTQ3zBlgZHz1MB0MWb/sa
	 quYmBKSpmjgDfzkiz6i6nK5ufzK9LHzdr+jukRG803xGJ0zLDarRgHowtB4G/hZqb3BDX
	 gkwuLVbNGd+MkgJiLRkdiW1bNkDI5bhlTWxn2Hk9UTxBsU4H0UmDfwJpvpRUmkAsp2GHY
	 U7AcRHcairRQtcHII1TeiPYjp9qnapBlw/3/G6tbWR7PCpPPQsFvwafMG5zjKt6a9JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmq8k1cn8Vst+He92XLgwTxsy6ReBfCjv8JZstoLk80=;
	b=gwkhhL9B/14CDNlVo6gS88iSZjKasgvt2owOUTNo+hsPFKIjRIryJBfonM3IzIWIucW+
	 iP3Xpt6ZugkHbCN1JkR/s/saKxbSVOzVoxL9cf7JVQCc9hT3gwJAqRTB5ELgNjfyBrdhE
	 HHHi5UL5uRiD9sEE2e8lwBBMi36h0CZlk4Npx2BLO+OMOto9xVut3sRWa+/W7MaMMvYpi
	 KuKu3U9XLrhpt1rut0PgmA5uigfH7bpKIrL+e9+F4v33KdlrWES2uDhdnF79VABcUCAQG
	 51MjI6RV5cdViLy78ZKR+eIooFcvistuVgHQkGnDsh52DGisHDQWuK60sw28S1rjrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KAxn28dK;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FD5606A69C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FD5606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KAxn28dK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso484533f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999739; x=1797604539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmq8k1cn8Vst+He92XLgwTxsy6ReBfCjv8JZstoLk80=;
        b=KAxn28dK//E99YLyevHQNzwWji5IwMan5rD8ZBcQ0GasGAsEybVzV1RGJUcGIbkWv8
         8w6K+JaWhM8smjQN59tdYS0+MAVJNHRoVj2ky7S31hx3r5w2yijrCWjMqgDjSOGa1X3c
         pGJROzCaZbHg50M+UPky23l54ZLobtaBtnioQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999739; x=1797604539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmq8k1cn8Vst+He92XLgwTxsy6ReBfCjv8JZstoLk80=;
        b=mtzU9dNGiivMQ4dLqHliaDvtMEK41YNkDq6b0wW6GuhZQwnnLOLaAalmcAfxmOvD1r
         JIHa+/ypHcB4/IKOk/fteWnd2CmCZq5brW8FjYUh4eED9dzhSjF5vCzsMlzoE4O5tG0Y
         3wZHzwqawIjQO4wQFjzgAID0p9mbqGzcWf/wzhOPzq/WQA4TnJtYgbwTFCk8lMPhx92l
         boqM+SqvhyNT9L7V478LJ0W409F+Z7ErYdfWaBSPSy5L0AZERRuVcFlArbsC4IcSvED0
         a+emnVikwRB6J+uawo5YsS298yDhpF0kcVrLnelxicmBwe2nDrJC1lNccswV/y/Ze2jy
         pRbw==
X-Forwarded-Encrypted: i=1; AL+hErGu16vh/ZD+RWDAJ3uQtuXbrDi9/WNTc0gtk+TBppuhn5XvdWGsGm6Pjd/iYEKIYXooVcds532BLCX7IFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTzkZGgVi00rX1WZXYStECSdmdzt1KM8ibD10OIdl5mKzZ82wd
	uvz2u8I9AhAqvH5TodoGoQQSu7ukAx7K33YAZmPkwmDnjgGIOgtJol12juSccDpgXls=
X-Gm-Gg: AZFdTZcsoSj0ExJ9vclnBsHLqsQ47f2hKzBCiFAIoXlCxyQXmNyLcx2i833CUAg3A+e
	vhUc//Bdy+SIzusrZMmZLcwhqXyiiUMfqxJTBzMmS2RKDaM2QAVqLyVeimUTVMzzNqnNmgzZczB
	mfkKsT94GSb2Cps/UWkEuckSe2MEm0IJm5XeVjMf9lAIyO8PCq9nDsViVwE4WAyzN8mvFKZhNvD
	MWR4OpwLFwt8rkomYZxIcaLKaWFpxmSVTjoerSA2WWWDgrSjeUOeyRsXLOgSjgmlOCTDQB6ELVO
	VZQ9Z31Jm2eb56FoEM5EQk59fmSIjSvJNDQpfTJJSMf0uRXk0PlU4pKvdHkkfn3N0OGnWczGj8A
	9u1PNNDl8epxm1+pk3+31lZDzk81QcYHx20kNsNXqzygI4IoywjYLo7BtlxUxeS0Mh0Qdb1BsRT
	vxtREWB/fp978HEPzne7hvHQPfx2I6D0c6XGqeeHFL8SSo+FUVXOIh/u5t4CBi/kcAy0XP1polW
	ohLpuMTKv568EwYxAOkCkuVkpeCZtVRqPIjhUv30tOmX1sHek1xZLGTAkbYD8hst2aXlrYSZP+O
	1NKGoR+5/bgUpNY5oruUiGd/wxZ0aA6yP4z5W9VyR5nhrdzcSkJgj6ioIIJY3pm+iazU6U69x6I
	3lhzufKslh5f8WvwqJKDh41IJyeix0bJwIRJ3zAm9nKO8pj66BD91oGY3CPZbPcmeB89KtNlxZW
	5S3mrPIvsHrtTmXvfN019epSJd+Xd+
X-Received: by 2002:a05:6000:2b87:b0:4a2:ee0f:4fa3 with SMTP id ffacd0b85a97d-4e33acde61dmr3628421f8f.8.1796999739124;
        Fri, 11 Dec 2026 06:35:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 1/6] drm/panel: Add atomic_sro_enable_resources hook
Date: Fri, 11 Dec 2026 15:35:06 +0100
Message-ID: <20261211143522.1625424-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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

A panel has no state to read out of the hardware, so it is still
considered powered down when its pipeline is read out as active. A
commit that doesn't need a modeset won't prepare and enable it, and
its driver never acquires its resources.

Add the atomic_sro_enable_resources hook for a panel driver to
acquire them without touching the hardware. The panel bridge calls it
when the state read out is installed and, on success, marks the panel
as prepared and enabled.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series

 drivers/gpu/drm/drm_panel.c | 23 +++++++++++++++++++++++
 include/drm/drm_panel.h     | 10 ++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index ba5b0b0a8fad..e06388edf2eb 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -345,6 +345,28 @@ panel_bridge_connector_readout(struct drm_bridge *bridge,
 	return 0;
 }
 
+/*
+ * The firmware left the panel enabled. Let its driver acquire the
+ * resources that the next disable of the pipeline will release.
+ */
+static void
+panel_bridge_install_state(struct drm_bridge *bridge,
+			   struct drm_bridge_state *bridge_state,
+			   struct drm_crtc_state *crtc_state,
+			   struct drm_connector_state *conn_state)
+{
+	struct drm_panel *panel = drm_bridge_to_panel(bridge);
+
+	if (!panel->funcs || !panel->funcs->atomic_sro_enable_resources)
+		return;
+
+	if (panel->funcs->atomic_sro_enable_resources(panel))
+		return;
+
+	panel->prepared = true;
+	panel->enabled = true;
+}
+
 static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
 	.attach = panel_bridge_attach,
 	.detach = panel_bridge_detach,
@@ -360,6 +382,7 @@ static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
 	.debugfs_init = panel_bridge_debugfs_init,
 	.atomic_sro_readout_state = panel_bridge_readout_state,
 	.atomic_sro_compare_state = drm_atomic_helper_bridge_compare_state,
+	.atomic_sro_install_state = panel_bridge_install_state,
 	.atomic_sro_connector_readout = panel_bridge_connector_readout,
 };
 
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fc..b829d27062b8 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -136,6 +136,16 @@ struct drm_panel_funcs {
 	 * Allows panels to create panels-specific debugfs files.
 	 */
 	void (*debugfs_init)(struct drm_panel *panel, struct dentry *root);
+
+	/**
+	 * @atomic_sro_enable_resources:
+	 *
+	 * Acquire the resources of a panel found enabled when the hardware
+	 * state was read out, without touching the hardware.
+	 *
+	 * This function is optional.
+	 */
+	int (*atomic_sro_enable_resources)(struct drm_panel *panel);
 };
 
 struct drm_panel_follower_funcs {
-- 
2.43.0

