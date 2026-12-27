Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798354162;
	b=5d+T8wFbXwfk0mxSmiCelc810J1CfyOBtu1jzoCbNAq7e3HRXJNdPW40L7PytfTT4YuX
	 CyC5+lwI5W75w4lWQH8jQEPlsVC033hgUJNLin/TtWagW0CA1lhslrpJ+o6XngYR/gFlD
	 IKhZyL5yrnsTfSnmWhrsDyqpkdN/Fw8mDQpQsKpag0Ha6fS1Ma2j6YUR5RZ+22fVwa0Lj
	 7AalClaTuQCUwVx1HIGyrzJ7ZLU40OPUluLjWqtHGebqTCyEEJVcEKvz9NNVQEeFP1cZS
	 s/JFmS5IIB8p6WA7WVlsnFxrfTK9BDzrTPtgezyKb9dYpBzGTSZuRAg0Z8pMyZLyDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
	b=XOD3vuWd48UwgkTr60Kp7oBEh+AbyOEV96x10eQrvGsGBp44gFzbkWUDKc0FabdIdOCy
	 dSt/Eu7qwoLFabm465DYh9wh3WpBp4pDp40XstvuAxoCxPSJkbSD4OZgxwsLNhwaEANXX
	 CyOVr03iQPI8Zf4obY6v+gfeo/DRKOTdRJZAR6sZZeKCXkpczELsYsEFysEXuDNPJnoJ3
	 943geKY1OkEM3GdIYOia8vroQxZiFGWh4SvsTYbnb7Oe5jeEdxQBYytfFDCrg5ke1JTqZ
	 5gf+MK+3Urb4jegpBEdqWASKSuSL6TvxY2eJ0qGdkEZRteekRag0lhF1hHzUtGEfQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3phg1lW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5176606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3phg1lW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso27403425e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798354160; x=1798958960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=W3phg1lWM0Xj7HAFDU2bp36JRcF9bRNllCXDkBtMwBtw4TS5jMCIV/WmCwnISFklMU
         IWBVLytzD5TEpwGhzsD6bfVvf1XBqNhhlw4kbm86JhdHLbOT89jip4UHP5wzLNRlikJ5
         gzj+LYD4LqUUpWdyLUhcXsDO041xyilPJ+ei9CMuX16J5uEZ7FF/eyf2j2s/e1gWgdPX
         OtyFWNxoqGaAjuPgp1VyoTZ3xk1W2N0lB6ItgJTO2qLJh4mC+JXjjzERqQsTrj925WyL
         F/ykMBgo7gUBl6jNt56HWJXCcE1HQwcr2TkqlPgAR54bFiCSDUJn2DXi7VpgkChDVtQV
         azFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798354160; x=1798958960;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
        b=hxagGnrXpe5NGBHIsE24MhEzMpWKeMm8X1WknLQdh+qw41bXbGbNSmEUzoOmQZce6D
         v7Qxul3xmMv+huarFsui8QFl6RIlLyfabeS/QzYtL03K4DI5f0SU5suE7phP7po/8CTw
         rFfbOLY+0s+mNNbokIeJM8iRq8XsGbc5lgbXlDZqdcokY8j2CbjwUbNxlcEC5KNek9f8
         bJ82QKcaD9C39dOW8YRQKfeGXCotW+LXbewkNmXl+yEIHzF3p2jujRCoioMwISU9L/zr
         c2tOZZG9NPA2gf/VTsbDnC8lHiQIUTfRCn2hnre3e4OMvhh94gBt016KgI2gnSIeCu87
         VZsg==
X-Forwarded-Encrypted: i=1; AL+hErEHDXX/XAG1GFRukkCRJVQal01On6MmH+Xh7+LBpbyyH1bcy2lHzMtg9HUAsigmB8zC39XZwONkXG8DlQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTxDnHzo87NhAJ5vYVTnHkEYUex6U4ABD0pzUScqd6mQYi8CUo
	xdJUY+i24+j6w87rv77yyG4/BFwWuKUdCzulitvVCy/ZAETnzLp/Zkae
X-Gm-Gg: AZFdTZdCJMne0NxGXg3NGfsdbfc0I6m7FOKjMrYTZJUYE4qMJitYthqS+ZvVC7g2AdW
	zscQFnlLg3PNZURdw3GRXRKYCSbXUcwku/ku7SZDsIzbOgQx0CFbaa3zQMG+mXyzpv5/xGbTejj
	QX2BxusnaKt5m7iIiO1QCw+hIhCVrjpRlndZLTWGB9GBjCmpaxMaBOQleMsyWqEygRNBjAgLGLo
	4b3YKaWNG+IvL3cEoCZEvOiArREDN76D/Pf3sObmeacDngSR3mOGJUn7w/m9qYa0FG4yAucKIFj
	7CwcIMVLFDeYzjoCu81rzsHSMOGIRHkjvVup/No4uUdc0C5ERL+uCJRyvPEpbSr67WHaUNP8wVH
	4ya43eruSpJUtwFrGpxLSNxG7GrPAKlWGdeNakwOggbRAQ3apWnGLLLqzGHhnwueZAbAX4S3Yb5
	an1VRVZ+TR4iN4HUvmUCsC4/tPxisLORBKDKm4qFkPMy0a8ldqBydH3+z2FaADJ1hzBkEttzEiI
	qgHQbbOmcmZkAazMTI8nK4pXKRd9Z0gmZwYJd+8bJ+nhVH6sfuAH02eQMsXIhHM5oOMyqrdCFZq
	x665qaJ6seCqTtVnmpkbxSDyHmFBXxGLrGGbzJdEP/9YQTkB+EmWYfctbSJF+SV4xV2e4C0tWqk
	x8cq/+JALYnG6Z8DhSgc4nXK++FFSYuxs1djeMjgjxu2Upw==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr258438075e9.34.1798354159999;
        Sat, 26 Dec 2026 22:49:19 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm620702435e9.12.2026.12.26.22.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:49:18 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
Subject: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 09:49:14 +0300
Message-ID: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper") made DIRTYFB
go through drm_atomic_helper_dirtyfb() so that frontbuffer rendering
wakes up panels using self refresh (VOP with analogix eDP PSR on
RK3399). The helper does a blocking atomic commit that waits for the
next vblank.

VOP2 (RK3568/RK3588) never initialises the self refresh helpers, so on
those SoCs the hook only adds latency: the Xorg modesetting driver
calls DIRTYFB from its block handler after every damaged frame, and
each call blocks the X server until the next vblank. On an Orange Pi 5
(RK3588S, HDMI 1920x1080@60, Xorg 21.1.16 modesetting with glamor on
Mali-G610) sampling the X server's /proc state every 10 ms while
dragging a window for 20 s gave:

                                  hook present    hook not exposed
  time in D state (wait_for_vblanks)  88-91 %         0 %
  longest uninterrupted wait          ~1000 ms        0 ms
  waits longer than 30 ms             >15             0

The hook causes the same waits with glamor disabled, so this is not a
GPU issue. The visible result is stuttering window moves, which are
smooth without it.

Only expose .dirty when at least one CRTC of the device uses self
refresh. Without it, DIRTYFB returns -ENOSYS and the modesetting driver
disables dirty updates ("Disabling kernel dirty updates, not
required."), which is the correct behaviour for continuously scanned
out displays. Devices whose CRTCs use self refresh keep the current
behaviour.

A similar unconditional removal was proposed for RK3399 in 2021 by Toni
Spets; this version keeps dirtyfb where self refresh needs it.

The cause was tracked down, and the code and this changelog were
drafted, with the help of an AI assistant (Claude). The measurements
were taken by me on real hardware.

Fixes: 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper")
Signed-off-by: Yusuf Miraç Üzümcüler <ymiracuzumculer@gmail.com>
---
Notes:
- The "hook not exposed" column was measured on 6.18.56 with .dirty
  removed unconditionally. On RK3588 this patch takes the same path (no
  CRTC has self_refresh_data), but I have not repeated the measurement
  with this exact version.
- Applies cleanly to mainline. Not tested on RK3399 (no hardware), where
  the VOP CRTCs init the self refresh helpers, so .dirty should still be
  exposed and behaviour should be unchanged.
- I can share the measurement script if useful.

 drivers/gpu/drm/rockchip/rockchip_drm_fb.c | 27 +++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
index 45588b7..028d649 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
@@ -24,6 +24,29 @@ static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs = {
 	.dirty	       = drm_atomic_helper_dirtyfb,
 };
 
+/*
+ * Without self refresh nothing has to be woken up on DIRTYFB: the CRTC
+ * scans out the framebuffer continuously. Don't expose .dirty in that
+ * case, otherwise every DIRTYFB call from userspace (the Xorg modesetting
+ * driver issues one after each damaged frame) becomes a blocking atomic
+ * commit that waits for the next vblank.
+ */
+static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs_no_dirty = {
+	.destroy       = drm_gem_fb_destroy,
+	.create_handle = drm_gem_fb_create_handle,
+};
+
+static bool rockchip_drm_needs_dirtyfb(struct drm_device *dev)
+{
+	struct drm_crtc *crtc;
+
+	drm_for_each_crtc(crtc, dev)
+		if (crtc->self_refresh_data)
+			return true;
+
+	return false;
+}
+
 static const struct drm_mode_config_helper_funcs rockchip_mode_config_helpers = {
 	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
 };
@@ -42,7 +65,9 @@ rockchip_fb_create(struct drm_device *dev, struct drm_file *file,
 
 	ret = drm_gem_fb_init_with_funcs(dev, &afbc_fb->base,
 					 file, info, mode_cmd,
-					 &rockchip_drm_fb_funcs);
+					 rockchip_drm_needs_dirtyfb(dev) ?
+					 &rockchip_drm_fb_funcs :
+					 &rockchip_drm_fb_funcs_no_dirty);
 	if (ret) {
 		kfree(afbc_fb);
 		return ERR_PTR(ret);
-- 
2.47.3

