Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970851;
	b=g8/nJ2kMq1J1LVoR0r/J7gGfI9QVYkUgasQDLA8AtIxSjWpHuIHvz5PpaxfuYeuB4I7a
	 HdViySXmyFWSMo7cqWqQrEAprIn3B96Ox+/TFaDHU66HJ6kD6UjBhgeYxx3ISsZWxrjYw
	 uI2xZxa0Jb/DBE4APWkfoLJ478nPT32j7gM0gUQo4WyU65/ym5lbL0RMsMCSMV+e0v8Xk
	 HUlJV7+8hWBUMQyS0yzwn0gimmgiAV0L6c4Do+p8xUF6ypTFJFts5GQltFeehZplvFhX8
	 BzmcW6GYDvDGzBdfC0f9D93Q36MpYjx/F8fi3b2nZlmTbX+Jz9FYYCZvom1ZiDQnSwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pt7oe8ZMMtNmbMhM7pvuIlkNmbykxqsnmV7jBRley0g=;
	b=sLbEz+EOQ471oBkuLAWTtHHihjd19IjO5F4DeD7TAqPhIE/uuqJxhpSfi2cGWho6kbI7
	 zMpSCfn0kFHxf04OqBPdgWXnebnRZQI/AQ3ofyl2EgwolNItg/Gn/IxccBxDegrqaATHu
	 wdF3nA4QejsEtU7gWureR1w3CUgxpISiNcn2fUjBq6hKO/LbdKkXt4v9cauyowH78b7xe
	 Nz3abNkCs1i1lGA/tcoDMHgitcgDa9KIa6OZMTe5acvL01RgtvbSaok/rUEoJWF6s9qMG
	 HJ2nA9ei7812E1bh7wJZIoq5C0CEe/9LNDMoJFfVsaEy3cQbb93GhT2ye5ftTLYG5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0kHN2mD;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751F9606A6AA
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751F9606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0kHN2mD
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b90f99dfb4so12562347b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970850; x=1798575650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pt7oe8ZMMtNmbMhM7pvuIlkNmbykxqsnmV7jBRley0g=;
        b=b0kHN2mD/OOhH4eNeXQuqu7GhOqHdtHMiN9GxEk7iyIQrpoHeO1U7Asqtbvc0Rs1bd
         rOzJYPNzs4LQ4WCjUHNDQiBki2zNNj6vs1DenmxJLC/r3/CLtECL0/CcG6behY/t9tk6
         5n6HU69t0UmhQUpN0A3bJC17oYQ/WZ5CGYAqZzuWv78i6zEHThbOjNp4x/KQRX+NpdDJ
         UObOsVmm6GXnpnJFewTr60aFVORXWxdh5zRxl0I/CMe9BTzjwq++7gCId7/7qCYK2hG6
         p7CAIewMkBmfskN+EI8IktNtaCajTabQdnBG1v58jp2tpQ7awqrd5FwUsqOW3NxD9mEs
         WbYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970850; x=1798575650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pt7oe8ZMMtNmbMhM7pvuIlkNmbykxqsnmV7jBRley0g=;
        b=RK1ENWxelXJScHIGhaFHM7ok/beuSwF8DWEhbM6QnX7Z3RQWnDsvWT3yZ/NRceYAv7
         mDmQ4cBXSOU2LcLAtdXFfWwvAcCL89kFndBEI9Ysc1/FnkBX8cmYExMvtue6CyYc0uwf
         ETwI3Uijr5k3HuauYSh1f5jGaWegGXsbifdto5d5ukiH74tPoJZurE8NBpju83JWCPTZ
         iKmn4FkndmDeKFkgXcaziA41sk8eQkjPrUTbZCNl/2HyEAwULC44HdkohW/xJb1v8cOE
         K2lTYfw1cp/AMZyZsBC9DAyxrxAtHoD75GuotjvM0Kc9h2uzfW4xt6T1PRR5hEXjM9Pd
         Iorg==
X-Forwarded-Encrypted: i=1; AL+hErFp+YT9EckvFNGz6uq7CPDc8EvJ7zYwoICCDWEWX4hrRerp2aZr1bwUWVlbBkNLosLMLOd4b+RtXfkN3DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkw6RLxFVFqoLeDosBME+Xg955clWxhigWd+d2x8AStCljBRnE
	oygk7kXAwlj8UzhdHQ4pl/ahvzOGKhGyyad2+Oar8X8UPOoq0dZ8nDBM
X-Gm-Gg: AZFdTZc/y9nqmXO8t2sKNQEOC6jI+8kuQUUkwDMNiTWkeSFOeKtXVgaycImWqI1ZXr8
	sitYau0aCzNBctnpSgSLX730llOzpuBvBTakE/M/Ae0QiceG2dwOtWZxmArUCIXcrE74hODQgSu
	eCFx5Bghevd4/clNNNFsRKZ+CieUh1DRWuIRFwl9bxvC9u/tJg8Etv+eF4LY16gGZLTikx54c3x
	Dml6nCx3s9bs7hKeS5Cg2eXd5Z7fkLUz8o7JCnkWYL7FsEKPJ9xrCdn4xA1s1uXvfu+9tbI/44x
	YIYLMR9khzxQCADG58FWrIE/nrhi7LiWGmznmY3TQylC778kJ+OGytJeYBXUaUh9T3+ph38Ybb8
	OBr535RVQinUCQkv0NbuYVnGLeir4c9zdbJODTv2zKxrV6136EFH0CHiqz4pxon94gqwXfSk0mQ
	ZRL5206xwzWU7wIMAopWygaNPyMqGfAPXQOB1VTYCt6rNymUdgZwoTwZ7S4+e8BrFfbtxV5hoqC
	ccOOcwKpdvvKwmVz76U2i19BcEPHEaB+7si95GGaE0AoaOLrs1ijhyhPomkqzuaeAbs3HJfDHQh
	EwEm+bHlKl5SVBIhAKFHyThFN2JJcOpe+p/Ku2qpavv51i1KxpRtgIhV/tJIKhlfhnZxDfu53Qa
	+UgGXkBlbeb8gt4pGjp4QflTFkLpIlgkDZ4KXkYzhofTdjRFzP3cnU2LC8++2OoLp
X-Received: by 2002:a05:690c:9507:b0:8b7:f058:8f97 with SMTP id 00721157ae682-8b9192fad9dmr7639327b3.56.1797970850251;
        Tue, 22 Dec 2026 12:20:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm52631417b3.35.2026.12.22.12.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:49 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:48 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:44 -0500
Subject: [PATCH 3/6] drm/radeon: retry a GPU reset whose IB test fails
 after replaying the rings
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
Message-Id: <20261222-b4-radeon-reset-v1-3-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3479; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=NjH8DUy3GQb84/rNGJ/r6ufnIQVRopMCBctWFBZ4hBw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs868Okon532TtPw64pcnT0GioILl/4MOWEv5rFgW
 sSOGTovOyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU70jm+GvtO+2b1JxRy//XnHc4Wf4aZ+cXRKTGo5vLJj+cCGbUYhPJcM/beG/y3Z
 c+bTtLw/nQUG2Xuc+Ld8HjFELz6zYWxrN906OHQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_gpu_reset() saves the unprocessed commands of every ring,
resets the ASIC, replays them, and then runs the IB tests. If the GFX
IB test fails and commands were saved, it returns -EAGAIN and leaves
needs_reset set, expecting the caller to reset again. But the failed
test has already cleared accel_working, and radeon_cs_ioctl() checks
accel_working first and returns -EBUSY, so later submissions never
reset the GPU. Only the page-flip worker loops on -EAGAIN, and it
runs only with a display.

Seen on an RV730 (HD 4650) after a lockup from several concurrent
piglit tests:

  GPU softreset: 0x00000019
  GPU reset succeeded, trying to resume
  ...
  radeon: fence wait timed out.
  radeon: failed testing IB on GFX ring (-238).

after which every command submission failed.

Before commit 9bb39ff43e15 ("drm/radeon: take exclusive_lock in read
mode during ring tests, v5"), radeon_gpu_reset() retried by itself,
without replaying the rings. Do that again when the first attempt
returns -EAGAIN. exclusive_lock is dropped between the two attempts, so
another task that found the lockup can reset the GPU first, and replay
what is on the rings by then.

Fixes: 9bb39ff43e15 ("drm/radeon: take exclusive_lock in read mode during ring tests, v5")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 41 +++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bc90a29f696 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1752,15 +1752,7 @@ int radeon_resume_kms(struct drm_device *dev, bool resume, bool notify_clients)
 	return 0;
 }
 
-/**
- * radeon_gpu_reset - reset the asic
- *
- * @rdev: radeon device pointer
- *
- * Attempt the reset the GPU if it has hung (all asics).
- * Returns 0 for success or an error on failure.
- */
-int radeon_gpu_reset(struct radeon_device *rdev)
+static int radeon_gpu_reset_once(struct radeon_device *rdev, bool save_rings)
 {
 	unsigned ring_sizes[RADEON_NUM_RINGS];
 	uint32_t *ring_data[RADEON_NUM_RINGS];
@@ -1783,8 +1775,11 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 	radeon_hpd_fini(rdev);
 
 	for (i = 0; i < RADEON_NUM_RINGS; ++i) {
-		ring_sizes[i] = radeon_ring_backup(rdev, &rdev->ring[i],
-						   &ring_data[i]);
+		ring_sizes[i] = 0;
+		ring_data[i] = NULL;
+		if (save_rings)
+			ring_sizes[i] = radeon_ring_backup(rdev, &rdev->ring[i],
+							   &ring_data[i]);
 		if (ring_sizes[i]) {
 			saved = true;
 			dev_info(rdev->dev, "Saved %d dwords of commands "
@@ -1863,3 +1858,27 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 	up_read(&rdev->exclusive_lock);
 	return r;
 }
+
+/**
+ * radeon_gpu_reset - reset the asic
+ *
+ * @rdev: radeon device pointer
+ *
+ * Attempt to reset the GPU if it has hung (all asics).
+ *
+ * Return: 0 for success or an error on failure.
+ */
+int radeon_gpu_reset(struct radeon_device *rdev)
+{
+	int r = radeon_gpu_reset_once(rdev, true);
+
+	/*
+	 * -EAGAIN: the GFX IB test failed after replaying the saved rings and
+	 * cleared accel_working, so the CS ioctl won't reset again. Reset once
+	 * more without replaying the rings.
+	 */
+	if (r == -EAGAIN)
+		r = radeon_gpu_reset_once(rdev, false);
+
+	return r;
+}

-- 
2.56.1

