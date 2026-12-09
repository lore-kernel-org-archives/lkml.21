Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841319;
	b=xumV9TFhu9z40w8zmMNBCQS40NJo27FYkHqxuOHvoLcE7b5pEhJn73CwsCdrdIMbU3Rf
	 L/grlsWUutLDsskwrWBx8Lk0/JeZQbi64x4sp9JZpY0j4/PqttzTSKIzL9RO6/9eJC0EE
	 sl37tt8KJnJWucq8U/5JYV19gpmdZHCbZFzVQEcvvHXmYGH2DSAc4nRcFl98DHPk6Kqcq
	 2aVzvuDxliuuhjs4PShKKuPZGSYF0SxO5CdaaZGkY7vFMfQyJgBibojUYlR8/nnUYvbDt
	 g8hzPNeY5uHi4qqI5WZsLWKzVS1G4QFGxFE0Ce1nEoT9b5u7V+KiU541j5LXCisymdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ef+Iu1+pQbm+glTO3lK3IdKxBOSote+pKoWtsEg3bjo=;
	b=yms01DTszeW08PEnK6XhYM0WKbntjoDxzyOPyraoYxSqd+OIcveTT1RHUKxZU5ADhhRY
	 PqSlc0zznu9FDcH8KTLyLPZXu6YTsT33+O9uTSnUN0HrMx/A7UquD5JMeT2PnRBlxEaJn
	 PyIwYr6WYwtyZSih7BfyP4Zyvb6XpU/6LkoosFK/BqxgixkeQjVLf8utzWBIBXYZri+0Z
	 xmbTEKpzC+MhlcWLPcevTMq3ltffccWmNIp0RwJXrZfJAU9GRKuqoFEf5lHGRplXgMf1G
	 F0nkLFdGI0apCtx18TsTDZgVGmqDs8YmzRCOp5RuAzCairUR58t5xv7ToLgQOMFTbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pe3/WSjE";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7512F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7512F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe3/WSjE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so741534f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841318; x=1797446118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ef+Iu1+pQbm+glTO3lK3IdKxBOSote+pKoWtsEg3bjo=;
        b=Pe3/WSjEB4SQMCeV/RfcDIyMVd2DpGvvV1nBiAtlKI5WDxtCFlI63Xtl/Pgt9adKop
         eg0bpj7/1xwEQ6hhPRd+7TkB0AzTu5487/Kq8nKcuZiKeDqP4jgtvR1m6fVDRciokbPi
         VvQQ8VPp2pixdV7S7T0orOH4Pc7GnzKfhstOk3uRF/GL73Z2FhBFJ+xMdF/qg8TWQGn1
         401Mfu404mOR1gme4HQMVFxqxTYzJ/FdDXzMFP2RKX/etCi/108zrIcPmMbcM0qj+ws8
         4ndxWjd+QQwGb3A6cKSGzmZnvnUrc6wF+0hT9L2ZPJsufDgh+krY7/nSbOfHN3wqbr+5
         sI2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841318; x=1797446118;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ef+Iu1+pQbm+glTO3lK3IdKxBOSote+pKoWtsEg3bjo=;
        b=AeKq4c5wi6bmTiXMpeGvvSeetp0AoudDW0psertxFBaWivvy3oW2Jy5HYP7U/YAJc+
         te9Y0jcgJdn/ayP9H6LyzuPRD7U9IkQTgA3quLde+8vCcMEPRyPeuoEk5V21xhpbkrLM
         GwXuCx9UgbzBLf2I0KwqFzZ6rySK6xY/tEJR2wz15k3Rs4ARgvcarqa73ptgzTL9K0ft
         2QayUiL2oOMQuFSZoe16Ix9RDBWvW/cfqiTH30qYH9E3OeXC+KVXFDWDPe+A0nmaBwdA
         OGMNCcKkHaXk+9ZbvkAQmv6a/PvkwyNQ/n0NghWqtKiTGzFXmyQwxJeIH0PpIoGkGqMV
         Idqw==
X-Forwarded-Encrypted: i=1; AL+hErEuZWS65APFwCJwFuymYFVOqR7MY6ZCe7kPJ36U+r71o6fHevLycVa1DcbgUTi+LceijB6uWJN3v3w0PJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlvOcr2F4G8sg6Q8KD8VHw4I/OvcUdfrKVpnb9p3TnL8cFCPdp
	QIPXLHcqqQ3cApxwhvfbyH8VdOwrsym5kB+JI8UuKrKWNKj5cRk6M+Ai
X-Gm-Gg: AZFdTZfpkjcCPVegP1h7mlfaBF65kDXpoHpEPc/x3pA/rqLi8sONJ4MSUwznAmwenSx
	g+ooj2yIOwK03gOyGoP4lQbMETr3FiwIBU/PsItuoF7Sd1ux7kXV5s0m72hdQ3PKylQ2pBE9r4W
	kYvIZqsik0jfaKug6U5bbtj1a0fxJUMSSYBxzmRDA6BKB/om0f7+OmRUS2rVPUjkSM81dPUVy/x
	ojdOrVTUbSW4tk5DIDDyNn0EM7hMpQ2/ocxgfqSjG9chqeCgjer3rRuVrTI6vyU0FOpyyLSypYi
	OyXoMPpHIdx/PLAIsjva4o6lSfSH094arY6UeUo2xFhtuNLSVIuj+z+2f+8VdLtG4Uk5tlGUJdl
	Bt01fQcHOFH7XR5cA7oZZXizR/Y/u+3en37JmT4xmNlmlZ8K7qi7z+YsR2VxzwlF8vG6xUkLAGK
	Xs5CsmAHxkMHhn+KRntBLrgXu1wXggo7gGmQuG0VgBFNemy0Mq3Ogxy/0A7VPjJBBec8E4+3mve
	UpjtvGa6fYI+mLGs+MFVO+9ZC+GHrQiMYt5jJHlEe4Jnr2byq9NN/BttN3L6UvZg2ML19/GYsNm
	OZXikuZ2Ra9jdOGxZ9Uq6sTZLtnsTZBBm/A1WZJ+Bvl5n501p1VqrZN4n28wc6KfPmVH6c9R+Rs
	Wp2wr2AYr0UXGQqJQsJlHpM7BG9h41DS9GT4MB/3YXgsVc5Yi5UXQD/qxdfrKEkh0LQ==
X-Received: by 2002:a05:6000:2b8e:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4e03fc98b7amr4983275f8f.4.1796841317681;
        Wed, 09 Dec 2026 10:35:17 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7780727f8f.7.2026.12.09.10.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:17 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] drm/msm/adreno: Initialise the GPU when MSM_PARAM_TIMESTAMP resumes it
Date: Wed,  9 Dec 2026 19:35:09 +0100
Message-ID: <20261209183511.320372-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa asks for MSM_PARAM_TIMESTAMP when it creates a screen, before its
first submit. adreno_get_param() resumes the GPU for that, reads the GMU
always-on counter and lets it autosuspend again, so the GMU is booted but
hw_init never runs. If the first submit comes more than the 66 ms
autosuspend delay later, the GPU is suspended from that half-booted state.

On a7xx with IFPC that suspend can never be graceful:

- a6xx_gmu_shutdown() waits for the IFPC idle level, but with the GPU
  never started the GMU stays in ACTIVE with GX on, so the wait always
  runs for its full second;
- sending PREPARE_SLUMBER in that state is rejected by the firmware
  (error 1002);

and every such power-down ends in a6xx_gmu_force_off(). On an Adreno X1-85
(X1E80100, Microsoft Surface Pro 11, GMU firmware 4.3.17) this happened
on almost every new GL client. About one forced power-off in 1900 was
followed by a GMU cold boot that never answered its first
GX_BW_PERF_VOTE ("HAL_clk_ValidateRegTimeout" in the GMU debug queue),
hanging the GPU; the recovery path, which also forces the GMU off,
re-hung the same way.

Run hw_init right after the resume, as a submit would, so that the GMU is
never left booted without the GPU started. The downstream kgsl driver
does the same: it always boots the GPU together with the GMU. The cost is
one hw_init (~0.2 ms here) when the query finds the GPU suspended.

Tested on the Surface Pro 11 with a loop that starts a new offscreen GL
client every fourth iteration and lets the GPU runtime suspend between
iterations, counting a6xx_gmu_resume() and a6xx_gmu_force_off() with the
function profiler:

- without this patch, 4 of 8 suspends after a new client were forced;
- with it, 0 of 8; and over one hour (5768 clients, 11541 GMU boots)
  there was 1 forced power-off, in the first minute, and no GMU errors.

The problem was found and the fix written with an AI coding assistant
(Claude), working on the reporter's machine.

Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
Testing:
- Built and in daily use on a 7.3.7 kernel on the Surface Pro 11 since
  2026-12-03; the tested build carried the same change behind a module
  parameter, enabled.
- The MSM_PARAM_TIMESTAMP path of adreno_get_param() is identical in
  current mainline (007722b8211f) and the patch applies to it as is;
  not built against mainline.
- Related, no overlap: Yuanjie Yang's "drm/msm: fix unbind/rebind of
  the msm_dpu" (2026-11-30) also touches GMU cold boot, in a6xx_gmu.c.

 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 54f3374..44c354c 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -400,6 +400,14 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 	case MSM_PARAM_TIMESTAMP:
 		if (adreno_gpu->funcs->get_timestamp) {
 			pm_runtime_get_sync(&gpu->pdev->dev);
+			/*
+			 * Don't leave the GPU resumed without hw_init: if it
+			 * autosuspends before the first submit, the GMU can't
+			 * reach the IFPC idle level and is forced off.
+			 */
+			mutex_lock(&gpu->lock);
+			msm_gpu_hw_init(gpu);
+			mutex_unlock(&gpu->lock);
 			*value = adreno_gpu->funcs->get_timestamp(gpu);
 			pm_runtime_put_autosuspend(&gpu->pdev->dev);
 
-- 
2.43.0

