Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706474;
	b=tKToNyIfUNZlBlyGZzZWhCmv6ZoIYYo6NrAa+qUou+FqUq4XHrCEf/Y6WcCcVW9DBHhD
	 YPpsbGT8xna6+Cui+8Bl1KWLUTGmPSIzWuwug+wJZ688GTy1oVpF52St3ts93ZYdshmmt
	 +LTYEHPr90BWsv2D5gmaEW5Iysr42o2L5WLc47Tv32n/l/o/dADS8ik46cMjejzEfpN/J
	 BxG3ckywEP8UUN2qL8neP+qQXQHlJZzC3wHfpXuYIj06ooMDSPqQLu+/lmGgcIjA20OXQ
	 O/5JoREcek4WsJw2BxmGkClZQCMmNRCHWaeN8/UIukWE633FzrE5+Fhv3QM0O4rivIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0S1NoqpD1JvOC6w4qAxxqcV1tOy3ti7Je7YEkRFJ9yw=;
	b=L1H68WdbKIfbhExJ/wONyC915B5OcjHJTFcHhbamEWohS4qDLAL5VLuQJzjgbQZ5h2iF
	 LjksUIP6MtDj8VAlmeeX7G8Q5+ulWaW6jz9Go0rmv25V1LvEPueSlAI785oq5Xx+xXKLp
	 HPxAZgUCK8w/bM0xaqamN2MtXmP00YD8WRcVw5zfEJPnjM+1O991BfOVUeINa1zowHAFh
	 7sEPl/vHsDhG3ETKdZPbMOGg5hI3XIcBP0PG95j9HpedW3rYt2kEnQDGuOAVPeKLGWggS
	 Y9PtpTw87tNJkdDet5pVi8av3wdc+cTxmiuIlmyYj7R0Zedbk0yUKaVFNbiUA2mM6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5rD8Q3n;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF102606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF102606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5rD8Q3n
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4772300f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706472; x=1799311272; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0S1NoqpD1JvOC6w4qAxxqcV1tOy3ti7Je7YEkRFJ9yw=;
        b=F5rD8Q3nbBL7hmDYiCvCZ8klHrs5q25N4JydoHKLz/aKSXjB+pGlhqFsQE/Qg5f81a
         MW9sBaY0rGlsYjyWDjtsQiGKVRtCVrtRV0GYjfAilPECOgST8pihgjsUdTkBcWLZh4gV
         RgkITIueR1MX0ThwdD4lw+fICL8AU3M2Yh5ahvs/CKQW7ctRs4J4qXtdXX65nKIliRus
         bmqfjU3cf1p72TkSdOZY7N+6FUq+bi+Z/neYfm1zY2airfndxWhBETnFzdB+AN8YAH3D
         Sdjek5z0lWaZ8UD7mjFlTrO2hUy8TasOI4OmzjrWuhSO6f5FPfh2aGNZzRnPXiJS+0kD
         VLYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706472; x=1799311272;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0S1NoqpD1JvOC6w4qAxxqcV1tOy3ti7Je7YEkRFJ9yw=;
        b=H2sXzDgC0eHSgracqDrKGW3HcpngziUfJTwymAnV5CaqPfnhwUqxHUa12urlFVQPkZ
         VfdQXJYSsTr31aQQN8HqptS5Phe9ThP40OaGCrX7CC7H5HoNEvpYNmFx1V59/6r/O1hd
         5VlutY4Sp3Fm+vb4uFuIuk4KSuap6BP7MdjpHBpoExt0bN0hgDouyIDbQ8qUkR+GZx4w
         XM5iVy3pM+v7ntxQVD/BCd9buINiaKg7xaHdC3MnqqRh/FEeFIaeVJKqlM0KIpDLqplU
         ovjzLNk6TEvpNnzd7WJNnYq2rwxlg1dj183QUcRMtNrP4eX9ukn/KFla7y4EeLwgwZZ0
         WUpA==
X-Forwarded-Encrypted: i=1; AL+hErG8ijfw5cCf78T0GJLiLxzG896Sp4kcg/kx1Q0Vb9so/+eXq8q7g2jNh6QFKA0zQjp6cvURq7hE4ff8LgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNvkOPDJooKbg4JNzIOQt+inCBH00wFNObF6CAUzkASbUK7t5V
	fUcDIy/9NDKNUKFss3UOBps0iEiHTKf8TMCJRgPOlp3cL/av1ygPnni7jpQ56kmK3wg=
X-Gm-Gg: AZFdTZeYc+gOM057BZpjMRLH0giihr+4WvRWqNwZlvEVYCVV9Af5EvRirzsRiKt4Ts5
	8JYwThIlXAN7jgbdAlbygAhZ8JijGHdOPRSOV85J8Ap1xGSgb1aizucgvPSkZGkwr50dkQwOxYh
	XcwpGVQyHw6zCWW355hc3DSreyHpxIvdwHrMyY8iD1Qfhiyzs4dPk+pgKXNSFQDXpxn4Ease/E2
	cBTmTrcQ/R/3D6SbyCeHbMCvTBiEQYUgfOsVRVtg38Y+7goGfoZ8W+qmhscIXwglE9aH8Min7K5
	6KjCGjSfkyB03sFJTbI0xcx+WxVwxFr0seiKo5id3D9s+R+kud4/zJpu0TCAeJiSqfm9g+ZP3N7
	hCOQJjBo1UToChvwjaUq+w++vEqqZyRVFdm3mHEoIsUQEI9V+e/p5RyzkaNsqYAcYVJw7jJuKg1
	Fe8dgKv6i+UOBo0il1QZhxc2aWnCSw339ikiddpyko0nOM3/J5PTXfPPcc2iz9OplSb4e81flYM
	y7aDJrX3caZY8hd2poh1jKGHaDtWrH/kuFqjsoclV6Ln1mIiYF325vAmfGcs4ew5+2f+m6Cetrp
	qf+pd35l+uhj59jhZfhtBTAlNnFcKBoQTwAqLKSCFXPWkAjmyR7jVU66JrnTH5yzROShbf5S6ka
	7Vw==
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id ffacd0b85a97d-4f00e1d50eamr45175663f8f.46.1798706471862;
        Thu, 31 Dec 2026 00:41:11 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm51714920f8f.11.2026.12.31.00.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:11 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 09:40:58 +0100
Subject: [PATCH] drm/vc4: Fail async page flips on drm_crtc_vblank_get()
 failure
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
Message-Id: <20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJDIY2XsW4aMsAo6SaDjQYw
 t2tunyL/3dQTsIKl2qHxFlUnrGgOVUQJhdHRumLgWrqGqIOczij03cMmP3s4gMHJ/OaGGuyrTH
 eWLI9lPyVeJDtt77e/tbV3zks3x8cxwf1UIerfAAAAA==
X-Change-ID: 20261226-vc4-async-vblank-failure-028377b7828d
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Add failure handling for drm_crtc_vblank_get() in the async page flip
path, so a failed reference acquisition aborts the flip and cleans up.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
When WARN_ON(drm_crtc_vblank_get(crtc) != 0) was written, this call could
not fail. Later vc4 added new paths where it can fail, so the failure
must be handled according to the contract.

I don't think real systems would ever hit this path, and a Fixes tag
might drag a rarely exercised change into stable kernels, so I'm leaving
it off.
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..de3782c46805 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1005,7 +1005,15 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	if (flip_state->old_fb)
 		drm_framebuffer_get(flip_state->old_fb);
 
-	WARN_ON(drm_crtc_vblank_get(crtc) != 0);
+	ret = drm_crtc_vblank_get(crtc);
+	if (ret) {
+		drm_framebuffer_put(flip_state->fb);
+		if (flip_state->old_fb)
+			drm_framebuffer_put(flip_state->old_fb);
+		dma_fence_put(flip_state->fence);
+		kfree(flip_state);
+		return ret;
+	}
 
 	/* Immediately update the plane's legacy fb pointer, so that later
 	 * modeset prep sees the state that will be present when the semaphore

---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261226-vc4-async-vblank-failure-028377b7828d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

