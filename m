Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236209;
	b=KnOnNdJB/QmfK+CWkpIt6mv4lAWduBEvMx7ZeZvOJu70820IbvseRVe11zSrL8O0V9qZ
	 X9peJ2SCmRDnO5VrdUlPmw6R22G8wLjZ5C3xQpNLAUqbEVcMGoP32Z+ViGa8F5SCSiDMU
	 u8hxNzcYLdWf8oX9i01p4R0OTaMuVp0xS8p0ggby7FOs2073CbHxs8xaK1m7Fy3lXw8sP
	 kQ7r76HaW925QnGXkes/09RrolM7uPi5pwpj9L7FG27Iy5C0/aJiP60EJYv/pPRGI1Rjq
	 u4tz4vkS9uDrQMl/U5NnBrzZLstIbEukl54Zd//VSGREjbv1f8SNuJ/RHu4xugBQsEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YlqCEFrrvyLQedgJT94gp5uia2sGHcMO6lXcKbRwbso=;
	b=aGd1HmBdp2SqIxj+davWvMRLc1kvnFBtfMF9cBPhwM/dZHwWcJwFBTCS8gT9kVQu4Hor
	 epU9vmeq82BGKx1Zy7J2idyTYdJh7PZ6Xc7qwscPsYVlRAi/aiPhDmb5nglzqxp6Qy6Ql
	 2Wu6vESAbwkrcXByV0OBNG65glsEcfvwRmUdbaR50ANW7F/klJJS2+HQfDPODtPv1sEci
	 AwKXtot7y6F/i7a9BVQl5VcwKL0L2K88orXuoCipptOyRFmbe0ZfO6NGb/gELrcWXU6to
	 tiqbxgoSEC2kQfO6xBm2Ssahh2P6jKr5ST6k2lS6OiX+EAKaxmQMd4AuFjGO9mlsm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTxT41H6;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3862606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3862606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTxT41H6
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1514606a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797236208; x=1797841008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlqCEFrrvyLQedgJT94gp5uia2sGHcMO6lXcKbRwbso=;
        b=TTxT41H6KZ3FDkpShIjIFRU4q6Gd5SeOjSXhmlLhX84qlEpo9+8L3X+DsfGwTV3cYZ
         1uhK2C3ImcBRMVdx6eTlw+KwlKhZCJ2JvhmOYLeYJavwbdkykQSHdQgFoF7MHrvgN4ff
         q2i0n7+gGDG8cbSA1WGhbw103ux7NQhvx3SqLaPSnXR5lZZpi2EbKi0IyvAaNQSk2VUN
         goBazF0SO0hSmP2EJYlnmsT8nP3kFBdjkILD2dw8Qv6i/DHPDbyHAir7pH1gvGgNvgOE
         SF7uRyg7YJQGPd3ui8MOLIFdbBiqyJ44YdmUJy8X2ckIlp+Utf8kaHjd+/37rdC3f5DR
         VaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236208; x=1797841008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlqCEFrrvyLQedgJT94gp5uia2sGHcMO6lXcKbRwbso=;
        b=RIZD7IDSNOooSFs1WLBgc7dS1QkkSlOLtgRyZYml1Rq0Wz/HWOnLH7/sc+lrmib2md
         IWZ7NBcXXiEfnv/IpC5/YEJqRkALxNIsTjeZplpp7V9/3UkZNhBbf3MG1UelJ12HKVCE
         mpLHCpT+nD4gZDfwM9crLdknJhSVJo6VEPOPI/bKxuvKvfxq9pFelGYmMUOjCqNYtC4V
         02FbGbTEiZSB757UeURuNWJeEQRK7X0dqbGZVUnancwc1emJtVn+pEVB6WQOMcu5WfRi
         y1HDFVZ2R8XNUb0B9U8bjVQEDbYU3SGTy1xA+HgT/TBvwGMmr1FdfagOa1uu9guUmRzp
         faFA==
X-Forwarded-Encrypted: i=1; AL+hErFX2TPCH0CKacuGKiWyqUXhLh/d6Q3qrZkiJx11+UCsNuHUWXeKzbLgFbmfy055nPG68y23rQGRS/U+cL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNNPwKUq83CDI53juKZXAqolZLVOuxEOlWXRH8NhdydAsrAXDQ
	ao1Aj5lntpWH/MmY7Ip3BRQzi5RK3esZQIUDu2UL5TzjHsci8ZLL5P2PTkYJZ053yfw=
X-Gm-Gg: AZFdTZcvtXeZ7ZPE+nF8bvt3EiuH8rse3PEjYgxI6v13augB+mO7urC0I/r8GEw4HrN
	l63/5QR/1Enso+YKNVM3o3ZFMEOtsuyhLQ617321Qoyf1j5VQVWo9yQAYt3FAoOXe6rHFKLuxtJ
	Zf2/Ot0xTrqB6X0o+M2xfIaF11tHB1B+CAMuv/fH0dUKuaNMtF8i4zUtewX7HoKmulY7QeDhXOo
	xRIYZmyshzsLIT1SWh4EXknCKSntHzUc3IZFD4Z2+2jug3aOP05x/tryv0SPbk/U2HE20fZJCTw
	P3DHCHzI5ub1WvNKwECwpLT79wDNLvBrPElP8dt5cdSf5m9oX/Ssq50gXDMtBWLXtbZee4noCgq
	k34S+7FSPufjtVYVqelIbuvPmZgcfMSj62YitlbV+e5tpD+j8cjPMDCb4zewDfmS12i9gTMBSQq
	uibWpZRu0cGo+O5nMgOr1i/8aQDK4hHtRGkxO3nRQegxSiUjfVRPmJA3lqNykxszBBHJAHMPqvl
	yp2keXbuQ8P5byaxqow/smWGBiBYgv2UgfSBPVK40G5AB2kKnz6oZ4pJsnZi3GfS6Vfb1EouAwt
	yx1Hd5SmYMYokNOJzupioOxhdzQ29l/Fn2cLY6GhQrtrek7OzarxrYkfLDn5pZQ=
X-Received: by 2002:a17:90b:4a46:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b8ea02d612mr3422315a91.44.1797236208077;
        Mon, 14 Dec 2026 00:16:48 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:16:47 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com,
	rodrigo.vivi@intel.com,
	tursulin@ursulin.net,
	airlied@gmail.com,
	simona@ffwll.ch,
	cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 1/2] drm/edid: prefer the highest vrefresh native mode for adaptive sync panels
Date: Mon, 14 Dec 2026 16:16:30 +0800
Message-Id: <20261214081631.1543137-2-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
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

Some eDP panels advertise several detailed timings with the same native
resolution but a different refresh rate, and the preferred (first detailed)
timing is not the highest refresh rate one. Drivers that need a stable
anchor for VRR based refresh rate switching cannot rely on the EDID
preferred timing in that case: anchoring the pipe on the low refresh rate
clock family makes every switch to the high refresh rate require a full
modeset and the panel blinks.

Add a new EDID quirk that makes the mode probing promote the highest
refresh rate mode of the preferred mode's resolution to be the preferred
mode. The candidates are limited to the timing descriptors of the panel
itself by running the fixup right after the detailed timings have been
added.

The DisplayID paths can also provide the preferred mode, and they run both
before and after the base EDID block, depending on the block order. Handle
them as well: a DisplayID mode that is flagged preferred overrides the
earlier pick, and otherwise it can become the preferred mode when it has
the same resolution and a higher refresh rate.

The refresh rate comparison is done with cross multiplication to avoid
truncation from drm_mode_vrefresh(), and the timings are sanity checked
before being used, so an unusable descriptor leaves the preferred mode
alone.

Quirked panels:

- BOE NE140QD0-ML1
- BOE NS140WU1-M62
- CSOT MNE007DX1-3
- CSOT MNE007QB5-2
- TMA TM140ADXY03

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 166 +++++++++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 174 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..35cd2cde6dd5 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -196,6 +196,17 @@ static const struct edid_quirk {
 	/* BOE model on HP Pavilion 15-n233sl reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('B', 'O', 'E', 0x78b, BIT(EDID_QUIRK_FORCE_6BPC)),
 
+	/* BOE NE140QD0-ML1: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x390f, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* BOE NS140WU1-M62: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x3921, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007DX1-3: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('C', 'S', 'W', 0x14a3, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007QB5-2: anchor VRR on the highest refresh rate fixed mode */
+	EDID_QUIRK('C', 'S', 'W', 0x14a6, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* TMA TM140ADXY03: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('T', 'M', 'A', 0x2174, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+
 	/* CPT panel of Asus UX303LA reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('C', 'P', 'T', 0x17df, BIT(EDID_QUIRK_FORCE_6BPC)),
 
@@ -3076,6 +3087,147 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/* Returns true if @a has a strictly higher refresh rate than @b. */
+static bool mode_vrefresh_gt(const struct drm_display_mode *a,
+			     const struct drm_display_mode *b)
+{
+	/* Avoid integer truncation of the vrefresh computation. */
+	return (u64)a->clock * b->htotal * b->vtotal >
+	       (u64)b->clock * a->htotal * a->vtotal;
+}
+
+static bool mode_is_valid_timing(const struct drm_display_mode *mode)
+{
+	return mode->clock && mode->htotal && mode->vtotal &&
+	       mode->hdisplay && mode->vdisplay &&
+	       mode->hdisplay <= mode->htotal &&
+	       mode->vdisplay <= mode->vtotal &&
+	       mode->hsync_start <= mode->htotal &&
+	       mode->hsync_end <= mode->htotal &&
+	       mode->hsync_start <= mode->hsync_end &&
+	       mode->vsync_start <= mode->vtotal &&
+	       mode->vsync_end <= mode->vtotal &&
+	       mode->vsync_start <= mode->vsync_end;
+}
+
+/*
+ * Prefer the highest refresh rate mode among the modes matching the preferred
+ * mode's resolution.
+ *
+ * Some eDP panels provide several detailed timings with the same resolution
+ * but a different refresh rate, and the first (preferred) one is not the
+ * highest refresh rate. Drivers that need a stable anchor for VRR based
+ * refresh rate switching cannot rely on the EDID preferred timing in that
+ * case. Promote the highest refresh rate mode with the same resolution to be
+ * the preferred mode.
+ *
+ * Should be called right after the detailed timings have been added, to make
+ * sure the candidates only come from the panel's own timing descriptors.
+ */
+static void
+edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode, *candidate = NULL;
+
+	if (list_empty(&connector->probed_modes))
+		return;
+
+	preferred_mode = list_first_entry(&connector->probed_modes,
+					  struct drm_display_mode, head);
+
+	if (!mode_is_valid_timing(preferred_mode)) {
+		drm_dbg_kms(connector->dev,
+			    "[CONNECTOR:%d:%s] invalid preferred timing, not fixing up\n",
+			    connector->base.id, connector->name);
+		return;
+	}
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->hdisplay != preferred_mode->hdisplay ||
+		    cur_mode->vdisplay != preferred_mode->vdisplay)
+			continue;
+
+		if (!mode_is_valid_timing(cur_mode))
+			continue;
+
+		if (!candidate || mode_vrefresh_gt(cur_mode, candidate))
+			candidate = cur_mode;
+	}
+
+	if (!candidate || candidate == preferred_mode)
+		return;
+
+	drm_dbg_kms(connector->dev,
+		    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
+		    " replaced by " DRM_MODE_FMT "\n",
+		    connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head)
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	candidate->type |= DRM_MODE_TYPE_PREFERRED;
+}
+
+/*
+ * Handle the preferred mode coming from DisplayID rather than the base EDID
+ * block: either it overrides the previously picked preferred mode, or, for the
+ * highest refresh rate fixup, it can become the new preferred mode if it has
+ * the same resolution and a higher refresh rate.
+ */
+static void edid_prefer_displayid_mode(struct drm_connector *connector,
+				       struct drm_display_mode *newmode)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode = NULL;
+
+	if (!newmode)
+		return;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	if (!preferred_mode) {
+		if (newmode->type & DRM_MODE_TYPE_PREFERRED)
+			return;
+
+		newmode->type |= DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	if (newmode->type & DRM_MODE_TYPE_PREFERRED) {
+		list_for_each_entry(cur_mode, &connector->probed_modes, head)
+			cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+		newmode->type |= DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	if (newmode->hdisplay != preferred_mode->hdisplay ||
+	    newmode->vdisplay != preferred_mode->vdisplay)
+		return;
+
+	if (!mode_is_valid_timing(newmode) || !mode_is_valid_timing(preferred_mode))
+		return;
+
+	if (!mode_vrefresh_gt(newmode, preferred_mode))
+		return;
+
+	drm_dbg_kms(connector->dev,
+		    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
+		    " replaced by DisplayID " DRM_MODE_FMT "\n",
+		    connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(newmode));
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head)
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	newmode->type |= DRM_MODE_TYPE_PREFERRED;
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7119,6 +7271,9 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7179,6 +7334,9 @@ static int add_displayid_formula_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7229,6 +7387,14 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	 * XXX order for additional mode types in extension blocks?
 	 */
 	num_modes += add_detailed_modes(connector, drm_edid);
+
+	/*
+	 * Do this right after the detailed timings were added, so that the
+	 * candidates are limited to the panel's own timing descriptors.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+		edid_fixup_preferred_max_vrefresh(connector);
+
 	num_modes += add_cvt_modes(connector, drm_edid);
 	num_modes += add_standard_modes(connector, drm_edid);
 	num_modes += add_established_modes(connector, drm_edid);
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index a2617aa34edf..cf9d9b2640b8 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -113,6 +113,14 @@ enum drm_edid_quirk {
 	/* Do a dummy read before DPCD accesses, to prevent corruption. */
 	DRM_EDID_QUIRK_DP_DPCD_PROBE,
 
+	/*
+	 * The panel advertises several refresh rates for the same resolution,
+	 * but the EDID preferred (first detailed) timing is not the highest
+	 * refresh rate one. Prefer the highest refresh rate mode so that the
+	 * driver has a stable anchor for VRR based refresh rate switching.
+	 */
+	DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE,
+
 	DRM_EDID_QUIRK_NUM,
 };
 
-- 
2.34.1

