Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236219;
	b=SoHRQCN8pn64H6AdhFnTkPCibo/XdOdTsPZEjT7VaThJF8fIBLzUmlcCYzb22iTTykag
	 UkZpap70Epz6Cu9Ab6t5kSIVlBDzIW0oosdLEqqbynVJUgQQsL0VjtjwNhkwvUtFfW8Y2
	 Nc9eZYJVAwPp3MPzFCtVBczQsQTds5hwgPn0tfKI4hJskQ9lNLHcvJ0TpEO9EPMjIwmRp
	 KNZCLNoy1rWnSHUnTP6aTFiRUZ/c+KbUlT7W6lFzoIjv2wZUZTba2JMurSlmbUnpLJzYd
	 osI95S72aHKhimaXMXBIh+IeKg3dhVaoip3ELf08y5wHpuVcwoxql9Eyhc4gCoS7o2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRY3jL3P8cLnhnbYzRfiEtYqP9UnJfqv+bgL708VN5c=;
	b=yzCrFbU1sttkOsvHZxKxHruMfcXOtHSJ5kAK3exZ9BZkQirlgUducjIk+QtnD45pfeVl
	 iPD8Usq7wNUgcmo2LmR43tCGZtCGeHDkQlpR3y/cwGeHWRdZPppSdnkUzc126Y/SIG5kS
	 lQj1GA+9FEtrwlUFLMSS0uK7cm+VFJLRjzBzQLKjbkK9p7ASMBEi2kIlC/TMMxubT9UzG
	 uRWC1E2IDMjyLbSPnnIc0i+7BURlKfXPdtoxmm5P1pBEqOzYNBcJ00NQVU7qrL5j7IQFO
	 Oekm7Q5wQDnHqW9hdpP9VpQ8Ovs7QueAhUhh/L0eDuPRLvyRGA2ZpsT8HhVmL44/R8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zg3UYztt;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD101606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD101606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zg3UYztt
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1580016b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797236216; x=1797841016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRY3jL3P8cLnhnbYzRfiEtYqP9UnJfqv+bgL708VN5c=;
        b=Zg3UYztt4SRMaY1b18kpZ1D/kOJfeDY5vUrzV/+ZQs3hoMiqSiorzEXsx9vIeH9r6r
         DlVVcpV7i8ueLVbZue7Bb0AJHsF6xFXvg9pgVCsX1RZPkm41C2fWSivmaUAobh01J36S
         qn5Qz6PLjDBxFkeHjLtnQgXxAQWb96uT9+DO7CcNEEdoKyH981ls8+CB9SkyVM3adtsy
         M2xmRMihwZF3uH/Aj5SKDWcSEUifbPPnIW0+bS4aZfu6bMH1lNhwg3l/ZuUkeUE9Y0GK
         zDWprCsk+u+R/C1FOKQ5EWYvCYJVLtwgiIIb4uU2ukMEg8MRz2egi/aiBdn+BPr2vp0K
         dEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236216; x=1797841016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRY3jL3P8cLnhnbYzRfiEtYqP9UnJfqv+bgL708VN5c=;
        b=18KAL84iWBQCe0Sf48CHvoqsmhlTkEJMGaU2podseTh8h7u8MueJcujiNkwAQe+UO2
         QddTqRRO0x/N9I4r3mQJEK8vdYeDJQeaglgpNYSA6IiZZmyFIODOFQQ5dcdcMXEB05NX
         fJzE/CS70PFja1Pz0jdXeLOhoj1+hQx52wu+uG1VbYn4lO2JYGmFb9/HMUOs9d0vpc/b
         y22TIvEdLupUxVFudE998/oYV+8RbunfwxLagwaJic/7Oofnp4CAYWVdcBmv0hdAZxLo
         ZX13nye4esILnEVA1PkkTI2WqqTLP2d7lY69PVYOxsXUSAZLNtPMfE7K+QeUct+tHUY7
         Jrkg==
X-Forwarded-Encrypted: i=1; AL+hErEBQJbojpMJMiI2BqAwF+1p+6K1BoJv/SFpdaIOM+WJDQRuiiPPTF5HyH+6DHviL9z3ALkhjuYXofhWwcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx5iL59FdatuAIY6xiDATJrM+1O9EO1gxsfo9tPUEsjResCo0g
	aH6eDgd9VKG36yhWf8EZYRqvwgYYp8vg0kDO/RRbSYUiUtBEQ3LWVQTy9bujObJBDVI=
X-Gm-Gg: AZFdTZdA8CFGvR0iv7Mv0liChDZG13Ea/IKW+jb+AultpoCasdW6f48eAc/BzJSDd1y
	2DTqqe0iCKR3hggkiELaypr9AiH5Yuyvh64r0KadEHeP1N6oDh5k0ea0hCnBnO6k9NL7W4rjW2n
	kNN/vOOS0shJl5GpeewNGxkT/HxO0a1hwRkwmZnTKJsbM1yu3I7sTzVH6FIt7Q1x7av5xoE3L5e
	vzArfQjg9sQhikrVNdwn+DGpnllO94l91VRWnsMHfWte8IZdy4g+oTiG/iBMjAd3sDwykTkum0q
	NHtCuMxczSqYx9eNGAR/WUHNFJw+gZ2DTlJHf/uYwR9/JLYW0TqeQrkZ6meVjuglHHdYSfdD4gH
	ZXEGDQbE/H5DFoWQJ9PliiNfQu5sBdEKCupaxBDLcGR4a52ca7e+CStSZhn6idCcmJV1Y81anPJ
	jJd9si7qpcZaatYt5FXU2pLaptARaV4Bo8QFpnQkXb7CJDSGsGRyBzmI9sCppusoolFAnbYQkG7
	czkkU8JV+Mq4BrYjcHwrBCipHa7JYOrtya4576sEdvNcyl3yDcUkek7krNgCm9rz1reYId8yw6f
	Vh5djl//Yfr7gTcSDKZw9tySotr0iNDg6rQZ6EzFRCyzL7IaLRpUwdTlIjZubhc=
X-Received: by 2002:a05:6a00:4616:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8e9851b382amr4142406b3a.32.1797236215410;
        Mon, 14 Dec 2026 00:16:55 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:16:55 -0800 (PST)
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
Subject: [PATCH v4 2/2] drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel
Date: Mon, 14 Dec 2026 16:16:31 +0800
Message-Id: <20261214081631.1543137-3-cengjianeng@huaqin.corp-partner.google.com>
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

intel_panel_fixed_mode_vrr() picks the fixed mode whose vrefresh is
closest to the requested one. When the pipe is newly enabled, or when a
seamless update has no compatible reference mode, there is no vrr_ref_mode
to constrain the choice, and the closest-vrefresh pick can land on a fixed
mode of a different pixel clock family.

For the MRR panels that need this, the panel exposes several fixed modes
with the same resolution and different refresh rates, and some of them are
inside the VRR range. VRR can only stretch the vblank to lower the
effective refresh rate, so starting the pipe on a family that cannot reach
the requested refresh rate turns every switch into a full modeset, visible
as a flicker. This also happens after resume, where the pipe is re-enabled
with a full modeset and the readout state gives no reference mode.

Anchor the pipe on the highest refresh rate fixed mode whenever the
connector is quirked as having a preferred timing that is not the highest
refresh rate one, and the panel provides at least two fixed modes of the
same resolution inside the VRR range. The fixed mode is picked from
connector->panel.fixed_modes rather than the probed modes, so the EDID
fixup of the same quirk only has to make sure the high refresh rate mode
exists, and the anchor is decided in one place for both the seamless
switch and the first full modeset.

The picked mode is validated with intel_panel_mode_valid(), and must still
map to itself after that call, so a panel whose fixed mode selection would
disagree falls back to the previous behaviour. intel_panel_mode_valid() is
left unchanged, so its target_clock reporting keeps the existing semantics
for the other callers.

Panels without the quirk, and panels without a VRR range, are unaffected.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 151 ++++++++++++++++++++-
 1 file changed, 148 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..a6f83dac9bc8 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -72,6 +72,10 @@ static bool is_best_fixed_mode(struct intel_connector *connector,
 		abs(drm_mode_vrefresh(best_mode) - vrefresh);
 }
 
+const struct drm_display_mode *
+intel_panel_fixed_mode(struct intel_connector *connector,
+		       const struct drm_display_mode *mode);
+
 static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      const struct drm_display_mode *mode2)
 {
@@ -82,6 +86,118 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      DRM_MODE_MATCH_3D_FLAGS);
 }
 
+/*
+ * Some MRR panels provide several fixed modes with the same resolution but
+ * different refresh rates. If at least two of them are inside the VRR range,
+ * the refresh rate can be switched without a full modeset by stretching the
+ * vblank.
+ */
+static bool panel_has_mrr_fixed_modes(struct intel_connector *connector)
+{
+	const struct drm_display_mode *mode1;
+
+	list_for_each_entry(mode1, &connector->panel.fixed_modes, head) {
+		const struct drm_display_mode *mode2 = mode1;
+
+		list_for_each_entry_continue(mode2, &connector->panel.fixed_modes, head) {
+			if (mode1->hdisplay != mode2->hdisplay ||
+			    mode1->vdisplay != mode2->vdisplay)
+				continue;
+
+			if (intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode1)) &&
+			    intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode2)))
+				return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Pick the highest refresh rate fixed mode as the VRR anchor. Stretching the
+ * vblank of the highest refresh rate mode gives the widest range of refresh
+ * rates that can be reached without a full modeset.
+ *
+ * The mode is sanity checked (valid timings, fixed mode still matching after
+ * the intel_panel_mode_valid() refresh rate remap) so an unusable mode makes
+ * this fail and the caller falls back to the normal behaviour.
+ */
+static const struct drm_display_mode *
+panel_anchor_fixed_mode(struct intel_connector *connector)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+	int target_clock = 0;
+	enum drm_mode_status status;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
+			continue;
+
+		if (!best_mode ||
+		    drm_mode_vrefresh(fixed_mode) > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	if (!best_mode)
+		return NULL;
+
+	status = intel_panel_mode_valid(connector, best_mode, &target_clock);
+	if (status != MODE_OK || target_clock != best_mode->clock) {
+		drm_dbg_kms(connector->base.dev,
+			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
+			    " rejected (%d, clock %d)\n",
+			    connector->base.base.id, connector->base.name,
+			    DRM_MODE_ARG(best_mode), status, target_clock);
+		return NULL;
+	}
+
+	return best_mode;
+}
+
+/*
+ * Pick the fixed mode which drives the panel at the highest vrefresh of the
+ * family of @mode. Only used without a vrr_ref_mode, to anchor the pixel clock
+ * family the pipe is started on: VRR can only stretch the vblank down, so every
+ * lower refresh rate of the family stays reachable from that anchor without a
+ * full modeset.
+ *
+ * Membership of the family is decided with is_vrr_compatible() rather than by
+ * comparing the resolution, which also matches the fixed modes of a different
+ * pixel clock family (e.g. alternate EDID timings for the same resolution).
+ * Stretching the vblank of such a mode cannot reach the refresh rate requested
+ * for @mode.
+ *
+ * Modes the panel fitter would need to scale are not considered: the pipe is
+ * always driven at the resolution of @mode, so @mode itself still gets picked
+ * when no unscaled fixed mode of its family can reach its vrefresh.
+ */
+static const struct drm_display_mode *
+intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
+				   const struct drm_display_mode *mode)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
+
+		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
+			continue;
+
+		if (!is_vrr_compatible(fixed_mode, mode))
+			continue;
+
+		if (fixed_mode->hdisplay != mode->hdisplay ||
+		    fixed_mode->vdisplay != mode->vdisplay)
+			continue;
+
+		if (!best_mode ||
+		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	return best_mode ?: intel_panel_fixed_mode(connector, mode);
+}
+
 static const struct drm_display_mode *
 intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -97,6 +213,23 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
 		return NULL;
 
+	/*
+	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
+	 * of the family of the requested mode, so that a later seamless switch
+	 * to a higher vrefresh does not need a full modeset.
+	 */
+	if (!vrr_ref_mode)
+		return intel_panel_fixed_mode_vrr_highest(connector, mode);
+
+	/*
+	 * A seamless update cannot change the resolution, that would need a
+	 * full modeset. Modes of another resolution are still compatible when
+	 * the sync polarity flags differ only, so filter them out explicitly.
+	 */
+	if (mode->hdisplay != vrr_ref_mode->hdisplay ||
+	    mode->vdisplay != vrr_ref_mode->vdisplay)
+		return NULL;
+
 	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
 		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
 
@@ -111,8 +244,7 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		if (fixed_mode_vrefresh < vrefresh)
 			continue;
 
-		if (vrr_ref_mode &&
-		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
+		if (!is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
 		if (is_best_fixed_mode(connector, vrefresh,
@@ -246,11 +378,24 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 	const struct drm_display_mode *fixed_mode = NULL;
 	int vrefresh, fixed_mode_vrefresh;
 
+	/*
+	 * On panels whose EDID preferred timing is not the highest refresh
+	 * rate one, anchor the pipe on the highest refresh rate fixed mode
+	 * whenever it is (re)enabled. This keeps the pipe on the same clock
+	 * family as the seamless switches that follow, including after a
+	 * suspend/resume cycle which re-enables the pipe with a full modeset.
+	 */
+	if (crtc_state->hw.enable &&
+	    drm_edid_has_quirk(&connector->base,
+			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    panel_has_mrr_fixed_modes(connector))
+		fixed_mode = panel_anchor_fixed_mode(connector);
+
 	/*
 	 * Attempt a VRR based refresh rate change if possible
 	 * when userspace has forbidden a full modeset.
 	 */
-	if (!state->base.allow_modeset) {
+	if (!state->base.allow_modeset && !fixed_mode) {
 		struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
 		const struct intel_crtc_state *old_crtc_state =
 			intel_atomic_get_old_crtc_state(state, crtc);
-- 
2.34.1

