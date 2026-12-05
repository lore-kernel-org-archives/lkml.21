Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478960;
	b=KQTyrVp2oaDMjLNTNjgNWXlYrkqmgmlNMNVC/3RrAWmtRV+NbuZiOLurIzHwJ09e9/Ha
	 PABgbAd7EfgzjsX/oAJYwy9DRRqOu6tUlL2MlHk/hAY6fINmG1wEa6AZlq+SYbZAiXckL
	 1JI2pqjvINlkvvxe3fwjnBxCMutGNJ8IAPtVAk2PTVrOty1sg1q8M9AX6g6cA9+nYKFEX
	 Ob1s1QJKv2YPuR49iMDMlKzPnlWgWPy491lNUg5kFstbODhy53pZJ3zDKFKXhxZEt2BrO
	 kROepXFeuX+VMi+uG11QUCdoiy5M4Pqh/haukg5PE3RxgJKMUFJpmMTTesOuKaQykIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478960;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=/wc3k19K9svCFlx1pbji2PD3pPfLSS94MoA4Dt7n990=;
	b=r4FvWuYwn1NtTMXXmR9tC5BcsfZnc66QdNgAqRr4zuf35KmpYzhd3vOTNsGMU/Egzq7X
	 fRHD+TwftbukmZnNY//IO0Id0W0Sges2HUIH3Qu3dxmpCIBJck4743Mq5y8jxaLBkF7Z0
	 nQXG3oX3GSplWY1heSih8Fq8fx4mDXAuLQBEdUvZDBxmBz01MExfCia8VnHCcHak87mT+
	 haBx7ZFhz2ryLWIeBWrsOMAKP/ryzI4Vk+uE413PQ0AorO93snQd8bdQ/AyefFn0fWhoH
	 pM2+SWUSpqeLRdkBGpW2cZrlTEUKtS7TZfnha3Ja+5Wpu5Upq3Ug2L6/PQURDXPRaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=KpUoXgeO;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827EA606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=KpUoXgeO
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xZqEz-0005oj-8j; Sat, 05 Dec 2026 08:55:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
	references; bh=/wc3k19K9svCFlx1pbji2PD3pPfLSS94MoA4Dt7n990=; b=KpUoXgeOvkRQlE
	iuzmttveQiQWBAbyHLIKo/6HIUPdb0oVYjaJYpfsQ0rIkJIYtVPPy8qbduLWslLgTqnGGDAvl4H7o
	K8tu0Oes8AFnFalJgbw1fKO//OHv3H+UDA0mOoIEamA4L7OfioOj0KO17kM0KdKFk9PXy7KTMQEWW
	k0RRp3TM0Q14E87Kiz+nbmjG8Z53nrmPeItfQbFrZNyK+31SNkKkc9PubbbWP5rElBtWm5KRgbuyc
	tPpH7uguJev7nzmxZOG40Tq8p/ihxu7CiJxD+vjS+EZwHHHh4rWViZ7XnYbPh2yZtbjpfKJVlmO0C
	WRACaFcXjRxEUG7QvbSw==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Rob Clark <robin.clark@oss.qualcomm.com>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: [PATCH] drm/fb-helper: Keep blanked outputs off across restore and
 hotplug
Date: Sat, 05 Dec 2026 19:25:02 +0530
Message-ID: <875wx7rfwp.fsf@gnu.org>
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
client's modeset with the CRTCs inactive. Two events commit that
modeset again with the CRTCs active: a restore, which drm_lastclose()
runs when the device's last user closes it, and a hotplug event, which
ends in one. fbcon isn't told and still counts the console as blanked,
so it doesn't blank it again, and consoleblank's timer, which runs only
while the console is unblanked, doesn't restart. The display stays on
until a key is pressed.

Opening and closing the DRM device, as fwupd does to read the screen
size, or plugging in a display is enough. On a laptop serving headless
with its lid closed, the internal panel then stays lit indefinitely.

Remember the DPMS mode of the last blank request in the fb helper, and
have unforced restores on atomic drivers commit in that mode through
drm_client_modeset_dpms(), so the outputs of a blanked fbdev stay off
until it is unblanked. A hotplug's restore isn't forced, so this covers
hotplugs too. Forced restores still light the outputs: fbcon forces
one when switching back to text mode and unblanks right after, an
unblank that can't commit while the previous DRM master, such as Xorg,
still holds the device, and sysrq forces one to show the console.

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
    I tested this on drm-misc-next at b5a1ab58fb65 in QEMU 10.0.13 with
    its qxl display, consoleblank=6, and PREEMPT, PROVE_LOCKING and
    DEBUG_ATOMIC_SLEEP on. A program running as init read each CRTC's
    active from debugfs's atomic state, and the console's blank with
    TIOCL_BLANKEDSCREEN, after each step. Writing "on" to a connector's
    status in sysfs stood in for plugging in a display.
    
      outputs after                                       before   after
      the console blanked                                 off      off
      the device's last user closed it                    on       off
      a display was plugged in                            on       off
      an unblank, as a keypress does                      on       on
      a switch to KD_GRAPHICS and back to KD_TEXT with
      the device held, as Xorg exits, then its close      on       on
      another display was plugged in, blanked again       on       off
    
    "Off" means every CRTC's active was 0, "on" that every enabled CRTC's
    was 1. The console counted itself blanked in every row but the unblank
    and the switch back to text mode, before and after. After each
    unblank, the CRTCs of the displays plugged in while blanked were on as
    well. The kernel logged no warnings. Not tested: legacy (non-atomic)
    drivers, which this leaves unchanged, and real hardware.
    
    To reproduce from a serial console or SSH, as a keypress on the
    console unblanks it, once the console has blanked:
    
      grep active= /sys/kernel/debug/dri/0/state   # active=0
      : <> /dev/dri/card0                          # open and close it
      grep active= /sys/kernel/debug/dri/0/state   # active=1
    
    Claude Code also wrote the program I tested with.

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 16 +++++++++++++++-
 include/drm/clients/drm_fbdev_helper.h     | 11 +++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 415764ee0..592b1f23c 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -105,6 +105,17 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		 * racing here, see drm_fb_helper_set_par().
 		 */
 		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	} else if (fb_helper->dpms_mode != DRM_MODE_DPMS_ON &&
+		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
+		/*
+		 * Keep blanked outputs off. Forced restores still light them:
+		 * fbcon forces one when switching back to text mode and then
+		 * unblanks, and sysrq forces one to show the console. Legacy
+		 * DPMS doesn't commit the configuration, so legacy drivers
+		 * keep committing it with the outputs on.
+		 */
+		ret = drm_client_modeset_dpms(&fb_helper->client,
+					      fb_helper->dpms_mode);
 	} else {
 		ret = drm_client_modeset_commit(&fb_helper->client);
 	}
@@ -130,7 +141,8 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
  *
  * This helper should be called from fbdev emulation's &drm_client_funcs.restore
  * callback. It ensures that the user isn't greeted with a black screen when the
- * userspace compositor releases the display device.
+ * userspace compositor releases the display device. If fbdev is blanked, the
+ * outputs stay off unless @force is set.
  *
  * Returns:
  * 0 on success, or a negative errno code otherwise.
@@ -146,6 +158,7 @@ static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
 	struct drm_fb_helper *fb_helper = info->par;
 
 	mutex_lock(&fb_helper->lock);
+	fb_helper->dpms_mode = dpms_mode;
 	drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	mutex_unlock(&fb_helper->lock);
 }
@@ -372,6 +385,7 @@ void drm_fb_helper_prepare(struct drm_device *dev, struct drm_fb_helper *helper,
 	helper->funcs = funcs;
 	helper->dev = dev;
 	helper->preferred_bpp = preferred_bpp;
+	helper->dpms_mode = DRM_MODE_DPMS_ON;
 }
 EXPORT_SYMBOL(drm_fb_helper_prepare);
 
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 7575aaf34..3b02c336d 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -187,6 +187,17 @@ struct drm_fb_helper {
 	 */
 	bool deferred_setup;
 
+	/**
+	 * @dpms_mode:
+	 *
+	 * DPMS mode of the last blank request. Unless forced, restores on
+	 * atomic drivers keep the outputs in this mode, as nothing tells
+	 * fbcon that a restore turned them on.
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

