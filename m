Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679538;
	b=Fir1QT4B3CkozltfuRcNgwuD/WGi//UjOrmoppXtmtjYM+Z0g6nKy6rXZcebBZQv/N4z
	 XZRncbBxFH3gBPxR7rZH7lp4CZWPaq4l83NxYCPZLUXL+jwPLBIL1h156fdxJEx6GQ+Ek
	 TNdlJ3/RbDmfyhrhcmDabBjF2RIEskIdn+zRfxjIfo+9PH+B22Ozmn8h8f6bg6aSMyu6i
	 yjlu36ZyjGfe4WsIpjJDQtEDDdZfckT3L2gc2nUiaWzQQcm8DKt1urfIAPxJIBK5+Qy4J
	 0IjhXoFwswmNVo9qQcRxAHP3u3rX83uT7HRJkozcv1rA5yh9Ol8be45dOmn48acoXFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679538;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=FWJf1wiRaJ/Wk9QN/T5vZpV9sLbF1aFErm+bh5GKD3c=;
	b=Pp3Q/vEA4hq9ItCI8OJHMkEvumIu1lTLHALD2T6WCOhe76gt7FWiBawr9JgoTi72bHBM
	 ThPCMqDIX+pHMEq67aovAR4EEmScg+MCKT/MQ8luH6J0l1g8PJUCj4g9xPC1oWoE6ZQBR
	 pRxGH2T1VRw0HU+gwp3Npp3hcWtChqdzmdlIYZWFeoiOZqKlZAoU+JWwvkI+bKqntS31q
	 lAy7JTl84NUfliFBmGnXsNOd3mfHFsaEUR5fttkFAX11kOW/RZpFarV1YhN1wn/mw8XbC
	 3aDKk8MjhxgAUvxaShOBfYlkKo/6q50W6vZ2ZrbvlEJMuyHELPV8+FjZQtMFOnsLp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timsurber.de;
	spf=pass smtp.mailfrom=timsurber.de;
	dkim=pass header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=hxBkdiBC;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7798606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7798606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=timsurber.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timsurber.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=hxBkdiBC
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jjwTL01gWzMlmk;
	Mon, 07 Dec 2026 22:38:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796679526;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FWJf1wiRaJ/Wk9QN/T5vZpV9sLbF1aFErm+bh5GKD3c=;
	b=hxBkdiBCx1Ied9zvVvczBV4KDjyezO0IQmwBfptygr+g7P04XaNVahhyuKHp1M7csPEjWf
	X4XLap5zeT4Iuel8mfEAn3oTioJzeSgXrXY9QBag0ENnkzxLGopPHaZKwRB0xfYwxBD7q0
	bkjrvfGJrOK2vaQKJh795cejZXK79SQ0IqzcQrdQ5S6ei8WroYWi02CRdDw5EqqL1vP0m1
	XtotpG3CuytbD+V+Op5Qc6ws14yRadDaEe7uYUbIW6k8i4C9REGsKoTRe8CRJRez5oKcc/
	7dCYATYRlWiI3BkFi5apdYkrZa8Vhk/opAoOMJYEHRGNstwXmPDIJvu9zaGXRA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Tim Surber <me@timsurber.de>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>,
	Andy Yan <andy.yan@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Daniel Stone <daniel@fooishbar.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@collabora.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
Date: Mon,  7 Dec 2026 22:38:20 +0100
Message-ID: <20261207213828.842285-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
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
X-Rspamd-Queue-Id: 4jjwTL01gWzMlmk

Asserting the AXI reset in vop2_disable(), while the IOMMU is still
attached, can hang RK3588 hard when buffers are mapped into or unmapped
from the VOP's IOMMU domain at the same time, e.g. when a KMS client
exits and fbcon takes the display back.

Assert the reset after the IOMMU is detached instead. Mapping and
unmapping buffers then no longer goes through the VOP's IOMMU, so it
cannot race with the reset.

Fixes: 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")
Suggested-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Signed-off-by: Tim Surber <me@timsurber.de>
---
Changes in v3:
- Add Suggested-by: Chaoyi Chen (Cristian Ciocaltea)
- Collect Reviewed-by and Tested-by from Cristian Ciocaltea
- Rebase on current drm-misc-next
- Link to v2: https://lore.kernel.org/linux-rockchip/20261202200037.309413-1-me@timsurber.de/

Changes in v2:
- Keep the reset in vop2_disable(), after the IOMMU is detached, instead
  of moving it to vop2_enable() (Chaoyi Chen)
- Link to v1: https://lore.kernel.org/linux-rockchip/20261125204511.2867433-1-me@timsurber.de/

Reproducer, as root on RK3588 with a display on HDMI and fbcon on it:

  python3 - <<'EOF' &
  import fcntl, os, struct
  fd = os.open("/dev/dri/by-path/platform-display-subsystem-card", os.O_RDWR)
  try:
      fcntl.ioctl(fd, 0x641F)        # DRM_IOCTL_DROP_MASTER: leave KMS to fbcon
  except OSError:
      pass
  while True:
      b = bytearray(struct.pack("6IQ", 2160, 3840, 32, 0, 0, 0, 0))
      fcntl.ioctl(fd, 0xC02064B2, b)                         # DRM_IOCTL_MODE_CREATE_DUMB
      handle = struct.unpack("6IQ", b)[4]
      fcntl.ioctl(fd, 0xC00464B4, struct.pack("I", handle))  # DRM_IOCTL_MODE_DESTROY_DUMB
  EOF
  while :; do
  	echo 4 > /sys/class/graphics/fb0/blank; sleep 0.3
  	echo 0 > /sys/class/graphics/fb0/blank; sleep 0.7
  done

Tested on a FriendlyElec CM3588: without this patch the board hangs
within about a minute; with it, 300 blank cycles ran without a hang.

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..539181570127 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
 
 static void vop2_disable(struct vop2 *vop2)
 {
-	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
-
 	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
 
+	/* Resetting with the IOMMU still attached can hang the SoC */
+	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+
 	regcache_drop_region(vop2->map, 0, vop2_regmap_config.max_register);
 
 	vop2_core_clks_disable_unprepare(vop2);

base-commit: a4aab69428326b81bec087235b386aa7d9b7c932
-- 
2.55.0

