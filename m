Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215826;
	b=n+nuXX7L5ekzLTBIh1tZ9QUA3vNK4vQ+UG2Ag4V6KSlpG6aihogKJJT9Pcy1n6o3jW7l
	 8IrGbXxPI3RjJ/gdZyub3f01YVlAMo8hxDqEmO3445zE7VUlvwj5C0vFN6eqNl2OnH5fd
	 HYsiDMuDsio4Ec4r7sYI7zhcklOTKeWq15Y3hSRY347Zer01ihgrCxd0MHNHrKM1eJFTs
	 JuTidSB3IIylWBtySAZ59t9+lalCw6TREN86iFRdtbcxGssOBloJFZ0ezp50bXCRMnd9t
	 ljLZA+4FoyifMNGYDmGTT+p0iKNAU/ZvG6Zp/o1edNKZcgq9tlWbGcZcOK+ITtWHM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
	b=AiflQzAekkbyYzSST75jZ0KvX4ygw1NuScSkydh5pVjKKr0sifx90PZzt5SHLE9+WQS4
	 qVyfYL2S/MjpNIICCOvNjCYiCB93J6+tRu1+KeVQHEbJEOU7fNQlNusjkzMADUnG0blz5
	 mudhHldOTuKdutuQ173qQbqYRGMXdoL+vX5ZmYztwdyePvhnkV2nnlC/R/h7LBDEiJSrW
	 G0VGrv2NyYpbQg7Es1CP4c84WgUsSNaOB4ej1sxCSdwJGP7XZsnL/BZNskp4Uvt7NvawL
	 Lc4HoS4BTj/DfPQMt6WRoY5NmM2lSO7+87UH4SSR3np69u1/kZh4xQX/EHm2Mzt4SrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLahSCIh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B8606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLahSCIh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso6094488f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215825; x=1796820625; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
        b=nLahSCIhAEAEaVGXtl2+GJ6ch3JDek350tILsNhELJBcmW117Vp1YJhlVKNoGI58nC
         q6mmVUjlYQLOWHKPobFMfGjT/2lod3C8DGh0NYzl4pq2C8a6HajVAyMk+VLl/XIKeWhT
         8FxvAEVuXx9uL2zn8WMyXZuBtIFu3OZ+IIh0BAQoCAtb+8shOwSYw0B6b49lhN/j9z9/
         +WIRurGBiDRXFnYUrpgWh79FrvIovw14ZDeimeN60ekHrOE0UGquglg3mzGq1szJgkX5
         Z/r8VqlGvn2ZymWiXB41nczIVQZQV8rQsRHJNgkpKvpIogOy1jEykgF36barML0w0Vby
         J53w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215825; x=1796820625;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
        b=C/CUI5dM/g5XgKKIT+mTlXtC2kRqFRKNCusnZKcLFVUS46fvXlTBUB9vqbSoWn7QGq
         ymXIP/DQ0oWbBkCagF9+lSPoUGLfLutfWo4llfBY7bOsDsnYZhFVTFLDhp48vCxCfjUy
         3gG7GCdx9UlkQHtRsEqqUqtF38emZOYJ+j/npGs8DvDh69oyay9OHKW/gAniF1QYGwBO
         SEmEktF8IcLvU/qq5E0/rsw2IxOYAmV8aLh7rnuWUsWh3B+pMOTO2Tyqkpg9wUj12KSB
         CPfMCBqPH00O+FtRF9jYLsr4tI6lhhZiHJLrn+5DmZGM6NqwqwWRvw09naUSAX26HRAA
         z8oQ==
X-Forwarded-Encrypted: i=1; AL+hErGU8kmRh50jLDdMmcwqRUFFKXrQHiy1zw+y+9q7tuvtnNIpAq/qTpE7dT7npuPNhSqcfFuk6Ypb0SV7rvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QZRvTMKb4hDMiuqArPaD669lyGPlbKFVfV6Zpde1PVHUircR7
	pgGoNEah5HiMXAf/dFsjCIGas8h0kCm4rTumZsJg+g8OLsEEUOkRguvm
X-Gm-Gg: AZFdTZfPftVRnbKkb0OSUdcGbQEL4vBkQrLg8WS/o7gwckdIrbOBbtaP4FcNTJM07iE
	Fn6ZEjCJ59dSUjZRh1CzHYP9sKhXkR6BPwAFdm+rLJZWD7kTDC6nGNXxSWijDcWG2R8LHZE9359
	ReB6TVte+CoU2s5+I0VuVtw2pqogOayrtcY8BjQS5enkr4yspZi+f/++I8DMJ1MtXPe1YakCbKL
	3qzEcYkt2Q1mxzPHiUKKBQ7gPt53ChYjBvA5JsLzco90IsVmLWFixu8pburQ4P42PkpbWxT0BK1
	3BV26tPll0Z15qGCQ69PQ3Zrmm7q1myCLEyMzbRPcDmUWiQZBsSXpap/uMlV/xgBrUVKBRIWfwD
	Yvelh02+1IjHh0a8N8cdhaTq/84x56wvgtlig74HsFuySqV25xhAFAk0W/dYTWmYwZkHx957hJ2
	jLq19ukO19LCGxMcE6z8oMRA86ag/93xMjFLC5QNOOGmzlsnDTrGHMj87wzM4ItGp7hp+cBS7i+
	5opMUQuoS+CIHRDyVuqi8AzI4jL17rpADynrielRF6RjVoakh20ItMV30eM0OtdSozDeO58+528
	lauN8lrjFx1pxpclGA193FRpnpj8TugloSonKRMnwkT+GOLHg+yqGlVDm78=
X-Received: by 2002:a5d:588f:0:b0:4a8:f1a5:efb7 with SMTP id ffacd0b85a97d-4aa545e25b5mr88930099f8f.9.1796215824845;
        Wed, 02 Dec 2026 04:50:24 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm53198070f8f.54.2026.12.02.04.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:24 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 13:49:53 +0100
Subject: [PATCH v2 2/2] drm/vkms: skip planes that have no framebuffer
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
Message-Id: <20261202-vkms-cursor-ci-v2-2-210aae7dd3d7@gmail.com>
References: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

A visible plane with no framebuffer has no mapping, so check_iosys_map()
rejects the whole frame. Leave such planes out of active_planes.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..3f98fac7ce92 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -133,7 +133,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		i++;
@@ -148,7 +148,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		vkms_state->active_planes[i++] =

-- 
2.56.1

