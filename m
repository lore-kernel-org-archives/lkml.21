Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177554;
	b=rEEXbRitJzrgKhj+jX619Syd7gRH4MyXpz4SfoBpSjj50+XQbRH9aUv0Rh59+VnIFqAe
	 s+DHvLqfVNnpjuazoxcD9UweyfOVGecv4E3njnIYg7R+o8ZBWWQ041+eZRjpVJYXIMLCb
	 VjZazriAP4CG06tdKumG5As1Yzi/1ZvBaEbJHzyVkiBZsFz0L20aA4LziUfpn1tNy/vRp
	 gqDoB2Dc/ZUcnxHDskdtQ5uswRAHlRuqYMVre22wmunTFlHXMbgLoYDsmk39Ed/5ZAi2F
	 4nKyH0T1Ry3HXhGZzr74aJgoNuzi3Oh0yS55Tq4JGwLo7404sq1RC2ZUOrI0PN1fRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
	b=cmV9SEVniWc8h7RrHJExo6ohnMIACTbdNOO+lVj1kT5RCXaRqKl73OhE6UISYdXk415+
	 kIIRxOgMJaOMXgjmY5pOm97K3Gso3kSlqcuDM43saSvci4cTfLIJELjsPFmKFw9gaVPlM
	 mEzQ5bKOkX3IbuSVzAfE0eWEo1W4n5/B/Vh11BAitVOP6h89wf+qBDbO6cTJiyF7Y4rXA
	 +yeS6oxITNXQAl6YLkROgN/RjrFyWXIurp4BcINxdiiiksmP6PkKoPI3reFVmqbde1gE9
	 1PT3A3/Fi8t1jyKn2AOzTzpRExrJTCOZ96Q5KoraajbnINEhixc5FDODmlaUtt+idqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cefsBB3t;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB80606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cefsBB3t
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5627308eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798177553; x=1798782353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
        b=cefsBB3tVHyJFKVVHJJnYW+KvVzW14ZQbFLW+NNIEOfAfP3LHri5qpn4EPq8BOA4wi
         4qAEkm/cctT5IAXXVgaHLSNUzi4ufnNqNr9wfsKNSdA6TAaJm1ahVKjAhcainabMudMj
         iTLgVey90Tp8tNOSNYn/KQzpmTttNEggD9FgAcZAshO5GExDJomXjCiI9U/7VuDN92Z0
         HKo1DM5MV8r/d6Uq/kpP13qeScdbBNbVmNBrzg6afalSC+1twk1sUc+3cDz0v66EIF2c
         qRHOrI90PvFKXpuqEINwSNyukA08v5c313+nVXhDF4Vgv/hGnG8GUhoE0uth1fOolcKY
         LiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177553; x=1798782353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
        b=iPxy/1V5duE/NfYcj3KON16LmovLcFxovZLkgCL6KMOT+IO9AcMmavrn7PQ9e95F7l
         lRVWCqdA9iUbTJ7kLZqKqbCd0OlUkQ4H8njOIkQbxkwQteUW8+nUg+HELzr7tSoWFIGp
         7OAaQOGXs62z3jW5rrrmUbnAocIJNBnPFhmSOO6BWX4Byuucftjl7MqPRNELTUrJypXs
         kHFuMdvU9CTGBevo02Wd1Lks91dJ8S1MJcN9uvTiYnOotaG3INU5Hj0JKbcIu7023dpM
         lSOWEcLZmb/LXyXcBtNGHVKH8ZsVT8/s2uoXHYpCoKHQ4ef6zF4ON53xs8cpxPkTmh4v
         bJ9Q==
X-Forwarded-Encrypted: i=1; AL+hErFgN605JB5Zt30R0dxPI6vwj55+BxxoahV4xjDHrPL/HYKheqgbIBYdKHUDPEZi7FCFlLyuftkiOYK0uZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSfrwYJXOl0KNMBivJLbChvsdszGUykKqM9Ljz7doV77kYfz9U
	lklCb3+i6JTZiUF7byS4g7B6VCfIoeBvJ/yLJ8kDXBeiLyfSKJGxcNCF
X-Gm-Gg: AZFdTZe9Cck7dCA+hhoFbIt6Gz2D2B7PqO93++r37FlMpwsGH2Suj3qwgHcItcAuA2m
	ab6gbac3YzRLFIfvf1wC5UjJHY49DAPC6QedENzjIXifQYSnIGPMrVkXQzRL3YwhNnzsKjE7N44
	VppbRb9A2gYczbmHlnZ0YczqCRIoWne8XKk2PJaNfrGTLPxBtBKfEZ6Zz01cQ4vLbKffDTGRT5i
	Aoe3dI6YU7lS0PjIXdbHrWzjS1ffuMa6tcIkYq3o0SOzbWIwtw+CI6/4z2V8oLTiG5xaBbb61Yc
	AUTGn0le2J+GhckzSBnfxMiVLOuDoZtcgTBJ+kTXW+r38bDZ8s8EIY7U1+VuPHkU07YDGhqdxD4
	vYo/v3YKi827SkZTewTqIJfLWF6Xa0jcTHz7Rw31tESIPe3cH4OCwHh0ixRCTavmeZej/vkCpqh
	8HQHEkWsow2rt41ABeckzfXZVRfHvxlznqLSYgF0+GdaDOXRfGoetLXeAF9QzBflygK7HUAU9vK
	Bl2DxB+blGg03+F4PThEXW8Ud260Pse18TbFvAcR+AQTLGWsXRZijaciTht+X0hmXYJdgNdgycb
	sIwu2w2ojbPa8DdsY4DAdU2YJCWvw+KfNsUN/XbLFLu4
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr14594923eec.11.1798177552600;
        Thu, 24 Dec 2026 21:45:52 -0800 (PST)
Received: from fedora ([2402:6b00:ff18:fc00:472e:5e51:4ce:61a5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm20541382eec.28.2026.12.24.21.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:45:52 -0800 (PST)
From: Hiraku Sato <hirap1939@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
Date: Fri, 25 Dec 2026 14:45:33 +0900
Message-ID: <20261225054533.203088-1-hirap1939@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the Mac mini 2010 (MCP89, GeForce 320M), HDMI audio playback runs
without errors, but the sink stays silent.  The ELD is read correctly
and the HDA stream is running.

The cause is that the AVAL registers (0x61c470 + soff, one per sample
rate, eight in total), which the SOR uses to generate the CTS of the
HDMI ACR packets, are left at their reset values.  nouveau never
programs them, and the reset values assume a 54MHz clock (54000 for
48kHz), while the HDA audio clock is 24MHz.  The resulting ACR packets
are wrong and the sink mutes the audio.  54000 is also the value that
NVIDIA's published GA102 dev_hdacodec manual lists as the reset value
of AVAL_0480.

Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to
the AVAL register of each rate before enabling HDMI, the same formula
the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses
gt215_sor_hdmi_ctrl.

Only MCP89 is changed, as it is the only chipset this was tested on.
Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,
but were not tested.

AI was also used to investigate the cause.  I reviewed the result and
tested it on real hardware.

Signed-off-by: Hiraku Sato <hirap1939@gmail.com>
---
Tested on:
- Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection
- 1920x1080: all seven sample rates from 32 to 192kHz play
- 1280x720 and 1024x768: 48kHz and 44.1kHz play
- Without this patch, no sample rate plays

The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at
24MHz (26666.67), so I rounded it to 26667.  Audio plays with the
rounded value, but I am not sure whether this is the right choice, so
feedback would be appreciated.

 .../gpu/drm/nouveau/nvkm/engine/disp/gt215.c  |  6 ++--
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  3 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c  | 36 ++++++++++++++++++-
 3 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
index 6318721b6..d5bba776c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
@@ -92,7 +92,7 @@ gt215_sor_dp = {
 	.watermark = g94_sor_dp_watermark,
 };
 
-static void
+void
 gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c53c + soff, 0x00010001, 0x00010001);
 }
 
-static void
+void
 gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c520 + soff, 0x00000001, 0x00000001);
 }
 
-static void
+void
 gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
index 5d682a774..95f249b25 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
@@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8);
 
 extern const struct nvkm_ior_func_bl gt215_sor_bl;
 extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;
+void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);
+void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);
+void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);
 void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);
 extern const struct nvkm_ior_func_hda gt215_sor_hda;
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
index e0c5fb6df..73a539bb9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
@@ -26,6 +26,40 @@
 
 #include <nvif/class.h>
 
+/*
+ * Audio clock reference values (AVAL), one per sample rate, in the order
+ * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
+ * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each
+ * value here is 24000000 * N / (128 * fs).  With the reset values the
+ * ACR packets are wrong and the sink mutes the audio.
+ */
+static const u32
+mcp89_sor_hdmi_aval[] = {
+	24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
+};
+
+static void
+mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
+{
+	struct nvkm_device *device = ior->disp->engine.subdev.device;
+	const u32 soff = nv50_ior_base(ior);
+	int i;
+
+	if (enable) {
+		for (i = 0; i < ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)
+			nvkm_wr32(device, 0x61c470 + soff + i * 4, mcp89_sor_hdmi_aval[i]);
+	}
+
+	gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_packet, rekey);
+}
+
+static const struct nvkm_ior_func_hdmi
+mcp89_sor_hdmi = {
+	.ctrl = mcp89_sor_hdmi_ctrl,
+	.infoframe_avi = gt215_sor_hdmi_infoframe_avi,
+	.infoframe_vsi = gt215_sor_hdmi_infoframe_vsi,
+};
+
 static const struct nvkm_ior_func_dp
 mcp89_sor_dp = {
 	.lanes = { 3, 2, 1, 0 },
@@ -45,7 +79,7 @@ mcp89_sor = {
 	.power = nv50_sor_power,
 	.clock = nv50_sor_clock,
 	.bl = &gt215_sor_bl,
-	.hdmi = &gt215_sor_hdmi,
+	.hdmi = &mcp89_sor_hdmi,
 	.dp = &mcp89_sor_dp,
 	.hda = &gt215_sor_hda,
 };
-- 
2.56.1

