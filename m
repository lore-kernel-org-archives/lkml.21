Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576592;
	b=Xwn92WwO9XOFfFocabxTs/WoBer2SZHzh+qJolxiOJFasFNYog0G4qoud00Sn3q3bzwc
	 0rKofqiYMowmAw5t/nihcQ36eQg/Thn0q9P+oGiHgXMjDYhnW8u9ynEDuPbjx8kSchfms
	 VghzCbr6+94Jj/IPC59pH4o7f9NQc+rFixjE4qK0C8LsKI2wOe5FZBTKfy4jJ2lrHuSC2
	 HmQjxZoxpJ6v5kdX4V89g1wBPiMbg9lectol6Z2WxuLhA8Daw0QpgCb/LSQ2S+Nax6/+O
	 8QD6fSSyx90SrbFlRgM00+3T3WLMxEJ1K3NB55sGzSe+QnmE2B/NIYyEhMoK6Ip0XEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576592;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N+DDkFSNqunWNYPMc/t172bULQkRnjUnGe4K07PeFas=;
	b=YaHkliePaSEb1jXMpC4/H1WG5lmyUyXRn4EhPXduPNvRJYivblOvv4pv2fyCrM3O0jUs
	 oKUHPnyNFXLN3IeEhDWzy+MyltLT504xTsM12+t21nucPK4zIpmpINjojbPeK8k4KxpwW
	 TtWrqjuqHKEHvVMqfWWt7zdWSQFIuz/M5d/i96f3jw5buM5sefYrNN6X5jTEnnkGPJspZ
	 IElJgWZZbfOh9+2LifcKMHMi+Ps/hqTkjzWbRDcxrGrAr4ioizEQ1iyr352zfS/za26aB
	 Uc8WIEfy3+ko9UEdQmiAWlOW6OchVjD8xyXJv24ejTe6KYJqcKmT6wnpcJAOZvpPaqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+8yCa6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBA5606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+8yCa6G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798576592;
	b=GiAEcQDgnqoc/oeymxmFLOBRxRZq0Qx76ybWGUdtqEpY8aJw81Afp9qvoN4hnJRHAppk
	 bTfw1RsI5VvqVaC3AYRLHpXZg7dYUiJqxQaqXA9c8IqjVKs7ng1XgUmUv9ngWA7U/ZlmU
	 OHho0bBC3uhjpgqTQIJ9BrD7y1+fE6i/RJtVbHXqCqqNrSIG00U2lzxVSrlYU5bAbcxRR
	 oqcvPhNV8p1AXPZ3J/ycWzmTf0QHbrxVU5AqGum08UBx2kzmAZGWKHqD9SvkmsrXVS31y
	 LIez2o0gTE+mVQaHwvUpbsnc4HiobxUu/mIDFKsBR7LUxNNLzbXOfuGsjgQrw09zbVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798576592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N+DDkFSNqunWNYPMc/t172bULQkRnjUnGe4K07PeFas=;
	b=NniVyRPZHxQ0dKR5vNGRWdxeuChVZyHbQP4LjEvgzKIcl5ZNdhgUnz6kPn3fqA3QeHvs
	 yosfaCDuLk+tACs1AszZKGD69pXqLHrvLS65EvWsOTy7F7AeM4jxlEwOWgXuxA5WyWnnC
	 vE3nJaU2t8ywTnoAZiBTOMH+0Lt0r8FyGX9cvZu+rbjgSdYXfQ8X6xVVSVWNFvMViG68D
	 EQIBwMFv3SUnAewRjU0Ju7oUlPDPajG0oUfVEsjyPCYLJvMjGHUqE4KaGm3w+EdBOQ2Kz
	 xS5jXnAnUcKpACtwglafWqYUXCXHAizCvTU/J0UtWaAj1xKLrVLXPDG518OWEJ352xA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A3F71F000E4;
	Tue, 29 Dec 2026 20:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576592;
	bh=N+DDkFSNqunWNYPMc/t172bULQkRnjUnGe4K07PeFas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e+8yCa6GQmTc2bQFBEbMIAJ2p+WIIDFC69QBfynOvaEHl11FkNRScFHQ2AIRhJFFy
	 BnXUIVoZ9ZYd+8wRgMzCIvrCuSxiNAavIx3pcKMEaFkmrVBfoxKnrkMmj1VcheEjJw
	 AZgnEGrL7WgBStuER6Jvs3FFwTCKR8SM96CeqJaD5yy70d7G05y7tKfhBD5AvOiXpO
	 +1Py9CVmSjpQEXedGyBZM66tjnvYpRG1XT0QQKGi+57VKhdQOoL+bY0kFw8B6k15v0
	 l92qgFwE1t2D0HnYVPk5MffAn/QxyjHV2XudXHJh/pCZKHlhnvQ8VhbDegoHt8Z4AK
	 wKUaiFAZfskCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95776588C6;
	Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
From: "David R. Hedges via B4 Relay" <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:36:31 -0600
Subject: [PATCH v2 6/6] drm/nouveau/dp: restart an active link when the
 sink reasserts HPD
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
Message-Id: <20261229-nouveau-dp-relink-v2-6-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576588; l=8816;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=Se6ay7nPspO316WjIn+AtGlwkHTS+M4fNwSqIvDDjH0=;
 b=c0ZC7x4VYtAxKdBWwBloRR2Wp+Iwg0q//pI6Z9+5H6GaDbSqHSoL6X9HzbHngHOYRoYUutxrw
 e6rbeStJVC1AXLJfs4quOd0W4Zzf+t1rPnEKmj4c28FiHA/I1YTWHic
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Reply-To: linuxdev844@thelittleman.net
Content-Transfer-Encoding: 7bit

From: "David R. Hedges" <linuxdev844@thelittleman.net>

When a DP sink drops HPD for longer than an IRQ_HPD pulse, it may have
reset its end of the link.  nouveau handles the unplug and plug by
re-running connector detection and sending hotplug events, but if the
same display comes back, userspace sees nothing that needs a modeset
and leaves the CRTC as it was.  Nothing trains the link again, and the
sink is left without a picture.

That's what happens with an IGM L28TN4K on a GA102 (GSP-RM 570.144)
after waking it from DPMS off.  If the link is trained before the
monitor has finished waking up, training succeeds at 4 x HBR2, but
about two seconds later the monitor raises IRQ_HPD and shows "No input
signal", and two seconds after that it drops HPD briefly and reasserts
it.  The link status read on the IRQ_HPD is 77 77 01 03 (DPCD
0x202-0x205: all lanes locked, interlane-aligned, sink in sync), and
DP_SET_POWER still reads D0 once HPD is back, so there's nothing to
check that would show the problem.  Whenever the IRQ_HPD came before
link training instead, the picture came up normally.  The same happens
after replugging the cable and after resuming from S3, and the screen
stays dark until the cable is replugged, often several times.

When a plug or unplug event leaves a DP connector connected while it
still drives an active CRTC, restart the link with a modeset, using
the restart added for lost links on GSP-RM, on any GPU.  NVIDIA's own
DisplayPort library does the equivalent:
ConnectorImpl::notifyLongPulseInternal() calls assessLink(), which
retrains the link, for an SST sink that's still connected.  i915, by
contrast, only retrains on hotplug if the link status says the link is
bad.  With this applied, the monitor above comes back four to five
seconds after being woken, replugged or resumed.  On resume,
nouveau_display_hpd_resume() schedules the HPD worker without any
events, so this doesn't add a restart to the resume modeset.

Switched on with its power button, which it reports only as a plug
event, the same monitor first advertises DPCD 1.1 and HBR, which can't
carry the 3840x2160@60 mode its CRTC still has.  The restart then fails
atomic check, link-status is set to BAD, and userspace, which gets a
hotplug event, picks a mode that fits.  About a second later the
monitor drops and reasserts HPD with its full capabilities, and
userspace goes back to 3840x2160@60.

Only restart a link that the connector's DP encoder is driving, to a
sink that is still detected as DP.  On a DP++ connector, a sink behind
a passive HDMI or DVI adapter is driven through the TMDS encoder, and
when one kind of sink replaces the other, the CRTC's state still routes
it through the old encoder: drm_atomic_helper_reset_crtc() doesn't
update connector routing.  Both are left to userspace and the hotplug
event.

A sink that dropped HPD every time its link was trained would have the
link restarted for ever, so stop after five restarts that each came
within ten seconds of the one before, until ten seconds have passed
without one.  If userspace has already responded to a hotplug event
with a modeset of its own by the time the HPD worker runs, the link is
restarted a second time, which costs another brief blank but is
otherwise harmless.

Closes: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_connector.h |  5 ++
 drivers/gpu/drm/nouveau/nouveau_display.c   | 78 +++++++++++++++++++++++------
 2 files changed, 67 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.h b/drivers/gpu/drm/nouveau/nouveau_connector.h
index 74ed76a40555..d76d96fc4543 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.h
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.h
@@ -135,6 +135,11 @@ struct nouveau_connector {
 	struct nvif_event irq;
 	struct work_struct irq_work;
 	struct work_struct link_bad_work;
+	/* Recent link restarts, see nouveau_display_relink() */
+	struct {
+		unsigned long last;
+		unsigned int count;
+	} relink;
 
 	struct drm_dp_aux aux;
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index ae4f1dfe6380..0b99c8b4de19 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -418,16 +418,44 @@ nouveau_display_hpd_resume(struct nouveau_drm *drm)
 	schedule_work(&drm->hpd_work);
 }
 
+/* A sink that responds to link training by dropping HPD would otherwise have
+ * its link restarted for ever.  Stop after a few restarts that each came soon
+ * after the one before, until things have been quiet for a while.
+ */
+#define NOUVEAU_RELINK_MAX	5
+#define NOUVEAU_RELINK_QUIET	(10 * HZ)
+
+static bool
+nouveau_display_relink_allowed(struct drm_connector *connector)
+{
+	struct nouveau_connector *nv_connector = nouveau_connector(connector);
+	unsigned long now = jiffies;
+
+	if (time_after(now, nv_connector->relink.last + NOUVEAU_RELINK_QUIET))
+		nv_connector->relink.count = 0;
+	nv_connector->relink.last = now;
+
+	if (nv_connector->relink.count++ < NOUVEAU_RELINK_MAX)
+		return true;
+
+	if (nv_connector->relink.count == NOUVEAU_RELINK_MAX + 1)
+		NV_WARN(nouveau_drm(connector->dev),
+			"%s: link restarted %d times in quick succession, giving up\n",
+			connector->name, NOUVEAU_RELINK_MAX);
+	return false;
+}
+
 /* Restart the pipe driving @connector with a full modeset, so that its link is
  * trained again along with everything else.
  */
 static void
 nouveau_display_relink(struct drm_connector *connector)
 {
+	struct nouveau_connector *nv_connector = nouveau_connector(connector);
 	struct drm_device *dev = connector->dev;
 	struct drm_modeset_acquire_ctx ctx;
 	struct drm_crtc *crtc;
-	bool link_bad = false;
+	bool counted = false, link_bad = false;
 	int ret;
 
 	drm_modeset_acquire_init(&ctx, 0);
@@ -436,28 +464,37 @@ nouveau_display_relink(struct drm_connector *connector)
 	if (ret)
 		goto out;
 
+	/* Only restart a link that the connector's DP encoder is driving. */
 	crtc = connector->state->crtc;
-	if (!crtc)
+	if (!crtc ||
+	    connector->state->best_encoder != to_drm_encoder(nv_connector->dp_encoder))
 		goto out;
 
 	ret = drm_modeset_lock(&crtc->mutex, &ctx);
 	if (ret)
 		goto out;
 
-	if (crtc->state->active) {
-		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] restarting link\n",
-			    connector->base.id, connector->name);
-		ret = drm_atomic_helper_reset_crtc(crtc, &ctx);
+	if (!crtc->state->active)
+		goto out;
 
-		/* The sink may now advertise less than the mode needs.  Mark
-		 * the link bad while holding the connection mutex, as
-		 * drm_connector_set_link_status_property() would, so that it's
-		 * done before any hotplug event goes out.
-		 */
-		if (ret == -EINVAL) {
-			connector->state->link_status = DRM_LINK_STATUS_BAD;
-			link_bad = true;
-		}
+	if (!counted) {
+		if (!nouveau_display_relink_allowed(connector))
+			goto out;
+		counted = true;
+	}
+
+	drm_dbg_kms(dev, "[CONNECTOR:%d:%s] restarting link\n",
+		    connector->base.id, connector->name);
+	ret = drm_atomic_helper_reset_crtc(crtc, &ctx);
+
+	/* The sink may now advertise less than the mode needs.  Mark the link
+	 * bad while holding the connection mutex, as
+	 * drm_connector_set_link_status_property() would, so that it's done
+	 * before any hotplug event goes out.
+	 */
+	if (ret == -EINVAL) {
+		connector->state->link_status = DRM_LINK_STATUS_BAD;
+		link_bad = true;
 	}
 out:
 	if (ret == -EDEADLK) {
@@ -523,6 +560,14 @@ nouveau_display_hpd_work(struct work_struct *work)
 			    !!(bits & NVIF_CONN_EVENT_V0_UNPLUG),
 			    !!(bits & NVIF_CONN_EVENT_V0_IRQ));
 
+		/* If a DP sink dropped HPD while we were driving it, it may have
+		 * reset its end of the link whatever its link status says, and
+		 * userspace won't modeset again if nothing else has changed.
+		 */
+		if (nv_connector->dp_encoder &&
+		    (bits & (NVIF_CONN_EVENT_V0_PLUG | NVIF_CONN_EVENT_V0_UNPLUG)))
+			modeset = true;
+
 		/* A plug or unplug event pending alongside the IRQ, such as a
 		 * sink count change reported by nouveau_dp_irq(), still needs
 		 * connector detection.
@@ -534,7 +579,8 @@ nouveau_display_hpd_work(struct work_struct *work)
 		}
 
 		connector->status = drm_helper_probe_detect(connector, NULL, false);
-		if (modeset && connector->status == connector_status_connected)
+		if (modeset && connector->status == connector_status_connected &&
+		    nv_connector->detected_encoder == nv_connector->dp_encoder)
 			relink |= drm_connector_mask(connector);
 
 		if (old_epoch_counter == connector->epoch_counter)

-- 
2.55.0


