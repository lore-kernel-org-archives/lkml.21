Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246572;
	b=PShCJj69hqrMqmBuWX87yEBYdqY3jFjkz+qFqaxroGsVCiF9iXznN5/ereYnyNcf7Lr0
	 Ql4s5dIOKRVKD0qJH++DT4+qYGvHrmt7gknetYwfHyJ/bpKJrIb5SrJkuGely2CZl0Q/T
	 7m22HjqYt71lJWrJQkdR7U/Hu3Fw0N9vZ0nNHbaBRdfL7Y68iGc5Rmdm40g7Iv5dbCUyk
	 XZjkvZTaT1+p1X9bAhT4BcZchIl0YoM2Jnw47POE7HWS3W9AoOO5glAzD3iU7LC+JvF1m
	 XDY5VhvBkauWczYWPCyLBckr7QaMTgr8AMenVLf60SXAEyMRTe4lltXyth0Jwbk8VWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
	b=sRD0ML+iu0iwA06/UU2OZU9oLezQecLPuSBRrHqxA/5KenR/l/Ipes96nB5Z7b/seEqC
	 Lpj6UwU0BTVWaWAblaMVlRYIG6edGoWPxjgkLnXkuKRVLGxJzGq56q1uBQ1sr8Cbe9XMG
	 9n6967bu5bgbk9wR7uWKAmwhGiYiPVs9sB7e/o6SdoYprBY3ZckwHzS0/el0EkxZi9OaD
	 kZJntcnlHH2sNqllCDJIYWCu142fN0MCa9sLd7LxkGeWRDqKIbLVnKD+G/eGPGhluvRF9
	 LwV9KVDlQgBphsOU0wMsTuU2QpvJzSuPE77HI/KaenhMy79prWBCXaSus67dlWVIgDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXJIoYiP;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B67606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B67606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXJIoYiP
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so9002866f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246570; x=1796851370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
        b=dXJIoYiPDlN5qI2oOMJoFVNbVMaQPq2HVTTLo+PuNBgPN3cjxsZ01aXOnjbimYtNYZ
         JLcomv2FEjnyG+0GJQcEWhHJKLx31h+Z3xGtFN8ThrT87NILJNi0gE0FXaHE0xtr00bh
         IAnw3faOhT/GWTh5QcEbK8EjWupq+GezDWHw7EtevK/WEo/8fk8M3dLfn4aNsyYtOw6V
         zoo/UHuwUHU7VwNn3B5oHNV6khgqfRHsGdYB2iDDimrTnxVtuPcL0+ZIM4a7FzwDC7Nw
         rct1tWZJ1QUN5xRJJUYg2g8Bxempbh23qeugD2P5md9N+9teg5o3Jyrycs5p4xD/gNxt
         9cqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246570; x=1796851370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
        b=N9ukvLaqCzGrdOhGBD6y/aQgJvE9x3GY1TCn4vk8/r2I0JHDJagV6bnSCpmS57yitS
         dwc3R0T+zhExFMWCk21rGL+Hv4k4kuJvAl50+hcEtQ85xM1GLNNeHj8+BuLn37U5gcc0
         +hmgC07g0cx6vrn613mumWhk3wXtHpKb7sJjgZGmIQpAwALS14WHzdCkFj+QlJyfrxaU
         rlpOsN4g1GBUnKxo7wYEwQML92HWTmJpOELN8wJahZK9dnpWLgVpZoPiypb8PvvGDtXP
         8iBGZ2BdtCtuJqDHfYlcRQ3qWxz6R+QVzpobOciP9dAKfUVQC+lN/Zfvja8eSeDEsLZl
         umng==
X-Gm-Message-State: APuU4Z8fmGTYG6Kqt+WGZwE9e9J44d2TbmJVxYokq0p2BPh0gjcrzD/U
	kxOUJo6Vvn9BQMpa8BodNKFvCEtjjQpb8zXSqq/2nXr0Xk1Pk5bBZ79B
X-Gm-Gg: AZFdTZcecRJ5eQ7s7uF+3ANUNov9p/55g2yiab2jiugD4z9i9mTptx12duSnXMhU5x5
	UhYae1OtJEDggyMlTAPDx8LBBbnjeBG8UsUzeEvNrvSBaAhUe41J4RVBLua8dy91C/vKviZFoMP
	lPFb1D4A56APP3/EukAMXgXNOBPkrvK+HzBteIl64GBvPROVRqBwkLZ2OKlQhDfLL4g87IIRs26
	97fTQB2xHYU7pDBGd3YJK1cVgr14EpBM3ddxx5JDlPRUzLe6Z5MPkAf28gGTXLGSVWxphJ1dEA6
	1rdDvYG7WCxlQUaB2WsnGaOfBKB985qylqMPExfvcnJkk2PWErELUw+hQsgTgwbZStIUbV+v6PS
	SEP3iTrlwRWDdIXYnQJDR7HrY9YXV/tGEC32xBxIUFOOJbl0NnRnQRVLu90Ci1gEIKN21Qg+t8T
	C/BExwJpIXmd5OvXU8ciBLRxli1mW38dhMiP8VDBxN9HGtsfwavJUPEDe5OuRiZauhp20DuiUZQ
	/XG1ihJHa1WwrLOPU9XeiDOs2AaDuWm+9fSeeMhG4bXy+/9Foz10zeSif/YXhIdzlBnkA2vDdRN
	+/6Hli9GkJ/NrHx+gXHrQ4ZgcOpJDwGoNuFcpKha1pZh8tCYDwHdKK+0XWTgxmflQ+wke/o06N1
	mlcISOnJPZOnwgvs1zh6QLrcfXnmJwYUF22PO6+Y=
X-Received: by 2002:a05:6000:29d8:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ce4963ce23mr1877108f8f.17.1796246569839;
        Wed, 02 Dec 2026 13:22:49 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm78545313f8f.33.2026.12.02.13.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:22:49 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
Date: Wed,  2 Dec 2026 21:22:47 +0000
Message-ID: <20261202212247.2174902-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Commit 0d055f09e121 ("drm/amdgpu: drop navi reg init functions") removed
several other navi register init files, but seems to have accidentally
missed this file:
    drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

It is not referenced in any Makefiles and not included by any other
C source files, making it dead code. Let's remove it.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/amdgpu/dimgrey_cavefish_reg_init.c    | 54 -------------------
 1 file changed, 54 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

diff --git a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c b/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
deleted file mode 100644
index e9f177e9e3cf..000000000000
--- a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
+++ /dev/null
@@ -1,54 +0,0 @@
-/*
- * Copyright 2020 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- */
-#include "amdgpu.h"
-#include "nv.h"
-
-#include "soc15_common.h"
-#include "soc15_hw_ip.h"
-#include "dimgrey_cavefish_ip_offset.h"
-
-int dimgrey_cavefish_reg_base_init(struct amdgpu_device *adev)
-{
-	/* HW has more IP blocks,  only initialize the block needed by driver */
-	uint32_t i;
-	for (i = 0 ; i < MAX_INSTANCE ; ++i) {
-		adev->reg_offset[GC_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[HDP_HWIP][i] = (uint32_t *)(&(HDP_BASE.instance[i]));
-		adev->reg_offset[MMHUB_HWIP][i] = (uint32_t *)(&(MMHUB_BASE.instance[i]));
-		adev->reg_offset[ATHUB_HWIP][i] = (uint32_t *)(&(ATHUB_BASE.instance[i]));
-		adev->reg_offset[NBIO_HWIP][i] = (uint32_t *)(&(NBIO_BASE.instance[i]));
-		adev->reg_offset[MP0_HWIP][i] = (uint32_t *)(&(MP0_BASE.instance[i]));
-		adev->reg_offset[MP1_HWIP][i] = (uint32_t *)(&(MP1_BASE.instance[i]));
-		adev->reg_offset[VCN_HWIP][i] = (uint32_t *)(&(VCN0_BASE.instance[i]));
-		adev->reg_offset[DF_HWIP][i] = (uint32_t *)(&(DF_BASE.instance[i]));
-		adev->reg_offset[DCE_HWIP][i] = (uint32_t *)(&(DCN_BASE.instance[i]));
-		adev->reg_offset[OSSSYS_HWIP][i] = (uint32_t *)(&(OSSSYS_BASE.instance[i]));
-		adev->reg_offset[SDMA0_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA1_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA2_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA3_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SMUIO_HWIP][i] = (uint32_t *)(&(SMUIO_BASE.instance[i]));
-		adev->reg_offset[THM_HWIP][i] = (uint32_t *)(&(THM_BASE.instance[i]));
-	}
-	return 0;
-}
-- 
2.56.0

