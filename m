Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.79.240.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641208;
	b=VZV2jSjy9mL8gezBuslMf9I/RdefkmSRkOr3rM7lfJWlF3PTPY5tVjosgHQF8hDFYuZb
	 uZYGjT5b+DOGyG+R4ISlWOWKptw+hS4THQuv15sR8S6lkevQf0en9fjfjZj1k41rhRQf7
	 aWCZoKMCZPVjQxRnnQ2rmjvsRveawyoxJYR4FxWz7spX2DV2AmyKj6e6m1CaxlhHty5Hd
	 0ie6gLBbtT3TWrL1wHfun9WzU1QZgx5ir5nx0EPm2xyF9hgFspwy9sU10/E/MBUrJ1Mxm
	 VPVPuhnjYNIxVn8WohAEapnkwC1jvi+9Eo8meXFKqoRCzDkKcJiLKTWVT/ZGetiApmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641208;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rollernet-Abuse:X-Rollernet-Submit;
	bh=69eaK6mkaG2JFuqLkY4uZTvccbnZ40s+k4IqdRWlap8=;
	b=m6iaHAfkLBa1gz7h927uVl8srpiOkQ+O2znF1Gs4or8Oh0HHxtBi2Tl0Vxotb0EMGqSE
	 5lsxZ/PEhTKLVQ2czro8WTnf8rXHLoH9U8BmfCHB6bYs5fzJhG7zOKngrEsRB7LKisVxh
	 UheWdWF3eFCVxzD04MriXZlzsdqeFTWpExMK+i+gUNZrTpuqz8scNswnC7Vc0VMm4mxO4
	 y4E8jVfBag3Or3yNfg/gUTVLijsLZBq9IhR+1CUn2kjB+BS9VQlY4X9B0bdnjXewfLJpj
	 NjISuGlfM6LcRDYAeZtFUwr1Qj2WMZLX64N7l1pSTpb099fTGSo7Voo70HXQbdISPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=integralblue.com;
	spf=pass smtp.mailfrom=integralblue.com;
	dkim=pass header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=LhrHI1DN;
	arc=none smtp.remote-ip=208.79.240.5
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824CC606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=integralblue.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=integralblue.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=LhrHI1DN
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
	by smtpauth.rollernet.us (Postfix) with ESMTP id 01C482802803;
	Fri, 18 Dec 2026 16:46:40 -0800 (PST)
Received: from irrational.integralblue.com (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(Client did not present a certificate)
	by smtpauth.rollernet.us (Postfix) with ESMTPSA;
	Fri, 18 Dec 2026 16:46:39 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
	id BA8CA5C5E3B; Fri, 18 Dec 2026 19:46:24 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
	s=s202612; t=1797641186;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=69eaK6mkaG2JFuqLkY4uZTvccbnZ40s+k4IqdRWlap8=;
	b=LhrHI1DNVySgnMyMz56RMr1VNU6WLDF/bC+bOdJLnbGiqnWqV5H5RLxHsYrfVQEpVYYJjE
	EW80z0Y1Oy8vgMtDbrW7cyudYhY2kAKxhYEXbZXDo7iNHNw6TcfLqm167kQvUvJMlqM+Kv
	M6apO/G3mLgRJ693FT87gBgcIEiJk1eoxkVcZS2QxdodeJ9k+x5DemnOtDrnMyjQuOYnvL
	55ZkqRbi7xol3LYDZGYXugsBAkxyVJ062Hu6dajig2CqcYCxlhw47Re2+VCkcldx8mkRib
	9afXudm9PkQaF+YAZOq8rTJwky4BLvaI5lNpD5GWvTTyAgckHoTG9C87BO7I7SR8IUbr8n
	Mk4lGhs+c67d2SdvnIEkPd1kkAjEvJERO4QVAC368GEUkHpqwnTCp67il8okqmliN/v40g
	+uh3lXr00tdjC/Ie0MmrFBsv/rKAOUOhCti9oVD6boRS9uSSRIMhEpHaDtNwGChNGcaSn1
	cg0DjxUE1ulwAcoT4mAFqWzralBnH8CQLT9tYgQCvCqZoBJIYHp52CUDEFx88DKZTpPoKn
	7g98v93XlZ6FwLOIVqYFzlLsqU33A655dehJ45HjhblHD4mQ6R3bG3jF4iwCUa5NYYg/lq
	Z23Id6c6Jh/wQj8AS0bhLAH4/20bwH64E+jQpWO1OpzXuOBIXlQKw=
From: Craig Andrews <candrews@integralblue.com>
To: dri-devel@lists.freedesktop.org
Cc: Craig Andrews <candrews@integralblue.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/fb-helper: Don't unblank the fbdev console on lastclose restore
Date: Fri, 18 Dec 2026 19:46:22 -0500
Message-ID: <20261219004622.269963-2-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219004622.269963-1-candrews@integralblue.com>
References: <20261219004622.269963-1-candrews@integralblue.com>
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
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1b7b5d.6b25d3ef.ec72e.0

When the last open file of a DRM device is closed, drm_lastclose() calls
drm_client_dev_restore(), and the fbdev client restores its mode
configuration with every CRTC active. This happens even when the fbdev is
blanked, so the displays turn back on behind fbcon's back. fbcon still
considers the console blanked, so its blank timer never blanks it again
and the displays stay lit until the next keypress.

dev->open_count also counts render-node files, so any render-only client
that happens to close the device last triggers this. Examples are a Vulkan
compute job exiting, a VA-API transcode, or a GPU monitoring tool such as
rocm-smi that is run every few seconds. On a headless amdgpu machine with
monitors showing only the console, this kept the displays (and the GPU's
memory clock) up continuously, at a cost of about 21 W.

Honor the fbdev blank state in the non-forced restore path: if
info->blank says the display is blanked, restore the configuration with
the CRTCs inactive (atomic), or restore and then apply the matching DPMS
mode (legacy). Forced restores, used by SysRq and drm_fb_helper_set_par(),
keep their current behavior.

Factor the FB_BLANK_* to DPMS mapping out of drm_fb_helper_blank() so both
paths use it.

Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
 drivers/gpu/drm/drm_fb_helper.c | 72
 1 file changed, 49 insertions(+), 23 deletions(-)

--- a/drivers/gpu/drm/drm_fb_helper.c
+++ b/drivers/gpu/drm/drm_fb_helper.c
@@ -113,6 +113,28 @@
  * mmap page writes.
  */
 
+static int drm_fb_helper_blank_to_dpms(int blank)
+{
+	switch (blank) {
+	/* Display: On; HSync: On, VSync: On */
+	case FB_BLANK_UNBLANK:
+		return DRM_MODE_DPMS_ON;
+	/* Display: Off; HSync: On, VSync: On */
+	case FB_BLANK_NORMAL:
+		return DRM_MODE_DPMS_STANDBY;
+	/* Display: Off; HSync: Off, VSync: On */
+	case FB_BLANK_HSYNC_SUSPEND:
+		return DRM_MODE_DPMS_STANDBY;
+	/* Display: Off; HSync: On, VSync: Off */
+	case FB_BLANK_VSYNC_SUSPEND:
+		return DRM_MODE_DPMS_SUSPEND;
+	/* Display: Off; HSync: Off, VSync: Off */
+	case FB_BLANK_POWERDOWN:
+	default:
+		return DRM_MODE_DPMS_OFF;
+	}
+}
+
 static int
 __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 					    bool force)
@@ -135,7 +157,28 @@
 		 */
 		ret = drm_client_modeset_commit_locked(&fb_helper->client);
 	} else {
-		ret = drm_client_modeset_commit(&fb_helper->client);
+		int dpms_mode = DRM_MODE_DPMS_ON;
+
+		/*
+		 * Don't undo blanking. The last DRM file being closed, e.g. a
+		 * render-node client exiting, must not turn the outputs back on
+		 * while the fbdev (and thus fbcon) considers itself blanked.
+		 * Otherwise the displays stay lit until the next unblank, as
+		 * fbcon does not blank an already blanked console again.
+		 */
+		if (fb_helper->info)
+			dpms_mode = drm_fb_helper_blank_to_dpms(READ_ONCE(fb_helper->info->blank));
+
+		if (dpms_mode == DRM_MODE_DPMS_ON) {
+			ret = drm_client_modeset_commit(&fb_helper->client);
+		} else if (drm_drv_uses_atomic_modeset(fb_helper->dev)) {
+			/* Restores the full configuration, with the CRTCs inactive. */
+			ret = drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
+		} else {
+			ret = drm_client_modeset_commit(&fb_helper->client);
+			if (!ret)
+				ret = drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
+		}
 	}
 
 	do_delayed = fb_helper->delayed_hotplug;
@@ -189,28 +232,11 @@
 	if (oops_in_progress)
 		return -EBUSY;
 
-	switch (blank) {
-	/* Display: On; HSync: On, VSync: On */
-	case FB_BLANK_UNBLANK:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_ON);
-		break;
-	/* Display: Off; HSync: On, VSync: On */
-	case FB_BLANK_NORMAL:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
-		break;
-	/* Display: Off; HSync: Off, VSync: On */
-	case FB_BLANK_HSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
-		break;
-	/* Display: Off; HSync: On, VSync: Off */
-	case FB_BLANK_VSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_SUSPEND);
-		break;
-	/* Display: Off; HSync: Off, VSync: Off */
-	case FB_BLANK_POWERDOWN:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_OFF);
-		break;
-	}
+	if (blank < FB_BLANK_UNBLANK || blank > FB_BLANK_POWERDOWN)
+		return 0;
+
+	drm_fb_helper_dpms(info, drm_fb_helper_blank_to_dpms(blank));
+
 	return 0;
 }
 EXPORT_SYMBOL(drm_fb_helper_blank);
