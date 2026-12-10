Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903360;
	b=X3kzBTFXqKABVmsWaIk0U+y7CTT2xE+Y0K5MI9V/UrONXDH0WG9K3gpDGCjQy80i+EtI
	 /A8/5fb6coeSXDPzQi730d1wezIs31leXYdZTawhWU78FqNx8XgWyeGApoigdJp/6Vq/b
	 hHUzpnvyuF6/xz0HZSAF+qU45IDuoAsMiR2WfAEKPVChKa0XaczhT1EUJG1Wv/GVAwTs9
	 gg3RW3QOXTQWGjIBetBW8XyAC4+cyVym/TaibSS8Lo8Z5/Gi5oeRGkSpQ2Dk3kqRyZnfR
	 9psRLQeyLRb31WCCFl+apSBpKHv+/0Taydvqun66nV1a/JwKPVI/8ixJT8z7J/WCBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
	b=nZHxkaazPFK6K//5GnR5xZMiCvkegzAbEUOCUGSFGM8WDnPzxPRr0AwpHMrqoaAEFdgR
	 /pRNnjPVE+Nntr8jOg2y34CDavKEMRe8Zzp/x9wXhrIpIbJJF9OQpvEBXuNoxZ7fa1pPa
	 sXaJzWD1ZUgq+mBFSSyEXwVeDsOTKasUuBK+kM1nIIe+f8JwkYBpLAA5iCFQiup0mwvnI
	 3dT6aT4UtRMmeOvD4p1gCAcZMr/psJ38gGFJsiGpCJ+C9kG1288FNRPD0pzdtjyxw+Xly
	 XTrOmFTMPOqf8y/eKc5WTFRo1HMojm1uxUZNuT9tTX0/iFYzNUt7nQzCgnRPAnAKd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXLjOT2;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A3E606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A3E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXLjOT2
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cded3aee68bso501073a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903360; x=1797508160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
        b=HlXLjOT2gXjo6G0aPyQ0E41WTxXQbHvngoMjjUMOVm8R8QbFS16VBekB62w6rO1W59
         O4TvB5ECRJmNvnywmnfCCNCnh2V9NPxs61CWn28gDtf1m7zcy1ZmwNUZ3f2KGGgPP3I1
         1uQz5ixP+dsJuVK+wSWSV2IaL65RatIdVEJr/inveo+CDFpe74TjPcHeNmz1J2hSFmNZ
         B3yyui1t4joydqvSpYBDC2NcDNpTcbfR7T5trjATRK1Nzg+ZLfJ80VwVj0H+xwRsVlQZ
         lchLrNn8PnfGFbbd9da2G7GehVSwjoKWG8r3J6deZUNaf8Cwkww8kUIkmSvyn56mH264
         K+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903360; x=1797508160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
        b=SiJ/OLH93Uyu+tjRi9oVqU8H7WhUkrqWhgZfCewV45AHxiyPE9T4S9WZyDd+W9BKZd
         4uliXFhuEBNuaVT3o+1nhD6F4AddRqRk1OpGmvd9AP1n/0gdkVpu7qmwUXiSM8jrSobt
         Z8gQGtfHgwGteakGgh/OBMck+Cuv0ejYck19IzeUI3vfCfEr2NxArFGHPEV4bFr/VLcS
         tl7c4x9BdKeVKbiY5XrBjlfd18VDDPV3ik91KePXpi+JqvXn238fLwRo80Nh96ebQa3w
         uYNJWKBg2mfqdBtm1TZ9GBijvHgC3umdPm5P5C4DeRFJoezPQsg50ls5RRl2e5eL69zL
         Iv1w==
X-Forwarded-Encrypted: i=1; AL+hErG6Ai/84T7AiFCYGy5/jcKr+Ks4vPvVOpjHT+3XEl22+KcwUs9ZsJM2eUKpttTxiOtk9m2iFd1qw1DPT84=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9a+yNbS6e4wBNGlFblomSRQvuEFVD2KrRKcbARHmf6s8A6BWq
	/K306D7EsVVqt+fkOm9J+exsmyQ0Cn2leacuwWkLzgF3bZsff3xjEBNC
X-Gm-Gg: AZFdTZcsojtpF8+xMp1bJd63fud8BA6KMVD9/1JZn3F3BjZB1kw9INipzaWB0kENBMP
	BLBzfksw+v5VmixiHpYrPZdVn0RFzW4elQIFOzUdXMKtgaouvrp+8tbESc1yOS1aRCBJXIonY6i
	gI9mhbWOHlaq125IXpQMzWh4dKUIaqijVpwuJMNTProbwvedn+lYsXNkFVHrHsN/pT3ILwtWwct
	iwE7or2srAEPTjW0ICe3jFsVk6yblNUAmQxdB+0QnYFD+v6M4jq0kBs94r1FDmEM99Xl02iDy19
	FGWheXCSANMtuUVLkxC33WCPBIrBuombjcOHc9X4qKDrK0gSkNae4gGR9Z0IsnaoFhLJJ27WLHC
	RUjtdb/2Ha+ypcEzMYkmhzNUfIHSMJ2bDAjIEvTeShaUHfo/SUo88RblDliNWE48ChHw7t4zPwS
	9YIcPbm88vLNIFe7P+tkwBlsiShviFesaGDSgRJe7f17lVufsXHNUhn8FSBwC5+Z8hd/znjO+Q+
	oTP4x+l+hh0QrbojeZKOvwQ6X7CKoWqcKAF+tl5SIZ6RZoc4v0o3TIfMj/w5CoRJX4GsKBPRrzj
	1xCN6GNORrIyQqbAZyp0vgfhXYp5QyLX3m56IfV5+bGrkMoPW5w85XHS9EicXj2tjJL86ZxcaWT
	vlCjd6SNFx+1p0YsprBNslcq8T0o/Cvi1xdiIuHcIa/nYseCLi25HSTU0ZJWtQp/fSQ==
X-Received: by 2002:a17:90a:e188:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b89cf87d0emr1446997a91.17.1796903359746;
        Thu, 10 Dec 2026 03:49:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:19 -0800 (PST)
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
Subject: [PATCH v5 10/10] ASoC: amd: yc: Simplify component registration
Date: Thu, 10 Dec 2026 18:48:05 +0700
Message-ID: <20261210114805.355101-11-phucduc.bui@gmail.com>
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
instead of checking and converting the error to -ENODEV.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/yc/acp6x-pdm-dma.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 99977b44bc9e..057ac5b35894 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -390,16 +390,9 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp6x_pdm_component,
-						 &acp6x_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp6x_pdm_component,
+					       &acp6x_pdm_dai_driver, 1);
 }
 
 static int acp6x_pdm_resume(struct device *dev)
-- 
2.43.0

