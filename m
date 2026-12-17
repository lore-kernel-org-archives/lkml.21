Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545749;
	b=Ip6boioJKNqQ/0fi4f3IQ2+5c1k1ucjF1ymHoUAJO0mQ7fM/BPRmYN0S0BkEhnr9ZgCh
	 hIHR4jRAKDrn00fCQbky6xfvZuCFRIuAumD6P2oAJdDf8g6WAhfZlRnSrBwl98F5PC3GM
	 f8YtrgNsaZ24eow/DBJu6hh2KuyvAX/vFcbBF02G6uqXIi6xatem0+AUl63kdoP/IkrEb
	 htdtAtZq2fkaZnCvqpCqGM1VeUw/yxuEmGX2kCbg2a2NZaWSwGNovA56c4vunpBPQMCn4
	 le18NFtyz7WA7e7IjJp4y9D7p0KBoVSsYDzlz4+1TfVk7kcMQ5+mhxouibwNLE7tdsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
	b=o0ZKnfGxtICokAqNva06XqxjaxvnSiwgcX07Z/XfggnA3ndwzZJYSNVhf637iup32UV2
	 MJcjqmHVxmHbllBRfauKbWur5hONASnU52rxcWTDNqlwiBRhdBnqWO2MtemxK8bqVBiEq
	 diubp5G3JGDEPfcHFzo/063yC/yPToJWOjgFLkgor1C9ZMGhpm0//et28C5Go/SisvkOK
	 cpUm7vIv3th4HZV2fg+uABsNuRV3fI95FfzfxuH/WeAY38zxeHujiTWHFYQzgBPbdZZ1O
	 6woVyaBgt53BaHr6tPUzWWnlFPuBaoGN1Q9Teu2qzUwKFlvzB0aC4R5e93uWPpsIheg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttc39x1s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E417606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E417606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttc39x1s
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1248027a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:15:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545749; cv=none;
        d=google.com; s=arc-20260327;
        b=e6zwURstxTt/Uvg3F+tTcnFt3AEP1sm1qi3pamEeMnZKF8FBxd0syGiSIJPOm1Mu02
         GAokDdpd9a2iUWCQf+s8W93NDGYG3Ak2LqXlMXcDlrGHFDb1biSN6MaT1oWgtFXWoSG/
         P+v3fnyDI4N+fvv3S6MOZUVUd8oGnDmNJwHNlogR5v0MrNvl1iknl8Q0PUZIAjensWNi
         VTSRlR975IgMfP79Q9Vv8ThDZTekTSVrUIvD4PjJz/TEIzYoreT3gOkNZlrOb4kvG3KA
         dxZUGcfseu0awNggGYnMIAI9T0ndSSA2v7JFJ52r1JVZnYP4UUT2a79rjm+AAHh2aK4O
         svSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
        fh=1oFzRDF6fGGtniJtIgVem0V8yhC4k6UvDdrdzDrHK2M=;
        b=Wxxt/4rCREsynMvaYFqPw+W1wm2mOi8THnCCgO644cRKrgaUQoOWP6R2MVdCk+tfpE
         tLd8NkPWvfe3BYn42DyKcI/7zWg2vtu6rD7YbqCTWhc0pVC/AdAYciAzpoJcuZW16kM/
         htcaR9ZrNx5KzVP+jRpup79jvsMI6OX2a4NjODsgG2xEQG02jUR5dcTnzvEjdlW/X9Fj
         SJqTXMPYEs7h9rsOT6/ShWrHRnWaSFZNE+K4XlUNrPP2m0lY8/WjzsJJ/1J6+fQtsupr
         jZd6F48KMMjkq7PfmRo/eWiPpmCuHKFu5Zp3jlGxwgoAA0jhDnMGwOcbVRJZ2KZ/Ohtu
         Veyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545749; x=1798150549; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
        b=ttc39x1sabzasKeqV08ELb8XntTOUgk+yE5lsVv4sWbMQuu243kBorUsPFoXkrfssn
         T5htrTn6wNv4nbpALhWyS6XeiQ9oNjOGOSEKLJfO2SpK5Bsb/CM7fP0UNW5C6swveYtH
         +kGGEFl48OvdOfP0Teuvd7rq16PK+RsVJTQok+mpYKTpgnI/2DWC8JjcWIGieP/gmk2y
         N8tdifn4cAmK4Axw+Mqi6xpr5qNydt7gkz3Xl8i0yox/atBlAZu0OBBHarPsFFgHM5lQ
         Pc/hRKEfbM+Ypa2gABX43uL5SiV4KEznqZsgfUxoRCctA+RlDecKeAx8HKzf4hRqdayV
         /Bgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545749; x=1798150549;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
        b=Pf0OV3bunE4j/TrBOFt3iLa+7c6uD/wtsp4AbeRIuYkTmcHW2Z3qUiUP2xOlHX65BO
         1BF0Wx1o2HdBHnE9Q0J51A3fvqd2c0rK2FShiyxGqcVg53pwFlA9Remm3SrNzHRs1d8v
         XOtR6lAgrFAdmpcjWizBrY1Yg9zc/N07OMnFZ1toywjBgWGiyBOKHdHkbwZUOYmpCdFf
         VNPvVI13DhFUv14Y02AXS7EHToO7+RpvrrGEt4NlqrVagOv4ntWlRMZMyilNTCAbA9DU
         fIW8pYqvrHfDLM6U70R9KcXhNGgJ7nCtQAs0d47qp+XxJ92OUgsrtqB5Z3Rry/WMqONR
         sfzA==
X-Forwarded-Encrypted: i=1; AL+hErHkuIrb1ocOwyi9AWQEGBadrGlGS9RbcPF4UnLceTZG7jItKT/SB/BlztAbUpmVHUufp95YTICtixy5wPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA3HsYsfVktuY3r9h3aQacfJHcfo+rNeslVPp8dbhFFq1DyXEa
	TrzrRKOfNHOUKqo62zxpwp4EupWkPEd15K8HMbh+dYYj4HSX/MX4aTa/ZulMVGD4BKYItbUX6RQ
	chDOi0euohhRXDfshRZ4GSk0TwYqtZ2o=
X-Gm-Gg: AZFdTZfTMF4sYtxKkOcgW6j+hdlPrs6XBtX5BkhEzTCVApTxXyrn8djSY4v/KR/9SUQ
	C8zJDNX5HJTAvQB1gCJNOv3m9ianJnmE+x294uD24P7a2+XFeWSGavGr+ftm0yo1+eiEhvEj3VE
	/4ap+zKa83Cgv3gBIjaZBkpIJJKlgmgyf5IZE8vDBNv+Nie8fdH5bvBcIXGVqxrYgRevdsgw2Ux
	xdokhIMO7DpdS1AY7wHqvNO3mp46gVuEapFk3v6usmE/UN6yBXDcokIflJEtLXL9P07QFG4AQUe
	gFCg4luILDixrI8m06MRGNlxCXcS/YCLvBPMD3xUMPwEGLoh3PlUkvsIeSM1l39KyRN7C+Z0jfx
	XGkanma/dn2QLfAmGsZAA31lbRte0vIP2XFLEOx8s0OmwDqvWAP0bf3oc73s=
X-Received: by 2002:a17:90b:53cb:b0:3b8:b73b:732e with SMTP id
 98e67ed59e1d1-3b96fff27f0mr2914495a91.51.1797545748610; Thu, 17 Dec 2026
 14:15:48 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 16:15:47 -0600
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:15:47 -0600
X-Gm-Features: Aa3M54qgCKZR1DBPrMXnFSfOxRQ4zHrhceW861MYcGGdcrQ0zzB-mRgnmisbBn8
Message-ID: <CAJ5MVFLG8qNmLMHoRfc3bpmnDLK8cpmhgOwSoOxNSQcKYUTrWQ@mail.gmail.com>
Subject: [PATCH] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120 Hz pixel clock
To: Jianhua Lu <lujianhua000@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Content-Type: text/plain; charset="UTF-8"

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

Fixes: de8ac5696ebc ("drm/panel: nt36523: Set 120Hz fps for
xiaomi,elish panels")
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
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
+		.clock = DIV_ROUND_UP((1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168)
* 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 60,
 		.hsync_end = 1600 + 60 + 8,
@@ -903,7 +904,7 @@ static const struct drm_display_mode elish_boe_modes[] = {

 static const struct drm_display_mode elish_csot_modes[] = {
 	{
-		.clock = (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 200 + 40 + 52) * (2560 + 26 + 4 +
168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 200,
 		.hsync_end = 1600 + 200 + 40,
-- 
2.56.1
