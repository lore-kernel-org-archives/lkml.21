Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358171;
	b=KBfJ7ltn1N+e2EWPGYV3t0Rr/ikLdgTwBA2KGrhaYuxONw1YDDQQdPj545ifWppoeBNQ
	 RkG1xASAVfB3FI4jvoDEQY7c7fx5P06Big5aO0Le2qCM8ziDUZp0khIh8ffhPJmNzXCJZ
	 9i8tFBccnTFIA5PWAK/1pd+yM+rpFbuAgAephdpBoYUa32aEChUlSf5pHi0Mad9WnWx3s
	 x9TJF7jwMq0VqZ8O1lmADXFivR3lU/l62cJu2r+5hQLFwxavf93AD7KoVO6+YhCwvWQ2Z
	 74dO4q+j7AUlQAxxrr7KD5pRh2ZwrRTZ/P+k4mkm/gSdRGQCKqFAbesarPomrYAiLUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
	b=p4KAdI//wx3VRrJYjcTF8QNUlRsC5XzcoeA0Vmml/d7a5hMh7yni7rTEP4TujYnc9/hZ
	 5z0kclEouox7jM6qJzE70lsROForJvoyjA4A+09yjvaOSRq4shmC9t+LaZmJuXUPUR2F1
	 x+wTY/bSiHaZfUPVKQnb/kEa575Aw8ySS/Jrqen+8E/iPO1V9FMQBwT/7ghPnlWlliCTs
	 /sQIMHKnQVzjC6s8x/Jn1ARSi6a79+kJu9y8QUdlJujpa7MQOTup1PS+/izcIgrfTqT2Y
	 NWHx68APyDkByJqpsYUoweZSLYiv7/P8TuZivrXJ9jyIi7SEpA5pWcTSLhMH4ltgZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZeUg1rR;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B66560A2602
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B66560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZeUg1rR
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-6804a308d57so1175159d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358171; x=1797962971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=cZeUg1rRki2w2nP6TCWvUVi5lh4KVsAkay7fPLXYTSsl2PDJjpXLN981lFDBRsnY0i
         kXPOr5nUC7SAT/GGpMnJZ2IeE5BY6f9WB1xHUcGj3tkwM92PR7Z9byRaV5IBsK8OvSo0
         N3dFfLLWAQ5VK6rzeugl6W1ZTAmLDdGfSdStmczCJ5ngx+gHZ+FbE5coUcFuydHFwGsf
         1KR568AG6zag95WFULMa4Zhlpbh5W4SdgbtDaMEjQdWTo2EVEO2Ldgf5hOe3NyCfxnY3
         nQz/ROQLjy8CznFJ62BOWqPp9aOS6n2bAFaTEd6wvBfe4vEfFJURHNKrxNIVBvxFBK7E
         8m2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358171; x=1797962971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=Ddle6ONh/xCFAx7oCbAb4h/u0p666SUXbdCfuys/2w4AyZAK6p3XhxcpXaNLk7Sx6l
         91u/8GJFJjh2rp//HvjDWzpEj79TeRXY6mSBAYWN6dN+fM0vPHP0nW7PD66tKvn8SNif
         iFKpe0RpcMe/dJgXIT5fX7zwEOJzqxwZVv6XaaJZiQdYSJMWnETk9wRbOC8S45/uF76+
         /SSo7tPvYuzf94LpazJitUxdHNRIhwXLxMVSxhyFEoqq4ks35mpBu7Zc2NGIQVfL3X7h
         Y3qMDmgTEv6qy515OsPNYA2kDvbw/TFb/MXlClOuwLjo64S09D8P1prNCk9hXd7VgNDg
         4o5w==
X-Forwarded-Encrypted: i=1; AL+hErFo/xrCyX443ROW2KsL588aPybTCqFt7g0aB5ZaTlHvWPeJUYpFdKBFn7wUhJUClnz4zdKdBBZFtjxOkyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1tEeHyWv1pliZSpzdLHpDf5gD8VdoS3Sc1nNdPExizELh6gQd
	MpPurfMG7n86+8+zXcELq48ftLnwcXBF8f1hpolNMBlH1onyxEkoNfTz
X-Gm-Gg: AZFdTZdrPvNl++Vy48cwg03sVFST7SGHUprKA+yx1UWzBzYsBbqPk3Axz7rCnAGXhTd
	oO2NwIc3bPW3zjXkWTkJ81t2joBtgnB0v0BIuonRocMCEL9d4vYBsOIYTeaBHUVHSynFutI9Qib
	rVcdelcD2PBDcYtekVfpKU6edbg5lYIxoTRsksHqz3bTeI5qXsOkyiMl3WOaMLDsPBLA0aPzGxr
	RfZ7KPIiPcQit6XkiNLOHQGPRiff7NJ53in8LT1iuAPoLHPHx5sMySFO4hWuOdTHo6NQRA1euho
	bcHBCbiJ1F94K0APejKY9agX2CKG7nxkSahYXAp6ZAy+Qfp4d6WkyxWmHZdIBGcg6ngMX3oMst4
	grjUfvsUpWJsMLFrYmGfb1TLXtCAnykiE/wbqcGfuS7JmbRv+I6LXGwBv2VfHAImim0NF3uReXR
	wdM6lwfqwgb2GcgNL+2Fy0bz04zMnDWRJlIhMO8yG5GPLUcoRDbMWQGGXGTaxMGL/bZHkT/f9fy
	AzetC4Wbo3l8UieI+m8lpE6Lkv3k6LwPL0G6s4oDaURXEAWJgVMS+01bzhCK4Cd3LLvJmoC1jr6
	8p+cvxKi6zIGKeI5Tp1veAK5RR8Wl/w3Oi1sx8MOHLwRKsJgnO3d8p/ovj8C7iB0SGjZuhX1yiE
	fdflwbGgdBhsA2XXNOqhKjCYUIrW0Wj+WOzCkGYfr/ZgzTzo4Ehlk+6cFFT688Ps=
X-Received: by 2002:a05:690e:c8a:b0:67d:b34c:9f08 with SMTP id 956f58d0204a3-68067e20aecmr4549655d50.50.1797358170577;
        Tue, 15 Dec 2026 10:09:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095382792sm979227d50.10.2026.12.15.10.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:24 -0500
Subject: [PATCH v6 5/5] drm/amdgpu: don't unmap legacy queues through MES
 during reset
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
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-5-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3534; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=A7anqQ0uYOmfYW0SgW5O0kZJgv4F3VxeGcAFNF3p8Kc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLyEysk27mdPVpOR24/ob5AlDVLpeiDy4OyOF89G
 ed9p2o6PrIwiHExzBRTZIlbr8gyq23HUp/T0r9g5rAygQyRFmlgAAIWBr7cxLxSIx0jPVNtQz1D
 IEPHKB4ip8egkVlcXJpapJtWUOSQl1+SWJKZn1esl1+QmleQXqCXlplWkpGRX1ScCjRCLy+1xNT
 V0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0pyBi1MA5prjcxj+ZxtrbHVZbJ
 1ZU3lWavrGM/Lp+y8UVfzVZ2jKl/tYavb5OsM/q0ilvrqp89vLmt6/t5rwlrmkyiRrSbIZ49R7E
 S4aeQK8AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. That runs after a reset too, when MES is
back up, and has to happen then as well, so do it through MES directly,
which gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..49058043544f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

