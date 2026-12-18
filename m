Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589281;
	b=o8rrbml3BAAhWItmPYXEPmAqisXEMQLyZZXEeDiqBfVbMP+f+KghB32rn4TUv3rEvB9O
	 nxrOHoQ2q0htZy8a733vU6watxtdWJxSs3o4XpDuNLEXXBWgW5YuAw9byVYX924BUktsU
	 hV6ierAaHONTFwR+ynYQ/hkJMqd8iZDXlRv8waJ5whYq9zIo81atUJV37vvR2FmnJQ58L
	 H8et+WxO/cSEvOmfeV+9qIElCljJdBEUikel6bxMANjtgZQHUaJBnSd8Oezjx0aW3JrTz
	 zdqH5qdvcL6XQmpGuPgXvIR+jjENSsKfY5pNc9NIQTh/u06g7HJu7inE28M88P4rgoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589281;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=sWxr6VoUyhVkLQOLOW4PUqDwPj+HSi9aZrkZFBg8lu0=;
	b=Uksr1CxIdI7wpPHv4IEIT5bNt3CT5netc4MSkeKeALbU0Y+JpcwI/AUohw3vCuP6Cyki
	 7lSF2MWZ+8tk5TSHKO+uVaSY3R3oelhyY2UXtqJRNnr+qF3/kQGNddzWusg46HVU/yTBm
	 EdEe8bFjl6Bs+1+y6m/hIQDWS+AZF6/2VX4MU77JG9lL+sIyuS+nBiUKQHAwq6N+O0zXH
	 pwe8kOlhbTxqQFs0c3pA6385xFC4uPWRySc/ouJw0K36gydIgcibpmew/jJcNjjslP+tk
	 NpvmYZB+tON1z/3i16Q6zSesD/Thre2Px/u+8u29V9UHvIcECLQuUSCtzWxTkUXi2rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij+8LKL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A102D606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij+8LKL0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589281;
	b=2zwdflDB3OVFj6xt8iuUgTjkMw106Uwr4hqOTKHe7FfzQOv561DzwgL3GL1G+pV16Iea
	 76i0cJfFhNVIPCupeXy0/tij+CPpuLy3z4a9p6KK+FFSCDcR/Y+AgZpOqt+74ktkyw3LG
	 8Us2QLLx65t8dX+9GrcJFe97EgJFMDov+c/Y3Qjf6NvgB1Muh1GmxavuCq6NyyhU1DXD/
	 UT+kbLSWflRK5Z7SRfOIolLP6ahsVjfR/UR3N7x24uiBWCUEtKujfISjGjxMgcfXTNfhC
	 ThU1Qd7y8iZ4GhRK02S2x4BBq7IPQ6d3GCSpn3q3Vh3kmnpE8bxwEmkeFA1esLrGYRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589281;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=sWxr6VoUyhVkLQOLOW4PUqDwPj+HSi9aZrkZFBg8lu0=;
	b=DuYI+cNSeR5RXUVAGVlgDrqAIo5glBSJvbThH1p7jg4klaG8VmFI2TC53aCg0wlh+4Lt
	 5pFg1pgy+SfZGz+Yc71MlysgIUqkofZYb32rAKUBsxRU0wHN5+Np1CYcravNW0QcX0Fql
	 4uCShtN3ROBqNvL0vx8X+h27VwHpps61ZE4c5hULxFdGTSPDliauaSRZ7paU6ERAHCWNw
	 U8dI3q8q7HA8B2vo2MePM13jynqHEgL0LCqAVRN8cahgUBY91PLZC0MMi0PP674uDPECx
	 gTUroGvoDJB6Hgx+GymIdhZM9AtnuIyo6trkU6IHddmHmlgjulhbHqt/tPoTGFgZdwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00FF91F000DC;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589281;
	bh=sWxr6VoUyhVkLQOLOW4PUqDwPj+HSi9aZrkZFBg8lu0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=ij+8LKL0uyEnW8SqO6l6tBOmwa3ViOeYV71o3d7Mxc/55swUmzbkb/i3RrhTQUNd6
	 GhX37lcz3FHMISYDafIWyrVsh12vN/1/jv2GKgYsiaZ3xgTW+lWRj9fKRPFGRFxZLj
	 V7wflSXSoe5PovHX9syqTE1fajTBJLBNORvLU8GKr7mopChmOJ1cNCHgDxECjZ/RwI
	 kVt9bauB8rKyJAGB6yPMSUX4Bxrn1hBZmK9ryreU9cq2OHoHd/QS2iUGGOZIV/WKZQ
	 8aZjYhbnVeMr6mKPV/ta6UqXFSo+jN0ksw5wCLdr+tW5eYex5w8Z95YAigycpAD+Jm
	 iQiOZGBInt+rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80E62551FE;
	Fri, 18 Dec 2026 10:21:20 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120 Hz
 pixel clock
Date: Fri, 18 Dec 2026 18:21:20 +0800
Message-Id: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589280; l=2673;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=n7nz+MITQhOoCYYdd3ODLx4ZxmlDUTN9WXe+d/PpAsU=;
 b=s7eLoVYViWSpxwX6LEqTehV6vo8g53r3EJzMPiGbKgEOAt1NME4JcpWU+j7yltDoWLuEBO4jv
 jX4GVVd+ZBxDFJ/Z4Dv0qfUY5naJ80pUO14A428EVue+nEou1BgsofA
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

The 120 Hz modes for the Xiaomi Mi Pad 5 Pro (xiaomi,elish) BOE and CSOT
panels compute the pixel clock with integer division:

  (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000
  (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000

Truncation drops the fractional pixel clock and yields ~119.9999 Hz.
Mutter then reports 119999 mHz over wl_output and Waydroid's
hwcomposer truncates that further to 119 Hz (8403361 ns), causing
periodic frame drops against the real 120 Hz panel.

Use DIV_ROUND_UP() so both modes report 120000 mHz (120.000 Hz).  The
rounding adds less than 1 kHz to the pixel clock, which is within the
panel timing tolerances and keeps both modes at 120.000 Hz.

Fixes: de8ac5696ebc ("drm/panel: nt36523: Set 120Hz fps for xiaomi,elish panels")
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v2:
- Rebased onto drm-misc-next at <9d3951739d71e676a1be144df83b6e3fcb6ef78a>;
  the panel driver file is identical to the previous torvalds/linux base.
- Resent as a clean plain-text patch without mail-client line wrapping;
  no functional changes from v1.
- v1: https://lore.kernel.org/r/CAJ5MVFLG8qNmLMHoRfc3bpmnDLK8cpmhgOwSoOxNSQcKYUTrWQ@mail.gmail.com/

 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 34b9123..6937a2a 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -8,6 +8,7 @@
 #include <linux/backlight.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
@@ -889,7 +890,7 @@ static int j606f_boe_init_sequence(struct panel_info *pinfo)
 
 static const struct drm_display_mode elish_boe_modes[] = {
 	{
-		.clock = (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 60,
 		.hsync_end = 1600 + 60 + 8,
@@ -903,7 +904,7 @@ static const struct drm_display_mode elish_boe_modes[] = {
 
 static const struct drm_display_mode elish_csot_modes[] = {
 	{
-		.clock = (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 200,
 		.hsync_end = 1600 + 200 + 40,

base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
-- 
2.56.1



