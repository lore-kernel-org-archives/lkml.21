Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728509;
	b=rCSz+MWZUyX0BhPBj6gALbcl5R4RjehvHDbefg1iukCMT88D0GGW7OG5FcDkujcwzhK8
	 UR+9g90CRiW5F4s4nUZvMiummg8QfP+A+wE4YTPqQrCAVa8gzyYs4eVpWpDxENAQwFm3M
	 oKNHOGMbpWpGX1G4W+S3hXkHf5K5J89x7NAEPwuo0IK0w95poxrJeHcDcTfPFEQZ8ViJH
	 JDGCBnoMgqprSpKZJdba4eNI59PANLnc0Rz01lfBkbkxhguyuLJjTLStdjYnWcMUECz60
	 WcWO4PF9xRohFXEmn1wBZbkckBFMQx+buXfWNmJaMOPVjIy2hnM9vkjWju5lqkmgOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=NNX4X8Il4+XMTeWigt7BC+mH4giOg6LL6X6RRyDDGsHwwmJlf1DK3I2dOagrWo2elflu
	 KYms0Q0DAoet6no2NRORNdy0Epgc/3jEkRgd/e/jLPwhn1bzcDtD3p5hoCZO7pf1uTw/B
	 GjyObi0YWVR/wOvn08BT442WBipIxeDUzMVHeLeBkOlAkWUOeTujMr6qHBgPrdxO0dKId
	 6EMrB0wRyp/MuRr3AjU/S02OVl/8K5p3jtbsE6y88p5Kv6rvfNaI/1PahKfXdskTZKF7H
	 WS69mMpn3T0tluk2qBI/qtrqvxxzJMfeuxj6TpK0iB+AcgDwu0cHeGf0n79dVOapdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1gXjP6H;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEE8606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEE8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1gXjP6H
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1d18fbb98so28556275ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728508; x=1797333308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=p1gXjP6H+MX7ExW1+ZCw/UHuoZLDi/VSpdYRExcgeJuqh8GAxGqcivTXk/A9uzxzBp
         A1EinVrhsIYuaS0RadWf7+e41ifl+zbyK/IQLHotwXlS3OhZRY+CPcSYZ0GkaE2WI/WW
         8xy2LfIch+OGJHu2rK4sitJ43wmjweqQVt2CYY575grjzdsbj99JOaEEFv/X9153FYxU
         xtykqCvjoTsAo3sRdfI1x7V0JSek2MpS/G0ke8hIs6ZSdw5duZehvGaYVMhVGA+jwIzo
         9EBFrXbuVIGNif1omkROTtJHiLZDSL5tiUy0ASDawIktcAptl+EEJG6LdckC98qXNxOV
         /tzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728508; x=1797333308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=WddJxXYkYbNKURI3dKrkn7FcAb62if3vkC0vwdy08VibnpLzFINCiAGruyOaZog8sb
         sFl0cqD//siYD4tJ8CGUnZeP2Hoa14VLkyxyBXObnTGb/kZJlmw3eEyiceCYsgUUCF77
         vcY+GGBJ0VMF0w/jF+FqsYjK0Ui+mq2h2CG/LR883eCN0fg/MUDWFfrI5kkx9T4q8FcN
         IZwN6RaDs/vD6nRom9z9H9CKn0WxzB+A7cSyKJQBk9eDvxbpMoQqG2nO5c7x/8ZLVmgT
         +YjM/a6FB8sg6Ir3kY2ZVVcjFr7OIxXhbck8+ov5lE1cxKF+gJnpabv7ZV3jtdpZZSnI
         f3HQ==
X-Forwarded-Encrypted: i=1; AL+hErF0Ab9DlDiCVLfBFSZNWym9NZ2/ANxnI3bHtVsy6MNM3pZnS3XWAShNk/RTsQZn5gK1NeF7gfXa8+rpRQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY/OoV817VRQ5h+F0SbOR5UQbr14TQeI7/9uL2tXIgkgjbVvYl
	k+CI09rmRLmXwFpjdumjx+Ne0Nq40v2EIxaQ+d6ARIR8fDju+uYYEi0C
X-Gm-Gg: AZFdTZd8J3hjqQ2qSYokrmGo/rBuI5J8xB9apm3F1w81xT52atZEd9glHdEWfMlXggv
	cuwkBhrxhUc6yLMOw8A0dr1qAHiKH58kE+f06DObyxVH8kVPhas6yAlUcFZTJefQDecN1U8iqn3
	FE8fBbX4pzTzIqF4iHCXEaotdA6egQVrdTtp5dCpR+4lIv25HRN+ijKDNZSav9pGvujmVQa0T6T
	FCXVLT1O4UX+z1yJ4Ouuw9noEyy57k8+J1mOmJWyrZO6+iprP/1p4WRccwevSMFDKB3GeWzcH9C
	o5gnifWVYJoTtnUecHUFDVkMhhzrpAef16QN+mR8rXVWFSUA988/0UxhKRFDcZSiqOGRr34Zrzv
	ooK6UmddZR7z8L7XAwwVEJt4aNEkrMxeF7Ak+ZHpkTz9AdzQNVdq4O9efNqwzqjPpIPl+ypp/mt
	d1UD6rkWdRoyYwsIQaM20jdyqTRetrGq8fg6FfMPZMvLoQuvsNd2U3eSX02DEj2aBln2l9WS0VM
	HCXegBSnTSvTO7G3+PVbb97UyghX+NJuRYCoIDNnOy7SvTz1Mje3y84yezYVzs+CWMd8aSlV/Yl
	WQnJWd8+3dmGw0jGVGqflw0HubLgVrpqkWWJo89iBC9bkoGbB5mDLRXFWZOsU4d0U7BcvAn3EZS
	QtoxYoWhuMsoNv+wrGyIdyGEDPC3PsENB9a9Is7HH9lmd
X-Received: by 2002:a17:902:ced2:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f1b9eab4c0mr141868255ad.5.1796728508068;
        Tue, 08 Dec 2026 03:15:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:07 -0800 (PST)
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
Subject: [PATCH v3 10/10] ASoC: amd: yc: Simplify component registration
Date: Tue,  8 Dec 2026 18:14:09 +0700
Message-ID: <20261208111409.59054-11-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

