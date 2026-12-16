Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452239;
	b=wT7/CUYvdNMd+mQZxfmDJ7zER5AtxAWIvLyOxG6/p2cRFzbF4jGjO+jhH8wCOrYl0G6s
	 dMCxdRCjOXnca4M1DTxNpqFVHjUBPuCaAZv+SqeGZIVbEIFEcinMFGaVZynqvLlN58IAt
	 /I+d+8201CUbO1GoKxjfVABHn8rqWyxQUIyltIb6AKg+d2uz3vq62XkBdRheKeuxv/HZg
	 vNr92Nk2I8WEMv6UGaMsG5QmZpfuNHrtP3dPli/LKTHO2tVHA0UdG9H8bM8T2oML0dTNf
	 Uo5+QLVhKX68s8wbnsD7hBVn4IwCBKcMfQ22Yb77KEyzbyXRMkCjZPJLvfRRmZXZ5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
	b=kPTFuiHVUjOJtY+0QAcbX5Z9q4LV+P7G54GLeKH2bvCgVh97m2byAyB9QfwjqJTwZSqE
	 cFlxZGIDo3WO9doPU3f4ehGWXjNZeL5Carrwld99VyS6UA6Kqps9fyfqyWmT0uf/XlLW1
	 fC9s3/Z4/3wM1nKGWnzmh4/A3YgBP3ZXXV4StW1e6kYnhB/0anmR/c146TsqzBfyYkXl4
	 Px5tmaGz4drpdLpDY5yBtxxIuGbcmHtjf0BPPzuODNP5xf5OEfdaGy3vyU85EWGXOuHoA
	 qbvylz+r+s0x5vGrtVeOdmezwO82id4F6rVA/gob70JIUm1d6BSt+aKbTvpIli60NxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXGTp7F1;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38613606A688
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38613606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXGTp7F1
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4efdc8c20so20469937b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452235; x=1798057035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
        b=NXGTp7F1iyEuKQGJpRN1kCrhBEOUutq8QCHZSoQxXeFhMQxGJekELc0xDp5sUksswH
         lrNNnG432dSYe/XgAGeeSl09UlcoQFRIeDgQ8e5BcTU4+/VDFZqaXXkj12eAS5Nhn4j4
         z1VIHyN2hjlXrDlFxi3sXCy9P/ktZmECvRYljn+TCJAJjsoSnB8W04xywTk7R9FKDdH8
         TYF659dh/hFXrHChNPZGIzDRNrqZXL8jyvzG5PaQhClMRHacLgz7IvQpng56B893hvP7
         IjjxvGMaZPVKxs8bz5S4WkH4PvpqxEFkI5fe2vzhEKk5zlYN/XYKTmpCyYH+69bEEiV9
         X4eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452235; x=1798057035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
        b=PQIZKHiPKfKVXgME/qKNdqH/4V8HGdYXXsTA3K47Dje8OHggf3XU18bYM4cn9i4IIP
         JpzlrdUgjOScgN9UpIeQhKwrqY+r8wTrpVWFat6RmVb63CsSG8CApWQPM2kJjkSYQoNS
         xTO/rz1XWR0zgLFYwU/lRmnHyqy//9FIl7hAQNlOlfSzRzAqnSz3UCzT2Dl+yI89Yr55
         Dy7eR3XXEsI4xb0i9sSuI0RHEhDWQwkKuK5J7oIxQU86PGbtkVQmQ479MZjwnytCvXcT
         SGbSf9hyKURCW+56bXhxYQGN5xisX5ST7YgCEAl3Cdkw563FI+eTUlfmduPxZOPe1TWv
         eTgA==
X-Forwarded-Encrypted: i=1; AL+hErHfMQtAirddSZcORUcwBL1oWWJKvSiMLjoJCek75lDEdkvnIVO5BlUQoGwWVwGU9CSyUZMq6rcK9G1+1ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkl+DU/41pXgxjb1nZK8FCuxzSAux4eaip4bWWE6OOlQGY+d3t
	7DfLHBkILi9s/as8jWiyIxavf6881jIlkvQPIdNvDFROgA0OGToB6vxNkezCns3rqiW4Vg==
X-Gm-Gg: AZFdTZc/+Azy2ZUwKZ1UMjNXnSEf1VIBbX2/bHZ3idQdb+2Hv+z8IZ6C0acogZKLoNb
	ujSDkMgeW8/cTUkc6NBlkp9oYAQujy1MCk/Aa9MiMXaRn93SoMMew+DJiW7bOreJoDlmc1ECLfj
	W6D5+qW2r34nI7ZQic6U0KBnpvoYJGowWceMKEh0MaZfzBikz6r98Bcq5evpb/uEWVc6WU/9twD
	Auh6ujaG8dmBJ4ISW5Vu1P53QhXjpxnOVxXKmf6Cg0a4F6XCtz3AEVUKae5w667qlUFE/lH/R8f
	tOMm+iDEk4j8YyW7+LTWvxcx4c0fIqlcxILEhxbWtg+zQKIvN7ZAIzzjLouZ9BzYJoq8vU8O4v+
	lQfxpvmK2NPzbbj37VsX5i/3Oxkj3IKGLbhfi9eXl6FtK3g5zy6WMRxHQTlLVsJGeJtpahT0+RH
	SbM8RcwEG/tazThL/tdFrHt/lfeo2E/ddAnahSRnpcseitaUMjVx8lMQubm1C2bT7emZzhmspo6
	HqNUONNRhFTwhHOcfIZW0UNFpbK0p7xnxrVxkuuYqxYwuYG33tFQLrA+aAnudFE1Roq+p3++38W
	HVY5SyYibbKgyxNZJiefEBYPt1p+mQiHRZOH09xSSak62M38GKNM3uzhL1n716K+uUgfdLk43/H
	iCSpX0q9Q2c6kfcFmk2OodRnSE76ipr7Hco21Pyuu60MlZPVJ7u2z4PAaMfSXFtw=
X-Received: by 2002:a05:690e:419a:b0:67e:9212:9b8a with SMTP id 956f58d0204a3-680a5c07581mr1292851d50.94.1797452235063;
        Wed, 16 Dec 2026 12:17:15 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095362403sm2346977d50.8.2026.12.16.12.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:14 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:13 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:09 -0500
Subject: [PATCH v7 2/8] drm/amdgpu: read devcoredump IBs according to their
 placement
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-2-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=auwzNVjOpxF7sPRhK9F9uctFw95j7TvD19tQi/YfonE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh65eL5a5sXP1QfLFzt/mB9zdd6VoFSnRrOo90+rP
 idMKPuh2zGRhUGMi8FSTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHSMGLk4BmGqzF4wMbedavdp6VSMnq7mLxlTWZMVxa7J3fHVvEUncsO1IcnEVI0PrDK+L6eE
 Z/MqPJwdFLHx98a/ZvqZzUjPcTGdVrV8cEcMNAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The devcoredump worker reads an IB through MM_INDEX/MM_DATA if its BO
has AMDGPU_GEM_CREATE_NO_CPU_ACCESS, and kmaps the BO otherwise. That
flag doesn't say where the BO is: BOs with it that have been moved to
GTT are skipped, BOs in CPU invisible VRAM without it fail in
ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read as
registers through ttm_bo_kmap(). ttm_bo_kmap() also maps the entire BO,
which needlessly vmaps large BOs, and the mapping is stored in
abo->kmap, clobbering any kernel mapping the driver already holds there.

Go by the placement instead. Read VRAM through MM_INDEX/MM_DATA. For
GTT, and for system memory whose pages are already allocated, kmap only
the pages covering the IB into a local map object. Skip every other
placement: GDS, GWS and OA have no CPU view (and an unvalidated GDS BO
in system memory would have its pages allocated by ttm_bo_kmap()), and
doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 47 +++++++++++++++++-------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 5edf743d9dd8..0576e280bace 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -25,6 +25,7 @@
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -307,14 +308,11 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
 			struct amdgpu_res_cursor cursor;
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
 			while (cursor.remaining) {
@@ -325,18 +323,41 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				amdgpu_res_next(&cursor, cursor.size);
 			}
 			emit_content = true;
-		} else {
-			r = ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
-					&abo->kmap);
+			break;
+		}
+		case TTM_PL_SYSTEM:
+			/* Don't allocate the pages of a BO just to dump them. */
+			if (!abo->tbo.ttm || !ttm_tt_is_populated(abo->tbo.ttm))
+				break;
+			fallthrough;
+		case TTM_PL_TT:
+		case AMDGPU_PL_PREEMPT: {
+			struct ttm_bo_kmap_obj map;
+			unsigned long first = offset >> PAGE_SHIFT;
+			bool is_iomem;
+
+			/*
+			 * A local map leaves a kernel mapping in abo->kmap
+			 * alone. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, size);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			memcpy(ib_content, kptr + offset_in_page(offset), size);
 
-			amdgpu_bo_kunmap(abo);
+			ttm_bo_kunmap(&map);
 			emit_content = true;
+			break;
+		}
+		default:
+			/*
+			 * GDS, GWS and OA have no CPU view, and doorbell and
+			 * MMIO remap BOs are registers.
+			 */
+			break;
 		}
 
 output_ib_content:

-- 
2.56.1

