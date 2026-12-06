Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533450;
	b=NCNWiNmEe1i/a3yV1L4Q3zJUfSi5+0lBzA5nSGH+zTPyVAoemYAhu32dMLqNqEqPXIWn
	 wTbWVyNeGXKBXzzMPB8Qsi5Ysy4qMS4qkLVhcPTy4ysUAweR45cO31TeDBxZ/4qFSO582
	 /3aGP7f7U3qasY11SXZExx3tg0WV9a8Bth0d9u9mFOmB5dM2tLANhawdOXKIFwbpdDYtE
	 zBM+iim4MzYcUV3+ae1Veg9SlOQ3B2TUShq4hAMrKpJhOXP+iqRbmLic2gN42UChz08p2
	 149iAbXFX9BUoXP3EJeZQbbuoRpsI59UzcdpDYRaQ6T0iTWTIihZx5imPjAKPxyd2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
	b=Ume0Lo6mNbV/GTTgOqmcbGMl+wJ9+PzdMyWq/0483KGvBpihKAAr6Eojjhy8ga4icl51
	 WfNM58nKbNAI8RwzgMZoo0gs05RXZxT06F1etQa5GODIdfnd5yOz11W1YxailKiCofqIO
	 WlbE79meIZmpoepPm9Z4t0F7sMjTy1ej+K1t2BPCBNnmRfpi3cnno9OQluiMytuDCE4A/
	 tFPkGcEjG7So0j/xcje4fGlHtKyIUsPT6aUQI/Q6zLyVJzuTp8IAzE2CRaljay75Dk+Rd
	 q3+ufQKYJV4o11Ryb561vrHzT7mJlzsC0LH8VkUVxgq8A3IjoqyVzQadEVlX5hpFYXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NUKwvDx/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2127606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2127606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUKwvDx/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so3706421eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796533449; x=1797138249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
        b=NUKwvDx/0OyIwjFKkBAVjuQeh1BOiyGi8WiY3uRCYAFXGetpNvGmeWRI26WPNcAfnP
         Io+VpTPxQGMyv7HDRazFvB5yVpCBXAZPjVr6as3NUWvGZogTrZC90iZKCZEoL5pRgK3N
         qZodaM+gYD+Rf3KOnBikLqiXfEN9/vBRONMh61IYXoqTNvBT4i3+eloZv+rQliUFUkZ1
         dYqzYFayQTVIKsWeCb9tBE5DaPse6grKTfhzOsR5nKrOUrIJxr2UImy8RCNkrKdrVe3F
         xJVhV6U6GRpTiGzZsL2L+kyTtAm2JfyHkn+P4mx0DCaQXVjhey4xJkdpACsIQeTy8xql
         ik+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796533449; x=1797138249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
        b=1GRlWc2JxLVFTfT+Of/7Y4ywuGFKSctEngqnw8i2Sa9rKHU5jQsmCCMm1WXxLZgp1I
         sOz+vsI/1atm5+TWlodl1fvj/uqt+BE5rOaqLP/UCg3rnNLumQEJ70rdJXmdXdmfuk+O
         IJjInldZ0RnuHU+nU+l+hC0pnWZbaLPSbU42TR1utOHydL7GCIhMTHK05rgDvmiWneaV
         KidqmxcTAjY17LpKHuw7bjg1wJKAySKoSMjSv4n8DxI/WJInyUjbq4Bs7jx9I+qVVb49
         yvmStJDt0+dx59RiqtDziZq4HM9XSJbqRdERc5AVjc46Fd0mT7dgupfIFjFQd09QtQOI
         akIg==
X-Forwarded-Encrypted: i=1; AL+hErG0eROhR/8TYpT6she8Ol5yfj75E+Y28o7n0yO+5AW2qCSf6YydpWtVq1s8F/jbjLrFWgO/uPRDlauwXuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL5TPw0DmVAKZjTPB64U11hU84KP8/hLAel0uMkXtlR5r3omUb
	iplEf7HWuh8BlykmgpjxE5JswHy/dottm2cpm4ILHOQ3x0jL5y2/sF4/
X-Gm-Gg: AZFdTZcRgzwgZCojSe6fGjWs/IZDaM0KcvYfm8wTVhl4U971FYZAtN1ZZ6WEEglmr6i
	hTgLLfRy3HlY9sjyaEt8lRoHus1aTAdp0kGDqWygmz0jiLljr9st4u1H6pZC7iJxBZQpKn6GJAR
	xPgbzgNFJjox0MhSG46yILZq7MDZQl1Il1TKZs/ksnL/y0HUnsxvPtXCxA/pRlEPat8OKWqeX/l
	NC+aO170XvfBKlDPRIgFsTd79myS3yONyyui339SZMsG57sSsqFkvvSY52UjJ935cIQG5YKBWaK
	R7fvD07ZSQ5PW/XY+//Ro4yeVmfB/Uyu+ea+3imTgWmRq3EHMkqpz3mDXZgtudn798RKO4VGsvW
	kKXhehZXKxw1BO9buseigjE67l//darEHjkZUmyGyajYcxiqz0GIpiIs6KBRw6YyERgvI9koJ24
	uMd1uea9fxN9EA+jEEuzLo0I9U34uONzJnnrD5NLDjj1EovBhyZlugasKYPkGH+7RXkhR3FNQax
	EihWJyNAy+F+ZJnJSobMYxK8atx8wuniO8ojbPI6C4S/Anp+1FEEtReH2etijsZOkagcFCJslBZ
	CrpFxOZ49PqSMUHgsAG1XNLb3i3qksRyELY5zrQ=
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr6891100eec.29.1796533448587;
        Sat, 05 Dec 2026 21:04:08 -0800 (PST)
Received: from arch.localdomain ([152.175.35.29])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm29086280eec.2.2026.12.05.21.04.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:04:07 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Jun Yan <jerrysteve1101@gmail.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v5 RESEND] drm/bridge: analogix_dp: use devm_phy_optional_get() for the DP PHY
Date: Sun,  6 Dec 2026 13:03:58 +0800
Message-ID: <20261206050359.202772-1-jerrysteve1101@gmail.com>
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
Content-Transfer-Encoding: 8bit

The DP PHY is optional: the Rockchip RK3399 eDP controller has an
integrated PHY that is part of the Analogix DP block and is programmed
through the controller's own MMIO registers, so its DT node has no
"phys"/"phy-names" property. The other supported Rockchip variants
describe a separate PHY and are unaffected.

devm_phy_get() therefore returns -ENODEV on RK3399 and the driver logs a
misleading "no DP phy configured" error before falling back to a NULL phy.
Use devm_phy_optional_get() instead, which returns NULL when the PHY is
absent and propagates any other error, and drop the open-coded -ENODEV/
-ENOSYS handling and the spurious error message.

The behaviour is unchanged for both CONFIG_GENERIC_PHY settings, because
the real implementation never returns -ENOSYS:

- CONFIG_GENERIC_PHY=n: devm_phy_optional_get() is a stub returning NULL
  (devm_phy_get() returns -ENOSYS, which the old code mapped to NULL).
- CONFIG_GENERIC_PHY=y, no PHY described in DT: devm_phy_optional_get()
  converts -ENODEV to NULL, exactly like the old code, which mapped
  -ENODEV to NULL in its open-coded check.
- CONFIG_GENERIC_PHY=y, any other error: still propagated, as before.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
---

Changes in v5:
  - Fix the comment and the commit message to mention RK3399 only.
  - Link to v4: https://lore.kernel.org/dri-devel/20261115053625.404795-1-jerrysteve1101@gmail.com/

Changes in v4:
  - Rework the commit message to explain why the behaviour is unchanged
    for both CONFIG_GENERIC_PHY settings, with one bullet per case, as
    requested by Luca Ceresoli.
  - Link to v3: https://lore.kernel.org/dri-devel/20261110023721.2014061-1-jerrysteve1101@gmail.com/

Changes in v3:
  - Add missing changelog entries and reference links
  - Link to v2: https://lore.kernel.org/dri-devel/20261013134659.335829-1-jerrysteve1101@gmail.com/

Changes in v2:
  - Added comments to explain the changes made.
  - Link to v1: https://lore.kernel.org/dri-devel/20260924020417.868588-1-jerrysteve1101@gmail.com/

 .../drm/bridge/analogix/analogix_dp_core.c    | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
index 8bccd20a224f..15d9e8ec1c27 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
@@ -1428,21 +1428,13 @@ analogix_dp_probe(struct device *dev, struct analogix_dp_plat_data *plat_data)
 	if (ret)
 		return ERR_PTR(ret);
 
-	dp->phy = devm_phy_get(dp->dev, "dp");
-	if (IS_ERR(dp->phy)) {
-		dev_err(dp->dev, "no DP phy configured\n");
-		ret = PTR_ERR(dp->phy);
-		if (ret) {
-			/*
-			 * phy itself is not enabled, so we can move forward
-			 * assigning NULL to phy pointer.
-			 */
-			if (ret == -ENOSYS || ret == -ENODEV)
-				dp->phy = NULL;
-			else
-				return ERR_PTR(ret);
-		}
-	}
+	/*
+	 * RK3399 uses the Analogix DP controller built-in PHY,
+	 * no extra PHY configuration is required.
+	 */
+	dp->phy = devm_phy_optional_get(dp->dev, "dp");
+	if (IS_ERR(dp->phy))
+		return ERR_CAST(dp->phy);
 
 	dp->clock = devm_clk_get(&pdev->dev, "dp");
 	if (IS_ERR(dp->clock)) {
-- 
2.56.1

