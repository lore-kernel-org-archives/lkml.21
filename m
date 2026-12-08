Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743994;
	b=BadFYA9o/DdK6D3/mMGnVDlFPRr8EWET3gSJMohhilSLQnekQoXw5Va5qlh7LboEu+M1
	 h0V/B77VBv9Vm4Srs/TzNYk7dMlc6jypeagaGdWWTOHdf1NiXyeVw9Kt3cHE4gRmTBXG9
	 Z5FGQEDSSzUcAQUvtn3TZdNJ5JAAOfcgLkAh5yAKybjurXA/C3SO9yWtJbKJGE3Q1VgH7
	 KI5aXhKnAw5mAKmlEYJkprE7Zu5Ug9uYAWVFSPakTZg++KdsYGdzw9dxCrzk4KrX/hjb9
	 AR2jgtcCZ+xsWexOk2WZ+sAQW0Vk1siJk4K0mJMqfjKzlvEEkiYs+XE+CPv6OBOVI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DFhNGMAOlTGMompLd1Itgah++uNcdvIw+i58DkgAT98=;
	b=TaHtI6F59rqg8U2G+eGvq6b7mPiElMqGdO9xyULpYbOHPpi+qhXN0JkwPPncJaNPUSkL
	 nDY27YrkaCGwZmPqDifSL0Kfv3caeZN5Q/T5X9MtJrR0Ehi0djtwnnuVWXmrj/SXmlqK3
	 8dlHaZ99bUI9HCK7ngaiirBT9Sn68cllGzSmFWy5pJH8nE77MDBnLprPfgZbcYzjXVAm3
	 LQbzrVo71WQjtLQcGmh8KW3eLSkDbLA10wYEU1nfKJEiFd2OODp4HITqDuKKxO+PXSsxx
	 LuZR+i6XBcZwOk8UqwVCMPY/evwxk2JDq5n6+Fdxqxc0PUdlu9bqf4WZQ9oRLNx9VNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJG0UnB8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEE4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJG0UnB8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso2032705f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743992; x=1797348792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFhNGMAOlTGMompLd1Itgah++uNcdvIw+i58DkgAT98=;
        b=DJG0UnB80SpvpOycRzgJm78/vm/ko37m/KZb/w3F6MuSKtWTnoyPYT/SQmRMKf/oqX
         vCEz+dyg62D63kNnstHVmF8jHtqnRBWxemOsmPOB4pmkUuMvDZ0yCqETteA1+3K3oLGV
         8Q46Xh9zpvbXpv9fRZ+uznBiaWrS4FkmlSS1rT2MzEAaeYcR6OB9AU6IJUsSDLdMaQJm
         hTw9SFKxfZN2hvSfrqnOHJ+dTexaDNdsNyCaAqJeR61mKAk2nsTK3lxENNtcXiacD2ug
         6VZnYoul8V6FrL0hSTENf3ABJrH4lOFLMoA7ayVJX/n9dIIfXxbuKHeNsbtZTopoJ8Rt
         7HVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743992; x=1797348792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFhNGMAOlTGMompLd1Itgah++uNcdvIw+i58DkgAT98=;
        b=wZkIXltXTixtLZhkx+KrbzQeyepkaD8ZtBIog3yHIbvcCbLlm+oV9KtCD6aSjJ1Thd
         qwxcK7Mh6Pb3hm+AtBILLA9cBg8GWpecnXkvg0jNkRS9upPVwelhsI1ccR0PDKENrpdT
         VN22WHEH3usuzinrgiHZnpe53Czx95Uo463kpFjA1lN0lFMfmw0vewQBRTaiAL237emH
         bi1ydfgdiXMjKjgMt1tYmdw4lyeD3nFK46KODJhf9bhbS22QfmTrnnenfayurwaTB3Wn
         rujwRaolqlQlV8zUt44mLv8cZ5crgixgIjLbeyZCLZGpgBkmUDIvv+17RWtBmBl9TRuj
         xc3w==
X-Forwarded-Encrypted: i=1; AL+hErH7BpLik3St1mVfpN7TFxqD9V14aEc7SY3oeOWXbN4+D1p93e8viLtDYflii1nwCChrBMMqnG9zbjLZwlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnwveJS+TLTn5EU3vC0N6F94ZmkDveMYT+xzxsKVOZx5RasG2P
	NAHX5Pa5KthHmpBiCY5ylDQ7EdwDOgTTnb2GRgZJa5Aks7uEz0/03IWu
X-Gm-Gg: AZFdTZcumdgD+f0rE2AqDENfbIl/8oxlTfKUx+QlsFYbg19rrq+c0dY8VPPrTn2nevE
	2M5TrGW20kTJPaG0w6E4lYq1/U1Vi4dVqRtGz6gpLBcldPZbp0LIfU02Ipy0G1VT/3yDDNBDKGT
	pOCHR/lQFYrpmxVpaikqrSSwVVunM35sY1lByLJokyzezE0NEHplG4m3d3qS4HPQETDxOwXu2eS
	XhoymXaQQit2UcrLSnRqrlXN6T3hwdPqAqo6IQzMbGmM9/vAym0HUCpkDfhh/UVjbbKS5FzjcKZ
	+syJm75ff/F4t85vVJVIKioTnxr08MmtB+lyddvi1xBB6rE67TuTDkGsMuuJrCZj+/5K1b96Mlp
	vkfErsG+zdPvEfte1DUlvsxg+VrnN7mC692pN2IOrVDpL0BbAX0bVQWWK7XjOC60XyGldoRTmQV
	WrFqfWYI2NxBPkfHHLjRzycarMfpdSkJsoIv+MsQ+VY/ug/TvXskQk+D2145xsKkE73XgH+6lzx
	Jsxm9SSL+vd57/nFpBAzLHlncPSlrcfRFR27BSuY/Gjl7BTkIdilQ3sot3D+unhh4GBquSUz8wY
	iPnFY9ny9v3qndXCIJdZIeeGYjQbtsWi9IgaVvJ00fISXeQXgkE=
X-Received: by 2002:a05:6000:4809:b0:4bb:c812:4ea4 with SMTP id ffacd0b85a97d-4d1e8dbcd39mr27472988f8f.10.1796743992261;
        Tue, 08 Dec 2026 07:33:12 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm30228566f8f.13.2026.12.08.07.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:33:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Javier Martinez Canillas <javierm@redhat.com>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v4] drm/fbdev-dma: Copy the shadow buffer on unblank
Date: Tue,  8 Dec 2026 16:33:09 +0100
Message-ID: <20261208153310.2383544-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114201351.2788719-1-angelo.compagnucci@gmail.com>
References: <20261114201351.2788719-1-angelo.compagnucci@gmail.com>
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

With a shadow buffer, what userspace draws in fbdev reaches the
framebuffer memory only when the damage worker runs. Deferred I/O starts
it HZ / 20 after the first write, that is 50 ms later. The unblank
commit shows the framebuffer memory as it is. So a program that draws
its first picture and unblanks right away, such as a boot splash, shows
an older picture first.

Seen with an ILI9341 panel on an Arietta G25 (SAM9G25). The boot splash
maps the framebuffer, draws while the display is blanked, and unblanks
with FBIOBLANK. The unblank commit turns the panel and the backlight on,
and then sends the whole framebuffer memory, still black. The splash
appears only when the damage worker runs: a black flash at each boot.

On unblank, copy the whole shadow buffer into the framebuffer memory
before the commit. This is only a memory copy. It does not flush the
damage before the CRTC is on, as some hardware needs it on first (see
drm_atomic_helper_commit_tail_rpm()).

Pending damage is left queued. The damage worker still flushes it after
the unblank, as before, which also covers writes made after the copy.
So the damaged area reaches the display twice, as it already did.

The copy takes a mutex. Skip it during an oops, when the console is
unblanked in atomic context: drm_fb_helper_blank() does nothing then.

Fixes: 360399643299 ("drm/fbdev-dma: Add shadow buffering for deferred I/O")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
fbdev-ttm has the same shadow buffer design. This patch changes only
fbdev-dma, the helper it was tested with. fbdev-ttm can get the same
change if this approach is fine.

Changes v3 -> v4:
  - Rework the commit message [Thomas Zimmermann]:
    - say why the damage is not flushed before the CRTC is on
    - add the timing of the boot splash case
    - describe the unblank of the ILI9341 with the current atomic
      helpers
  - Say why the damage worker still flushes after the unblank
    [Sashiko AI review]

Changes v2 -> v3:
  - Skip the copy during an oops: it takes a mutex, and the console is
    then unblanked in atomic context [Sashiko AI review]
  - Add the Fixes tag [Sashiko AI review]

Changes v1 -> v2:
  - Do not flush the damage before unblanking. Instead, in fbdev-dma,
    copy the whole shadow buffer into the framebuffer memory on unblank
    [Thomas Zimmermann]
  - The fbdev helpers are unchanged, so the title changed too; v1 was
    "drm/fb-helper: flush damage before unblanking"

 drivers/gpu/drm/drm_fbdev_dma.c | 48 ++++++++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/drm_fbdev_dma.c b/drivers/gpu/drm/drm_fbdev_dma.c
index 452f844003504..3effc5c05d9ce 100644
--- a/drivers/gpu/drm/drm_fbdev_dma.c
+++ b/drivers/gpu/drm/drm_fbdev_dma.c
@@ -93,15 +93,6 @@ static void drm_fbdev_dma_shadowed_fb_destroy(struct fb_info *info)
 	drm_client_release(&fb_helper->client);
 }
 
-static const struct fb_ops drm_fbdev_dma_shadowed_fb_ops = {
-	.owner = THIS_MODULE,
-	.fb_open = drm_fbdev_dma_fb_open,
-	.fb_release = drm_fbdev_dma_fb_release,
-	FB_DEFAULT_DEFERRED_OPS(drm_fbdev_dma_shadowed),
-	DRM_FB_HELPER_DEFAULT_OPS,
-	.fb_destroy = drm_fbdev_dma_shadowed_fb_destroy,
-};
-
 /*
  * struct drm_fb_helper
  */
@@ -196,6 +187,45 @@ static const struct drm_fb_helper_funcs drm_fbdev_dma_helper_funcs = {
  * struct drm_fb_helper
  */
 
+static int drm_fbdev_dma_shadowed_fb_blank(int blank, struct fb_info *info)
+{
+	struct drm_fb_helper *fb_helper = info->par;
+	struct drm_clip_rect clip = {
+		.x2 = fb_helper->fb->width,
+		.y2 = fb_helper->fb->height,
+	};
+
+	/*
+	 * Turning the display on shows the framebuffer memory. Copy the
+	 * shadow buffer into it first, so it holds what was drawn. This
+	 * does not need the display; the damage worker still flushes the
+	 * damage once the display is on.
+	 *
+	 * The copy takes a mutex, so skip it during an oops, where the
+	 * console is unblanked in atomic context. drm_fb_helper_blank()
+	 * does nothing then.
+	 */
+	if (blank == FB_BLANK_UNBLANK && !oops_in_progress)
+		drm_fbdev_dma_damage_blit(fb_helper, &clip);
+
+	return drm_fb_helper_blank(blank, info);
+}
+
+static const struct fb_ops drm_fbdev_dma_shadowed_fb_ops = {
+	.owner = THIS_MODULE,
+	.fb_open = drm_fbdev_dma_fb_open,
+	.fb_release = drm_fbdev_dma_fb_release,
+	FB_DEFAULT_DEFERRED_OPS(drm_fbdev_dma_shadowed),
+	/* DRM_FB_HELPER_DEFAULT_OPS, with a blank that copies the shadow */
+	.fb_check_var = drm_fb_helper_check_var,
+	.fb_set_par = drm_fb_helper_set_par,
+	.fb_setcmap = drm_fb_helper_setcmap,
+	.fb_blank = drm_fbdev_dma_shadowed_fb_blank,
+	.fb_pan_display = drm_fb_helper_pan_display,
+	.fb_ioctl = drm_fb_helper_ioctl,
+	.fb_destroy = drm_fbdev_dma_shadowed_fb_destroy,
+};
+
 static int drm_fbdev_dma_driver_fbdev_probe_tail(struct drm_fb_helper *fb_helper,
 						 struct drm_fb_helper_surface_size *sizes)
 {

base-commit: c59071b63b57ce15d1ac84e6f7b71537e66c36a3
-- 
2.53.0

