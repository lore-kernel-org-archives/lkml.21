Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561096;
	b=xoxE5OK4Iz0k+DmJhwixngo0wf8JeeVKBSubEBrEtqJ1UCLsye74xAIjvGVo/qBVWr78
	 /YL1n9d/BEAf0PtzuxZMTb0+qA94beNgjmnEv+PQE+TJ/61yTy8OVaTphQhgw/Gf74ZH0
	 OWK52nsm8oMnOFvxIKD482Y8tzRpIBzCBJ/yJUhtCMYTGCQsH0U2QVtmn7ZbQztNGUxG6
	 cxvyfcJLGhhRCRFAh3/h2RYh1Do6jEX2YlCqqaZ3+wuW/cad1+BWJOD1fEfrHKFM6+cJw
	 FgLyXgm0i5peh+9lWQhYrKxOx0ABUCuSZ9vZWeMxwYMu5vA6ELJ7BF5JoSr6QJHvLww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YeGHH2wtfNG2d58+gLb+4M6+G5bpD0c+njHryGlbJNU=;
	b=ll7PoOxSZ2BNhEKo6v0I/LJ4SqFBeqqNmN9qOPsxNWpkeYnDK9696DbXb9ZDJl9LKr/q
	 pMa+1DZSYWUEIm4wKQOpbBLFsvMo7yBW5lux6nnUC7ZwlIOfByxjvwXY89ArQClaCvwkt
	 z2LLFOlrB6VCyuIeGWySKHKnkSsIjMz7tPXlGhwQ9w/S3x4KmpwFlUMq1m4CxDFqM6Ymq
	 nQJZ2vJuPZuDmLvXYiw1lqCHZjBCG9zx2YD1nfePd/cEup5kib/coIR7GibyVrxTFtA/o
	 +krBUTOjHKyOyhprG4OECog54vSG8yWR45Evi99OdpurjMdZQZCWrrWUdL95M71tJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=e3hkX8G1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FFE606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FFE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=e3hkX8G1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so43553045e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561095; x=1799165895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeGHH2wtfNG2d58+gLb+4M6+G5bpD0c+njHryGlbJNU=;
        b=e3hkX8G1A80tsjXoNxwmzAJDgxgy/UxKF46E2ugZs4lkq1exVhszK/4lcJChtub45W
         ZJGIkski/lI3at9qFe96IqRjObNObyjNseKFT9nxolisTHwZ2yJA3cqdrh2mS5pDuOim
         rjsPXXpc4LO49EEwJRntW7uFDZ6arKV+uC7jU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561095; x=1799165895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeGHH2wtfNG2d58+gLb+4M6+G5bpD0c+njHryGlbJNU=;
        b=rfjSu5lw+wo4PGho/qqIvXC7MYu1oVkFybNXXNCfT2gmGuEtL/r0g2itT+eIUpFmxv
         JCEWMLrlVnEgbG04wI1ZpZq3quWx9UdDEPwrjRW1tmAf+F1iXOAgURcKEbV22MN4Ni0J
         JR/X5aDpMIDlV7XTRenqeteAcILWn3nJwD48W59zm7nGo6mEfWvf4Oej8tcBPeAMsCEM
         Vd+aiJu+AcLa1A+SBz6AnlQyu/9OdCjQMgqFWR0xBHuOZxupVHv99WrT5l2VH4Ep2JuZ
         iKkaZySFr9FCLuZ1IrWAJUsgDzPjr1SQVE+7I4G64u18thxmtAxouDBbUKBaBSpOHLBi
         9F/Q==
X-Forwarded-Encrypted: i=1; AL+hErFjnj9+9lx8AyrjleCWKLLQLeMOM65l4BMiNoKmuclr4GnK6Bpg3+sYVYrmm4zgdcv0WtsmKymdtgEDqUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvZ1f7jiHty1C58F8rR1G0aZOZ3iup5Tpy6lOubdTWnKc5G95I
	PdWllHerqKCJJHZbA1oXLke+bnYyEdwToGVYYR7s0U2IifztfQqQ7aYq6YxQs9sjDqM=
X-Gm-Gg: AZFdTZezWVdHr1RWgbZjHAkj3dHy0t+y0uDX5v2Mh6jBPijDxaF39d97Y+IgIF2qkeH
	lN3Gl1X4bZs0VhwFqgCWhYAf4nRO17Pi8+1j2vmX6yiQPq6Ux8/cNYwPBUJK5cEDKshnzDFtg9n
	cvvg10z8IDEHMC65MB7VIIEKj9nSF6ASL0W7BQ8JocPhMVcO3TQcF0T25vurlCGOu44/Oh0D55o
	SusOZBFIvqT5fxsifrloAd3Mt9Vxw8LViCsnCB7nK+l4yiZ7/hSeNYxPY5kf4rF13/qWdJM4xNw
	pZaQxZjPehj6DCZh4UJBWalxUwWXvQtXQ8NZ/vL6MyxXttr1UrGuCGD/SWBomUCJs68+a6nOTui
	NQ33jKuesn5KSkRIYiNcVjRnZsdOsdrZTyZkj6GUnQBBh75JW+DstKKJd50eRwVP+h/O9JJqNy7
	eiefJZHBuJXe3zZqAWsA8JerE57A6atqNJloKoDe7r5bbgL1fhgNJ6e0CLEKmpdgsjKnS54JhUR
	kNSt5wor0vzg6Zycw1QIPRa9ZzMKoMfEtoCabm7KY4YUOV2jKD5hh2BibYCjuZCaeyAdcmJLLm5
	msl/v/kgpWrdEAip05NnpuV2+Qr/cRMhiDOXf7owOFxr3eFWsRtmY8HXzkCGD1o7F0SaAhtKmCj
	B/xDHMR17uhgqdPoQwNAXkNZtfpGrTwDCJLqouOi3s2emkAStTxX/SoNUYG3bj8o1griwCHGrk7
	4ustVPuGelkvsjOqKrV7UCi31Vgx+BmzCjcMcSNZB9Y1Rn
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr233242575e9.24.1798561094611;
        Tue, 29 Dec 2026 08:18:14 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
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
Subject: [RFC PATCH v4 1/6] drm/panel: Add atomic_sro_enable_resources hook
Date: Tue, 29 Dec 2026 17:17:57 +0100
Message-ID: <20261229161806.384921-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

(no changes since v3)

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
index 3d5e24e90aed..4f838e033574 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -348,6 +348,28 @@ panel_bridge_connector_readout(struct drm_bridge *bridge,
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
@@ -363,6 +385,7 @@ static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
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

