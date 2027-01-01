Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790446;
	b=E7MCaF0So1eAeTytr1hlPYAZSBiIcB+UpOvcQLDwUCnqq6N3HseVH7by94I8IvdwirAJ
	 WQ19FiNAZOd0Mh4v2cmUq8w6pHGOYcs1Eoy9Bam4Gq9lJHcXijgeSY+ZzCUCIk/FEOeXB
	 eCL2TboXVevsfsGhw6B5bHP2BthAwhRqWMTzfvTgiCn+Taf0MB8wSuC8fgUlr/6GAPZ0w
	 sBdkXAI5c/QHqBv5X45Nki6i8OuQvbG7i725rxEAWQfzzzWJOckqwbZPr6HMJBD6hoP/p
	 +dl5sU4movT+3lB12OtLnztwUp9rXpkltc9UWjbM5lyrxQzVzxL2ci5vgJbiu3SB/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
	b=j3kkflNDqMVoX6qfFdMuPD86Mu9GZ5cF0l3Anj0jZ12/ipkq+bFPLZkViPmikwctOiJr
	 o5xuge0SIG0HOLPqQ/kOpIV8byrRW6MJDuWvOrGPeXtSyJymTkUEHHzATTAkri6kzchPA
	 GI7nQCksbQt3SEtFYrHl2Fl59eV9enquzvFH/uVJ02Pc72susaghzYn0W/WFoqOVAj0Z8
	 0iXVBkG7W7nbz5M1rFv12/sNfnn0RgdovhKamrbY6g6oNni/su+zwUHTbGJWanwnUqlVH
	 WhvowjXnEUQES//MN2JkF6E5l82CiOKP7TiQbHqR9ff7AgKkTxV8NMFcUvu46emGz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2MvXkt4;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CF1606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2MvXkt4
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c38122fbso4997357e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790443; x=1799395243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
        b=Y2MvXkt4di5qR5abeieSr97kWkHxzgAYAiqK7RKwwIc8votEOQ7op31GfoFyH2urMK
         otA/i/RstHzAZHCn9NRlkykrk2+lb6YdRDuo2fPa9xgw0BH3HlhWkSTIby9Roy9SIMNi
         X5gjPGWLjB1AxSrJp1wx92ABSq0hNdZlRVKAG4l/PYZWarkhI9NLEPbEvAGhcoxCPC6i
         1acsfH2VGLOgh+qJvDh2TS6rpZbqSDL/NXWh5gpxOpk5zVSvpyHWAg0aemNj9jTlLWlv
         zgrRdvhNqjtOoDHQ6SNTf4YYywexjyg3y2gAkYJ8q5ZlSZKIda+/pgQzDXPPN76XKxp/
         QwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790443; x=1799395243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
        b=zLwGe3auJGV2OZearnWX7Ad+RFZNGGFCVs5Nr3KfrOPQxbOCnKzdGrPGwoCagXoUum
         nVwP6DukQMf//fVjtL/chwhlllha2KP+a0/dDe/hQJLYYN3hsLezMW6XwDpWFk9als4K
         4A2CdPwcCCd1QhKc73Sdg8QlvlWcsOBC+iXxQICgONsFQXhWLyXR5h3S8OmkxlN6zPPG
         oHl8PIQU4UyA+LJooAk8rfRHTwdzNSwKcb2ltOMNOYTvZK7A5nOaO1kFXFw+4cGKykZf
         +1eOOlXr0oxFrqtkNo+wVDoISZg93bitq0De23IcFOmFWPUhf0IW25f9B5tIxkUoNxhI
         R/LQ==
X-Forwarded-Encrypted: i=1; AL+hErGv/Cn0AeeFjaxIVGfH7W86Qi6pftSwD81fXJH1B/ZrGT2/FQQfh5+xnRlI9QKNhVEM9J1eetWotJIxNhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOGG9uQLK1r0PkNzUNvMv3dCfZ4rUcO4kbJb5G17Jbw9vmIYFB
	GUw9gWS8778VCriLK9aOJXZhtNMNfPr80LDx0nOnW7MC/be+dmzVHXYf
X-Gm-Gg: AZFdTZf+sbiNDsDwmFNXYjZZ41W7xfIz+15PTXJwh9weURn3fPPea1ZaMyrcfy4sGh+
	ksBcgQUHAHCynTV4DLQlICBor2PtQF25ysM81M1WyuidNvCOR5mdDLrloxNUe6//uSKv+lmjIs/
	LGrr2+EeVSiiW1IfyeZGPsE564QbUR/zE93uQ/nRtH8Enm+O9leGq04dhpHKNxEWq/PDI37aFSe
	jqXaBwumtdOBvEQlBhkyUfR5iO0XhMZD5GjjzBZzZT7IQapavl2G6iqCsRp8SyaonAwTkDW8/Mv
	7RBqn4cRnBLIBzfyPp2iy84vPqQevqQ98gP6Lwdup0LrFhGxWFlui5y54o9P2eCP+kgBrw0Y+Ls
	9LJ0WZFFPRw/e/ImxnHekxQ5KZx+NfdclLUEqK6pSaQhT/mR7cdnRJfpKUPHKRfjd64ks4F53TC
	giRE5YOJ+Qzc2loXhDXVaXGm+4AIsCtBqFpHO8806P3Of5HzgrAuAZM6pIhGi8Go7sCHGcnfNW+
	/QUDmS+3X8jYr5ZZAcLCTQiSvEECgojW8tvUEDQtzPsgrDqpne/TdcNGzsBf+y4zgR5A0d3+zg2
	zYupw5vt6/iWHjuBfdRpaGpoeC3RD3xG47qF660ek8EQEN2KAlY=
X-Received: by 2002:a05:6512:12cb:b0:5c7:54dc:17b3 with SMTP id 2adb3069b0e04-5c754dc1c09mr2210980e87.52.1798790443413;
        Fri, 01 Jan 2027 00:00:43 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:42 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: bd71828: Propagate CONF read errors during probe
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.394-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A failed BD71828/BD72720 CONF read makes bd71828_bat_inserted()
return zero. Initialization takes that as a cleared startup condition
and skips watchdog auto mode and the low battery voltage threshold,
although the register state is unknown.

Return the read error through hardware initialization and probe.

AI helped review and draft the changes. QEMU failed that read during
initialization, without PMIC hardware.

Fixes: 5bff79dad20a ("power: supply: Add bd718(15/28/78) charger driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/bd71828-power.c b/drivers/power/supply/bd71828-power.c
index cb8e3f5a74ad..27cf01f9d838 100644
--- a/drivers/power/supply/bd71828-power.c
+++ b/drivers/power/supply/bd71828-power.c
@@ -362,7 +362,7 @@ static int bd71828_bat_inserted(struct bd71828_power *pwr)
 	ret = regmap_read(pwr->regmap, pwr->regs->conf, &val);
 	if (ret) {
 		dev_err(pwr->dev, "Failed to read CONF register\n");
-		return 0;
+		return ret;
 	}
 	ret = val & BD7182x_MASK_CONF_PON;
 

