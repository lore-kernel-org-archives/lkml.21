Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738027;
	b=Q+if5/ytLS6v/sxXdd91pmhtcbxuBTmob13Q4FcUVg27fv4/ANaUoXeiOUzp9LhfAQfa
	 EvsL7VS/dAFOterIZ2DRb8Gf+R1m2qPkKd64BAs+fWdDZIowFDLqAND/BKt5oMB/I55Pz
	 jGEXRj27EtYkP/TpnnvwC8o1wbnpeNATus3newXNP2PzgLVXqWT1XGkgxmametRu1QCnt
	 Fur3Hn3qlf+likpHf6Eh0bezfgtfKPsA9mCAy8sPVCSU0IwGcX35S6fmC0HvPdkg+X42y
	 f6v5Xc9WVajNmlkFyaTWSnRt0+WtWl1KbEXvkv7XSoHsCfDTXh2j69KfzsJpvWOtRog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
	b=InzReAurJV1lRCUG8Hg6o5W/ED7YSr2i7MfZi0fMQZBLfSJZvsNQ0ygI+HpXdSEn8EQY
	 UspUdkvvhjgVwzo6ZUkyH7sJ+PDOz8c0iz7ghT54Mm/iTv2ycQJfl1JqqGoS78WTAzhir
	 WCbZ5S+ZXUK/YJghJNhhhamxAFux+8vb3EO5nSESyttjeJp+vbaeV0M3wjhbEBb2UeOx2
	 7+zxSVYEXylkHWfSX3hQSdGgRWyLJtcTKR1qiCwyTc/5wCaetAO/JNEiwltIgQBPLqAT7
	 NZ8z6lw95qxpmNHp5YElg2Rw4WClU5Bm5Za2agXTkyBug+oSeqnfr5+U2Qy3c0VGOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8D74GHt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3AE606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3AE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8D74GHt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9934567eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738025; x=1797342825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=s8D74GHtOEkHcZ/Itt3qm+9lM7vJ+8pQcDuG+PGCqM26MY6LWmVySAbfnOqBp/jli4
         qaPZthNoqgwuNcLbmCzL0kG3f1gRFd4bxlJjWoDU+bOrDiYtAmnOy6LiREo4qpsUfiiK
         exExHb1qqbOkjeIrkvPgui3NLG1iO2spfQXjoHUQTb6hNs5mNboNZwTebDQOQttuZoev
         Es5NAf8oyXoEbQyM9lXrTb6VSQavwezDWU1fdTQQs51phi57E0KvCqMVC03Wcz6fgQDX
         uGTXtAJC5HEOPObiVIlcMFB0YJ5Wsj7j+LOgOk04iUeJXAo8MMr40g9cIugH2I3/cayV
         iQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738025; x=1797342825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=p7Xto/l91124cqyvCZ1mNUeDTruNEkIrSL4Ubjw18LWYYuwdVs1OO8J+5j5x2811hj
         hJI9vQoWwHJC3TTyeCnalvpAImff6taRLimt0qsC6JbgGmUMBvyprWMluK7gUxhefujG
         HpGD40PIva8GBWS7iPoBFe0fPAtchI1bnNC+L9PvyYyqtF4st7U7aP1O+naXQHYJ7ZF3
         XFCAkh1Nw2SSwStozIoFBKPH1TAcLmdiVYxzlh6XiYcVzAKRWni+W/qJw2Ty+k2HJQVd
         mxLTv5TPVw4iei/vw7/EDki89Vixn0X1U34dxR6gi3y7QWbPr2g/pyiBINe+bQCNAA4S
         q84w==
X-Forwarded-Encrypted: i=1; AL+hErHrPbUGqJ+TDd+mcW8DF3EAIST8LZWut+OXV+1OKeETb51GusMbOfRA/fuo1wa732bzBhuu+lvw53SSO/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGYqctteGpwE3NUv+6ohLDb0189MlCfjKGGlKsdtJGFGArDNav
	UunK079E8Wn8jqZMSsjfWPkkDUyxhpzea13yukUcKPYIKOsXgeo2Vq0r
X-Gm-Gg: AZFdTZc4jwFsV2ma0cox7Grjm/NbZlMQOLjtoGVcVInDCQWvYGgMcoPD9gx4dmTygmg
	GwNZQt9yiDQ3CpstjGJsRgdI00YTdfBhoqW9tNbkD17hxL4Z+ZIBwCJekV/OvF3aZI845SXHZDV
	tQf0moiQ0F67sY+LB01tBS2RKlxdm6iBml5sXqjp+s8dHmu4mmg0tG73Lq0t/4WuDwm0X7g2/aC
	sknPdaKcf60auLq4YD8/cIXeUoqOV/OVabDc0w/jTx4Dpxt+KrJeWgLxIsq35aCcEKD++F8Uj7G
	jmTAwSr/3/YQfYT0mqBjvSS9vk89b3n1JIDeQ490yAAPg+1bFxcTunC05t707lq2Z7ij7XApkfV
	MVZyVRBJVtJR8+nxWYtma8nZXJw7IVTUWkMoq3kVlX7XhewYAeZTLj8oRaky51+V+vb4/lCUYvb
	KfYpeFgemwyVBUMmKMRjhcW6RvrXiF3wSAX/4QhZ/sWQCb6NcP4zP8NmJGxS7NlKx8v4D+SI17e
	clx3pCqeeU9Ymqd1PzBUp9bZpcM5muZb493PHQ8f25PZc4jo5fN6AUQm53DwJ9hZ1lEk/Ym3Kx7
	GhOfCb8c7v1BBFX728x5ETQYr23OFa+8karkCWiWGROnGbCo6cuvm26FCypJsVXWizdEkItjC8x
	YH5B62r+lhzce1VFWyUZYhUHHBqec+v3TW1YKFGfHL1P4W4uL
X-Received: by 2002:a05:7300:f40a:b0:387:4409:ad1 with SMTP id 5a478bee46e88-3875217363fmr13009315eec.32.1796738025297;
        Tue, 08 Dec 2026 05:53:45 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm55566540eec.8.2026.12.08.05.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:44 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Tue,  8 Dec 2026 10:53:32 -0300
Message-ID: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
 	if (id_notify) {
 		extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
 					!id_det);
-		/* When leaving host mode force end the session here */
-		if (force_session_end && id_det == 1) {
-			mutex_lock(&phy0->mutex);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-			msleep(1000);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-			mutex_unlock(&phy0->mutex);
-		}
 
-		/* Enable PHY0 passby for host mode only. */
-		sun4i_usb_phy_passby(phy, !id_det);
+		/*
+		 * phy_exit() may have run since the unlock above, and it
+		 * holds the same mutex: only touch PHY0 while it is still
+		 * initialised.
+		 */
+		mutex_lock(&phy0->mutex);
+		if (data->phy0_init) {
+			/* When leaving host mode force end the session here */
+			if (force_session_end && id_det == 1) {
+				sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+				msleep(1000);
+				sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+			}
+
+			/* Enable PHY0 passby for host mode only. */
+			sun4i_usb_phy_passby(phy, !id_det);
 
-		/* Re-route PHY0 if necessary */
-		if (data->cfg->phy0_dual_route)
-			sun4i_usb_phy0_reroute(data, id_det);
+			/* Re-route PHY0 if necessary */
+			if (data->cfg->phy0_dual_route)
+				sun4i_usb_phy0_reroute(data, id_det);
+		}
+		mutex_unlock(&phy0->mutex);
 	}
 
 	if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0

