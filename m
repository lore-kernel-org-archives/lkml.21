Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442446;
	b=piKiHX43d+90Mr2JmezLKrYpOtnv+8/1J0GngDGtHz+X0jU7SQcuxhBWs+rGl5GZIqKz
	 +YArSZ9xofdTG5gS8eyDtj9G393ZUs6PF85ltwdipzyoi4pwFmVbUGHEGjPHNcZRXe1sa
	 mKst2oyX/2nCihnkQJOOfM7nz2itGUX+fxDyYdUspVFv5WChXDTYfS8bCzix4Bm5QK3Iv
	 osi9JMNG8vKf4LgXiHyMh5m072GnL5MyL5yhSvLopY+v/GrQWDsjpI3Emtf1Jg+fF8COe
	 XxhVorn5+rR1XEl8n9MXEEt5qTNWO39Hau7SaZq2jE8y0gmRtewpmHYlsOASVswgfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
	b=p2ed4TLKGHUoJDEqVLWrzX6g+HfFEIgxqST3/tN2NqqSb1kpb9ZR9L7zQ9i7Q85QOggl
	 a3b/eosgAaWmk6MaXLzX6TTZ17nrnqehbSGN6HArfrDCKWsFdpmgklMRrCJwFU+fCmTBE
	 KZvk+UUt1QjG1tHG1HzAv/izqnZOOWl9+L0nPeK+irmmJwBBno0Th+q+CJL8keka6wVtc
	 AWV5UxAAOba8fFOzd4FaqL8rddWtaORVk8qlJJsVMuVHkEIGnzjqaj4+fACwFvLjykJQS
	 +gtb6MhGSd9eW3XDV36W54WGTG/5R/ekHlDwCHPptdPPLpn2vKFNWf0x44zfqxopJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCtQ4vyq;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F93D606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F93D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCtQ4vyq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92102c5eb15so1522496d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442444; x=1798047244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
        b=DCtQ4vyqrnlHA3ng/5RP1BsXnezNuH948V9ZSIc0WHt9Pn4O6bpF/PWwhuqzK3XTMb
         NtEJYScTkZzhUkZyd7594ysvFVyBdwiniRmYUa5dUQb6DFveKRmbrYwRftGHfgxWiSxM
         FrVJKxgFuVg88+Ue4WJUuqPrscXLUjDeQ/7eQqW9QqS0wN8wLuO3e5Jx3pVTWUkyrAc2
         qRutjgo9Di+Ji+BT7C6SGYtlpDXkXduGZmTyll+tBDD7PUHexaOIDyf00Twm6gMHMHhu
         VXxm4ICHhcIK/odbXhLmkIDI1PTWfgTVcNlx0zcrkospGwSN0suybayqel2p6TTC3Mt6
         JJaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442444; x=1798047244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
        b=exnA/Q0QT3ZBQEo+St92B/qBbkV6RsSImo8vBo8LpOopa/der0QETaDVnqYVXS8BRF
         nEac5IbZS4DgHNDxkAHIVsoKGCx4ZHSb5Ju1e8IL3TbBe4hJpPs59sv9fxPCf1ug+Zdi
         0D6ZdzucVRkWnQkxc/Xg8QA7AO4fDuGuwEmGtWq4LGHP5Y8LuX88SnqnxCc/bJ/FyZCD
         uvK3HfXu8qNyS8G3p0TFzAGgPDUk6MVCV5P6wRfaRmK5VXaiKCcfENGzUl/i0WB3jg4j
         lVBwhlAFxMxYILLC+/8vEjZTGHBexEnEiWxMulfVYBlwX0NLFOUv62R3d5YAUH4s8dFQ
         Ay2A==
X-Forwarded-Encrypted: i=1; AL+hErG1TWcLVmkqJmrIYSamAXHDVB1fb1Roktby9D4iu/5E/cJM21u7x00pBKlirm/4s6dELhoUKdDnL8QpYEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXYwmyuIxfSObtV242VrdoyuAUEKqYVpE1CbmsdYn4rhT39UI9
	8gewudu7yGdo940tI3hKltma2cPbpckzPjqT5tayDwMBGekMo5dwlwop
X-Gm-Gg: AZFdTZcLPSuQ4H/Q11mAScAqdYbjlvK+tjuNTgl8BuVogh2mNbP5DD3QlstkDXxjw/u
	eKyk1obNdbl8eaJs77qb3f1Mt9QUhC57CIR0g/1aGnHrDuqocOAGg9JckvXjzNI7+gM4eAXimC/
	fK+JpG1m/AIXoqV5yid+LXlGBhUZmFruT4lYqbsjFs9aa6P+LV6A3BiQJ7P9/av/X9HNVQm9inl
	X0h93ZoVrJrr9tavCpS25KcNeJbnCq+ml/luEvRhorWhROSq1ykLdfu3HHF5Xr0IaZ+F6H1Le4I
	5qCaYEOCgOID3U2kJzZ0+8BchtjKllGljogHM1WR0aXuEiocOE5fF8WPjoDrn1YuIr22b6yymd0
	iN6KWm+XQnfgbr/4zlU2u8CdU0uh9AWZ63f3ZFJ8qWQwvnQCwkBx2RF3v474lGROBFtG5us3vPo
	sbge9ZolJTvpJXak+QLibWxc7Zsgor+s4wxb4e2V/y77IauD7Hn7XoeiuSPeeGWgaDeeFxokNuy
	jfQMaXLj02NKfTeCZGWxl55P+Z+P7xS8IHYf+bBIr/1TdhsICjUrdbdrvjUorMcUNCeEBiRl8rQ
	Q3m1aBz02dF6KnNn9Rzoq450yA/OwTAxEkv8aLxz7JZVzRURE6le1LhuN2FWWSpvQQgIIHIwmYz
	mPvhgclzDiw==
X-Received: by 2002:a05:6214:2502:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-924352a6ce0mr75633746d6.0.1797442444356;
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:32:52 -0500
Subject: [PATCH 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-2-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2316;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=A0r5g6Nl8xweW4/hLSLAyRfhNCvtGMTFB2Nzf3xzQtY=;
 b=8bLuoqEEWau5NRaaTR5mKS8EVH/E58Pun5jMhxGApNe2DzxcFFa7fUU8BKEMSD8JjXmr9nRTz
 2Q0XrOTbFHZDqrXuBYd0+eWhXxJoqvA4aOL0E6Ns4QF2l+A9BfVdJXN
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
accidentally relies on us returning the wrong value on some a7xx GPUs.
Instead we have to create a new parameter and migrate everything over to
it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
truth for GPUs where Mesa doesn't rely on it being broken.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 14 ++++++++++++--
 include/uapi/drm/msm_drm.h              |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..c0cda17d9e2f 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,13 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
+		/*
+		 * This is wrong! However it is kept for backwards
+		 * compatibility with (broken) old userspace. Older Mesa relies
+		 * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but the
+		 * actual value is non-zero for some A7xx. It still relies on
+		 * it being correct up on A6XX_GEN1 through A6XX_GEN2, so still
+		 * return the correct value there.
+		 */
 		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
+			*value = adreno_gpu->gmem_base;
 		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
 			*value = 0;
 		else
-			*value = 0x100000;
+			*value = adreno_gpu->gmem_base;
 		return 0;
+	case MSM_PARAM_GMEM_BASE_V2:
+		*value = adreno_gpu->gmem_base;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
 		if (!adreno_gpu->info->revn)
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..d48db0f5085b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -118,6 +118,7 @@ struct drm_msm_timespec {
  */
 #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
 #define MSM_PARAM_AQE	     0x17  /* RO */
+#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
 
 /* For backwards compat.  The original support for preemption was based on
  * a single ring per priority level so # of priority levels equals the #

-- 
2.55.0

