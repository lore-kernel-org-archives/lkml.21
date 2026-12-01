Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141945;
	b=y1rYv5bdgZmpq/dDrdBTlfZXxk66n8A1f7G8EdHPJIVpSncmQcvlKzC9eqE9XHsadAZh
	 5+z5wUsT48+0qAas9SG93Y6E7axTCYgpX+wR6AI8VbDL6imbSZ3Tvy8aQONfKaOlCxqXI
	 2Ocn9dqt8xdyW0BAWvMjQu9h/Aj2jhejKk6d3nMLiqQXbmLoA79IZhWkwto1cy+uZxgd0
	 aKpDrDheYKGTNrIXFZuWVDCZzJuKvin97h3fLyFGAd3F8OlHtil1Wg3AoN9dioUSLYLzk
	 kbF5/lzH+BULdgfrUGXejH0G3TuF6/UKITEjqaUT3IlWfqApSg7LYV35hrvOZq0cXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
	b=BDGYXbCU+F0hHoQUJHqgw8GP9iFZqgkQCt9XVmYxlkNo4Hz6FgRpOYARApturxKTuvxp
	 rek5eo8kiN5sW8g8kNtyt3WB+1YeQ0ksHdvN3VK/Ek2eDszPssXmTUv71MFgCo+CkED9e
	 ShqsiOy3hxjhQNTI+pxMIh1HnoH0L4M+l+XNWRX0LY9rIRtJh9YPaevZRhTul166qbJq8
	 NdoDWUCO7EEIgXDyg4mZ+ho0rseXmkz7is6RfdGEVHqe0JF9Jla89kdazlo+cYgtIgkAy
	 R8enujrCuT8xTdJZ7fXEnTo6NePQq1Gv/BZux1L4LDJTfNd9WUBrucI6uNJPF9K5pIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6645C606A337
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6645C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so97145945e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=a4mT7KcuX+K2i9TvtGu15nbXTvTKOOvdfPMM0G2KtP8mGFHFlS8y4Ayj2dxyZVM8sl
         AO6J5u4C1Ae1f0ns6pGMOE4WaRrgZfV2vOV6D1OWnFgY6cwVU6RcaIlvquO2TZ06OYKF
         xHYctmAEUcn40M7d+lcX7FliPf08HKZW3FAjE8aFiWWVe8sCUnA/ewhdqaUub3djdhRN
         z14y5g4bJgcV9MBebYVyWz9C7TUTwo3lRvDgXOgSV0eIX3O2zj3ecsu8Sc/OtdysT4Xp
         5XPyhfyg2/CHsFLNrgnbP8rkd4sXWGdWWJIWwggfQbF53pqiIywarf6z2p6RkX5f0bIY
         IAGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=sa6nv8ZWG5bxHHhV+1Tyn4EevWgZZ5h436XiV1wo1Byj6yrOBUyf0ONYM9fdL/jnbJ
         B4jPI8CkSNTrcPZYSRqr0esc106yVBVvRe9grqtzRuyuzuE4t00vqW4sdbLOFWSVx5i4
         htI3ZRTt+2wu4DytQJnBhowNOqnXK7wSAJj546jg1k6YsItCmncVDJj77a9abhyklrb7
         oo8uSzPUNNxlOOTg9QrW+9pwc1Qi0DJn+WW0FrWbUykaM4LcWb1UEZGZea727QHSj5l5
         46+GZrQkQum60MGOuPNy1tHU1IGHRrTCxTkqiZinUh/OibofaVOteRWSLXkD93CbwHo/
         Hr2A==
X-Forwarded-Encrypted: i=1; AL+hErHbLCO//S8KykOJvn4Ttsh0dhW9jh5AVfyFNPhPmAkHlNYix33SjCd9+SOUW19z0cgkFsi4/C7uACffLZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z850jPICJGHutdoVR3O6hAe328+wpcg67fYGa39Fizprwh8HHRl
	admzNgX5N5RwK/Y/pTamtRM89hjs3XfM68fYabtG+x4IG4eVR849NOHY1B+eWuC4jwc=
X-Gm-Gg: AZFdTZdk/SAamTXQ0/EYx3vVNId8Q3t7B8NB9nKAc0AzkjrTfmhzJuBBuuGYPdjGaDA
	+9D95mZCgRxNQZ9a1ddSfnxfKGrt5nxtQ21YTjByomZgvpOj9W74PC0KIp+kJnQrv7WgV+Mxd3r
	w9i3blb7TFvajWHygh3X2jmQcLwFmdNxdC/BdFIg2ry/z0Vr8ZA/WKvuKwoJvXBnQoaJx5elPLD
	AjY9KHDbCX/rzH//aseicnLcxw5uH48eE5Flw5NjZqgEbC+W0Fu2UNvllG9FI4pXaQ6C+t4gi8s
	uBHeS3LbbbB+h6YoXv4HnHPZbxIngseoxbWkKY4MMbNZPKknOT6y5MO3DMuI/O3TwTyukfrQKJf
	bHAaYwpiYzIGAMOUE3PLNXH5LkOK7WQpYoEXxHWo3bFdAY5dajN7G5ynBCCfc45Rh4Lu1L7aBqa
	GDjs1TKW7/LQInnG8gh8GdkWUE7/+8f2v5o4BgeVWPgnCVklngh9/KG0kVAGupcgihZFbWMq2Ud
	1aKKlMvAKz/DctieqznbBQWAfI2TzK/E3Z8EvAjivTmN1XbAsI4ORRfJGJIXQGa1dbYJEbT1x/m
	CGaSa3J9DlACsu5pB0VeifpOVaffSq0At05vfsbSdhGNGiSX6gxUkLXupiJAh6j5k7Xe8QVdQzq
	mrGzz
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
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
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the i2c_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base.

Unify the list terminator to have a single space between the brackets and
no trailing comma.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/pismo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/maps/pismo.c b/drivers/mtd/maps/pismo.c
index b0310fddcaa3..babb6d367623 100644
--- a/drivers/mtd/maps/pismo.c
+++ b/drivers/mtd/maps/pismo.c
@@ -250,8 +250,8 @@ static int pismo_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pismo_id[] = {
-	{ "pismo" },
-	{ },
+	{ .name = "pismo" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pismo_id);
 

-- 
2.53.0

