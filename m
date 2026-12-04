Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383059;
	b=inp7QmwPipoO/GSAnByU+VKfAo5rDksqqw2JAxHqy7wJQV2V0rHeX12866t5FxFiKWWX
	 ob92I1uIPBoSADwLAhbHYD23i1YsAVR1anaN4LWAFvR4bdtSdYeH43IdXb4LEk+WzGir5
	 6ksswtBm5qso1/m3sV8hBgaXfTecJlmdXK4+fWyLswJuzgtAdHVo0H/gwumfOjwkYkfkk
	 kwt+2WJEyKG3iLEAzlZgaqpM0Z7Hqpdlb0eFHuD732/BC/bHfzsgby07M5Irb9eXY69zJ
	 c5Xx5D97EZhbdzYhV9Qi77k9G1xbWuKh4/81sRUDVMnXtM1tNjGian76Wa9cpLdWCbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=WlwthfRcywo5pXJvfy+kWie10wA0hITieqxXF8b6mrW2PSGrosX9FpB8NEQ75JqffC1d
	 M3G5T6Wyv0bqAIOAX4cE5BbICFlPavec5lUxf2AF0LzPf9VQjgl64lFOGNeUzGGpBOeIu
	 bDjUmq4lvNg+9ENBckjIW4F7n+ywixfl6KNe0XNx73DI0plYrSTwZmv0ukYcXaVV+4z4b
	 1gOIfLfBpRPio+R4MToIdD9kMkdZ6ndmAxHzeGcQdyGpaDWKV1tmVoaVBTzF9+RzjtFB0
	 W3oTcMkqxODZvbU2r1KA3wCKw1sS0uzWivZOzJQf7S7v1fDavzi3B149CHPI1u203VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrePe94I;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B410606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B410606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrePe94I
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so468119b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383059; x=1796987859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=IrePe94ICZgS09GuQENnriDfGxLaTkD0dJN7D/ZTH1OCYLSianO1Lbha3MZOPhgZbi
         kG3KOYZuTgAf6ZDohI8btv6DD2evbvPvXoxtSMA3s+oYUGQQGRGenqRPaLeJQ7LRtNG0
         LxTC7iynOvIxkYWVplCC3fRJrU66LUaN5P/aTfehgFeXjlBzgu5qiQ08uQnNGpMWOjYE
         wif2AQvgCR1J2VjdinQuhmyFVuWfBz6Idike8XvOOBEBxtgOAowmg4sQyB/VOcc0HISY
         5UlRWfCn94jCiAraD2YIl4jZEK69RKKQw3oTFjnuQvOz7tiZ4odVTrG2M9kqYnSz+NAN
         GDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383059; x=1796987859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=OxCsmbGae6uZmQUaXVHdOMi+6mjNx7Yrtg5iL1gsKXyhwwZEQUoqPBhWRQyt0WrXzc
         y2Jg/cYpAYENPe3R8F7K3mDj4A5EnDgm/LU4DwtLVl+a20lKvgVa6d+m84yCxexMZhv6
         2mi4v4B/EQJNKPPzG+k4C0Y1wUMq0f6NAsyGfS5/UXyEZCGD/GaQ9N2Y99V2T+44II0j
         TKL0N6f/KHrS8C+LxYIXEG4hL6exARjnSpZDp9eUD4gl2TjI0ry55rGv43sZDH5Fkm89
         n/v7aKmhXihLvxgE0l2eSCox8Uy8xgLSXz3B+KQREZG4m4fQNPwIOQcXMI6X/F+Yu1dx
         QHCw==
X-Forwarded-Encrypted: i=1; AL+hErF+p3zcRuDk3jM0yGn13sQvcLigPHyPaZmvAQN3ZKKhdouJHP3tS+hLk7uIgkzpStY7yr3DivEtdezep3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xdcrQI4fpg9EKb9g09TtZlUDfuxKhvV+RJaUowtaraJhOjpWl
	g9CgBmXtoNNNflu/wycFlGueIDi4+vZ0BPOW2O/8f/9C1uoxk7sghZUZ
X-Gm-Gg: AZFdTZcnPSKbxPximl8VOQbQ9l2Ch8rt3ToTHxZ5T2CLLD7qpvIA/hCSYG6RaWgxXtD
	iKl3jvEk+2pIcTNhzeX8PFj9C5olAT8bIIOUbDLLi5ZCJArA8lvYVTbHqcLwa8brO1YUhZGBRaM
	3ATNnWiafOAgqoT71Bdzp2/zr19HhFspRhNPhVoyDT5CwXw5CAGF9B0ZbXgvAmQEUAL/jVfzwWJ
	Fr/SYdUBozJELdV0mWJ1MigL6HZBHn/quijvZ+elnxFNh69J7jUirEmQZwinyBpF9gFs/A3E2WE
	Dp/SGcgTgrAX75tu5djfKmY0ZlKJR6Wd8Y/WYFlBXZfsyQ5xZhVG0/lEo0qEjdiqhBZaDH9Krc3
	BrvXw/Ac59PoIVcUHjdk05LINCWuGcq8/XKl6+9x2SfqrZx+nMMCHg93bVIyNCnHBWpClNOKfpX
	wUbxGiWlNsypmWJIWDwXcWJ+JGJ81CamTrNZkZ4jTvxRD3EE3DyyN4s7FMitBQL7Un4bflxDrGy
	IuPwuLAHPBYIgbiqZPMFbGo2rjg7wPwx3nlTnnqZWXcGszNinLzf6xLyCVE+PZzbobzTO1nuYuX
	bBWC3eGwsfBAPZDkyz0vyKxW0N8wvtrVGUZ+JBdDgtfd1RC5NgTgJX8DrVSF0VlXD5KS6Awryvx
	9OyzjU3aGRgU1Ajqn1iCL7aMRTIeQ95k4AFOVM/KdRTpf
X-Received: by 2002:a05:6a00:1305:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8de2d71bd98mr1182594b3a.17.1796383058888;
        Fri, 04 Dec 2026 03:17:38 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:38 -0800 (PST)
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
Subject: [PATCH v2 9/9] ASoC: amd: yc: Simplify component registration
Date: Fri,  4 Dec 2026 18:16:44 +0700
Message-ID: <20261204111644.63432-10-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
instead of checking and converting the error to -ENODEV.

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

