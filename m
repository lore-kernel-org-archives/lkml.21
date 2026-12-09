Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814245;
	b=E4zuIWOhu/Lx4t4z6PEABTD+HWccNAslQbFxChssOMUgr4RhqDEQS30O/THTyxWbnt1/
	 aRJ1wcaqzIb2Ak8ARsiA8b6Mqz1Dw2q+O/2ETQojzuWLTfi5dAYywMECI/g5veXMP/Oct
	 1/bkUhMWdEpEeMo9+oroCzRvycO6VNgUAg52jRHLNzqQdL+tjbqDTwhZbjRkdTLEaka/J
	 Qv2VZQeH/4WbzhuYQf9+R03OAusmWIxh7VbqRIaS6b8y5EOAvptUgpHML+HdPXU8WiIRO
	 deSx5CioN9QwoIix35ROGo0JyDe/Vs0+PdSY07nCdoi83ByG2OsysLuXK75kcdN/hpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814245;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=LDnRgviQ+7pDceCbkIGs2zJAF67FZwJT5j1wnlBMqIc=;
	b=2b1W5gkbtmb83mvW18unAa/UOjlZTcqhXCLNIy961E7aR/WtPmyE+iloU7jJFA2TJ1i4
	 lcVH28JFldh8orAcoszckCHXP2qKPTZ6XuMqrDypgQZvtiHS23rgID4PhNSSfm39veaIK
	 NAVvyEOOedW5gMpHdGqL5flpqJeiliyYoOnbu4k1DF1jI84r9pEjV0k6EBOgaeEtLYJmB
	 HA2QJaER7LPxHY6G1aJRNoQDvbsePjBe4T2ByMNzIT/cYL/lGQQbzHXasz1ax1InXqHXn
	 nSYjCe7wznJkWkJAUFq84jrI1gta4/3fX0GNGordTzj97jIVQTLa+71ryzeGuHqOkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ED3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ED3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbDrc-000000000MG-22ok;
	Wed, 09 Dec 2026 11:03:44 +0000
Date: Wed, 9 Dec 2026 11:03:41 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Sandy Huang <hjc@rock-chips.com>,
	Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when off
Message-ID: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Closing the HDMI PCM after the bridge has been disabled, which PipeWire
does once the sink idles after DPMS off, reaches
dw_hdmi_qp_bridge_clear_audio_infoframe() through
drm_atomic_helper_connector_hdmi_clear_audio_infoframe(). With the PHY
powered off by atomic_disable, its access to PKTSCHED_PKT_EN takes a
synchronous external abort on RK3588 and the closing task dies with
interrupts disabled.

Return early from the clear callback while tmds_char_rate is zero, the
condition the other audio callbacks already test. The helper still
drops the stored audio infoframe, so the next atomic_enable starts
without it.

Fixes: fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for dw-hdmi-qp")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
The abort was captured over netconsole on a Radxa ROCK 5B running
OpenWrt's 6.18 kernel, where dw_hdmi_qp_audio_disable() and the clear
callback are the same as in drm-misc-fixes.

Tested on the same board with the equivalent change on OpenWrt's
6.18.64: with the display in DPMS off, PipeWire held the HDMI PCM open
while every prepare failed with -ENODEV, and closing it by stopping
PipeWire went through dw_hdmi_qp_audio_disable() without an abort on
the console or netconsole. The display came back on wake.

The analysis of the netconsole capture and this patch were drafted
with an LLM coding assistant. I personally review every line of code
before submission, and test manually on the hardware, then add my SoB.
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index b268c93760877..d6d08c09df03d 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -693,6 +693,9 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
 
+	if (!hdmi->tmds_char_rate)
+		return 0;
+
 	dw_hdmi_qp_mod(hdmi, 0,
 		       PKTSCHED_ACR_TX_EN |
 		       PKTSCHED_AUDS_TX_EN |

base-commit: 502ea48d0d8fa5dd0c31dc449efb3d82deef8efe
-- 
2.56.1
