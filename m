Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593533;
	b=p5vJeHbz8qpOdupkkw+YgZpJwCuwYlYiDLhk360tW5UmsL+JpJe6cJNfrHV5rlKn0E++
	 6FSrd+jOdGuKQwUaojlK4yytkiPxATI8orlo0RICBgsuZmHSPzX5gM2egB5tWsP3FzJ+4
	 c1Ifiy4+PGiCaeKUC5bRsPRPY3AvsZflukWx1CF1yK2c1mJxpiqzGuPNaIFjvKK+8c64j
	 iZxsHof+q1mpeAv+Rkd44245mNMoEEXb/j9H3RE5MtwTF6wGHkBbqaemkko5BzbCQpTt0
	 ra2JJmYTZvM81JcSjCb0O1z898l7VF5beYtEjbM9ksFnO2552YIq4LYI1G0ZfT9hFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593533;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=feoRIO6Teg8wAlJ/6n8XIoGYt0zSw3RggxZ9fJnvMi0=;
	b=YwmU4zoyYZPXy1St+SRdH8E8Bz+9Irxc9LKEmlhnD+0XBfqyOViaZ9f51lukj/97NtQT
	 FEUyI8Qj0kL7JyWKDo28mjnnA9OlqbgAom1cefz795Y6QuV1NJ75FY2xwAdkltNSH31it
	 PG+HFf63HzaJxNSWHTfZSZg12VwV+1CEzvkgZmDgZu0bFJlYFP2WWfU3He0+dDdMkB9ka
	 Kx/lr6aT/toviSEhFxnhJrJ0dVeO2dliAc/ILDHQsBGgbao68lGLSfCbx0G35nkzwLHEa
	 /q3R0ywWMMb35z8hXFJdd2k34Ktw2RO2IPIlPLT3L+8zdrRhzflthuXGaEhdJSLz45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=TTPC9Shw;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CE7606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=TTPC9Shw
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xaK2x-0006fX-KR; Sun, 06 Dec 2026 16:45:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
	references; bh=feoRIO6Teg8wAlJ/6n8XIoGYt0zSw3RggxZ9fJnvMi0=; b=TTPC9ShwcRl0NP
	bzmVqGtmgwXruu6fJfPQR3S1g5DHwujqfnZkFjXa7R8NX+1XT0g/DKN7q4rBNDvg2w9ZuDhq6eWO0
	azUazowwLVEjRu7cVvZhk7MoPUn3qp8LSEY7oETZ13Rk5xmVvMN2BJWOKKZAdixJxgsFKZITLF+us
	wlv+mbilAWzNLt03waVXVaNDDOb07GZGGZmIHbSdfXdOkpqXZGdh8PQCQsa1m5ajH9cuqpP+dg5FK
	QFDiTIUptzAf8QN6MKvCFZDHCkkGUBh7eWdtCNWNzyVukX6G2wYKDQxCWsu3Yo/muGW80Mlccq/G0
	1Y9q/fLrpbBcyGpqPvXw==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Rob Clark <robin.clark@oss.qualcomm.com>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/fb-helper: Keep blanked outputs off across restore,
 hotplug and pan
Date: Mon, 07 Dec 2026 03:15:09 +0530
Message-ID: <877bhm3wyi.fsf@gnu.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

When fbcon blanks the console, drm_fb_helper_blank() commits the fbdev
client's modeset with the CRTCs inactive. Three events commit that
modeset again with the CRTCs active: a restore, which drm_lastclose()
runs when the device's last user closes it, a hotplug event, which ends
in one, and a pan: fbcon pans on a switch between text consoles, which
leaves the console blanked, and fb_set_var() after each mode set. fbcon
isn't told and still counts the console as blanked, so it doesn't blank
it again, and consoleblank's timer, which runs only while the console
is unblanked, doesn't restart. The display stays on until a key is
pressed.

Opening and closing the DRM device, as fwupd does to read the screen
size, plugging in a display or running chvt is enough. On a laptop
serving headless with its lid closed, the internal panel then stays lit
indefinitely.

Remember the DPMS mode of the last blank request in the fb helper, and
have unforced restores on atomic drivers commit in that mode through
drm_client_modeset_dpms(), so the outputs of a blanked fbdev stay off
until it is unblanked. A hotplug's restore isn't forced, so this covers
hotplugs too. The mode is remembered even when a DRM master makes the
request's commit fail, since fbcon counts the console blanked or
unblanked all the same, and the next restore applies it.

Pans on a blanked fbdev skip their commit and leave the new offsets to
the next one, such as the unblank's. Committing them with the CRTCs
inactive would take a variant of drm_client_modeset_dpms() for callers
that hold the master lock, as drm_fb_helper_pan_display() does.

Forced restores still light the outputs, and set the remembered mode to
on so that the restores and pans after them keep the outputs lit: fbcon
forces one when switching back to text mode and unblanks right after,
an unblank that can't commit while the previous DRM master, such as
Xorg, still holds the device, and sysrq forces one to show the console.

Legacy drivers keep committing with the outputs on, since their DPMS
only sets the connectors' DPMS property and wouldn't apply a
configuration that a hotplug changed.

Claude Code (Claude Opus 5.5) found the cause and wrote this patch and
its description, in a session I started to find out why a blanked
laptop panel stayed lit.

Fixes: bbb1e52402b2 ("drm/fb-helper: atomic restore_fbdev_mode()..")
Signed-off-by: Anush Veeranala <j@gnu.org>
---

Notes:
    Changes in v3:
    - Keep blanked outputs off across pans too, which Sashiko's review of
      v2 found lit them: fbcon pans on a switch between text consoles,
      which leaves the console blanked, and fb_set_var() after each mode
      set. A pan on a blanked fbdev now skips its commit, and the next
      commit, such as the unblank's, applies its offsets.
    - Name pans in the subject.
    
    Changes in v2:
    - Set the remembered mode to on at forced restores, which Sashiko's
      review of v1 found missing. v1 kept the last blank's mode, so a
      restore after a forced one turned the outputs off again: at once,
      the delayed hotplug that sysrq's restore runs, and, after an
      FBIOBLANK in graphics mode, which fbcon ignores, the device's close
      that followed the switch back to text mode, on a console that
      counted itself unblanked.
    - Comment why a request's mode is remembered when its commit fails.
      Remembering it only on success, as the review also suggested, lit
      the outputs at the close after a blank refused while a program held
      the device, on a blanked console, and left them off at the close
      after an unblank refused the same way, on an unblanked one.
    
    v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
    v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org
    
    I tested this on drm-misc-next at b5a1ab58fb65 in QEMU 10.0.13 with
    its qxl display, consoleblank=6, and PREEMPT, PROVE_LOCKING and
    DEBUG_ATOMIC_SLEEP on. A program running as init read each CRTC's
    active from debugfs's atomic state, and the console's blank with
    TIOCL_BLANKEDSCREEN, after each step. Writing "on" to a connector's
    status in sysfs stood in for plugging in a display, and the program
    holding the device open, as its first opener and so its DRM master,
    for a compositor or fwupd. It switched consoles with VT_ACTIVATE, as
    chvt does.
    
      outputs after                                       before  v2   v3
      the console blanked                                 off     off  off
      the device's last user closed it                    on      off  off
      a display was plugged in                            on      off  off
      an unblank, as a keypress does                      on      on   on
      a switch to KD_GRAPHICS and back to KD_TEXT with
      the device held, as Xorg exits, then its close      on      on   on
      another display was plugged in, blanked again       on      off  off
      a blank with the device held, then its close        on      off  off
      an unblank with the device held, then its close     on      on   on
      FBIOBLANK in KD_GRAPHICS with the device held,
      back to KD_TEXT, then its close                     on      on   on
      a display plugged in with the device held, its
      master dropped, then sysrq v                        on      on   on
      a switch to VT 2, blanked again                     on      on   off
      the device's last user closed it                    on      off  off
      a switch back to VT 1                               on      on   off
      FBIOPAN_DISPLAY on /dev/fb0, blanked again          on      on   off
      FBIOPUT_VSCREENINFO on /dev/fb0, blanked again      on      on   off
    
    "Off" means every CRTC's active was 0, "on" that every enabled CRTC's
    was 1. The console counted itself unblanked after the unblanks and the
    switches back to KD_TEXT, and blanked after every other row, the sysrq
    row included, on all three. After each unblank, the CRTCs of the
    displays plugged in while blanked were on as well. Each kernel logged
    the same three warnings at boot, none from DRM, and no others. Not
    tested: legacy (non-atomic) drivers, which this leaves unchanged, and
    real hardware.
    
    To reproduce from a serial console or SSH, as a keypress on the
    console unblanks it, once the console has blanked:
    
      grep active= /sys/kernel/debug/dri/0/state   # active=0
      : <> /dev/dri/card0                          # open and close it
      grep active= /sys/kernel/debug/dri/0/state   # active=1
    
    Once it has blanked again, chvt to another text console does the same.
    
    Claude Code also wrote the program I tested with.

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 39 ++++++++++++++++++++--
 include/drm/clients/drm_fbdev_helper.h     | 12 +++++++
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 415764ee0..51ed7da97 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -105,6 +105,22 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		 * racing here, see drm_fb_helper_set_par().
 		 */
 		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+		/*
+		 * Forced restores light the outputs, blanked or not: fbcon
+		 * forces one when switching back to text mode and then
+		 * unblanks, and sysrq forces one to show the console. Later
+		 * restores, such as the delayed hotplug's below, keep them on.
+		 */
+		fb_helper->dpms_mode = DRM_MODE_DPMS_ON;
+	} else if (fb_helper->dpms_mode != DRM_MODE_DPMS_ON &&
+		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
+		/*
+		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
+		 * configuration, so legacy drivers keep committing it with the
+		 * outputs on.
+		 */
+		ret = drm_client_modeset_dpms(&fb_helper->client,
+					      fb_helper->dpms_mode);
 	} else {
 		ret = drm_client_modeset_commit(&fb_helper->client);
 	}
@@ -130,7 +146,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
  *
  * This helper should be called from fbdev emulation's &drm_client_funcs.restore
  * callback. It ensures that the user isn't greeted with a black screen when the
- * userspace compositor releases the display device.
+ * userspace compositor releases the display device. If fbdev is blanked, the
+ * outputs stay off unless @force is set, which turns them on until the next
+ * blank request.
  *
  * Returns:
  * 0 on success, or a negative errno code otherwise.
@@ -146,6 +164,12 @@ static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
 	struct drm_fb_helper *fb_helper = info->par;
 
 	mutex_lock(&fb_helper->lock);
+	/*
+	 * Record the mode even when a DRM master makes the commit fail: fbcon
+	 * counts the console blanked or unblanked all the same, and the next
+	 * restore applies it.
+	 */
+	fb_helper->dpms_mode = dpms_mode;
 	drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	mutex_unlock(&fb_helper->lock);
 }
@@ -372,6 +396,7 @@ void drm_fb_helper_prepare(struct drm_device *dev, struct drm_fb_helper *helper,
 	helper->funcs = funcs;
 	helper->dev = dev;
 	helper->preferred_bpp = preferred_bpp;
+	helper->dpms_mode = DRM_MODE_DPMS_ON;
 }
 EXPORT_SYMBOL(drm_fb_helper_prepare);
 
@@ -1251,7 +1276,14 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
 	dy = var->yoffset - info->var.yoffset;
 	pan_set(fb_helper, dx, dy);
 
-	ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	/*
+	 * Keep blanked outputs off: the next commit, such as the one that
+	 * unblanks them, applies the new offsets.
+	 */
+	if (fb_helper->dpms_mode == DRM_MODE_DPMS_ON)
+		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	else
+		ret = 0;
 	if (!ret) {
 		info->var.xoffset = var->xoffset;
 		info->var.yoffset = var->yoffset;
@@ -1293,6 +1325,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
  * drm_fb_helper_pan_display - implementation for &fb_ops.fb_pan_display
  * @var: updated screen information
  * @info: fbdev registered by the helper
+ *
+ * On atomic drivers, the outputs of a blanked fbdev stay off, and the new
+ * offsets take effect with the next commit, such as the one that unblanks it.
  */
 int drm_fb_helper_pan_display(struct fb_var_screeninfo *var,
 			      struct fb_info *info)
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 7575aaf34..95349ee4c 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -187,6 +187,18 @@ struct drm_fb_helper {
 	 */
 	bool deferred_setup;
 
+	/**
+	 * @dpms_mode:
+	 *
+	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
+	 * forced restore. On atomic drivers, pans and restores that aren't
+	 * forced keep the outputs in this mode, as nothing tells fbcon that
+	 * they turned them on.
+	 *
+	 * Protected by @lock.
+	 */
+	int dpms_mode;
+
 	/**
 	 * @preferred_bpp:
 	 *

base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
-- 
2.47.3

