Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985286;
	b=GM+i7m4IGsfE4di+d7MJufes2UkZsztiZ2Kj4ZUK6aSyzwQJiF1Cobdaf+HjvdLOMuVr
	 uhz5OFkeDf/dwXcS3Vczh7kxfoI37QyuaJlTp18A2p/4qUkfRjLBJoTrzxwXpslxxzMs1
	 StOUi3bwE5HLqOEy78Jx6k9Wv4TVTLE3btIoutwCqxOGZNpr5H/q2vKulLfLk1bhW352S
	 JzjHVtuksXUX3wMGEJSLtvT5TG37x6C7nHhc3WBSbjGOjcOPssOgwN/hYN8ufwQrj4oto
	 J4BhMgPvz3/uG8UGUU1DTZEjlFi+TRB8FvLunzF14kmqYh+Nn+VO8KhtZCzmOh+RK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=;
	b=GeCvNOfM10raTXpOqdJOhC2HPnYdTwEUqZyrBRR+fhNCUPBjV62a1F4ksRScyhymYPtj
	 QSZM8rIUNGRNOpSo5N8MD3RgIKtKF1D/AuyB7GoT0O+WammPxMeta/9Q9cLdifDZ0cr+6
	 Nb2pnwGV8rggpqLCoY9NjM6P2f9wjOvk0FG5UJxcRKqe0CteukirJCKIF4E0Q9daG/HP8
	 PySlUnmP/00RWXfs7H9XHTXegUxylEgb1rR1/9XyJA4yYmJ7Dqzi3iJbXRRkzRV8bpa47
	 xnJ1l0y2ZMyG7BCbijOgCSEYHob5YifRFHksUyJuz9z0ac3sQtmEHAHl7Jk3pFdFy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BoD/WvCW";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF4B606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF4B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoD/WvCW
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso537010e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985284; x=1797590084; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=;
        b=BoD/WvCWTTDYR0Fc9RTjSa5yPo454JQZSJ2w84yGAljjkYkwLwauW5my+4TTBKMC79
         C2TRRXbm1WbPauEJEW213QYhXxjWL7ICiWMuJxLw9tpUiM1cQRKUY+ctEff7JAPPZvKK
         4yfKShcK2SMfgs1mZE9MCgEdbFCPvTUjfg76Dwk6Iv2tWcsaah9kKtrCyqJwJEEJEIz1
         EMJDTFmk0aZYPIOsyD2ne4hLe2GWmtscDgHkKrzRn7ddhxzk0UmoL5lP5sP7tqQ91kP2
         V/R0FfqFG78hVE1Y9m0UsHnhabXN+sYneKbxxDqAj+sSf65Esmtzwh50jLRBx+IFRfIK
         xY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985284; x=1797590084;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=;
        b=duAkUaq5Ei/uFB3dEgVd42DpFVUdQbjRblp1KPL37yveJKBNAjF2rSg+4IiE6UQL1W
         8CPB9ewYk/4r7jM8wfgvcQbNu3iWKmf3q8/+BiJamnLPK7Kc1d3eAwTGv8QptRzQ3ajd
         mXg87D6vLXql3XfhYqGGwXq/0W4WrwIW9NhvLiJ5UxMMMduhce5m2NsDfqFL13pCmTeU
         pOwGlfue97ID3WLGwHQM27GAx/Uis6gHc55nI1R8L+fDrdWxM5Az9gHhWRdf8CZjqUm0
         3/Wh11LvaBwlWF6RdYbkoRphlQ2Lz697LicimyALKWLSCJOThw8fHoarRcXRIY/oskS9
         5vlg==
X-Forwarded-Encrypted: i=1; AL+hErEnd98AtqjGstkrLHcM1erUDlHJMBMaqqAHy9PIVsjXtXudcuPW2fJg56qUzB9yy040eOf7DaRiv3Fua8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6hYPg13sm7N6IEBHmIL6rq04nBOKhK+KoxgBp3+qMlKYnBb2v
	GrtiICdb5pzv3Qmpd3YkxabPbYsv9qAw29c9Wn2tFezoMhDou6uoG5Gu
X-Gm-Gg: AZFdTZdzZ4NL/4qP1pS0T7p7I0sGG31XJKGlQqqMH4U/t6DX2cfJKwAHLJ3FYePq8+z
	S5QtFfqptGi4D8dbG643iUqehs/TpO0gSrL5uGCWiKtUzpwvM6+YvaYD074b1+sna1zbyRvl4+7
	j5LCD6Ji+gtBG5hG3kIZV70HQt3iv891eMvRwixPs8zi0RcqrHXjc2XFYHd1W7/PwbcrGmTseEs
	WsjAjFWFvKjZ8dTl6oaHLHOUeo5a3wrqjq345uGuy/vI2yk/vJ5rZiaxd8MsQzRdg4JSphJ9WNc
	hDJ2mCSr8Fu1QbFSIZLvhOAboVl86tth+0WGtUnB1MRnTYyL7vPVJAo9C4vkezJreoV8i3FNtoO
	rRrULvwdlEtOlL7NC28yGPGUsiFhTCWnDskQ1S6KCcy4wB1mW9AqMaUMxxQ5dT75reNK3TP8iOI
	gNQ+oSDwiKy7jgdne2QWyf82Pm+zYDfc9VT3ArEe040mHSjY8xVZeNWSbK1z6FHwKBw8Vl6CuEk
	tJwywp4H0dYcFXjYGKG/rNNs1uKvuAXrluyu0oKUEFpDtKlqrGa0BybbwY1JASeROVJ+MvwOxx6
	yoB9bpqhqR5wvLhV4u7MljnZpNLKt3VKkAW+W3y2OQ==
X-Received: by 2002:a05:6512:b8b:b0:5c1:a828:499d with SMTP id 2adb3069b0e04-5c50555ce77mr512817e87.45.1796985283394;
        Fri, 11 Dec 2026 02:34:43 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a66fdesm430056e87.80.2026.12.11.02.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:34:42 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Fri, 11 Dec 2026 12:34:39 +0200
Subject: [PATCH v2] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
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
Message-Id: <20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6DIBBFr2JYd1qhKtpV79G4gHFUkgIGjLUx3
 r3oBZpZveS//2djkYKhyB7ZxgItJhrvEohLxnBUbiAwXWImclFxkdeg0QrJBZC1CNjB5D8U4C5
 rrSUWumk6ltwpUG/Ws/fVJtYqEuigHI5HW3Jvjtb5iI4mzj58zw8Wfgj/xhYO6Uosq76nimTxH
 Kwy7yt6y9p933/hH+J01QAAAA==
X-Change-ID: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, 
 Andrea della Porta <andrea.porta@suse.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Artem Martus <artemmartus2012@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985281; l=5193;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=n76Y9Q75/MuhhWcOW6xets7WhEvuT7hVAnDry9YCv+4=;
 b=Jz18NcU74V0LN7a4MFQt5ZM39FPCxiI7CGyV7xnrYy6vpK4rrV5Muv8AXANuDhZ8kfJ6pvNty
 tWbYKBfgFhXBbm1nqZVgl+NNQpFIebIVd6iejSnCCT1kPdgka7m2nAa
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=

For non-removable and polled slots, sdhci_brcmstb_cfginit_2712() forces
card presence through the SDCD test override. If the bootloader left
the override disabled, as U-Boot releases before v2026.07 do for the
Compute Module 5 eMMC, card detect still has to debounce after cfginit
enables it. If SD Bus Power is switched on before card detect reports
the card, the controller clears the power bit again, and
sdhci_set_power_noreg(), which caches host->pwr, does not write it a
second time. Every command then times out until the core power-cycles
the card, which delays eMMC detection by more than two minutes.

Before powering up a slot whose card presence is forced, wait for
PRESENT_STATE to report the card present and stable, similar to
SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE in sdhci-of-arasan. Check the
override in SDIO_CFG_CTRL rather than the host caps: the core adds
MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO without an
interrupt, as on the Raspberry Pi 5 SD slot, where card presence is not
forced.

The problem was diagnosed and this patch drafted with the help of an AI
coding assistant (Claude).

Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Tested on a Compute Module 5 whose U-Boot leaves the override disabled,
with the same check and wait on the Raspberry Pi rpi-6.18.y kernel:
100 of 100 warm reboots found the eMMC in under a second, with no
request timeouts and no warning from the wait; without the change, 10
of 10 found it only after 134 s. The tested build differs from this
patch only in the helper's name and in using dev_warn() rather than
dev_warn_once(). Mainline has no CM5 device tree yet, so on mainline
this is build-tested only (arm64 defconfig, W=1).

Raspberry Pi kernel pull request: https://github.com/raspberrypi/linux/pull/7836
---
Changes in v2:
- Wait only while SDIO_CFG_CTRL shows card presence forced (TEST_EN set,
  TEST_LEV clear) instead of on every NONREMOVABLE or NEEDS_POLL slot:
  the core adds MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO
  without an interrupt (Sashiko AI review).
- Warn at most once (Stefan Wahren).
- Shorter commit message, test results moved below the --- line
  (Stefan Wahren).
- Link to v1: https://lore.kernel.org/r/20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com
---
 drivers/mmc/host/sdhci-brcmstb.c | 42 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7c17a3cd6a6c..e4171cf8a7ad 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -293,6 +293,46 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
 	}
 }
 
+/*
+ * cfginit_2712 forces card presence through the SDCD test override, and card
+ * detect then takes a millisecond or two to report the card. If SD Bus Power
+ * is switched on before that, the controller clears the bit again, and
+ * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
+ * time: every command then times out until the core power-cycles the card.
+ */
+static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_brcmstb_priv *priv = sdhci_pltfm_priv(pltfm_host);
+	u32 forced = SDIO_CFG_CTRL_SDCD_N_TEST_EN | SDIO_CFG_CTRL_SDCD_N_TEST_LEV;
+	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
+	u32 present;
+
+	/*
+	 * Check the override itself rather than the caps: the core sets
+	 * MMC_CAP_NEEDS_POLL after probe when a card-detect GPIO has no
+	 * interrupt, as on the Raspberry Pi 5 SD slot, which is not forced.
+	 */
+	if ((readl(priv->cfg_regs + SDIO_CFG_CTRL) & forced) !=
+	    SDIO_CFG_CTRL_SDCD_N_TEST_EN)
+		return;
+
+	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
+			      100, 50000, false, host, SDHCI_PRESENT_STATE))
+		dev_warn_once(mmc_dev(host->mmc),
+			      "forced card detect not settled before power-on (present %08x)\n",
+			      present);
+}
+
+static void sdhci_brcmstb_set_power_2712(struct sdhci_host *host,
+					 unsigned char mode, unsigned short vdd)
+{
+	if (mode != MMC_POWER_OFF && !host->pwr)
+		sdhci_brcmstb_wait_cd_2712(host);
+
+	sdhci_set_power_and_bus_voltage(host, mode, vdd);
+}
+
 static void sdhci_brcmstb_set_72116_uhs_signaling(struct sdhci_host *host, unsigned int timing)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -342,7 +382,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
 
 static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
 	.set_clock = sdhci_set_clock,
-	.set_power = sdhci_set_power_and_bus_voltage,
+	.set_power = sdhci_brcmstb_set_power_2712,
 	.set_bus_width = sdhci_set_bus_width,
 	.reset = sdhci_reset,
 	.set_uhs_signaling = sdhci_set_uhs_signaling,

---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>

