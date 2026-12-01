Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141965;
	b=3UNFleZYBmkiDgQ0vWVSHjD3jpXK1eV4J2fpWuTWEQWVEMaO4MONssaUuBj6tfzxHb0U
	 V6cL8Lu3qI/iQWlH5LAtJxVjp41LgXgkIr/f6kpzEcFXRyJzLYRnv/18XQvOsv6Ykj+oZ
	 4wTDCC88OMMgW0HazRlANCsp//rdZx+WP7xzIwgO4pza2DQtsbmM7uistfnnKvpCcs7Bc
	 xAAcIem4e5QeoZxYb+0dDjLfdzuifRaKRi+eyomelrMhey/C4KcLNsD4IY7l2x159/Q6f
	 Yt+bgWtgsUnufKqVb5e+cmJXzq1Nww9UBL/IJMNYnPoSgFH6vjPIWlg+/p0z4YJ9Vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
	b=iAlZFwKYvZx0UR6vnCW4zY4asWLO8kCdA2vAFk21S94UA8gNeAHKvG/xeDWo8WcXxjlz
	 9PxJwCIDBuoXZMAP3fUwfTqWR9a6C5H4hCxN1pWwQDxC+0OS012AS/FiA8bFPMBRvAB7O
	 mzTBzs9UQilH61htwm+Vylb52PnhE5YmUZmvNSHyQXsQbZNwadrf4tUhlQPcdPa6Ng98z
	 LdoAzTHyj7y+eFAhdSm34uIQSYvm+XIyDAaLEaFiifwnZoQpX9PGP+cvCEBpYmPQ6r4o9
	 rPp9ORpXyV07kGFM6BhewC3fxbps/YthjnhrKtEcaN0f+9x0ti1XCpzCkfqG9XKFboQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729A8606B95C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729A8606B95C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso114696045e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141964; x=1796746764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=BfJvFfnmRvFXvDRW56cs2EtIqusGDWk8NDiSU8Op+HFPFxSSyQPBJGm791PkHQeM5W
         G27ir6tr/0psT/Q+9RgXtxubfJkQ5+ZNeoykxs8aKQQutPUM3GYmRkwwQLtnWmVc49pW
         51eS8bM0i7jRKV17AmgUHGiZt6k+UrWUxSi5C18Ay8PqwR/+NuGUjITKu/vGOb4tNxKk
         beb6CRlF/S2USdFADu53LzpvB9r78awiB+dFJj9+vXuTO8NGLOz08/UHlmuP5N/MXvtD
         SjI+71XmyPpc5AN3ORutVmX4ECpr3wdWtlft8HY52BCKczKMDwPWWlsX/jwEHK3etoyB
         LMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141964; x=1796746764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=q6WtvhpjT9DUfpWB1FpWC5wXRNcsXi1hAQtut10dzwBlzIKyBW5fYdicOEk0AqyhH1
         xGnHWws3YKGSbHPODNHl3a6t+/h1YQGCyA9fu4BEgkD4jMPqA2ewXVT0/BkifQmJVZBg
         hQKZxcCI5ogrFCrvFjBdTMz84U5mBaQ/v2iNmlOT0Nzlypxxa++PT61rE8JKs3CJTlmY
         95/KIn8ylNYS69mC4sWX17gkTu/oSddljBexBbnOfAExyNf2P0ewFSiQ5XrGRwktIIT/
         s1og0fcEqt38gIxc1qaE5p/04gPcAzF1kn2N+O8TOf62PRZGTzewPOOQiDBtEkBMUcSa
         1vjQ==
X-Forwarded-Encrypted: i=1; AL+hErHMAeswezVU462Ak/cb2fe9a/clkS6NIdUzCzxMnVR2kjqCNF8mQ9EtTZEgGlFrrMskdtKXE6knkVHfJww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f/iEVBUk4c3IVs4LkwlRIzVdsxSDqpvcQrF+Cj5yBiwtCVUQ8
	qKMa0rT2sbyolZt5eAAeq9wDDi8tpogPX3bJVz3NJEtmg6D3e5ItmEfF5nFVvd+18c0=
X-Gm-Gg: AZFdTZdm4irXrlffj0YHdso79CguQCvLhaAlORxVcotQ22iFxlke9f17SXBFvFGVJdn
	OgpMBdP1rn+4r3lhD5UGwR5q/rmC71MJzTVw7q5iBzc9onBe+kASBj0hHTVtEvWj1NsvlUOGtzP
	Csj8ykmemlCDUvZNdCXBwGTuSesPGuLahjuBdeL8YADmu5piztUbE+VNin1ojxNV3zrrhKzzT36
	hTvw2mX35RaYC2q11Dxr3D02L5b7wKnZ/DbeBrzM6IcEbVfwA79V9bRBNCpSSP+Y5la4/EY9HK1
	bd3DaXDMru3KMP7w4GszYLbaanfhsgXv+c3MmYML4UrP4vwsQptobFAqfi1gOa+KxXG8xLtMuMq
	cabTDKOPHPrDcPLr8hTZftz8e2O9A2IqWWKkFPqYI3C3zGhMhVZufOJVD2/0r6lNuY51w9kYvwt
	Mzkw3QGuS0QMwS8kT882yFFpxuO+zkMW1Ap0IJmlqeqSAvQS9GUMr2E64rF59KfvAr0V6HcG1T+
	fkbha1fENmEHnJAX2Zv1fgfkzEMwfrML4xZdMJiZd4sGlp1RbK+JQX0TrP3NlKX6oB6EWqfubzX
	r3kjqVXlzUZuL9TWpyIVeRDVcQ8Khlbie3vk+0q9H+yZTUxwfJrzg7trFElhW23gaeE7gaVGbO8
	qXh/o
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr716199015e9.9.1796141964006;
        Tue, 01 Dec 2026 08:19:24 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:23 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:54 +0000
Subject: [PATCH v2 08/10] mtd: maps: Unify list terminator for of_device_id
 lists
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-8-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=2078;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=S4PruIDgOCDO87SqFCkzO+DoK6KLGMDPT5AWOnOfdqc=;
 b=YXk4wEAU4TKN44xsQi4oWfKttOSO/SHiC54lStPgCJ5Y19ZL/aRgwDFirC+X8O7rNsfWwOa78
 1JVs/J0IqHtAnjSezCsU2TOuP/ANuKgy503/wQvVnuuy2zE1a49IJEo
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/lantiq-flash.c      | 2 +-
 drivers/mtd/maps/physmap-versatile.c | 4 ++--
 drivers/mtd/maps/sun_uflash.c        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/maps/lantiq-flash.c b/drivers/mtd/maps/lantiq-flash.c
index 519126abb9a5..1ee15d50bd7f 100644
--- a/drivers/mtd/maps/lantiq-flash.c
+++ b/drivers/mtd/maps/lantiq-flash.c
@@ -177,7 +177,7 @@ static void ltq_mtd_remove(struct platform_device *pdev)
 
 static const struct of_device_id ltq_mtd_match[] = {
 	{ .compatible = "lantiq,nor" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltq_mtd_match);
 
diff --git a/drivers/mtd/maps/physmap-versatile.c b/drivers/mtd/maps/physmap-versatile.c
index 2e779111bf79..9d308c4f21e5 100644
--- a/drivers/mtd/maps/physmap-versatile.c
+++ b/drivers/mtd/maps/physmap-versatile.c
@@ -58,7 +58,7 @@ static const struct of_device_id syscon_match[] = {
 		.compatible = "arm,realview-pbx-syscon",
 		.data = (void *)REALVIEW_FLASHPROT,
 	},
-	{},
+	{ }
 };
 
 /*
@@ -77,7 +77,7 @@ static const struct of_device_id syscon_match[] = {
 
 static const struct of_device_id ebi_match[] = {
 	{ .compatible = "arm,external-bus-interface"},
-	{ },
+	{ }
 };
 
 static int ap_flash_init(struct platform_device *pdev)
diff --git a/drivers/mtd/maps/sun_uflash.c b/drivers/mtd/maps/sun_uflash.c
index cac780cd23f9..2960cebdb0dd 100644
--- a/drivers/mtd/maps/sun_uflash.c
+++ b/drivers/mtd/maps/sun_uflash.c
@@ -138,7 +138,7 @@ static const struct of_device_id uflash_match[] = {
 	{
 		.name = UFLASH_OBPNAME,
 	},
-	{},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, uflash_match);

-- 
2.53.0

