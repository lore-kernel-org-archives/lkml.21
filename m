Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728657;
	b=oUueyFXqAHBKpznIeX0l4h7nsTL5cwhwHtddeYChXhWTLqLch/a43Pw3ofMKPG1awBS7
	 +spXn/TIn9Wm7PhY8+DlXSghTrryTFdkBkT5wZT9j8Cl2y1HLSpHnxQUQDf2fUv8dKaS4
	 48HijepQio7x06HJqOrKiBHGFHwJC2UPk51xGAOSXheWIRfQmXIca0bpgD8ignJeK3JNx
	 Gvjb8nt4xvxsIc+DMixj566ih1t0t0qDG7EQMJtMYHhI+3iw+HRObkjmhgLHnQpmrWZfa
	 pr37xwxz0jhtHlPXtV/XsVDn5csbp/2VekAYiUexKCLeEa9NphGEJtaeErcpHbFFPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
	b=mjgy6etdPJFROb86j+VEXi2mrTKXOODSpZbd/3IEDh2qAJy07a06rBBr2qAlooBNgBVs
	 Hc8MnfvdGC/cDGPrF0JgLEhxjh/3PvEeTHhBL9YAzXAyWj2h0mA7zUOVfCae6CEkofu/0
	 B85rRUGYuU1jqynoaVKg8wKsbcSs46CVywd0V2k6ddrJgUvZQT4FHveUEEDfRxk8Jt6J5
	 nKle43A2+NOVTb4i7pIs3DYkCIJRpS9W89/uDb3I7pFPECC5YwVBG/mVSgdbz4Z+7Yxsi
	 BJNjMLPwB+dXOO3VJKtHbBv30t1OUjPDHPEloks0GjmYwxBgIAh32DqKUvj8I/TGFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLTmztOq;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80320606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLTmztOq
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2811175b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728657; x=1797333457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
        b=RLTmztOqrzhpK0bx0Q+yna3XbOXslUVgz/phsrlJ1rUSoNGAVYQfxDb7DAHKP0sppE
         s3zU9TKo9k1udnuB1VHHn9W67TLT1bFIW70cIeAPHQCoaIFPwk+XfdVX+Ev2gK4eGxCG
         19WFgPmAh94dH7YHA8iHmxbsxyCqAtN5YyaW995nbUF1j9cmRqYvLSsq7JIyep9HzV1X
         44o9h5SkTS69BQntw+XDpI1DoV6O8hKA5dlIcaY8+RlqyAUCeDQrs2D17MGHg1vkuLwD
         J8UffxImd9eAdAAe/yO/AU0lwBMFHneeyxTTDorkRPJUVzUwioTeuCm2rXi7W0dN2u3V
         52MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728657; x=1797333457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
        b=ELfvo16mugVTNQTnIqUpI2/SGR03jxApeFItGq783OuLE6eJmJkSrrykW+4l7q6aXH
         0snqH8cCAqDsobzlWXDpt4vXx+B7pZXLE8Mp+v2FvKPpcnz72YuRPopY3lBwGtSz9vkg
         SlN9fFkWHNPE0SZ6ksp0OhsXhSRPn+0PjSAQWzVRjfVqY7d+nKdVjGM9OYAa/99qL8uR
         U2hl2vmR+buOQHFbsG9naXwhqzApDcjH95ERXNahH8ecGp4Wvojq8SqiZEOQoAlygLjl
         9/tV1Pyo+fYlsOPWB8hbvjpv8Uk3h9vzXcE417hGQKl0prtTqrjm4P1XpKKMPSOSULZf
         sy8A==
X-Forwarded-Encrypted: i=1; AL+hErHaNu6GerLdS32u9WHXG2mbI3nkKMnYkiGOTCT7jNMPzoqNSI2gd6hr0vz6x0Y8jSVflu/LFZqTFH0p4gE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qbirStU+6uOH37bwX2xKHPXcf5F+yqN5wq/41dZJNVZoGYXKS
	d3cqVSsspOtfS/JTxEraQenuoFNQIcnVpSaet96S91hWji9bIaqsIKgn
X-Gm-Gg: AZFdTZe9MMWy+OndcGEFeVhbnn5v6xyWslSetCKb9JDUcd0HIYLBerQ/Y+HlVxp1ntd
	49RqHw4lHfbNWmoN9cA/A0AlyJsnyl+FXZu6W7v5nBKmyf6OzafSbjgUZNAsanLTFfQJvLaCtEe
	aQd8IiqCg1jdcKwwJPQ1O81p+oRK8fTL/vWdXOwWGfnJQ9D3yGpHgEbQOYQBYF1hjDA2KxNzaOj
	CyF08oNWae9VAt7Ic4lUyc9J2jMgs6i5HP4NRUTQNQWeT9UNd7YRt2yW8IX7TJqIN3Q/QUGxEt7
	8eL/v6bendijbqEfZAuDN8gKSxNORw1lD1a7ingdCy9OB5LQVgIH8ESRMbSx+38TbIVMAYiRCqg
	UAZ4L3ZWCA11AgNHOiApAUx3ygL2n5FkfrcVckhSMmLdGOHawyRtPlcpQD8fSCily3wX/c1zqg9
	tLitjut4PBX7xUIffLI46qYL6ppOOGND/hWMddA6+9/4VfbEouMSfuESXTHYcJleZj2WBg7Oz0Q
	KPLQ/mVQ0qaR9w5DEMWf0UdipneE3ofatdMoYtpB1b44to2+8fPeVPIdKVbdZi8NaDSC2ERIo3e
	UNdBeIAR/SQlmwyCKek++iqBvir9vC/P58vE77hNkQBn4SyErVr1bAoAojo2k3N9AaJPj2tsQW+
	pS0DSVtn1N42LpqH94msSoJnXYXgBxVLe8bSdtnE84TKZN3z/z3/146/Xkq/vgw==
X-Received: by 2002:a05:6a00:4199:b0:8e3:dbd2:2b54 with SMTP id d2e1a72fcca58-8e3dbd22d0cmr1601159b3a.3.1796728656810;
        Tue, 08 Dec 2026 03:17:36 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:36 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:14 +0800
Message-ID: <20261208111717.1433-2-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_cht_cx2072x_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

The snd_jack behind byt_cht_cx2072x_headset is freed when the card is
unbound, but the codec keeps raising jack interrupts, and the jack GPIO
that cx2072x_set_jack() added keeps reporting them to the jack.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcht_cx2072x.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/boards/bytcht_cx2072x.c
index 0a7e6d2e37cb..ca7442fa5cfe 100644
--- a/sound/soc/intel/boards/bytcht_cx2072x.c
+++ b/sound/soc/intel/boards/bytcht_cx2072x.c
@@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_runtime *rtd)
 	return 0;
 }
 
+static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(rtd, 0)->component;
+
+	snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_cht_cx2072x_fixup(struct snd_soc_pcm_runtime *rtd,
 				 struct snd_pcm_hw_params *params)
 {
@@ -196,6 +203,7 @@ static struct snd_soc_dai_link byt_cht_cx2072x_dais[] = {
 		.dai_fmt = SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_NB_NF
 					      | SND_SOC_DAIFMT_CBC_CFC,
 		.init = byt_cht_cx2072x_init,
+		.exit = byt_cht_cx2072x_exit,
 		.be_hw_params_fixup = byt_cht_cx2072x_fixup,
 		SND_SOC_DAILINK_REG(ssp2, cx2072x, platform),
 	},
-- 
2.55.0.windows.5

