Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618573;
	b=l5o+nr248+d+IT5DDlPxcbWlpHudr2seXvU1rWaQ2j9SxreJ+szVcUwB6OAaWi9WKKXK
	 BRDUoA1XABts7AcyEJcjxqRE8vLXvChLJRfcOqY+kn5xptyvZ4kgkgcY8cqCENRjXf75t
	 bEpT2PsxhV3/BAjYbmmDJ0QT/NnJLcVYNP4qPB0kdJzasNX1e7uoH8Jq+VTUdNYdpWPet
	 er2HhnBk3m1CV11WAN/RncYA5eg3yDLAs22io71knkvB3JrSzp76YzCrkKplEboM0t4i4
	 nW0gdm7slQ04k09W66QXqJuEDiJZLqkQXa6l/C2+eXAMuRlrB3l1TXJaS0G/H483/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618573;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=S0F01oKQlokKIS/TDepIlDEvNv6YynhZXJ/ynQCSvIA=;
	b=qOPcW3U7XEKbmstWmjRWJYgl8Fs7bTnyCRhaxwDGTwIR7lj+s8bUSaGd9Y2xSUcJVPAy
	 mv8uQDySJNs1SBSSKlz9Ms6BL4CJuVZOY09aXv8Nos7aJoFYxGtR5CHgDrReIiZWI1iLa
	 whCaJRLrJypxKVaI35VAr1l204Q9sF5A0fl7RdxRrSLk26lSFuD5JsbDSyV/YZy82EE/D
	 IgNk1BALdPZaoOcJMTVqeQzOvGR5n8k8v7L4CQpVJzAaMRbx4WF2ssQuWDWjEGSdzFYVt
	 xj4AccLeWQcQ4kzO7NmOB4cC5/ve8Ji/4xt8kNPhRiM9CKARoIfdtCBggD2wpRO/ikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nCmWHfp6;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045F8606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045F8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nCmWHfp6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F41A4C0A2A6;
	Fri, 18 Dec 2026 18:29:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E0EB76044E;
	Fri, 18 Dec 2026 18:29:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 45581103C1945;
	Fri, 18 Dec 2026 19:29:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618564; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=S0F01oKQlokKIS/TDepIlDEvNv6YynhZXJ/ynQCSvIA=;
	b=nCmWHfp65InBpTgSPX3uzgjyelZG49pj7HCNORVDvnV+Fe2DELlfrOH81yMeo+xgaK7yr3
	w8Pg6FLdWpJOZU7OucVVAU7RqAb1t4pS4OwfCNgTrLzBPgoCV8OvLc1sjo0bT8TjCkHzqU
	mwEg75tyt3xNofdxvXeELnqIuJHxciNvYhzLMirV3m7aUazwAyk/ozupZfvinCjz+gG9H6
	89x+0wHLuH+fdzRe44F40w7lvkpQSdFnglAhU9oe6hhRRYlgIOrLX9Le5a6Ds/zYTcsE6K
	3CxA1LuSP3QrkJ7clgQSDjV9PNSz7WlZhbgPFGMJyPuYoIg4K9dgHWbzds/Jyw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:58 +0100
Subject: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1609;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=PWcsvgfY7blF51X066Foj9Iqw6OImhREfC9UTC//yrg=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2JnY/lAnfbjbC9M61X1d9IxrN/T2OGs04M
 iHTFwxlxICJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKVMQ//aDST5yNSR3HMR62MZD+2JN2UPuLkSSI
 nXRHP9G6Fp4TaIJqTo+U5Xf1vh1+V+P6wcoDcNx8z+5R5gFvQNdLuGsU/SAwV16mNGQ6mCnrRjc
 u0PqGEj3c9w7/zi+v036epj7AdCFpm3yIrXnTMJoQRb4UQGgApAC3GPqWbe1KT72IXZwJc4anBW
 A+mpljsFjasB+QUysYJL0gs4BRgxmlubrxuVYvMPh4QQAmNGg6BZOq2D5Kq/8KPivdnsKkbBmhx
 qgQId32fCPaUewUl6EL6HiQuKqaqYP5mEvvtOF0sH9sO3FpGVdXICq0sPJ7oeiYC9bxWB1gdwY0
 PC/nu/mtBDMok1dmu90HFFkc0Xm7WYre/9kSlmitZZK9fyOW/t/BlMinHsvzn3xzTRFkburUsOn
 Sclnd3cUU3ZNdgThE7AJlkMmDdJmAUCglytY9OJZBpXeneBbYwLE1aXobu4xdqFsa0mI1mExSJE
 lzCpEXBMvBVhzqLGFputUAPBybqrWEi/sCyVX4roK6gFz9CXbum6pPOmX8E9ATzTkHRJ5DdrdRc
 M5vdBMR4G8D9OWbvaIqt7HgXTu4bGPnwaTSfYJ2JSjkfIT/WyHXADtF/+G385YkC2N0qh2rirpl
 eALCkTQPBY1gLq23RgBztBFFhy0nAqZFgNEe/lvZnad7vqOACCYI=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Currently, the default rotation is always DRM_MODE_ROTATE_0 for all planes.
Some planes may have a rotation property, and the property may specify a
different default value and supported values.

This is not an issue for "fixed" configurations, but with the introduction
of VKMS configuration, some plane may only support 90° and 180°
rotations, so the reset state of the plane was wrong (forced to 0°).

Fixes: ab2dd990f4ab ("drm: Add __drm_atomic_helper_crtc_state_reset() & co.")
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_atomic_state_helper.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_state_helper.c b/drivers/gpu/drm/drm_atomic_state_helper.c
index 267f44330629..13e848abb33c 100644
--- a/drivers/gpu/drm/drm_atomic_state_helper.c
+++ b/drivers/gpu/drm/drm_atomic_state_helper.c
@@ -32,6 +32,7 @@
 #include <drm/drm_crtc.h>
 #include <drm/drm_device.h>
 #include <drm/drm_framebuffer.h>
+#include <drm/drm_mode_object.h>
 #include <drm/drm_plane.h>
 #include <drm/drm_print.h>
 #include <drm/drm_vblank.h>
@@ -231,6 +232,11 @@ void __drm_atomic_helper_plane_state_init(struct drm_plane_state *plane_state,
 
 	plane_state->plane = plane;
 	plane_state->rotation = DRM_MODE_ROTATE_0;
+	if (plane->rotation_property &&
+	    !drm_object_property_get_default_value(&plane->base,
+						   plane->rotation_property,
+						   &val))
+		plane_state->rotation = val;
 
 	plane_state->alpha = DRM_BLEND_ALPHA_OPAQUE;
 

-- 
2.56.0

