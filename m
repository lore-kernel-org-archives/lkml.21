Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383041;
	b=GtLYUzOFb7VwhB29/GyF8SKqskx4g8QB63sM20cG+xz7u7EVYHcDq4QAwlS3LgGneAOU
	 CvLYmwzdWVbM8dmX9yEEusY9gqsHvS9EvBm3bL+YJqf3+jA8M34tTHlXHGW9hfJUQR0sP
	 AdOhkO3SmgR7NBK7vSSeKT6sQ3tAV91Aotyopl5NfOoracuUBxJYo/rD5M6r6rBF8oD8s
	 Lne0yEDz1+YvPtCb8edmtOMdSH9PHBGgjCdRxvh+6Dj7Bccs2MUUGYxYoaa4DseL6UPvZ
	 Vbx3V8as4FZs9N/tSTKB4SziktQ3z6bCQd4rqkrKI/HuLWkFFujLN7rTSI07JutBMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
	b=bvVZkjMrTVqHMJL/Zd5Di4ys51JVc1oTf3SgD1GSZWpgCURJrnOd01PCoqFUA8W7Rupj
	 V4a9ztS3yMoHnn3Q5hslof/5KBcakFmw/S9jvmffCWraBedXhNHk3OQDefggemoYtO/+7
	 mPKXWA4sADiSPoyCO5vyq32OECtuYuE1UjJ9Ni6yDq1FhBF72GB/L3bXTRJ99hN7eGmnO
	 QiTFZ07Yjc+MuF5BZJlW7rspCdjVYZyZ2diQQpJKdAdoWN9wRBo1N4DDKhD6vAsZy9guK
	 tTXXlMYD3YXK6hfnLqK0j5ptFPecydbaZOvTL8Qo+CxsdCH9rk8hXAvemsVSOO8UTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8h0PWkL;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98175606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98175606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8h0PWkL
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so396674b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383040; x=1796987840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
        b=F8h0PWkLH5z3ilKgRFIqNrTAUY6CURoxFYnW7xinoVqaXb51W3KAnpttdBQcnlJ6YL
         M8X/OterWpT0ssPMBmZWA8yBfNGt8JXtDdsqoDsO01MkTnfFWJbEnkMNF7wgxgdDDfzh
         NehR7+gYnQYXllyvPpomrRrK9o3tn/cj+BC5KmWlrFByQOBBXnpCZdOZHjPFAX62iJuK
         AiZda92zVKqonqXCqMHIrf7GuUCcP6i0s2PB2B/y8tueeYbGVUDtZhM9UKZAkKlbH4dy
         cDmm+a8oUcYZXLOTpg2Z6NvcMobv9hCbgzB1OE8vGHCp7VnqzknCDNWyf4NT8lEHyGBV
         QAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383040; x=1796987840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
        b=glP2GCzexCA5ulDrPwsT5g5GaWsVht4wr67S9hSGePV/R3GlVlDFoV8aEoZ+itWE3j
         fTxrvWqEu52ISY+RZm3uymGsSi8Yh2s0YrTI3+GeAWPSxIdycy4OVYQywTf1SItd1pVR
         hLTojZLfov55b70h9552tQtFmUBq9QfzHYWv/S/amQdb/dzR07Q+pvsdahAe46opw6u5
         dxQvXmy5JAKkPiOmSf8kgnhW2CaIc8YzMhQ/azGoLhR5RufDHh2UwJK5rr91f66s6ssN
         5NXgGr9k2YI1VL3YmiHKckYNXDWkGiSIJKro9ZY2bQm7OhBCqWsvjteqEMb+2E5Kdv2B
         yJCA==
X-Forwarded-Encrypted: i=1; AL+hErHfpEW+DyOemVvOAWahiqA4JA+qGijDWZHkUHwvu7qyBbwwBFD0LL4swk6cGu7foZqeOR3TUgXQasQiqUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/shh5Bz7e9Bq2x/5q/dkSwySgPZHZ0BOUyQI9q27CRHb3Pb1ge
	z1arlDIcLV6OEl5srPZ2mTPqo5Por/xPVQSRNmJazH1eP73yYk3yPN1Y
X-Gm-Gg: AZFdTZcxH/iFN6BQA3OrHhd3cHZIpiAK7V0WMGlrpMn3GtyxYh1aHEZEmEbwMl9fiM2
	08kw3EJ4e3QU1uT5JZvHcd3SMmMI3DGbkP0zHRrylmZ/JCL/KItw+czQW8msFIvqgxpx1p3H41i
	PeJWPxI2yjLf1X8o6MIA/Q6KK9owMPwcJa9SCDu9fN694yx1zqM6nsyc9lNu90VCSB+s+nW3XHh
	E/h+i6Dk6hpxP+KaeXbXOWlVrICi2/DLgRUGc2E8pBpoUFfVYyFVe5sXhk5Ux9vj6yfyUvJ9jYu
	wdoiYJd/QVprt6MR9R/QcxKyPN3e+7ap0OuacCulrq8SlTp3B0uyI+r7nBF5exC345j9PaokOu5
	S0DkdonK26mkBwEyL9mZyuA6rExzC7HvVkJvYpOOeP+XIFDTFQDZ7T+0MkKM9zKWH1+ea3TZHA/
	GXkqWBebwINhJZ/dZ9NHtfxI8Xbz9TlEJmqRTdz3CLY83RWAhluyof2fRD8wuVZQeINwrd6iDMO
	gFsFe521DdCM80yZeFYeU45rJY7WtgDhuexdgvOHJzd2sZb6fwcfbJ1rK5/iYoe3ffhvPl9W4X3
	LTslaVjkH/0EXkA0kiutwyuGXCpe//Mus3YQfBDG0GCZ4ZQpV3NXC8DiamCKmcXKsGzSVBjbMNi
	flE9hc3WnK+9Azr68ypIJjSUYq7fF42Grj/7GVkvPtXD/
X-Received: by 2002:a05:6a00:a87:b0:89f:521:8089 with SMTP id d2e1a72fcca58-8de2ca4f854mr1574064b3a.19.1796383039865;
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 4/9] ASoC: amd: raven: Preserve probe error codes
Date: Fri,  4 Dec 2026 18:16:39 +0700
Message-ID: <20261204111644.63432-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 1555157d8316..6842b7cd22ef 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -419,20 +419,16 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	return 0;
 }
-- 
2.43.0

