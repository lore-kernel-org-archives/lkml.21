Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800909;
	b=RpVg6YvChqTWslKtYoR/Xq4O8xyMsDODivSKDbLYokYxCf2x4abyYodoRdFyaKyQwhsS
	 omEuu1C/XgZJXuMEV7aLLumVbAtUMieW64YhGUtbpmGxpIZg5ZRs8EfxJj8rBgLuWKgN6
	 fyTnu7F2TX6JfPV9eWIWVJSwWJ3NXlsDXrSux5j5xMgtSzfQx27dfjbVn6RKU44PV4K5v
	 qJc82AynISNIy16nJDuE324krKzno8GAlVeTLaVk7KuJiZCNGy2AuxLOzUWFf1cNlfLSU
	 QvgTPITjZ0CxjZ7YdiKcHnQbLLr6D5R6JuDbhmU8CMItjBqDuaxq733SKueV+ELHZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CROCkTNrvr9SVl0fcyGZz0CF6h4ZrCTd+OGObZ46h0I=;
	b=CbxPeHi22qcEj/pElKQVy7HMDzuZsaDMJV1VTKQ1tZgjWQg7VVNObhKMFCULWiambCP1
	 48JL6d/S3Ot8eg/wllpzYrZiiWY0hBFIaD2PoobmTRpTMsi7VJIfV6KcE3WuuHMeg7rV8
	 urput1WhMcRWDOU3lMDCr8yk0ko+f50VWqUHfHyD7/fz6OV1SiuehJNNmNAD3EuM8hKQI
	 2xd21cFcRgHMDDCXNypmqN0a8s3s61E/bDjENsk9m/9uypL+8u7yQHAOZrdpiJkD6v1+C
	 BTNCrvpJDPntPPQ0dWH4Evy28nj9VspDvmxBSXIN0+Bla5jzjPASm/w7OilzEwPNj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzil4AX0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B825606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B825606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzil4AX0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso246712f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800907; x=1797405707; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CROCkTNrvr9SVl0fcyGZz0CF6h4ZrCTd+OGObZ46h0I=;
        b=Hzil4AX0lknuWFt0jWR9cy81Znqgb3t4IVmdrmZHncqWjPGClUejDkqmeo3ktQMHYy
         ZkmS+vdHEkffkgqHxQ7fmvTi00ZPtlwL4cy+xI0sdZjI4HqgTb8r6dD8VKcx1OjY2lVI
         VwNHZfg2KkG7Y9o0bOB5LYsBdiB5rCt8H3N6IevdFj7e2n6pBTz3vpiPFq4nFivdtLSA
         ofDQhp+pJvCxkaJQu8BXTAJGfd+ROU3hvVgIwsDEPBHt1JTfjkpYCJK9pBl1gV9dVcUb
         SskZ9SzWOqP8hcupShMEvhXeY86K51pB5xf9wPm+EpqFbZ03ouGxrdRcJxVnRa4mqpyW
         Kf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800907; x=1797405707;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CROCkTNrvr9SVl0fcyGZz0CF6h4ZrCTd+OGObZ46h0I=;
        b=t6drNT/FXqa4Z1vhiQMoU6Lzlw22DG7pQjNphmdDgoF35DAo6oTDE8SeTfKjFX5S7T
         bNGfD9ritxnEtstVGyv4dnD3F2lExUksZmAdSv4R4QyUZobcIeJT7V2Kyp0/66tD+lv5
         Sgwre+rWc3rhuSodn8ew4iAOGyTqsMnA8WYzubrjbbyMC7gwf8iD9ucP58wtbA7CzCty
         m3fv9F4aJSEMNJuCDkP5CwBInUDvLFnT6sFQf7Oqbx7bAf2Y5/KFER1GQyu7w8uDo2J3
         bu5FZpB8NT1tXhgywhFTUSrlYCrTdVId9YSbdw8Iu5a1UZb2KOVm6cXylnzfUowoqCiK
         AWrg==
X-Forwarded-Encrypted: i=1; AL+hErG4olgjn8LYUnF9+MZNXiX6LgWh9risQNIfKoT+E+c4dFMmclxLsJ0+nUTJpZmmxxs7PNDG4RbNX4mBQG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdSCNjVwDhRZi8fyfvIkglkkUYXPnSnJcdpxtsIM/GPMDf91R0
	BgvpGd3ePAd7zjanffR7UHwMucFGiMn1QJ/1nSPJkGv+5lg19oPakWOL
X-Gm-Gg: AZFdTZeHzEkWeU1+jDGy+OKby7gwIrM+Dfd4GcQOnpBOFZHAiz9ufefuL8QGGC0aJdN
	2FXddc52aWFBI/MtXYnxwZWc56UwoqOHla5rjuxGucxGOtzNaadEJ/aqFL1CyMk744Fkv0wDGj+
	0WwFI711L/EX3tZ3Pywey+gzmN34lPHaDZzJsJGOAseW8zj0Rw9k5FcPOQAkPmpTsYP8r4ry61r
	qD23hQDBXLxgysQzdwrw1ckpyK6OTuj7ZH29eZq7ryiZHC6ZW9zAv2SvbQAll/0SZkFDb18g/YZ
	vlyrE13Tr+unHSIWVat3JTmb6U6V2llI2sapV1FpOQA6btOzCrROaqoZ6ZLk5uXHW4PIJlckFx1
	GcGR4NeaZK08YpyUTjvfRchhv7JRyFElcXWro49DI/JuMYHUAJ7RbsU2ZsyrTSUndCQLHcetSAf
	9uemBbxAB0tsboYsgIVkIuqM+fW1C9NxsdpRXm+nS12ZnvPxBGAUPXmUnXqZfAbENhJz05ysIo8
	35/57I2tPuxvvbSr4WOUWUzN1FLtDrE29ZF6B4DK5TTYNgOdKZvncx8TeChOqCsoDyoQmFXmnR1
	KAkDzzdXX2TpZJfSmSY95nywZAg2iuzG3GK5fA==
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr2865654f8f.37.1796800906961;
        Tue, 08 Dec 2026 23:21:46 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:21:46 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:05 +0100
Subject: [PATCH v2 4/4] drm/ci: drop the kms_plane pixel-format xfails for
 vkms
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
Message-Id: <20261209-lut-v2-4-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

kms_plane@pixel-format and pixel-format-source-clamping are listed as
Timeout in vkms-none-fails.txt. With the per-pixel interpolation they take
160.1-167.8 s and 78.9-83.8 s locally; with the precomputed LUT tables
they take 9.70-9.84 s and 4.87-4.90 s, so the entries no longer describe
the driver.

This patch depends on patch 2: removing the entries only helps once the
subtests stop timing out, so a job that takes this patch without patch 2
fails.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..6ebcc7d89fbd 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -16,8 +16,6 @@ kms_flip@flip-vs-panning-vs-hang,Fail
 kms_flip@flip-vs-suspend,Fail
 kms_flip@flip-vs-suspend-interruptible,Fail
 kms_lease@lease-uevent,Fail
-kms_plane@pixel-format-source-clamping,Timeout
-kms_plane@pixel-format,Timeout
 kms_writeback@writeback-check-output,Fail
 kms_writeback@writeback-check-output-XRGB2101010,Fail
 kms_writeback@writeback-fb-id,Fail

-- 
2.56.1

