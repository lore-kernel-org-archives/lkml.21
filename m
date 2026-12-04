Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.77.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422953;
	b=Vu5cEk+fEmA2JUyEyTzAabCBSZVk2F2zA/Yz1BMRG0KYxeVSSJasnxqmADvYxfvxQgQd
	 tMD9zvVvskyl0U2nRMsK9XU72OCyYAzZSgpO2+0lKoZM6wdepnJRvyXzlkDGVixfnV4GV
	 rXMyDKbGeS8ig6VfYzy8VV9lqeNgAbYoYJgUs5VVMq8HTTBYL3CEirYAqKgK3o59ocaMC
	 xZFa27D2by0ocJ03nlHhxrY829KmScXlVVFysJpT+c1GEJ8BxXVGyO15lBn5CVpJDzfvj
	 rrv6LDU1iQEbPyX+QSHuh2A8UM3vV7w9fj3UF1g4ksK622LlAbLPUdUpwS7qtXKKucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422953;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Content-Type:Message-Id;
	bh=1Z2E6yG0C015FBv3KqYbb6vwQLqsxPglf3rNioLL7WU=;
	b=mLa9Q6qtptJng8xgZhxzTCZxQKbbLa0h+M/T/6vRqeP10eOuGrpApL6AEQElpAF8xopn
	 v03Ky6yIQfL91nFmtTXSZ45QN5NHUOb47vRoJW/Xp451t06KFeSRukNg3LOhJUB57GMID
	 ieXRmC0PQwlAKCAFJXfmkf3sfNh756TqUdN1pMWEr493zGHkWDA8oQXXr2qWmqhvN1s00
	 u+IO32GVYNHoxx0ouxM/647Kv1Ekkl18S6sTDT0hH+T+MYXi4NGocj5aponNNg9tFp5OT
	 0lgAbMIUyI5C3rlw60E7V1LFwfdI7dJVLnxNtwwtXyCUbCzf4YcchKBd0909EJexbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ukr.net;
	spf=pass smtp.mailfrom=ukr.net;
	dkim=pass header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ReqcZ84i;
	arc=none smtp.remote-ip=212.42.77.158
Received: from frv158.fwdcdn.com (frv158.fwdcdn.com [212.42.77.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D93606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D93606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ukr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ukr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ReqcZ84i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
	d=ukr.net; s=ffe;
	h=Content-Type:MIME-Version:Message-Id:To:Subject:From:Date
	:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID
	:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References
	:List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post
	:List-Owner:List-Archive;
	bh=1Z2E6yG0C015FBv3KqYbb6vwQLqsxPglf3rNioLL7WU=;
	b=ReqcZ84iHq4YU4r8WYQXxig/7r9pmeSQECuZxQKFSlhJBB14Vwf8w2VeUS9Gxp
	OhKakQGP2j4WSHpwOybdBKJRza9DUEASCYk7mD3h04MLRuEe7rooEEkc9SP+Gd67
	FLQ+4P0ifVkm4jxOjJRDkMoXQOshMLVEm3O/k96EKlQl0=;
Authentication-Results: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass; header.d=ukr.net
Received: from [109.86.87.67] (helo=patch.eml)
	by frv158.fwdcdn.com with ESMTPSA ID 6g8yE6-EVOLuma8gf;
	Sat, 05 Dec 2026 00:22:25 +0200
Date: Sat, 05 Dec 2026 00:19:56 +0200
From: Your Name <ken20001@ukr.net>
To: dri-devel@lists.freedesktop.org
Cc: hansg@kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panel-orientation-quirks: Add quirk for Lenovo Tablet 10
Content-Type: text/plain; charset=UTF-8
Authentication-Result: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass; header.d=ukr.net
Message-Id: <auto.1796422945.625278000.jfv9rcex@ukr.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The Lenovo Tablet 10 (model 20L4S07G1M) has a portrait-mounted 1200x1920
MIPI-DSI panel (DSI-1) which is mounted rotated 90 degrees counter-clockwise.

Adding video=DSI-1:panel_orientation=right_side_up fixes the display
orientation in Plymouth, GDM, and GNOME desktop (including accelerometer
alignment when detached from the keyboard dock).

Add a panel orientation quirk entry for this device so it works out of
the box without needing manual kernel parameters.

Hardware DMI modalias:
dmi:bvnLENOVO:bvrN29ET49W(1.29):bd09/11/2020:br1.29:efr1.22:svnLENOVO:pn20L4S07G1M:pvrLenovoTablet10:rvnLENOVO:rn20L4S07G1M:rvrNotDefined:cvnLENOVO:ct32:cvrNone:skuLENOVO_MT_20L4LenovoTablet10:pfaLenovoTablet10:

Signed-off-by: Yevhen Kovhar <ken20001@ukr.net>
---
 drivers/gpu/drm/drm_panel_orientation_quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel_orientation_quirks.c b/drivers/gpu/drm/drm_panel_orientation_quirks.c
index 1234567890ab..abcdef123456 100644
--- a/drivers/gpu/drm/drm_panel_orientation_quirks.c
+++ b/drivers/gpu/drm/drm_panel_orientation_quirks.c
@@ -260,6 +260,12 @@ static const struct dmi_system_id orientation_data[] = {
 		},
 		.driver_data = (void *)&lcd1200x1920_rightside_up,
 	}, {	/* Lenovo Tablet 10 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "LenovoTablet10"),
+		},
+		.driver_data = (void *)&lcd1200x1920_rightside_up,
+	}, {	/* Lenovo IdeaPad Duet 3 10IGL5 */
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "IdeaPad Duet 3 10IGL5"),
-- 
2.47.0
