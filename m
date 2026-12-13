Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194741;
	b=GTVS4sLh7iLuZauDnCUb54HWeN6/9ma8bDv/IbftGwfDIBJmbRWgIOU+uwMMQjSipyy8
	 FHnP3SLmWimcY15RxEoFrunfVfM7QTHPszaXTJDAJZ6KD2V6bX0gh0bzpyCD4ssVLUT5F
	 kl1sAq8OuV19VCZB3Ws2g3/lAt7I9mxnWwPW1nxxygtBYsLow4Wfa6JlBqXekWjdfUd5S
	 0KsQ1l7YOIkFp4RUVPvqwpAVIkPinCyeZL4kL3vd1JbnBBRsvHXa0RfZwwokF6OuXeeTF
	 TI5HUkiZH7uE6CjDe7dbS6gwBgZ07P7oB7dH4PBTHeb+FqkxLrQdUxVpaWDh0BWmDww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194741;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BakmnQ9XOQzG3yGUFealfgSKhAfzeE09zUIrl8j+BFc=;
	b=cMHJIWw37Ddevf08sv+Jewd1rTz0S/FaBdZjQXaKUI+vUL3Wx5krUme8SUFIOXDJt5kf
	 8CaJS6NZetQOCvqA3MMVtpl9k4AW1g7tNJ6KBSB5OS8jEOU7IpotmmUaX28kA6Xme7KtJ
	 M5hnoItxCt8nK/dijgZIB74q3t1IWS5n6zB60kynA3M1lRYPL4BpPui6ajkvmhy995SB9
	 PBNwV5jfSGFlAZ1du/7lCWcQpSrPuH4mh9I3pjpFT365vdQ+qe7s5gvVwvbyUMbK99bsV
	 PSnMwgLLSZPGC1kn1qEa8qHC0YNCM4weZW9O7HYTeaXZvWHRVZi1uc6bTsC/zap8+rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki1Kk1p8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C2C606A6A9
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki1Kk1p8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194740;
	b=q5QUoM0sE11gpGOJoMaBCrD16zZ/M0PRofUADsECGtmGhsQ26rJexRpp15K+49VAUvXY
	 VPnk+2M6tnfQ59wLwdG8cvYWvLgaycb5EDojGHAiSQgSWtZMnHpQkTzc77852/ao3McwG
	 q2402IvWkOTxV6Kje+FkoFmqjEaTpVeXDK0mg90Ejl+R3Ee8plQCR4jeCDZpj48TXEgaR
	 V73MEzqzH+81fhwsURidNrTiVEBEaPV/0cZhP704I8lOLwEqjefkY02nXz6mGxh86lgDd
	 mjr3nV1P8QtqQg+vm85058DlzHR7jinnQxg5Z2Mo2GN1kUJaHlyt65nDo6sf2waaj8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BakmnQ9XOQzG3yGUFealfgSKhAfzeE09zUIrl8j+BFc=;
	b=n5JAyjrz0Gg0tdIjG7t9rbPMe70v6FQShNeuE0nIFNbMVIOPmHgzMgBt4X0bCVEpNoRU
	 25juOXPfy/AsfQdmBBDloQUsKJ/ZSpb2phx3GVOV6TAUsSOoIZKjc3GpVbPEsyzvKh2HY
	 pqIjYX4Lr9EGNJlSwegN9+XnDkCpQNhwoKcb1W1NRJtnhiRZSO0Ek17yy1bbWY6RJFbWu
	 N4uEUmInBkuHTnf6f4CerFgcWsophaXlwDL3+V2MbU4e50trZPyF6+ut/Hcp7kTrZuN4m
	 wjZs+a7usIPvzVfUHAqZrWXlHOSri0gQSrGHISEIcxKtPaKEbqBglaHGHLSGZuemBcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84BB31F0156E;
	Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194740;
	bh=BakmnQ9XOQzG3yGUFealfgSKhAfzeE09zUIrl8j+BFc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ki1Kk1p8xws01zekQEg0FMqgPgyqIiYSdOqYo2yId3kTmutIxVrfCwq7TAV2W0lpm
	 7RRZG/tJ0sej5ZxPndTpjawuYObqQwPCacCPqWMNcEUjEvxjtIHILBItsYzv0si6Po
	 W0j32ygfMDqWiL8BXQBXUVYo+cClPw8YAL0X7/uxVOKb2WKTRMOeSUH0yxYpKzEjWI
	 lvBEd+xQs32JBc5jBip+IN0OISDEi1Ee58DAUnEeQ2A9X2l2BQoHo9+cikDwGYgJWY
	 REd8vJvuIU18ZeZLQe4/dJuDPg6GejmKbUUIKscW2s0Heba3wHARecDPickOyE7FKs
	 +1k7w4IM6f3KQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A803536D2;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:41 +0000
Subject: [PATCH 7/9] drm/client: Assert mode_config.mutex when reading
 connector->modes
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
Message-Id: <20261213-drm-connector-modes-lockdep-v1-7-3d30b2915dfa@hsal.es>
References: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
In-Reply-To: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=lz65f7uM+v+HaaWWU7V0hilDO/Nyhv0okw4Bk+r90T4=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ30v87Mt932Z7YoM0n8oSFY29m9LCd84xjTtjp
 vWx7sRUDrOOUhYGMS4GWTFFFt0bngwsEyfPzCl6vgRmDisTyBAGLk4BmEj7bUaG5VHbC1/c3rLk
 wQfevRIcV2uW7GGWZCnbc8dIeoVD/JWd8owMczdcfpOlzC1YdLT/SdfiTcJhgj4MYSuWPteO3X3
 yUtwsHgB60kha
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

drm_client_modeset_probe() holds mode_config.mutex while it picks
modes. Use drm_connector_for_each_mode() in the loops and
drm_connector_assert_modes_held() in drm_connector_first_mode() so the
helpers assert it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/drm_client_modeset.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_client_modeset.c
index 122ca1bf98e6..731aaa34efa7 100644
--- a/drivers/gpu/drm/drm_client_modeset.c
+++ b/drivers/gpu/drm/drm_client_modeset.c
@@ -125,7 +125,7 @@ drm_connector_get_tiled_mode(struct drm_connector *connector)
 {
 	const struct drm_display_mode *mode;
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (mode->hdisplay == connector->tile_h_size &&
 		    mode->vdisplay == connector->tile_v_size)
 			return mode;
@@ -138,7 +138,7 @@ drm_connector_fallback_non_tiled_mode(struct drm_connector *connector)
 {
 	const struct drm_display_mode *mode;
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (mode->hdisplay == connector->tile_h_size &&
 		    mode->vdisplay == connector->tile_v_size)
 			continue;
@@ -152,7 +152,7 @@ drm_connector_preferred_mode(struct drm_connector *connector, int width, int hei
 {
 	const struct drm_display_mode *mode;
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (mode->hdisplay > width ||
 		    mode->vdisplay > height)
 			continue;
@@ -165,6 +165,8 @@ drm_connector_preferred_mode(struct drm_connector *connector, int width, int hei
 static const struct drm_display_mode *
 drm_connector_first_mode(struct drm_connector *connector)
 {
+	drm_connector_assert_modes_held(connector);
+
 	return list_first_entry_or_null(&connector->modes,
 					struct drm_display_mode, head);
 }
@@ -182,7 +184,7 @@ drm_connector_pick_cmdline_mode(struct drm_connector *connector)
 	 * list.
 	 */
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (mode->type & DRM_MODE_TYPE_USERDEF)
 			return mode;
 	}
@@ -198,7 +200,7 @@ drm_connector_pick_cmdline_mode(struct drm_connector *connector)
 
 	prefer_non_interlace = !cmdline_mode->interlace;
 again:
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		/* check width/height */
 		if (mode->hdisplay != cmdline_mode->xres ||
 		    mode->vdisplay != cmdline_mode->yres)
@@ -356,7 +358,7 @@ static bool drm_client_target_cloned(struct drm_device *dev,
 		if (!enabled[i])
 			continue;
 
-		list_for_each_entry(mode, &connectors[i]->modes, head) {
+		drm_connector_for_each_mode(mode, connectors[i]) {
 			if (drm_mode_match(mode, dmt_mode,
 					   DRM_MODE_MATCH_TIMINGS |
 					   DRM_MODE_MATCH_CLOCK |

-- 
2.56.0


