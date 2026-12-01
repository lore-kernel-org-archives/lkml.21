Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135680;
	b=M/dOxMrHLpFjCRwPqa1ygkSRUUTfsAnnx000oRqEh2klueRkGkJIxwaQ2QU4SK4gXWwL
	 mBNq/S3q6zxzDDjXbeJ8jmp3VhdWpLuIVoLfAl7LK5s4TinSRV9EaWXHzAFeLIQQC+OKY
	 MeVlSDLJIqjABqzJmw3KPDkXjawqUOCULzO0v0maMHUyLRWU8g2dAqvvpDbWrLATVaAoT
	 YYgk4Yfxe0uggI3EceJUPv8sQa71aYxjaY/Wkl2yfV95l9Dj+2DnTw2QXxMJkIrvQgxBM
	 f73TW8Y9HpIuPlRcv52o4r5cobT4gIDyWCSk6U7eFmrBK234Jqq2FYpebFArexZNuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
	b=Kc895tBilNHcYPterdtxmQJohuIehKCzy4XmZ/2TNF92legkYsfW/i+eXP8efpFuyirO
	 DYaQQGheWDEoQ7kuYhwCxIbaU3m4IfkF2mDpl1XAg5/Y9esRQmo0vhRVcln1tNvaOYrsS
	 Gv+8arNedtL2iZLD7xTbG0H2CFJFhPEWk0rM5GkQCkylNdj0IjyVKQPpHiiOOKOwpHoqG
	 X4JjWBcYtLuHhlzMyUtDm4XWgw3BfthSoNipXx4XgxUkdgVQc+SK1B0C4D/4a1jI3nqP0
	 C5Z6PMPk4UdHNGTHvGQkS4DA5ld7/9Bzr+1mfokSXXNg9AHwzVsUPpXX7Etk/CjDeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtDXUSR;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6153606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6153606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtDXUSR
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-14394530ec6so7366427c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135678; x=1796740478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=cJtDXUSRBxUokY5SxEJthVTS3hSttAxtOxT3i9uiWao+DkTlLQyj1KJ/HLubR1HvpI
         A0/o2mNlEYdw/ocV3arQ69CVy7kSjjg2/NeT+S+boGseO2yQpkeKnddWRuWhx5yf1JaF
         wVcX7syUZWxRarxnj+y14CtJHc3hHeJ3pCVik174wNsVcg4oYj4Vy9DKqMl16b8aoDdu
         fSf6ENERtDubKx/L+SgLMdLRVpIjY8XJB0NvF5Tl5b4MeZNPV94LZ9aEx8nA1LUZkl4p
         RxmbxBcPvigPpm6HjmqK0AINy8PKLlObUw+VRRvBi+LEGtqgnymW8SftDJta8l6slEor
         7icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135678; x=1796740478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=QPN3xyadUGHMED/3m51iLkp6biWIXNAq0RnAfuREdTHCnbKVlhybpAov6mmUFITMqu
         kAkeGlskIF6QiC67Xb01S5S/SKFxx66ATpwAfgZhMLCKh5Liry78MBtNhNyYzDFYBZIv
         38dnlwpct8UymmJJBeCn/SlRymJMB7+FvyieB/Ogomhh0WrNwcNNbwGPOFiHeJgKhRvm
         zWA9+obL81xe++XL09f2hYfBFoA82UKppfbDh6Va4WV8bbvqSgcLi2gLleIaKOpUzfqx
         +z2JWvtLWU6C9D2WOMlZbTNvEYyHtylI43oxN2ybpm+8x7qVqewb5EB/DxX6qTLKXAH4
         +V2Q==
X-Forwarded-Encrypted: i=1; AL+hErH/HUDgWzyMnuWAGuzIf0va/VHuvMZx8j6xmtCZueA385Af1QttzShfAzsGn1EVmmA3yhQnRfbnPfSE28A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qujuW6eOAyllYRs5G0uHxkmLTHIcTRB1bZNDgyIjwd0e/KW1c
	WGXSG2gGYpHU0hiLVHbGE64PptZqAbfJn9sikwwC/Z6pmnxekPM874fS
X-Gm-Gg: AZFdTZci8SEQJN6uwnmyV880IyBDo95xCDDlo0YsvHHWh3OlIuq14wpWUXaGx7/VHfR
	N60snCkD3meHA5UZMDSly3Cva4Drrgct6Hb27e3m4+WAVS3tpOj7x5iv33Fvt7keGlXKL9AZb4N
	O4KcVPXi1USmVnEW8EHt89usTsIr2mXn9F75OCFIWc/mxuJ63/9Her0i5edR+ewZB8+6RATT9mu
	Q8O0BZGwOIJuZutwFuF1TsMPePgMKUAM7xPw+su2FdmMl2XPS2DpEaUT0b88svgR8P7KsUbeCqn
	bLpPJBZQGA9Z/4x143LK1s6dWl64/nTwQMyd7GkfZ0GHUsVVQZEjPhrLxb9csvF7LyJ1D4oA9On
	FwekjtkW3IG3+TQPwWJ+kFZen4Sa7msWtbG7QdUBlwaOOAdUukfvC0Q/1mMRpjxOIQ2oa6F+cuJ
	ZWrB+EjVCFxKwb1io7YrPQSmadMKr1rAm+voa1FA4bGlefaTFttze/Ly7k/LLzJpY5/kVX80R61
	9aaoNRp6ya0QPqK6hPuvRktcmQVZdLismnStD10/qWubBSnD7CDNfrjWZRxFOEkq5nuxgb0g/Ww
	7oOIcb/qcVaST/koDl78S/RHy+76hdV5zaJwhtmfiqhHvKe8jEPNCkUrjDDG0YTnLOadeNmGJ7d
	XPrxQPkHfBLWO7/sdnLoES3/Xsuq65D7nwfGuuAbI
X-Received: by 2002:a05:7022:e886:b0:1ac:2f6d:e1c6 with SMTP id a92af1059eb24-1b5568a4f42mr49154497c88.6.1796135677783;
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84738042c88.1.2026.12.01.06.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: shengjiu.wang@gmail.com,
	broonie@kernel.org
Cc: Xiubo.Lee@gmail.com,
	festevam@gmail.com,
	nicoleotsuka@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
Date: Tue,  1 Dec 2026 23:33:57 +0900
Message-ID: <20261201143357.2034973-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
the firmware, and leaves it set when the request fails. The next resume
then returns early without the firmware, and a down-sampling hw_params
reads the NULL firmware_hdr.

A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
Only set runtime_error on suspend callback failures"), so this now
happens on an i.MX8MP board without the firmware file. The KernelCI
kselftest-alsa runs on imx8mp-evk hit it in pcm-test:

  Internal error: Oops: 0000000096000004 [#1]  SMP
  pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
  Call trace:
   fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
   fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]

Set the flag only once the firmware is loaded and the coefficients are
written, so a failed resume is tried again in full.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
lab, for example https://lava.sirena.org.uk/scheduler/job/300907
Each time one open of the EASRC PCM fails with -ENOENT and the next
one crashes in hw_params. With this patch every open fails instead.

Built for arm64. Not tested on hardware.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/fsl/fsl_easrc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b7a429170794f..1765e46ba5a47 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 	scoped_guard(spinlock_irqsave, &easrc->lock) {
 		if (easrc_priv->firmware_loaded)
 			return 0;
-		easrc_priv->firmware_loaded = 1;
 	}
 
 	ret = fsl_easrc_get_firmware(easrc);
@@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 			goto disable_mem_clk;
 	}
 
+	scoped_guard(spinlock_irqsave, &easrc->lock)
+		easrc_priv->firmware_loaded = 1;
+
 	return 0;
 disable_mem_clk:
 	clk_disable_unprepare(easrc->mem_clk);
-- 
2.43.0

