Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750560;
	b=mEP37pr0E23QJzaaAAiBNXaV3kCESgdGKwZP1wSYww47gq5tinK5hLo7tjiY8EE7yC0u
	 NXaP29ZmzNAtzk/rsIe8siFR5MDB7hRgOXmnW3zpm4Yy9bMV07VRqlTnCFfysuTFjY8xQ
	 O3T2w92JSHN+O7ycoQ+ZwCEpQnM5rFl2g5GmOqhkONElHTzbYm0BdtGVkTAp/ZT9Lj9uc
	 cAD++mYRs0LoVDt1v1B0fg0RHQUpZinPSPl///oROIAu622vBZAyOJkJZuTqxIIlpEcP/
	 t+377xz99Um7TPE9xqU3tSpe1XYD3Vt1fYesCRaWId1jRMcRnjCitDsNjtWX/UXQBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
	b=U7uNEjy49KN5hORtVO6lU30PuXSels3xTxcFwx7rIKsqh2FJ+KyGdLDSOg7NSB79u9/T
	 jAQIwCs2yZIVALWo04RhVMt1Ou2Jt3obmi9jei+nor1YTKplefSpt4jHlmt55CnidY8ED
	 Kw5Q51E32DcEwtf7PAzg6oz2o9B+QSrdHV3tdMrGoIwaVatuuZ9qdQi8XsmIP/KOjhxYS
	 sXFjWEKLUBpCfT4kmU+SyQ12L/tS2prqb36PzyRsr5cCI87oqmx0dJYiBwxjpvs9CalK7
	 QrUxVbKolGxjP6jl10cvpIZxlOY+ni6GxDGXQjt1LKXcdQ4P67aXFTk5KzrePZCQBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F17606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F17606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9167254eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750559; x=1799355359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=S+nSkd7mcnVzBmrqmU/eqD6+XrZ3Av8Wl08UT6sxa5g+xFHy2JMRGEs7vshUngAX/2
         BhQwAGy0C4VGIKNDnTM7ZU1WqtlkxHIftt61471SvVAtX77p1BVJRkmHvttZ9slTmDrc
         0WmFwU7APiO1Is2OwytOk8gkpKEod0yAm62His7hrTL27IsNAKv1co5SOuz71GK/mpz7
         6R1ZVWTdIqkotHdYo7KHPjCFpvtl+76gIPfajoPT8DT/H3HiIgqtA5t9SFZabcsvYd9W
         LLbxq17TE9PDAWYX767jDTzif2V3f4nUL0rZ195IYGlzY4hK0Uq14dLhaRZQYZzjqUhM
         CAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750559; x=1799355359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=nm3w1/vMkaDjALx8tHIm1ZjA3mTiTrd/HiqFSAyN5l7av2nH2R0svyXL4gr9gQMk7f
         hlfkzpKDPWEzBEDqUeFwAgFE9pbPqMYhWETzjAwBroXK3UNJYGrsvk6FfADc9EK6ChaF
         +YzH87Bs1OA52/1DZ5qzsoSs7QDpp2qdEduZyrBbbBabqMgxAmeCKa7gRP67RmlmQ6f1
         3NnLh2L6tqJjx+qiaZsBdMx7I7tq0mgsp/WVAhAPMc2NoznG4WeLX8LO8pxQBOEqi6ud
         g3nerOuDyjo1JtBRFLrapHmHM70fK/SFQRrMhQ8p0zbGk4j7MCUlNWrF+xtjPr44y5Qo
         FQjw==
X-Forwarded-Encrypted: i=1; AL+hErESnLhZGPStQ+yhRoaJlLW4+ImGZlXElXZlgwGHnyXqq3l/ltg7CxOCAJp2NJnE/HXNoda2BWqAHNCAToo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH59wGwtxZGlbOjqHyVavi/OfQCBkhe/jPm9+xY7czEFOAGhDOh
	rS5hAYkqNcWtxjoysbaVeHogexONN55jfbp1SVzyqbxVq6XhM76c7erO
X-Gm-Gg: AZFdTZflkyPexrredG7vKozpg5/Xcwh6fEKG0rZYYeK7nZ7/V9mwcyMGKLmrPD906rQ
	E2NKzZJL9jFIkaG6FJX1gE9xy/UToI2ElQ9i6kr1gndz3NL4YFY80Dlsxx1JGoPn2CeVl9XXTmb
	XN+6o8KBY/vClc9jI0Ks45fwg8s3M0ciznweAJJG7uVR3Ggt2mYL4qs3gICcNBW2ACa7sis0zYL
	418e2fvJK83Suj65kPNdtzxpEp4f8Aa9Ra4v0WuOnKyTUVW8m9wmZ9QGbGm/SX3bqtEUI1uor+d
	klvTnteC/d3KQwis5ICjLXvEqk4+gdCOgQwKhiWF+O/B75ZN6uU/8Xu0yb98PzdY1SYqy+QJHhg
	Lebyt5W13+94AtmG7LI6Nwww0Vwzop8EXf1fpjadCtdFe4f/jb6ha9gUX+3dPtad7ZHhSgTPxYC
	CzbN9uYEb5LjHCQomtUR0wtJc1fxBiXyhcorD4yyAeGbQAjiqeC5lTy0hUk3QV5VJL2YnzUBr4c
	h0Db9uJ6cLDyl0sxjPlJXHnYxr5Kdwb+Q6vJyLTFibNFwtfRW2AHoSfD6MxUg5To+moyLvhmZgp
	UGQLQg9OPLbjZKIAgyM2zSWxQo43ulc/4al3L9YlyY1trMPSpuw=
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr45718364eec.7.1798750558753;
        Thu, 31 Dec 2026 12:55:58 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:55 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 10/15] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Thu, 31 Dec 2026 12:55:14 -0800
Message-ID: <20261231205519.1376908-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The LAN83C183 uses the generic PHY driver, which returns immediately
after clearing BMCR_PDOWN. Section 1.11 of the datasheet allows 500 ms
before normal operation is restored. Starting the Au1000 MAC before the
MII clocks recover can hang the MTX-1 when reopening its interface.

Add a LAN83C183 driver entry and resume callback. Wait for recovery
when clearing BMCR_PDOWN or resuming a suspended PHY. A timed-out
MDIO write can reach the PHY. Try to restore power-down on a failed
resume and return the original error. If that also fails, a retry
must still wait even if BMCR_PDOWN already reads as clear.

A failed suspend write can likewise leave BMCR_PDOWN set without
phylib recording a successful suspend. Check for that case during
initialization when phylib considers the PHY awake. Leave suspended
PHYs alone until resume.

The companion patch, "net: au1000: keep the MAC stopped until the PHY
link is ready", resumes the PHY synchronously before MAC initialization
and stops the MAC before PHY suspend. Both changes are needed to
address the MTX-1 reopen hang.

The specific PHY driver must be bound before the MAC attaches the PHY.
For a built-in au1000 MAC used during early boot, enable CONFIG_SMSC_PHY=y.
Module configurations must arrange for smsc.ko to be loaded before PHY
attachment. If attachment falls back to genphy, loading smsc.ko later
does not replace that binding and the recovery delay will not run.
MTX-1 validation used CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y.
The boot logs confirmed attachment to the SMSC LAN83C183 driver.

The LAN83C183 and LSI L80227 document the same LSI/SEEQ OUI and model 4,
so this ID match also binds the L80227 and applies the same conservative
500 ms delay when clearing power-down. The entry otherwise uses generic
PHY helpers and does not program SMSC-specific registers. Hardware
validation is limited to the LAN83C183.

Sashiko AI review identified the dependency, binding prerequisite and
shared PHY ID. A host test simulated late writes and an immediate
retry. OpenAI Codex assisted with the review, changes and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/Kconfig |  2 +-
 drivers/net/phy/smsc.c  | 47 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..10466b2574eb 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -421,7 +421,7 @@ config SMSC_PHY
 	tristate "SMSC PHYs"
 	select CRC16
 	help
-	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
+	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
 
 config STE10XP
 	tristate "STMicroelectronics STe10Xp PHYs"
diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
index 48487149c225..06ae2ea022c7 100644
--- a/drivers/net/phy/smsc.c
+++ b/drivers/net/phy/smsc.c
@@ -13,6 +13,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mii.h>
@@ -684,8 +685,53 @@ int smsc_phy_probe(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(smsc_phy_probe);
 
+static int lan83c183_resume(struct phy_device *phydev)
+{
+	int ret, err;
+
+	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret < 0) {
+		/* A timed-out write may still have cleared BMCR_PDOWN. */
+		if (phydev->suspended) {
+			err = genphy_suspend(phydev);
+			if (err)
+				phydev_warn(phydev, "failed to restore power-down: %d\n",
+					    err);
+		}
+		return ret;
+	}
+
+	/* Recovery takes up to 500 ms, even after a timed-out write. */
+	if (ret || phydev->suspended)
+		msleep(500);
+
+	return 0;
+}
+
+static int lan83c183_config_init(struct phy_device *phydev)
+{
+	/* Leave suspended PHYs to the resume callback. Otherwise, check
+	 * for a late power-down write after a suspend timeout.
+	 */
+	if (phydev->suspended)
+		return 0;
+
+	return lan83c183_resume(phydev);
+}
+
 static struct phy_driver smsc_phy_driver[] = {
 {
+	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
+	.phy_id		= 0x0016f840,
+	.phy_id_mask	= 0xfffffff0,
+	.name		= "SMSC LAN83C183",
+
+	.config_init	= lan83c183_config_init,
+	.get_features	= genphy_read_abilities,
+	.suspend	= genphy_suspend,
+	.resume		= lan83c183_resume,
+	.set_loopback	= genphy_loopback,
+}, {
 	.phy_id		= 0x0007c0a0, /* OUI=0x00800f, Model#=0x0a */
 	.phy_id_mask	= 0xfffffff0,
 	.name		= "SMSC LAN83C185",
@@ -887,6 +933,7 @@ MODULE_AUTHOR("Herbert Valerio Riedel");
 MODULE_LICENSE("GPL");
 
 static const struct mdio_device_id __maybe_unused smsc_tbl[] = {
+	{ 0x0016f840, 0xfffffff0 },
 	{ 0x0007c0a0, 0xfffffff0 },
 	{ 0x0007c0b0, 0xfffffff0 },
 	{ 0x0007c0c0, 0xfffffff0 },
-- 
2.53.0

