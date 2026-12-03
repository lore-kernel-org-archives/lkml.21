Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294369;
	b=UmKS5qEg9j7z3jE0z0KMTt/hd32L6/UNz8EeEEU0gT7Sk7QhOdNQOKcLllizNtalYWc7
	 I0RWYpKsY2XgQoviCdFYDchHU/YWyBS6/sLavkt9XTVhZhztyBYcIQAbTsMtFiNiXACHN
	 JjTaUSuFxLY5AIRHKQMOUu8Qlpa4VQn3kclze9Z4naNJixMauu2gI0u/kScdrX9zKFcsI
	 fWpd9eoWiB4WDp7ToYwS69L2+qegAP147bnU5yAYsjCu196TiUkKgod+jssM8V8f9vZk8
	 wptOmgyV55OlAhxaQ/hltacgoj+gwkVaIHcDQrPRsKiD+X6++wTKJMD+WsI/zfVlUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
	b=WvCzIqYdEwOKhM6ottsbEbgiTi5Ye7C+/soQRfEc0HwrZyHpoXGVHmNNCJ7D43oxU6YW
	 uZ0HFZ8foj4yR5T0Zd7sovv8gb3y/R/vD7Pk5M9LWVPvX93uFNsYnxhyDdsUWKGVXmFxA
	 QZcwlYzDI6y9QBUI4e4HVLcY34LNfw5TGoh+9kRN7Us4AHAObReYrxN2Kj8gavFDWD0aq
	 1YOokYYs0Slyr1gPq8zfR3LWXBdzoypQXDrRrfkzylgc7jB8mc6V/ZzCsDQJnQtTVrI0c
	 0q6bNlQheA9WSy3OM3qKS8hp/gLfqrDWPXOPfIJaQoSmOw6QPIH0U9O7ehBQR1pOdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ekj7iJNb;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DA7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DA7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ekj7iJNb
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so7835903c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294368; x=1796899168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
        b=Ekj7iJNbvK84mH+/+CrzQG+cYUWLCW7TnALNlwtte2VNCp3oGbJFN/+JPDehRVUDnk
         p1LMnC90OLS9fzJ9fLlVFB1wZyum8DllInjO1OWQh8668Yrd0KKHNiMamuZFq7vMtiZ5
         +bc7zq5FRTAGJGvJFq1i9jEOXKaHEXK4bUAfuBs3e+BQLzGPUPVTXXGqm0NicwzUZmXt
         KPteq7A11QXKZYSAZJ9BoKhkFjnC0ZmjcxDrPZazv/YGcrkFaYtC3g518WnQvWzI1kOF
         SzqNOhrybfl0sp0iAGjamr99HhVYqcNEEoXmMA+EtDKLE70dusk7l8iPbuK+WBgBKxOf
         6XUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294368; x=1796899168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGX/Hd8d3LwtTlqtyTuwnBicFeuFZSlfPuATDQO/6GM=;
        b=Kshruvmq4YwBMxe0ZdwXObhrKY6bOUGF96CbiMv+csu3hGK34Rx07nZHgeyjkjobOw
         i//kZrbiAVzjdf/cIB6JlxuqHE1LoQ8Uv11H0Yv5+ENpgNO30yKqv7Fc1ZcUszmtHTCF
         3/GxnaTWnVNHQi9nbGnSr337oyPSMyyj8JEQ8k1vTQ9UGBY/Y7ZcWGdWPfDtKGxC1id/
         4LqRaLdb0nJailMfC016aT8wtjBFM/UDYMhTKu49132905YDZv9DPxmYHSdpRSJ+gVz0
         YznMx+WAs1z3a6ZKLG5GzZyzzKOTngyX15rCxdu9kwv1CIidS22HBgc/tMNmfiQ9HjMe
         9ERA==
X-Forwarded-Encrypted: i=1; AL+hErFplFkixsfPuv/xXA7tW2ZvNwmZyPYdtCl4Dme/J8LGIPfcJNRFDWS7M7WqYjfLjam29PiI+GS8OL7zduw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ODhuSmM4Fa7sN5Ig0Jw5mcA35eQsDE28pb6NHANI8gJldHN3p
	7KuN6f1uz5uVK9Mk2BHvMnVMRn83nPkUpE7YsLvUnYQlx+oTjIO81mpu
X-Gm-Gg: AZFdTZeCW06FdY45qyya84UAP2BePkWWqptEPLgUAVigJAbXBb7qaT9yPy+2H3TfCo9
	cIRmtIcbofYsm3tHRK4jWE5LFJweGnCgEv1IASFKwNr9h2JQaBZrbhwUnOrnHSZpi0ciNEh6lPn
	4NKvPufu4bthuOf7BNL0kaL4hEwF+VLg0KJsuaJ2Xz/npEdkxlb0TL7FeiZkvxzsX2JYUnF5GB3
	TmMmdQrV4aD2tw0C+eUyh1prRyJl/LA3iZ4M4tdbqirCm/wqDQCUnYSPb5wRv29/n6ioOKJqCrx
	HnzIlca0O0+IisqENqSHYqnb0eP+GXEFjS1ljzy0BB9PvGjLA1YH4NaSvCVdtbwqIgbXteJjAkJ
	CIZluVAl8G6dG/Ezo07nE5R0FSXFByBjRMTCe5eNn+ZbDn8MJzX6BuIeUl4Fngrt9l19Vo6YqGu
	2gdNijLHFajk8gZYfjSG8w7YVe6zhKegD4dMhQRvv1EkP5Yhflv9PFmuEjQK1gi9Gg0ZgY9L2H9
	yOlgojDDeXpfagPVmVq1VRmItk2Kc8CwpJO0JzU1G+Noj1ZNutBPFgaVTW+sGY6F1gXv6nbx9ZP
	arFB776yxXwUWwedOIXjHbnAFHOUeriwJUfEbLHttkADMKv2NsAGfFAxZnG1
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr43820843eec.28.1796294367528;
        Thu, 03 Dec 2026 02:39:27 -0800 (PST)
Received: from G7XWH7K1F3 ([2408:8256:2e80:7371:687b:b783:c5bf:916b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm127139101eec.28.2026.12.03.02.39.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:39:27 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Eric Woudstra <ericwouds@gmail.com>,
	=?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	"Lucien . Jheng" <lucienzx159@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH net-next v3] net: phy: air_en8811h: check PBUS register read errors
Date: Thu,  3 Dec 2026 18:37:40 +0800
Message-ID: <20261203103740.6548-1-enderaoelyther@gmail.com>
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

an8811hb_check_crc() ignores the return value of its PBUS reads. When
the status read fails, the loop tests a stale or uninitialized
pbus_value and can stop waiting before the check has finished. When the
result read fails, the PASS or FAIL message tests the status value.

en8811h_print_fw_version() also ignores a failed read, which leaves
priv->firmware_version at 0 on the first firmware load, or when the
bootloader's running firmware is kept. en8811h_read_status() then
handles it as firmware older than 24011202 and guesses the link
partner's 2.5GBASE-T ability from the link speed.

Return the error from each of these reads. A failed version read now
fails the firmware load or the probe, as the other PBUS errors there
do.

Found by an AI code review agent; not triggered. Compile-tested with W=1.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v3:
  - move the comment above the phydev_dbg() it describes, as agreed on the
    v2 thread
v2: https://lore.kernel.org/netdev/20261120062001.38233-1-enderaoelyther@gmail.com/
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - also check the version read in en8811h_use_running_fw(), added in
    net-next by 89f0fb60afdb
v1: https://lore.kernel.org/netdev/20261118182436.32455-1-enderaoelyther@gmail.com/

No new W=1, sparse or smatch warnings.

 drivers/net/phy/air_en8811h.c | 45 +++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
index ef20b41ed5cb..01a8ce85acb9 100644
--- a/drivers/net/phy/air_en8811h.c
+++ b/drivers/net/phy/air_en8811h.c
@@ -378,18 +378,26 @@ static int an8811hb_check_crc(struct phy_device *phydev, u32 set1,
 					  AN8811HB_CRC_RD_EN);
 	if (ret < 0)
 		return ret;
-	air_phy_buckpbus_reg_read(phydev, set1, &pbus_value);
+	ret = air_phy_buckpbus_reg_read(phydev, set1, &pbus_value);
+	if (ret < 0)
+		return ret;
 
 	do {
 		msleep(300);
-		air_phy_buckpbus_reg_read(phydev, mon2, &pbus_value);
+		ret = air_phy_buckpbus_reg_read(phydev, mon2, &pbus_value);
+		if (ret < 0)
+			return ret;
 
-		/* We do not know what errors this check is supposed
-		 * catch or what to do about a failure. So print the
-		 * result and continue like the vendor driver does.
-		 */
 		if (pbus_value & AN8811HB_CRC_ST) {
-			air_phy_buckpbus_reg_read(phydev, mon3, &pbus_value);
+			ret = air_phy_buckpbus_reg_read(phydev, mon3,
+							&pbus_value);
+			if (ret < 0)
+				return ret;
+
+			/* We do not know what errors this check is supposed
+			 * catch or what to do about a failure. So print the
+			 * result and continue like the vendor driver does.
+			 */
 			phydev_dbg(phydev, "CRC Check %s!\n",
 				   pbus_value & AN8811HB_CRC_CHECK_PASS ?
 					"PASS" : "FAIL");
@@ -403,14 +411,20 @@ static int an8811hb_check_crc(struct phy_device *phydev, u32 set1,
 	return -ENODEV;
 }
 
-static void en8811h_print_fw_version(struct phy_device *phydev)
+static int en8811h_print_fw_version(struct phy_device *phydev)
 {
 	struct en8811h_priv *priv = phydev->priv;
+	int ret;
+
+	ret = air_phy_buckpbus_reg_read(phydev, EN8811H_FW_VERSION,
+					&priv->firmware_version);
+	if (ret < 0)
+		return ret;
 
-	air_phy_buckpbus_reg_read(phydev, EN8811H_FW_VERSION,
-				  &priv->firmware_version);
 	phydev_info(phydev, "MD32 firmware version: %08x\n",
 		    priv->firmware_version);
+
+	return 0;
 }
 
 static int an8811hb_load_file(struct phy_device *phydev, const char *name,
@@ -527,7 +541,10 @@ static int en8811h_use_running_fw(struct phy_device *phydev, int err)
 	if (status != EN8811H_PHY_READY)
 		return err;
 
-	en8811h_print_fw_version(phydev);
+	status = en8811h_print_fw_version(phydev);
+	if (status < 0)
+		return status;
+
 	return 1;
 }
 
@@ -575,7 +592,7 @@ static int en8811h_load_firmware(struct phy_device *phydev)
 	if (ret < 0)
 		goto en8811h_load_firmware_out;
 
-	en8811h_print_fw_version(phydev);
+	ret = en8811h_print_fw_version(phydev);
 
 en8811h_load_firmware_out:
 	release_firmware(fw2);
@@ -1179,7 +1196,9 @@ static int an8811hb_probe(struct phy_device *phydev)
 		goto err_dev_create;
 	}
 
-	en8811h_print_fw_version(phydev);
+	ret = en8811h_print_fw_version(phydev);
+	if (ret < 0)
+		goto err_dev_create;
 
 	/* mcu has just restarted after firmware load */
 	priv->mcu_needs_restart = false;

base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
-- 
2.56.1

