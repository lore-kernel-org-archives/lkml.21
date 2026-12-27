Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385217;
	b=M/MdfqcK1/bQESWiAp5e9NFZdIaev1hX0M6/F8PnCH/avIzsMFF9npwBci21CME6Gr4z
	 nag5gJi9p+37EC4Noo6i702JgU6hCsVonam7/3XlbGg5NV0/7N2sX+hDE/fd4CEdQWJQu
	 XuwcxrarNPvmjYOU3dnwhkWcaQa2eMZ0FfBd4xgp2eysJ+A/zpRkiyyN4M1mz8u3pgAv7
	 SXMzjX3YsyAWTJ7iMhHu10cYd54VTkAWj1dd3G5AxdQnub2WxFQQ+oQFIeaS0pVdFKW1+
	 n7bakXw01UYyglVgXj5SFa9oilaQLfVHzi+36e8iy/NvnL6joLi19aJUwp7MELZyvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
	b=thuKT1MzZkMTNZsOmZjVopyACaGXNO4gPYwp4b0QBRrF7YytNIRjF4vYv5K083Pwe8gG
	 NNgwtgJ+PnI6AY0RZPxLGCdPa/j9hydb7X5M5LH6KxjDmaJTlxLc40RXUw3XKt79fGdlm
	 M1NoU97qoGFcHiE45Rb/cLamUKTM+BTkHfZfAEbQBzSQIDnbcwQU4e2cP4/TY8oFlwkrV
	 rrFuWSdafashSGuvwg2fNudFCQAajeLRyRxSxUeAyDtadPuWpfAqBLzo2iJ6Eln3rBTSy
	 HNMYpNBHxExcR9h3SCR9wb6U0GN/KeRCJQEAR5hBXwkYPTPhSzonMhmWxy2DHPCUihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsz8++P;
	arc=none smtp.remote-ip=74.125.225.71
Received: from mail-wr2-f7.google.com (mail-wr2-f7.google.com [74.125.225.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9661F606A336
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9661F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsz8++P
Received: by mail-wr2-f7.google.com with SMTP id ffacd0b85a97d-4efa41fde77so879594f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385215; x=1798990015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
        b=tHsz8++P3wMMCCk5PqZbkNVQVddJK6FE25hzGs1bg3xmjLBU0QeN+V1eG074LPeZVG
         MgaLJVgJk1kj6jObMyDNqSyO/x0k2geCW/zc5GbED+2VcPpcC6S0IP102Z8Xsx5cVIoc
         PQ5bVvZa9C7zL1MZMZaG9L0UHk3EeSO1Xviij6++wGD5JxA2mIVRYAc3aBA+jVbdLIPa
         T40XocERTF5IUbX16AjRsBbYZUGm7j2MfS+ITTJYhxknFanuclKvbY1LyPgu5GZ3IM5z
         7gLNy+v406JuiuWsp1mcSe92ohM/eGgDvTu/i7RwLD660hmAP9bgGwIWC3fmy5l9UWKd
         H0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385215; x=1798990015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpjsnmSo/Scwo0wDFdOzZ6A1Gj1lo5wJp344L8K5af0=;
        b=N9zNbJ5cDzxSv9s7LwV6Wg7+ut/QBjLXUyPLxrBNrAdUsp8gVKQqgD8KzscBbZmBvY
         XRfDiPUWKse+nvibja4BqTeZjMsZkz8rh/YQWAco8HGHceBJMoMEiJ5hLn+lUPeutBwJ
         9UufSF5kNf3YWJDnnYmz8b6Jgh9RWBxkYsl6f0OqM1bVPz0KHucMmmHTP+txkGbO8QCC
         U4HMCtagAlLZztWx9PxkxxqGOq3oihthh781PEpuTzcJwV9uxjO0JN6WFdNiBdcdQJP3
         pAeujMyDurI9ghCjJpIpT8BYj2I/5rUc35EWaM4QupChBafkVSUrmJsPnprCp0BPo+js
         eiEg==
X-Forwarded-Encrypted: i=1; AL+hErGAHLfu5Uy5v9LJ7tD9XfBj9upuaPr740W4LMvyixnlxAmuCTd6gIIZqvBPrJXbBdC2HZNOkBMp38T59OI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgFK6egpPKNKDqyrjCGPjSL9NEb0HYXbh2nqDfr0UoTFZyd0CA
	ctW+hvP1lHyhrqtlC+A4izSJLlEFbPf8tWhRXuMGWCwlI3MsctzHSg4F2HFYY+s6dEe04A==
X-Gm-Gg: AZFdTZf+FrGFXkXgIp4O7iXi1/MG/bIXiIpYX9w5IwmmKDFKkS5K31uZNneqDvdducA
	AJq9Zvh+oBXnPuIX/7Hn/TnpxXdjuAI5WNJKMV5IKCoW7rWVFKi2nReBP1eYcTByvUu09/x68Mi
	GN02lp/AgXw1ztKwCTYKBGNriNCWmlmtZAVKyRrxHHkmXXLfLuwQT5HP/JePFwpOSmnXYpdd68B
	bmSf7Krat/zENOc480ly/Y3HdlfXeY+2Xu3LE6uNt4rNmDwI35ATCeDyyJRctmGYgMYYodY3u1F
	2MGByVHyJ01s0cwoIQ7Zs8fifngTtDfqY8rhNNDtQd5vHAdJZWb2wU3aQb9JwWZzfU7DGUxMRb+
	cIi3POoxPpZVum1jc6k5+NCrpUI5YotOet8e8DbsuXaopUyjDWY0WahjkA6nwQICM7B9ap6COeS
	eJhuE05RB+HJnFnHCGUVS9ZdJpPwHs/ZhNYAdGeiUZk4pGOffB0SL8A8oz55th9tUOcjw0ZJX+M
	zzGFi5Hfs7+5I4hBOnUbvq8SeNUPtWx0t6RG27/Hd60gnsNNnd3Wel2v6G0PUVEYrMQ+MvUKmVs
	3GQWKRiWcI2eO+biJldRWA7gFCwUjd4+h0hAnnLMTtelfkGeiqXgIhMNmNJudqz++2kVBU5eajZ
	cIyXfI1lodbpCHzlw011z6rnwaZciQ9CzQA==
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr26093322f8f.2.1798385214946;
        Sun, 27 Dec 2026 07:26:54 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:54 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Sun, 27 Dec 2026 17:26:31 +0200
Message-ID: <20261227152631.2812750-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227152631.2812750-1-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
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

The maple tree register cache combines adjacent registers into one bulk
write when it is synced. The ES8389 does not acknowledge a second data
byte, so the sync on resume stops at the first such group and the
component fails to resume:

  es8389 3-0010: ASoC error (-6): at snd_soc_component_resume()

An I2C trace shows the volume registers 0x26 to 0x29 sent in one message,
which ends with -ENXIO, while all the single writes before it succeed.

Tell regmap to split bulk writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index d5ade43bcaad..2dfcae57c73b 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1135,6 +1135,9 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1

