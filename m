Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633193;
	b=4qFO+7RRhStwm4vl3DSljT0gfCvHoKJBULtz+Noji6m21GQ7pLhtyHxovs/KS2FlexhX
	 QagbNnR5oXUmZ9yJCPmaTBKLN3CiWBiXdui+xk5FrLMy5zuncSmhqtM0SdnnJwBZC+SNG
	 6lOhlY+4eZpmPHDZCPQ1ykDFpPb2qttaDSqJWNnqytcORtS1GCEnY7nt1pv0zdmTY6YwP
	 mF0FgDgheAHSUm8Za52Inb8fD5TRmvF/niBFcW/ffApw4WU2E1BNWt0euCkytc8VHQNw5
	 c1oDpAL7Y1C1QRKJr/MtNDemac7N8VK6kTljbgtowAJF9RyyCDx1ayvhvjqkyir7WaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
	b=SX/1Gpo8aWge3JMtCfb5TKy5WHdh7Fwqt2c9O1sDU/F8LvyAiJT7iWtGEHC2AYNf++x0
	 s427z7zHYrqin2wSoz6PiKXoBnmZRBQrNOPnLyQdQhmPzKhZSD1a01OX0/zAfiEi9Y3pf
	 L/kuPPAHSF6OvMffR4+9FU8VuNZZR4VHsRe4Jl4YvoP/GB18Vqk6lSlWiEyuyXmJL3Fwp
	 z+tuszgx4eXo56crRzITYd64/8QxIH1hShwftrCnFUgugsNP+WrXdYQ+176t5zx7dqPSW
	 hDjqZXXC7yfO1Uad/ie5zFhWUuXrVXCBqoY05mAfVdpXkOklf8I+rGMVuBxTkFN0LNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vPb/srjN";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2E3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPb/srjN
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1216062a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633192; x=1797237992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
        b=vPb/srjN1tONg4dUPAW20kr4dAqYlvMpl47HN2CGM+JUnwvU1Tv4cbe01+bhJtDog/
         2kozR4ePU3FYk1r0K/F9pDAdH3uYNeJIan6tAVxqMol2nzvHPeWubWsosDBlNPXe67ij
         aisf0DHoCF/V1SWgsTi4K7AqRLc71TChkEJd9pSXAIrNCBGeBWtwtnLFbvx64FFbXwnL
         ih87EEQhisjQgKRzcIcSITKFtjkncFwvvSpKNlRzGqORzyRy7nWkzs/pZHHhqr/9WNVy
         1DveQd3bdfR+vvAJ641ZgD0DJq++TwCOAZOfvcWNK+LeJ7xmjbD6Bw1Ev1/LVsjGPKgp
         rivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633192; x=1797237992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
        b=hEE6chZA/vxW6TUFJmbNWNOzbj4pKCNGzBfjQIlX3CMGIcxH7Gij0rRjOQwS+RY15q
         s7Q337CYz0EVhBJm7RVBGEpH1sMZ3TaeBsgsbtGAG3DSUJc3u1EF5mfJdxz2JlZyxWys
         ApnhCzcUgd49JO6vdfPdS7Mq+0vGV8jhJBKQVsSSC54jwY98+VidLYj4Lo395bxjv1qG
         LBGUJeeiSoVhUN6Kbkf8zb60f5tv/j3axLVErPQEnRq2GkwiJYm2ft7ElJ4O+9ATttrn
         S+qVTGSKy6eA+njAn/TX7CV7NDVD16vl3vnzbv2rdFPFHHOoswafQNmiLhdS/kL+uWSh
         QMlg==
X-Forwarded-Encrypted: i=1; AL+hErHI9DjfJg5J23dct2DfWVWpObqL+B83pu8jyRnTLJYg3GrxQfnmHI/wsVXh1g5vDJ8E06vshkVPlzW51Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8PQoT9R9OruCA2xKUqRwDSWXytnVShCgsKMAX81rhq43NyTRK
	9g4+1y/UU6FUdQYbFIPkcgr9IeX0ccFHW7vHvgYEVTp7L8T3CgZtnJo=
X-Gm-Gg: AZFdTZd4lKWGkLQwnp60Mnl+eaZepmxFn6AIqIJC38AQMpWjnQtxAK9DaRBW2D3P4Aj
	cLnnRYMnU2xt03X6V/lL3kz59HyMXXaeZEdxuyti6W4gw3KMlraxnF2MduJywPPUAVxtWbpRg1W
	fqsF8Xi448NnIAtwwqMTrl7RZEuaXaLRxv8udoW5k27tRMdxPWovnmUIPjv5p5UIyCl9/mGvE0h
	Yzgf64MG7GXa+etBo41oHADXIdork/nAHco5c+t4i/owywL9ufgNaV9DJxsRMlTVtvswMFMRZ73
	4e3IgXExYV+Q9Ax9rGdl2LZ0wVnbdWG2y0dtec0ofxWo5WvI35My8YfVI5rimbrQtOUvrUBgZpq
	SCYeRknVf4FWtAiygFPSvL5lkppDFf5exAUSzhRQnP/O6xHCa/Ep+MhzLM/haXfvxId+EWJZMBr
	Xv6q/aa1pC6z0Z7Au1uIQb8h0yJevqcI4cOXSDGWFn01QphpVWQTybPZk4c1zo+Px6V2AnZiad+
	6kNhR0euq8+etJZg5t9pRiG9TX8nc4Pz2J5hiyH6lw4EZ30TZPOpxaHvuSKw9C6NjH2h9c0yFfT
	ihdqQct42vUvNqYSNvgCbWxrSFvSHpWUC8hjR/KLAw6LOwfD4dGXMaWZ1fJdvD+VvjsV
X-Received: by 2002:a17:90b:4488:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b5e063a901mr9442701a91.51.1796633192431;
        Mon, 07 Dec 2026 00:46:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:54f0:ba43:f96b:efc9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm16103674a91.10.2026.12.07.00.46.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:46:32 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Revert "ASoC: cpcap: use the platform OF node setter"
Date: Mon,  7 Dec 2026 16:46:24 +0800
Message-ID: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This reverts commit df67373b0eec5a614b4139974e53f6b61181b47d.

This is the fw_devlink problem Mark raised on the as3722 version of the
change. The cpcap-codec MFD cell is registered without a firmware node,
so the fwnode set from probe() never gets fwnode->dev, and the
audio-codec node's supplier links (the PMIC, and VAUDIO on the Tegra 20
Motorola boards) are never resolved. Every probe after the first then
fails with -EPROBE_DEFER: the codec cannot be rebound, and a first
probe that defers never succeeds. Reproduced in QEMU.

The reference the commit fixed is on a base DT node that is never
freed, so reverting has no observable cost.

Link: https://lore.kernel.org/r/179406780591.3424803.16395424488807885604.b4-review@b4
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 sound/soc/codecs/cpcap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cpcap.c b/sound/soc/codecs/cpcap.c
index 6a11fcea6e6e..d3348fee0aaa 100644
--- a/sound/soc/codecs/cpcap.c
+++ b/sound/soc/codecs/cpcap.c
@@ -1754,14 +1754,14 @@ static const struct snd_soc_component_driver soc_codec_dev_cpcap = {
 
 static int cpcap_codec_probe(struct platform_device *pdev)
 {
-	struct device_node *codec_node __free(device_node) =
+	struct device_node *codec_node =
 		of_get_child_by_name(pdev->dev.parent->of_node, "audio-codec");
 	struct cpcap_audio *cpcap;
 
 	if (!codec_node)
 		return -ENODEV;
 
-	platform_device_set_of_node(pdev, codec_node);
+	pdev->dev.of_node = codec_node;
 
 	cpcap = devm_kzalloc_obj(&pdev->dev, *cpcap);
 	if (!cpcap)

base-commit: 072ee043228e0ccfbc3f92764f416eaf870179e9
-- 
2.50.1 (Apple Git-155)

