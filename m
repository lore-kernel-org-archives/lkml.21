Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478184;
	b=2AwjM1VXH5LxtvIYiDQvrnWmLLTmw/5QZp8X2nW6OGiPi5ijIA5rg68U+ddWEoG9owvq
	 y8u7dqXetXQs/XfMAi6G4I675D4FEcGX6/oKZYaoH0opSBj3NSna1VuCQL0GPfiZtvg/8
	 5WUJW2D7NuOTyJeXCDipWVh03tsadwWy5wsjafqhrx2yuV1924Bmo6/7QFzWhU3U/JyCE
	 BZrQlhkZNRlgcIHqQsUm/h9v48fO5vPRYfd00JS2h0M8qht8mYczcxlmv3Nzvg9Qnx/i2
	 9/vPna85WWxugDhR4EMzFmuTsYtoUnWcCVa7B1dYkhhyxy8iK/cO/nb663szeXmV9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478184;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=eq+BXN8y8FHBTaQIBXcLFF96LKwVTIyvwKCEibKsjkA=;
	b=vYvyQOf1QXmjLY2AD42ic4fwNJNkhB9eepOS70H30ZCf+Uz+jqNa2PiJIT1jgdeGWyIf
	 1pUcuQ6s1UGR6128zC1OyQI3B88mVfcj9IJiQrJJpAzwEB8/4T3RFAeLIemJaNjgv5NjZ
	 odjcpCh/vmbvY9Hs/9FrkKHw84Zmp1LS36nsSv3XZ40XuGPOQ9teSEEiFo6FQm67ePziv
	 N1MHKqk1SEBhbt7dEzviQmk6wvksefm6S3vn3uBhOZRHLlDWlE+nVih1LoqDhM1+iXZVC
	 aePn/bIRhsmL9Kyv8s5tRH8/Hi2FHyHd1X6byP6iaTW3acL/Q2izTrN5RfSiF3TX2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWYPo4vh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B84606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWYPo4vh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07FE1F000DD;
	Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478184;
	bh=eq+BXN8y8FHBTaQIBXcLFF96LKwVTIyvwKCEibKsjkA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FWYPo4vhJWzNbacKqrnqOjOq3OzYX/oCKM0ya6UlGcDyKYGL/fSQ7zC3eAXFJEAy+
	 Xz04+Uxg+3zW5EGOCWOpc9wuLTSwomdyuxIMbht0CKtHRc4WA7UerfU9rqWiB7gzFz
	 lkO3s7ijKGbIk1DVNyernN2mPs/UnSCeNTsRon45wcuC5p43JjBcJWuD+hTSDNIwUX
	 KogJeweHIddYugstcDn6Of1LBqrqReOS1B96WvUpj5Wp26NJDifBcVMN6vSNHUGZfK
	 sExlJzCpDyA+/oI2TxDGa64d2/xc1dqRabsahup9lwhvQNmi+GcbJPd3Rxr3Cx6TuV
	 YqXHTdKlx8PXA==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:16:03 -0600
Subject: [PATCH v13 08/13] drm/panel: add connector luminance forwarding
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-superm1-backlight-property-v13-8-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>, 
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
Cc: Mario Limonciello <superm1@kernel.org>, 
 Xaver Hugl <xaver.hugl@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, 
 Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0

From: Mario Limonciello <mario.limonciello@amd.com>

Add helpers that expose a panel backlight through the connector
LUMINANCE property and forward connector updates to the backlight
backend.

Hook the helpers into panel bridges that create their own connector.
Panels consumed directly, or by a panel bridge attached with
DRM_BRIDGE_ATTACH_NO_CONNECTOR, remain unchanged. Turning the backlight
on and off is left to drm_panel_enable() and drm_panel_disable(), which
already honour self refresh.

The panel backlight remains the hardware backend and keeps its
/sys/class/backlight device, which is owned by the backlight driver.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

---
v13:
 * Suppress generic compat backlight registration since drm_panel already
   exposes its hardware driver's backlight class device
v12:
 * Only store the brightness while the panel is disabled, leaving the
   hardware update to backlight_enable() in drm_panel_enable(), and skip
   the update when the brightness is unchanged (Sashiko)
 * Clamp the initial brightness to the maximum before attaching the
   property
 * Add tag
v11:
 * Don't remove drm_panel.h stubs (rebase artifact, Sashiko)
 * Use drm_connector_to_panel() rather than an invalid panel_bridge
   container_of() (Sashiko)
 * Clean up the connector if attaching the property fails (Sashiko)
 * Drop .disable_luminance and program the committed level before
   drm_panel_enable() (Sashiko)
 * Don't attach the property when the panel bridge is attached after the
   device is registered, which would WARN
 * Update brightness under the backlight ops_lock
v10:
 * Split panel support out of the combined panel and bridge patch
 * Limit integration to panel bridges that own their connector
---
 drivers/gpu/drm/drm_panel.c | 104 ++++++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_panel.h     |   4 ++
 2 files changed, 108 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d9378563f5c..2f0079e9080e5 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -57,9 +57,18 @@ static int panel_bridge_connector_get_modes(struct drm_connector *connector)
 	return drm_panel_get_modes(panel, connector);
 }
 
+static void
+panel_bridge_connector_set_luminance(const struct drm_connector_state *conn_state)
+{
+	struct drm_panel *panel = drm_connector_to_panel(conn_state->connector);
+
+	drm_panel_set_luminance(panel, conn_state->luminance);
+}
+
 static const struct drm_connector_helper_funcs
 panel_bridge_connector_helper_funcs = {
 	.get_modes = panel_bridge_connector_get_modes,
+	.set_luminance = panel_bridge_connector_set_luminance,
 };
 
 static const struct drm_connector_funcs panel_bridge_connector_funcs = {
@@ -94,6 +103,12 @@ static int panel_bridge_attach(struct drm_bridge *bridge,
 
 	drm_panel_bridge_set_orientation(connector, bridge);
 
+	ret = drm_panel_attach_luminance_property(panel, connector);
+	if (ret) {
+		drm_connector_cleanup(connector);
+		return ret;
+	}
+
 	drm_connector_attach_encoder(connector, encoder);
 
 	if (bridge->dev->registered) {
@@ -160,6 +175,19 @@ static void panel_bridge_atomic_enable(struct drm_bridge *bridge,
 	if (old_crtc_state && old_crtc_state->self_refresh_active)
 		return;
 
+	/*
+	 * Store the committed luminance before drm_panel_enable() turns the
+	 * backlight on, so the panel does not light up at a stale level.
+	 */
+	if (panel->connector.luminance_property) {
+		const struct drm_connector_state *conn_state =
+			drm_atomic_get_new_connector_state(atomic_state,
+							   &panel->connector);
+
+		if (conn_state)
+			drm_panel_set_luminance(panel, conn_state->luminance);
+	}
+
 	drm_panel_enable(panel);
 }
 
@@ -776,6 +804,82 @@ void drm_panel_disable(struct drm_panel *panel)
 }
 EXPORT_SYMBOL(drm_panel_disable);
 
+/**
+ * drm_panel_attach_luminance_property - expose a panel backlight through DRM
+ * @panel: panel whose backlight is controlled
+ * @connector: connector on which to expose the property
+ *
+ * The backlight class device remains the internal hardware backend. When the
+ * luminance UAPI is enabled, userspace controls that backend through the DRM
+ * connector property instead.
+ *
+ * Return: 0 on success or a negative error code
+ */
+int drm_panel_attach_luminance_property(struct drm_panel *panel,
+					struct drm_connector *connector)
+{
+	struct backlight_device *backlight;
+
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_DRM_LUMINANCE) || !panel)
+		return 0;
+
+	backlight = panel->backlight;
+	if (!backlight)
+		return 0;
+
+	/* Properties can't be created once the device is visible to userspace */
+	if (connector->dev->registered) {
+		drm_dbg_kms(connector->dev,
+			    "[CONNECTOR:%d:%s] registered, not exposing luminance\n",
+			    connector->base.id, connector->name);
+		return 0;
+	}
+
+	/* The backlight core doesn't clamp a driver seeded brightness */
+	ret = drm_connector_attach_luminance_property(connector, 0,
+					backlight->props.max_brightness,
+					min(backlight->props.brightness,
+					    backlight->props.max_brightness));
+	if (!ret)
+		connector->luminance_backlight.suppress = true;
+
+	return ret;
+}
+EXPORT_SYMBOL(drm_panel_attach_luminance_property);
+
+/**
+ * drm_panel_set_luminance - set a panel backlight's relative luminance
+ * @panel: panel whose backlight is controlled
+ * @luminance: relative luminance level
+ *
+ * Updates the backlight brightness without changing its power state, under
+ * the same lock as brightness changes made through sysfs. Turning
+ * the backlight on and off is left to drm_panel_enable() and
+ * drm_panel_disable(). While the panel is disabled only the brightness is
+ * stored, so the hardware is not touched before the panel's enable sequence
+ * has completed, and the level is applied when the panel is enabled again.
+ */
+void drm_panel_set_luminance(struct drm_panel *panel, unsigned int luminance)
+{
+	struct backlight_device *backlight;
+
+	if (!panel || !panel->backlight)
+		return;
+
+	backlight = panel->backlight;
+	guard(mutex)(&backlight->ops_lock);
+	if (!backlight->ops || luminance > backlight->props.max_brightness ||
+	    backlight->props.brightness == luminance)
+		return;
+
+	backlight->props.brightness = luminance;
+	if (panel->enabled)
+		backlight_update_status(backlight);
+}
+EXPORT_SYMBOL(drm_panel_set_luminance);
+
 /**
  * drm_panel_get_modes - probe the available display modes of a panel
  * @panel: DRM panel
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fcf..fbb7ff4c4f4d1 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -321,6 +321,10 @@ void drm_panel_unprepare(struct drm_panel *panel);
 void drm_panel_enable(struct drm_panel *panel);
 void drm_panel_disable(struct drm_panel *panel);
 
+int drm_panel_attach_luminance_property(struct drm_panel *panel,
+					struct drm_connector *connector);
+void drm_panel_set_luminance(struct drm_panel *panel, unsigned int luminance);
+
 int drm_panel_get_modes(struct drm_panel *panel, struct drm_connector *connector);
 
 #if defined(CONFIG_OF) && IS_ENABLED(CONFIG_DRM_PANEL)

-- 
2.53.0

