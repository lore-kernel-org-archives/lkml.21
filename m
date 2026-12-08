Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728505;
	b=G3Lr+qQCKtfoJNBh6QA9SUYnhZ2odAz0ZgXcEgsNHPFIfSeao+41ZI+Pz2QVGVVSnhNM
	 uCuhYyZ9LNiDpDsbeGiZCg3z6obVThApWyT2LKSHQzbfEqasaAEAEhIt8hol5w8tM+Fl5
	 KFIcI7FidMnUUGssypMBcALKoYmzmGGOVeRurC9+zLHvKxSAkVEnBF3npePWj6Fg8SaUT
	 5f8SGLBPcCdnFLYUHjzIMaq8KGsOJORwBdfWB49x27xWLYFodiPfXFcoCDaZVwjjhi30e
	 fzcMHQTt1qmrxGmr8zIzxlrsCz7/pxAtDN0DQQeuKvqTlViyel5vQeUGNUSEaZxvdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
	b=okj7MwCCdOy0woB90PSLw+xyVqolZpgUfve/fTPu9k0wDajZMEPsSB2PcTmvKTh2pBvA
	 LdHa8memcr1NjqoA3QBhU0AL5ngdG6xh+/OMYWuyAUSCrX0gfEDFp8qUS8Grx0eC4pyk4
	 foLFJssdz9R9i6jyXzYvpiOqR5cxPI+xSy8VfBceme0hacNsMpedQzvCq0mvlwxAhqg3O
	 xX+wV2u5MGEb53QUQMviI/M+zirB7UqGsHcSlLaw53iGdigIhWOB/NL4xRupPOzF/8pDJ
	 qSbuoUTVYTmqB2aBaESFK9VL5z1C4vwzadCRSfp+aBBlu/AQdvJFVnubmsHF+5Awv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tqi2nyu;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7368F606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7368F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tqi2nyu
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1a4443407so24390755ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728504; x=1797333304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=0tqi2nyuWqFAGLS8oVdYsSHzBR3A3xhDRZTwwykw2GWK6P5t8khXssxQ+J/8kHNR0X
         p4Hdri0E+jmk5GLSvx68BgXL49tuK+REn/DXu58QT0I1o2qHrDm5hWFujLE7SPQyLwQr
         T+FwvIVlNURtHEs6isOetxfFHac1FvQU64QjlXTsXvOEe0RNnTjz+8fiVV3YJ92NAthY
         mxpB+zEMaJNQdKFfVRGZSFiEKzkT3CID2YBOhaD7KkzvCj4Immq5DhpX7X6fQIEaFIOM
         +i21aIDBwZ7f3ogsXhZ8SGKKyVlKjoi+qP7QDCckLMqmDJRgBXx8tx2HDcEB9yzQkC+k
         nn1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728504; x=1797333304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=fGJOF7c4psKYiGJqhjht4lv9bFCTriY3I07DSlgIvJWmrYIaUgdd+GuUJvDX+V4YPB
         9UwuA+NmuqY2q7TR2mFyauomg86oUQpwnbTjBKG5BhZQbp86G9ipGjukkKFqhCBs6RQ3
         QNBxTv3K0lZXQX2m9T+XrtzkjiGnaVH8pdCarQ7M3r4SIiYiNo3RiXz37j/FBd7TPEr2
         uc1HCmI5RY0Q+VxpDG1XufndarFA7NhJgpB7HTaffzG0vMIAxQ6TVMvD2zcXjdEmYSxh
         U/mRogViF7ZQ5rB5y9JqlDO+jjtqcTYM9Lp8HPK4KKlBxa0uAQco9b6o5hjdNMs/Yj6B
         r89w==
X-Forwarded-Encrypted: i=1; AL+hErE23LOU8+dhnywND9dIR+nSCmIvIbrXMIUVPqs0yoKqYsYmIQc2WI0omYNLBcQXZuZt9Xj1p29X8A9jsWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx1ZhJDcc4poypqKQqs/jqjPxYyOPM2LQZ9eZgJ5/aPN0U6EAG
	h/1s9+78jItb/YxttOe4AsWl/h243h6pX/rCxFNQe2u+76uq/Wf9n+Byp6wYzQ==
X-Gm-Gg: AZFdTZc7LGc/+cpOjwKR9hxe7xE7psUwGypFSEVNn5uaPzna1M2G3vz/kfkSpeLFVk6
	hQsWjExcIm0cc1jeyL4e9CiLB5SdCDT2FsSHDIjHJp8nCs0KB9da6JVkhFF1kTD8A3e2Tn2dxXF
	qI3/Z3riFluPR9ae9pxXViE5Yylp0O4u/aHWqSFfJC/wLoSGGlMiwdk4q3RX3CqfVmLDE8ksJhn
	M+YaKvM7hZzM5NfIIHKMz8pLwEBMigEyOoHnG43gSs4eYGAQAzeKbC1UJOp26OSlHFlc1QngQtn
	26FSKfA29m+Hssc97IPuwyw2idOjBKsUPFMs+UOyrKEeaM3RLh67mfX/+2Z6KaY/JH1BzZMSqii
	ZkRoUm4HDSAc2K6vL25ewrou+XCxbq6CESQM1PzxFwKWYicNNredJkrS0SX2VJUIGK+cZPo09JP
	erMP25CxWd1hiSNv2laY6NbZaqW8Ct9ZT0wXExR+bWfaqBq09BOO+OoovLIJ3AKkaP646oXBqdm
	m1LwUActsORiQAJDZphEz9pwerI0LgeqF/+1l11g3ZRdx6beHEP2uLSmRTevfkcq4F7nuGrAOrB
	GgTxJCQPp32SsfqVcrNj5kR5QApL8fsDjICp1A8S97JAxKM51Dm7x+seShkp0NY/qfFhtWlhDZ7
	j5DM8jNm7DkSxM4gKl3eJ5zIhpW48YdX9l/7e2veLJgmA
X-Received: by 2002:a17:903:1990:b0:2f0:943:118c with SMTP id d9443c01a7336-2f1ba170322mr123558495ad.25.1796728503700;
        Tue, 08 Dec 2026 03:15:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:03 -0800 (PST)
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
Subject: [PATCH v3 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:08 +0700
Message-ID: <20261208111409.59054-10-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Enable runtime PM before registering components.

 sound/soc/amd/yc/acp6x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..99977b44bc9e 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -381,6 +381,15 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp6x_pdm_component,
 						 &acp6x_pdm_dai_driver, 1);
@@ -389,17 +398,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +448,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

