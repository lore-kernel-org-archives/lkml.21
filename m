Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970820;
	b=LU8aICfV5uCusnG32ljXU0841jcMHuXuFt/hpnnKDOPkyRxXHdN/z8F3RBvM8bzUINvF
	 jpHwGTWIXyiBnL0pAswjomsbFVp1zLUO/yk1czqihLqMNe8H359ab8nLi5586Fh/P25s1
	 vWtvIRdbeZ1aUurmQNiCfQpGQYb3zgnn29+5IU+po0dgZdqgLD4dT2tsi1SrKPrxuqSHk
	 xZ1Jk8bvaCLuU5L2CkwXm2P2E8PXaIGJ4lnuSnNq+YHfYosJao6svHFQnWwhgabS52IZI
	 7wIswXFVawHCcHYvpYadW/VNiyL6c5LNhiFPnyHTbYLQRWniPtJdYY0frfhJ51YGBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
	b=IkPBGWf2HnXHt6Dap1Fr405Ed4NnuT2gjnvU6elXmeDiH8OBpKa2B32Gm7BhA3F/MUXr
	 9E+qaxQRlLpc9h6hpdEb0admhQ8wHMeSGebuCqsR/SjqFs9XodLfD1qXNpw/bdr9yMI8u
	 zqvITJaRZWuqkpafo+QmvWezPAiepvFhr8ImfacbqTKayFOtLzjvINVqzjpAJOiwi/4Ic
	 hAXNsdOZB5VeD86jBjvDlfNYrKPvxfIanTGy7xretY3mo5w5rSpwJXbx4eYlLWiN70y0D
	 Ial1o22DzexMZYA9pyC9ZpuZMXnJ+oYnAEHaf/28b3kvNbDwevsHXS39PFI4YvgCB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdMLE2nb;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC3A606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC3A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdMLE2nb
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5f67966adso10057817b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970819; x=1798575619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
        b=jdMLE2nbq7jmZ5wkBGcg6o+VAjf9sU5MZlKrzmRLpdIxJvupldwIMypcs66qpvCOVV
         GL1LPIRqhNiJd+mImFiHrFjuH55yYS8M1+EDcVXzC41mdQHufFDCgDyLFiGuBy54BSkl
         4ynyQzBxpOodouZ+SCdGk+6/4X2G2QJ9XLl6UWxmWRQmBg9p3me+JMAm5Vso0ViGBlgy
         RrukVM7PCjpD6VxmfaLH4VL6Xdj0CvYIRNDFU0J9EaReu01UlXPVR8tL6w2jRDjsLQuM
         G52b82bL3th177EFT8DO5s2fze/RCxBpGaVvxPa5jZHbddq1uQ48QTavGl6R103Zn1EG
         l7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970819; x=1798575619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
        b=G9hjyHeM4bUIfPz4wPft7aCEaERF56zYqoC0kAuZ+Hr9ERIWHBJlE4BHWcjnIja7v+
         oijZIMtou3SXgxppq4dJBIU1mjoe0Xt4Pd1139Doc4OgERcBlBcD00+XZMyN6HffWNiJ
         AOlRy7GjNc6+JxZHix7biXvD6WPqe3AJU+MFM76aXCM3cXAL5yfAcajkLzHXJE6dy74M
         O9Jre3Ic7Ev9+MKiIoVEc9rgej+UwpJH5vaEKiWYV5Zh5SnXQhl035DPFEae6fBgrl8p
         0UOVVZdCtp3ctJjqN0pgHuEEORb7X9gPnMM816z1vSrkXGytV4NMJY9t2pddvhGC/LTH
         +w1Q==
X-Forwarded-Encrypted: i=1; AL+hErFEftfMUdKpEULKB0iVFJRkI8RXRZahNJzg3PiWjfwAqQy8QIS0nBnvTWNORQ8x6eF/SjF0CjZGwA7quKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwxuOAW+VL3Tc14DioWL49y4VkKUS/Hm2AMoINi6/8S5LU6bgx
	c/bupT6c0nt/pUKYvjkdmC4yQxby3v4cqK1kYujx55NZUAbmMkghJpts
X-Gm-Gg: AZFdTZccxnpkSlrN6lmPL+vDziKb/caf67zAROW+lp7ZlljDInjSyIdAc/St/YOYkTH
	d2lFQkUMv2I42E1mThos4g0UREgqNXgn6wlra9xL6ztcqoK7we0wcdInQOuz02uq12xyDeqsHPy
	FcstrX+HxZlCWvq8CvHGr+6gOQUyKOhXVafyRX8LeiGli19ZA6lRx5zzVBnwDN15+8SN2CR3YnS
	0aQd8/VlmD484MZwWDOl17Bh1VwtAvGh5DAUaSOuyahNDYtFgGw8h6ABG9qYX9wpahcVqaTuXbS
	U5MRB1RELhAuENLWJ8phm2NlQflWhoIvJU9nrYXRE0kf+BLS4nrp6rdZ0qD+7wPIeW+W0hp29qO
	0+gP2fTvsM2g7d5j4UFCsGUB4Uu+gLPVX72xh5jaT7hmbjxXFjyWan98XrULAn7LGXq+hjP4qGX
	q2nOp5YbnII+LR7Kb//M9tBhUBAwfwLU/qwRpPyAVuekSUv/ybRJW2fgJYtvrcPRciasNWL90rx
	cf2vERj1ZHYpuGpYcEa0h8CttQ5yLLUWLD5cZAj2l0WhkRyaWy4Zol6f+FiS/gcm1Y/1SdjtatB
	muRg6OypGtyIp0qfhswLk89K1dX/ZjMyUfBYCxAFX0pzLT7XZKmdX3mObDMC2etKVKj2PKcFFb3
	/xRVJaSMVcpDII/l3FsPHBMEnPYjLkrT/ZYVcRoxBFxA01+yidl+etDYDMomu2Zc=
X-Received: by 2002:a05:690c:7013:b0:8b9:33:b7cd with SMTP id 00721157ae682-8b9192eea26mr15326237b3.65.1797970819036;
        Tue, 22 Dec 2026 12:20:19 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm52614287b3.23.2026.12.22.12.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:18 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:17 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:14 -0500
Subject: [PATCH 3/5] drm/radeon: release the GTT test objects after a
 successful move test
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
Message-Id: <20261222-b4-radeon-fixes-v1-3-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1975; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=r9+wNJD/OvDnYA/MakffdiuMx/bdtjug8+Tu9EXLSR8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bte8Ts8RUuTlOFq+lJdrikBy0vvatQvn8Tgoaamor
 i5qs1reMZGFQYyLwVJMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdIwYuTgGY6kmsjAy/9l1bfVB6/2Ptbtm5WV/qrr2bt7gg2y5Ozf6l6b2OG+KTGP7Z7Q58yar
 6zjd0hkCa4IeS4tjNL59vtfj0Kq0zizuVVZsfAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_do_test_moves() creates, reserves and pins one 1 MB GTT object
per step until the GTT is covered. The error path releases the objects
created so far, but a run that succeeds leaves the loop with every
object still reserved, pinned and referenced, so radeon.test=1 leaks
almost the whole GTT. On an RV730 loaded with radeon.test=1 and
radeon.gartsize=256, TTM still had 263 buffer objects after the test,
and a 1 MB GEM_CREATE in VRAM or GTT failed with -ENOMEM, as did most
piglit tests.

The leaked objects also count in gart_pin_size, so on chips with both
a DMA and a blit copy, the blit test that follows the DMA test finds no
room and runs zero steps without a message. With this change the RV730
runs both tests, and TTM has 10 buffer objects afterwards.

Release the objects after the loop when all steps passed.

Fixes: 977c38d50ee2 ("drm/radeon: get rid of ttm_bo_is_reserved usage")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_test.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_test.c b/drivers/gpu/drm/radeon/radeon_test.c
index 0b459f7df23b..1d4bda127705 100644
--- a/drivers/gpu/drm/radeon/radeon_test.c
+++ b/drivers/gpu/drm/radeon/radeon_test.c
@@ -229,16 +229,18 @@ static void radeon_do_test_moves(struct radeon_device *rdev, int flag)
 out_lclean_unref:
 		radeon_bo_unref(&gtt_obj[i]);
 out_lclean:
-		for (--i; i >= 0; --i) {
-			radeon_bo_unpin(gtt_obj[i]);
-			radeon_bo_unreserve(gtt_obj[i]);
-			radeon_bo_unref(&gtt_obj[i]);
-		}
 		if (fence && !IS_ERR(fence))
 			radeon_fence_unref(&fence);
 		break;
 	}
 
+	/* The objects before i are still reserved and pinned. */
+	while (--i >= 0) {
+		radeon_bo_unpin(gtt_obj[i]);
+		radeon_bo_unreserve(gtt_obj[i]);
+		radeon_bo_unref(&gtt_obj[i]);
+	}
+
 	radeon_bo_unpin(vram_obj);
 out_unres:
 	radeon_bo_unreserve(vram_obj);

-- 
2.56.1

