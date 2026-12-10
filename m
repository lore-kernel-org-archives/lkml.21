Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903317;
	b=t+OMGzc0xi8yDp5QPmcxOYEH25hubO6Lhn5xVjlpD2szM+XwtkEeQHDaSW4uuO042sYa
	 gJzvx5Fp0FYqFJmMUt/NhS6UO6TyNGLpcsT6eUHFyngYImMCe/OL+yT46ASmz3L1VwcIF
	 X1ND8XqfCSGVA8H5rXPGCcJguChdZouTh+Sc0W+weuI/+KJFxg4rDKjQHaSSH+wBW+jMb
	 Va06ao5CxGOSI1lNjQYo7OgWsuXvZgLoey+BX04HvLY0Xqrr8Y1ZzipitDJDaB0Q3i7D5
	 aozxw+EGbKt+DNsawLfX0u3zp7IB+eAcmz0vCDlyE9zmq/1rB4crqbv7e8Yt2QXauFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
	b=b3ndWy+dxooUekrmoLRf0F09y29elnyGB7l1M2PIuvH1ODBZyhgDpmH9f6DBBqnu4vxT
	 8SNhV7n2glbtGqHprc1gVgBB9G8x2m0Pns9+eFrFvTe+EMh6rjP3yhsTCiPf0uUT1Mq2l
	 Rve0JCZW1mfKZYoNk+cfMnwSxg2xDhKcPIvp41ZUZx1bfRei0S2OBSJ9eaOk0DV6tmGKy
	 poFpAJplBkknntRSDfyQkBDUtfixrpNcPEA8tSs7sSs6/vOd2Rw6kzY05RBE10NW5a6Ij
	 Afy1RfXykkMiX7Nl8stVTo4AegOHPRPCTRNZe/YxSoOXDh3rACoBPt6o78LKOOM/b8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVRy341+;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B64606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVRy341+
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso17061125ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903317; x=1797508117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
        b=LVRy341+VsfvaOkEEnLB+TmCpRl0iv1cWT4VZMkjhC5keyb/uMJ3ZKxL0iDTx+SyEP
         OIXA3R5I2aMe4TAdSvxlGT54btzCn+C/4OvkBk7/P5r3XRiWjg04M1eFXh2krx6pF0Ce
         I38nyyaGj6NuqJRTnNSz1yOoUjCxxZuRRXTwptf/1y71RgeLxqBstSp9mMf5ZmTn8SSO
         QpMNqXi9r2wsQZRoAcIZqgfwbAyig3/kraowEMXvDXWaYLb7zweMYnybTjB0Z7chVoys
         2E0bfGaImrGzt/46vzPv54JHHQ5FUxp7FdM4Vw3hX/zqXZzsq4wntSJO7PIYl3cK+wed
         sDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903317; x=1797508117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
        b=nE4nIz5mdobgGP7DiJiu41N3+SmAyembB4aNP5mKgomYaexXDlAOQ/cInh89vBLzkE
         bQoCACkds+7ZPQ+jRpzKv91bFSNPcSbpeEhO/OUTQq6dQk4SujVAdwInPl/7Fhh7SQxJ
         DhjW+o0TelVU8ivoxyuOiX8sCk2b/ZGWyCsJHOkgSMTm7fDz4zmJ5qw9dxoE+YVfI1gg
         MdR9Cw4rSYGStl49eMYV04mIBS6gBauwmBPKKSDFVgpgw+mFKTavjKCDyYz8bG0eNiXu
         aK35FxMg0SrkFPzPga48XnUrpB1O7oMLUGIvxscuMQwn1PfkSh0Vz/9Feip3N6777NtV
         A5rQ==
X-Forwarded-Encrypted: i=1; AL+hErEpMBJ3H5LSQ6sm8MLV5d1RJbdvT8RDaM/MMqqy/ALWVS4CPCWqtMK5kqBsUi+I9tH7o6NPE+x0QXvqIZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGdbZ/HcMvwmhOuvxUiB0EUShbYu6s0R+DRvjNVer3N7f5wWYD
	FV3fZRsDjmI9d+XawqAEid18ImhT/4NOsxb66XlRCGyjV2MvyNnXFGdT
X-Gm-Gg: AZFdTZeu9mafaTdDVHHYQGKD1paxEJtnB9Z0Fv1K3k3HhFmxG7jQC0W3iQjBW1mL0rv
	iH3TXstOnx0zupvdrHkdfnHh4YNhRwkBYUhqdDLwyh+LQqFZtypQrdJxwy52PfaXs+s1ew2Oo+H
	I05TNs7cYjuz0ONLb3IBkRaNJHFxXSR4zhL8IphLke6vnrybWGUWbBQYdtBeOlFHfaGV6RvyDrQ
	O/IsXmgnSgQ/UbXpf7/MgG3l1av7dN4y+Ckq2hSBdDHaEUbqia2sYnEinoBKdbY0jnlNsaddYpx
	FMaD4xpKDYHYzaX+A7J9CneAXnBJxD8/jTI8tYpuvdd7MBbf1loxK9G+MnfuRwgO2qM3XZs8Eji
	5X3x9xlrDE8WKn/24vBwUwpiicNKYvaQpHcJ2v/P3iGnCSbvx9vtlEtQm6C0hC7QOr7PEWNr00H
	9jJftB2CfqIfM2HMpTAPwtKWVAaSao3jaK6KCrbLgXgfemMKX1AWIBhgn9rmi2ThyCdCi7/Xf+r
	1irt26M72Y2sbTuAU1qRWk+P073iKXneRdGCthsIqkdyfYstOvDSsrKu0/QDkr8KVH+G5l+jhSR
	2XpBx/aspP2tPqzFuUeUjHN440dehKfGWx8zhrZ5FlXzQeJdyeJy0OmBkbsh7Ug0YUxjMNut8Co
	QpNCOKsAhAB6zYAq6ZJMP1/1aRAWRAPYtMbK/9lyMzhke
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr62077535ad.38.1796903316915;
        Thu, 10 Dec 2026 03:48:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:36 -0800 (PST)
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
Subject: [PATCH v5 02/10] ASoC: amd: ps: Simplify component registration
Date: Thu, 10 Dec 2026 18:47:57 +0700
Message-ID: <20261210114805.355101-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 13 +++----------
 sound/soc/amd/ps/ps-sdw-dma.c | 12 +++---------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 6e2e08c097a0..bb5e79c6f519 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -397,16 +397,9 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_pdm_component,
-						 &acp63_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_pdm_component,
+					       &acp63_pdm_dai_driver, 1);
 }
 
 static int acp63_pdm_resume(struct device *dev)
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6b78b2d49b12..94f5264d5c89 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -681,15 +681,9 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_sdw_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
-		return status;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_sdw_component,
+					       NULL, 0);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
-- 
2.43.0

