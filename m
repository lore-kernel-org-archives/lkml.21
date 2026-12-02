Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220093;
	b=W3tlgnLLlC4H0zivruNoBEwaX4jfHB3yzB5zjJA38BbvTdFlqiJDS2BSr38iGwxIye70
	 r+5r3CQa/t6x77CWLpEvmZRwKiIUCj6/eWwIg4TsAKJVyKLtN++uZZCcGsgoA9yRbIsC8
	 71chrmEB+uev5s0ka4QbXN3SlKaDBwAZ/4Chch+vIpvuaANtAqz81zju8nGu4n9qAI+1x
	 iJWr6hXqwazmYt77hG3O/4Uvjd+PzUl/zq87GJ9Eodk84x4D9RbhdCkheFgnDefvaPC0W
	 IZ3rybirVdPhcAv16SBmnHLOEeegRv2n6XAzkeCpQpOQmPPABTfTW+dCPf1Ja4x1bzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
	b=Hz6O3FvdjFcTN1TfMgY+QMEoGmADkiHReTEQFaaIakqQmXXaLZIf2ARi7BXQyk26TZvC
	 3Zqe2kMmdUvL0E0/yJhbwazn8070rpNCfav98JJz0oJY0gsy12a34QRCSDzw0qFzlI2P0
	 PhwpmHpu3oAjShGiQj54meis/Y+eMPjmLMPhzT9l3PQDbvyVRuITolxMDWjYWApxopYVM
	 /XYs08K7QLnUl3t899nWyzhZTqklM2pO05AUBe4Ga5bRuAKHK/mWEbDLrvEEppzMdvdRL
	 iKSIBaSEOd2k8XQHt+Mj6DsX1mnrlg9u4i645RkpsF/m2SIi8CTsKdDKSmRGagyDexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49F5606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so86922285e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220091; x=1796824891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=y7Xvosn0g0u1GOOTXBrpPbLjUhH9zxqwsbFinL6MIGdP54Er1ud7v2vxdl+ykhluVw
         fCFVqJWSi2iOE3E5VlNwPlpCM8ABRik2R4bDY6LMeNZ9YhKZV4GeiQ2+KtDpa0m7OKNw
         YxTcSDYjFO/tDltZZYjmgA7D5aWGyC3t+5ZowpVixhNzMQ0+OYHr/YtAHS4wC4+gQSeh
         8ubaZNudnV0yOVtxAgbPOoQhsBkJg0EjJwYzXuw0ah1uFRzuAjeVGy6W9fC/fgWLnlV8
         /qA+b7c6XcJ1KyEFfEzG6DPeFm3q8OGlXeoQaR1b3Z/ns5nbt+BDcOyV5KMrXf28yL3W
         v29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220091; x=1796824891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=pgfJvhQNms9RSDpUdEgsReRqw6Bc1kjYl9kb1k/0UEWIEqRp4JVRPRqFoixcsaIpFi
         KZ5U5fsbnA5nEsAgLc6xDyEiEVogu9//RSeTQ5DwpVA80VCFuMUXYVaNp74r6LpK49Yy
         fR5a8BRk3aIiX/Gb6MbKqgOXILbQfdfeKfjXGgomtXthbQHylylaC32BlBKePcr6KJsH
         9dMmc12U97PBPATvR1Us/1HqNnWjL6GNPLuSMdefzYkOA2fFTnkurzTAG6TWElqQUSDq
         kAahfLbjJtAN1lya7eIRgSP7e2hdvm75Y2RJJoC/4tWmsJAVVQz/CzmilYtw6mAg2h1y
         FFeA==
X-Forwarded-Encrypted: i=1; AL+hErFbMWxe6QaVwdKIlBhealv5ALOfwOLPsQ/kf3mbpGgxXfpjY7N+EgVWV8+UFt09GVrZHg7mq1U8BuyhoPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2447K/hwz7FjwBDNNjI5MYaRz0LulCqh4u/dzVMUf/Pmdvmvz
	SXLVpteQ+2UEZOUWfLBFavfBctL/X3v0fcDlwyTRZfv1V4/hp5kgWzMB
X-Gm-Gg: AZFdTZciCo07xOjAaBFuQ6ALTTnoRogq/JYbhrLatOh+XE0cowenVpdo6LQVlPb0Vqo
	iUXa3hL0MT24/C3JfQ8Bg0z9+Z7alE1c6EHcOGfjLcwkklXPd+LVrET145+GfICQGBraPqOK7wP
	n6uDXk31HKTlY32p20wNVRRUnrgxq4l8OgWleuA/J+36mzKYInDYyFpmzFx2HngRdK5aEMvCA8O
	2mt9oQWITRyE9GqkphuCSO73xqk5yd0wHgKFZu4XzeduHEzKq3viXPdOiixzD526TSwt1ot7BsK
	zlq4cJDdDoqB60NDFsWRsRCksO7GAPTwGvra34ZUhV0WougRMXtX/uwthWmgOyrRHHzqsR7VFfR
	QebY6dvRv2fQvuy2tM3hY0FiBmRYyTKnu1P5swkdB11k/oMYNPVCpXZqa/OHI7KQu/ga7Kd2/lC
	JsL6+B0fUOMhKbUfQJp7vTCtaKnyjsdX3h4nJmfnIJS0j9Yhjp4VmLxhbPPPPRlAZ4pjc5nj9kt
	YN6zGmL4e5hmwKQn1BKUoX0Yy1zCHJxVqVT7x56v/RTtKabduvTOq5tei+/4HioNQ8SAFUgYv3x
	wxrsXX7VrIe17+17emi4unDeXuactKm+BFMqYGP2qVQmzr0j1x8rclUHaqxW259+
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr913998975e9.8.1796220090998;
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ALSA: pcm: Remove is_oss_stream() bypass of mmap_count check
Date: Wed,  2 Dec 2026 14:01:15 +0000
Message-ID: <20261202140117.1164633-2-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

hw_params_state_check() skips the mmap_count guard for OSS streams via
the is_oss_stream() condition. This lets hw_params run while userspace
holds a live VM_PFNMAP mapping obtained through /dev/dsp.

remap_pfn_range() mappings (VM_PFNMAP) carry no page reference counts,
so the kernel cannot revoke them when hw_params reconfigures or
reallocates the DMA buffer. The buffer can be cleared or freed while
userspace retains read/write access to it.

Removing the bypass restores the intended safety invariant: an OSS
caller holding a mapping gets -EBADFD on reconfiguration, the same as a
native PCM stream. Reconfiguring the buffer under an active mapping is
never safe regardless of stream type.

Fixes: 92ee3c60ec9f ("ALSA: pcm: Fix races among concurrent hw_params and hw_free calls")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 897975e43..d77045aba 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -784,8 +784,7 @@ static int hw_params_state_check(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 	case SNDRV_PCM_STATE_PREPARED:
-		if (check_mmap && !is_oss_stream(substream) &&
-		    atomic_read(&substream->mmap_count))
+		if (check_mmap && atomic_read(&substream->mmap_count))
 			return -EBADFD;
 		return 0;
 	default:
-- 
2.43.0

