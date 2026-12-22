Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932386;
	b=2ZBTK8gjXngnvmczokOKaL3Elo+r8PDQ3/8yLbwXJ5nzOW5ndG15nd0TZs0caZCX1Nsu
	 EpPy/54cFG6gH/cEXkhrwfXE9iCe/slh+04EunTCtcSfc5NkUKhctGXQhxF5O7DeIHnpX
	 q34GozY8Y/BuOJ8yA99TyEFSkoeUc1DJeVxNDnLcBMfOinmM+Q42l7Y1g8jXQ7S/Ct42B
	 XQKgVBWckixU78VGQmSNyHDkHnx2xGrEJFmA/GDYJUT+9vESvdmOvlv4m1BPjy74zYqDP
	 OW4hShjiGrSrDlCQRIIO4uT3xQaG0z/qdTCEeYtkTmJqLIj7A6s5za38oC9FFvxWMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932386;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yqruFSSoC7e8cm1mKiHBVYDrdZQkq3Q6daOJ2q9IwmY=;
	b=frJXA4GkS6tl4QezAxT3J3jaoDg8N97giiq9R6FybkP02OvGcnoDPiFdObteySbrSwNn
	 kL/v6gqbqFqf5ENM9qd8eUjcLrSaJX7RtBUq0ulyASHhyywtI9vag9O+xtVbQGbqgK9D4
	 VoM/1d+dXDxfXsrmdxn1ON3K9m1ofKCtiedsa6XIqNAsVyuEru/ikNtODT5JT1u9odQUQ
	 u36W+N/e5pmVycl/fN5dxe/ExsnNCQ8iz5gCzDXR43gst2ohhzq65nAxb26Gw2zbpxL5i
	 r1m9XNA4ybQfdpGlWxnlCodgXvaEzJvc/P8e9tF7UxrX/84v8ptYKSRx82BmDBP6gHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=drSyOHfD;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8877D606A31A;
	Tue, 22 Dec 2026 09:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8877D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=drSyOHfD
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 33487981;
	Tue, 22 Dec 2026 10:36:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797932209;
	bh=qlVGUncMm8+MXOZb274DdRB83nhHR3+1doxCvqGr0iQ=;
	h=From:Date:Subject:To:Cc:From;
	b=drSyOHfDJgPkfC0Hxs8oAPTAVRJzBhXD1q2DF+grwDDP0sDx9X5v1kfYIxCn2aGwg
	 gGPc7a8yIy0dsGajzjPWX1eugqaL8sJqYQK1YDL4ZDkw7infJbNw1TCPrcG5Y2yfub
	 0cOrWtPJrPUUwmk/qbHRj7GjxipEnuvrWRoSS8d8=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 11:39:19 +0200
Subject: [PATCH] drm/rcar-du: dsi: Support MIPI_DSI_MODE_NO_EOT_PACKET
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-rcar-dsi-eot-v1-1-9fc83a0133d8@ideasonboard.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AQAxA0atI15qYSZjEVcSCKmqBtIhE3N1g+
 Rb/X2CswgZlcoHyISbLHOHSBGhs5oFRumjwmS+cdwGVGsXOBHnZkCjvA1HWFhwgJqtyL+e3q+r
 ftrcT0/Y+4L4ftrAZxHAAAAA=
X-Change-ID: 20261217-rcar-dsi-eot-cc5f7cc0b6e7
To: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, 
 Tomi Valkeinen <tomi.valkeinen+renesas@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=qlVGUncMm8+MXOZb274DdRB83nhHR3+1doxCvqGr0iQ=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKkVZQ0ILQQRMnooqETsQu7XLYIb1x2I3JCjSK
 FMNX/hZmXKJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaypFWQAKCRD6PaqMvJYe
 9TUED/9n3Rbz4so0n6H9k3fQY/ROakv3EuyaGos48s62p1EgzG1fdMdWrpNmnQB/s9L7O7ELFaL
 wboNfaPhXfDs+mWePambM50YSg0weJN8JSBTBRQDZE2E6jVhYBs9irJKYSTOoYB9OCrljslpxKH
 brQ5h4UkJhhxqbxHG+9btQ/MjTUwk65TGzURLZnOMRcqnCPOXBulKGUowOUH/2pL77JxaHu+G5r
 3c+l6j8s3u64lnHGTSZ+NRqNf1M+VLYHtfDVW2wjuAC3XXVoyQ7grDmsU3cCLZ6ulsTAfn4AcuA
 B7D4U6NTERm600p2AR6bOfeJnwXWn9010/6r3qfq2axA/cISbpmn0I8X68G+pbY1tCx/sL98Eza
 g4LGnPnND+mZxLaU2ocKCkr048BqLY1rLqi+7z7XAFCR2HemkNlZ3Ba7du6S26RzpP5rBomP/kw
 Hg6ttnOgfc0T1MJHSsLY5RAQ4J99eYloIo0jNLIM/CKuP9Nwp3TwQPYfVy2Yoeg9WsKcCiVmLdL
 78B5nkfBwhnZhL4miR5OYtiFZ++ndksqrqhJyJFqkW0UeuEEI8Wv3Us7n0ElKIm1ijgynAFCxEn
 coUaGp/7mUkt5nKVJv20kEb+iXp7ElgfzxLs+LA3CIeYokJr7eRY9pYlArmhJpqHVzmHc2mG7DA
 cUIgIJmzT6JuTUw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

The driver currently ignores the MIPI_DSI_MODE_NO_EOT_PACKET flag, and
always sends EoTp. The hardware supports disabling EoTp, so add support
to handle the flag.

This helps supporting certain DSI peripherals which do not like EoTp
(e.g. lontium-lt8912b).

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi.c      | 5 +++++
 drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi_regs.h | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi.c b/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi.c
index 02a4bd791745..fc7c6ae24f80 100644
--- a/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi.c
+++ b/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi.c
@@ -616,6 +616,11 @@ static int rcar_mipi_dsi_startup(struct rcar_mipi_dsi *dsi,
 	rcar_mipi_dsi_clr(dsi, TXSETR, TXSETR_LANECNT_MASK);
 	rcar_mipi_dsi_set(dsi, TXSETR, dsi->lanes - 1);
 
+	if (dsi->mode_flags & MIPI_DSI_MODE_NO_EOT_PACKET)
+		rcar_mipi_dsi_clr(dsi, TXSETR, TXSETR_EOTPEN);
+	else
+		rcar_mipi_dsi_set(dsi, TXSETR, TXSETR_EOTPEN);
+
 	ppisetr = ((BIT(dsi->lanes) - 1) & PPISETR_DLEN_MASK) | PPISETR_CLEN;
 	rcar_mipi_dsi_write(dsi, PPISETR, ppisetr);
 
diff --git a/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi_regs.h b/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi_regs.h
index b6fb58c2f9f6..013dd8c399ee 100644
--- a/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi_regs.h
+++ b/drivers/gpu/drm/renesas/rcar-du/rcar_mipi_dsi_regs.h
@@ -13,6 +13,7 @@
 #define LINKSR_HSBUSY			BIT_U32(0)
 
 #define TXSETR				0x100
+#define TXSETR_EOTPEN			BIT_U32(12)
 #define TXSETR_LANECNT_MASK		GENMASK_U32(1, 0)
 
 /*

---
base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
change-id: 20261217-rcar-dsi-eot-cc5f7cc0b6e7

Best regards,
--  
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

