Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940074;
	b=pFEQnnRzG/aO9O0nxCD+ibidQSB7B9uHJahirfPa98eUJKvjiTkAesKbBUoHoHUsJqZo
	 BvDGxf4UxbEFmwkkjDpgDY4hZ2tlVc9cOgWOKE2btH/W/JcgYT7h0hmdG65QqrdBeC0a2
	 VLg2+0bF6NmQAULaj7OPH53fC7usvx8DGWj8Fk3co+sNE1Ewx2+g93SDOEY1Gcn3aXVjx
	 enMiIGAKB93d3WRvDAx3BOZBxKYhhn/aj57RjSZvB6WX0C6SLKmNuPO6kAmtajyyU3Y04
	 I0cIOos089oCHTr1X+ieg2V5aNUqB50YuRY+QnLyKKOLtMMZbBmTOQDYw6IUTsTGpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
	b=fA4Gu/YLbYD17UfJIvo4r5t1i8iI+4P8/aLCdP+djN1da7c3WQ8GnIqGlQT4EaZUexjr
	 mSS5WqIapxMYGYEINoJ12lLNO3AD4kVQO2lYlgyWwOeTS08b/7p0dIBRIyNYlKTi34cUa
	 24dw1oF5pLrHaS7ePHUZ+NarFndQQUM4dSeZ8tJsHaaXoyWUvzbmKkPTQV0p5X11b2CkK
	 gAOVY5BOREvjKu6scI2scAWH9n64QoQ5WcrnTsJhtGdn+pRs/3wiPzOmdNQdoh0OZ5InT
	 jodlN1XX+RGLF7f3RniUx3zLPKCUt/kQt0XS8xBITGzJC5HOUAXcw3OWGJqSDDMedcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOBXOLOF;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AE7606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AE7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOBXOLOF
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b59dfe466bso1920148c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795940073; x=1796544873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
        b=IOBXOLOFBCb5FhZ09B8l4nKyU7D362ho+nCHGMmuP8bcqD73vHFtCcPKegU/76XBmo
         qt83vjVp2OJiTZS+bValIbUuSWN9wwKJfaPAAKeniALDlFoDZHuIP7y0eS25Qk7YUSjg
         cPWi8D87XbOcP2YmItxVnDNoM5uEB309bOPl9h/dM4J7o0T0tu5BMjrHEvrofFdAbvFL
         ZJZn1zW4xE1726dl5mWfYrSIOMBso6O9ZJNDbVQQFT0HJBDuF7y0Oq+nKSsFGS27xSrC
         emNrezrnMYgosWvR06prBx1hfaoxrknrVgmL4EtZDTkDmeViFTYx0AY19XtSboahnIol
         Vk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940073; x=1796544873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
        b=Zj2WrLGabh27prVCN6OZ0K8CSFhCSJkobM9730IruRPIWUjiYiwcC9YNuZYVUsQMTn
         ZsB/mrkgFUErNMj0r9BjnihQWI2euEZKHQYdeA00kfIstKXCaur/Lf0llHoW3vsjQXPK
         02uyNg3vFmXuCxX4YylMGOU8uicnRPr0b1LA8ybOsgcagGm/5DNjBLw6apxxrH0PTcSb
         8ImaNFtTIqIB979ApimtFIpi33SSyT+9gJm+/48aeUM2q51IMcTsx49FdrSGznGZpd0M
         b8atqtI3NKtDeyDQ0VmaFcGGleHNMOstfjRRVbwibzdoKAUozfkCygweJH7HHGvsQ406
         I7Zg==
X-Forwarded-Encrypted: i=1; AL+hErHnn3k0//+d2+aUX5c6S+zX8kvAynM1WYI06K5cZDHC0q5Z6FqjV4cNWwJdqpbAyZ91COZzPRx/OWZHPH8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4keJqkEh017AXiAuEZfG6SYgSX/J3/cbIlvQQ5A9Ko0sbkq+m
	2me4VZwxBs7hnwEFSjaIyqtReFmMN15Erb+VaGL+KBu+P9Z4ruBW5dEW
X-Gm-Gg: AZFdTZf0nYd1d/gYYnLJGacKf/wU6H0xwcE9mHpHbBPE8bbZ+7E7FIJM+vinpnavwqF
	4dVxx66NYmkozpiUyslbU0g2NHnhRbjfS4U5CxDHEdXAnnCLA0tqF2ZRYCUDYTPSQCcfURgNqLs
	k7bQW7qvtKwjPb/cahw5qGoDFNgLU6Y9wO7S7iSEJgiuPMmpRpsD+mbgro7sw6leP7DOOb3S9f6
	cjNVgY46OLteLEleLa36YabX9Yy9a8tyrVpQEQfaPxL+ej5Tg1nfCK9AVL+Is+kZXbcUb/76RGG
	5Z+qOtSUKFX94PLIWWV6NqMHEn0vFdrueB2opIO1ROVTFVh4NmnyxDIELVfXgx80Lgx87LgzbAW
	8gGIvy/ti1RZb+Wo6YmaQzrHWBtBkbnPUmSXr35OpAnTbgTpHvft6RqAqYOOpuDhH67h4wUcRf6
	jtmpOnv2P3Vkeq3fqPfleRwZ9T2Q14gBJyJ+hLEzzugoNEL0lmBi7oUj21eRGVZl1Lh0uM3TcUI
	VfmRlS1+wi6Fs73lQBQFMQ1DFOiffX4NTWl6uNyN88slVFr2aq3GmnOF0Fj1z7e5adb1pcdq1Om
	LTVUn31x/SSf/MUdcO/pxoavoMBf9w3eNZL8VwjyNhzfRNk=
X-Received: by 2002:a05:7022:906:b0:1a4:c892:b14f with SMTP id a92af1059eb24-1b556904c50mr38228179c88.29.1795940073377;
        Sun, 29 Nov 2026 00:14:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm15513968c88.7.2026.11.29.00.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:14:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/airoha: put the chip-scu node on syscon lookup failure
Date: Sun, 29 Nov 2026 15:14:27 +0700
Message-Id: <20261129081427.3141090-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

en7581_thermal_probe() takes a reference on the "airoha,chip-scu" node.
The other exits drop it with of_node_put(), but the
syscon_node_to_regmap() failure path returns without dropping it.

Drop the reference on that path as well.

Fixes: 42de37f40e1b ("thermal/drivers: Add support for Airoha EN7581 thermal sensor")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/airoha_thermal.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/airoha_thermal.c b/drivers/thermal/airoha_thermal.c
index e328b6a0cf53..f41a29d560a4 100644
--- a/drivers/thermal/airoha_thermal.c
+++ b/drivers/thermal/airoha_thermal.c
@@ -572,8 +572,10 @@ static int en7581_thermal_probe(struct platform_device *pdev,
 		return -EINVAL;
 
 	priv->chip_scu = syscon_node_to_regmap(chip_scu_np);
-	if (IS_ERR(priv->chip_scu))
+	if (IS_ERR(priv->chip_scu)) {
+		of_node_put(chip_scu_np);
 		return PTR_ERR(priv->chip_scu);
+	}
 
 	for (i = 0; i < AIROHA_THERMAL_FIELD_MAX; i++) {
 		struct regmap_field *field;
-- 
2.25.1

