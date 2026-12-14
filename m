Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258242;
	b=aZDHWA25h1Ya0WLoWFBN+S260mtKxU6aRJ72hNbs0O/G17Wo+8e4LdigGYYV1DdffynR
	 sI/MKhE61/zw1oEGiWOTyFztz6pSgFz6BA3+lvjQ4tVTcG9U1/DnNMn1RGWfNZCAqbIsz
	 2jtjDkTlzH4M0tCKT4iGN5wEmXa9GL62rnIsZCLhJbJJt+72tXZukhh3WTMkUzgkUVeFC
	 Y4he8rhbM8IsUIQQSdxC5td1ujAsqimJH7kMJuEyGxIkwg5HS1IzH25u5KPmd3b9QkKl0
	 tZQi1xSPx549DABUhRCnsITDk5JDCb0ohsLs9w/DNUWmswjJAVaRQd6/0vffDgAHrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=26Qpcz+/es57IiISM4n2jjnm2iW+w9lvcoZN9u5goQk=;
	b=0QaGtG6uXJyXsXJN2Iy0MQueJKauJ0t+OzNex8hQoRP2KJ8HBoeGI+/PcOhm1JszsSyo
	 Q3NuzPEPe/V1YoS0XhikpevZWss9rwcwG/UHLlv9BrpILaM08gT3Y1gP6swOVLcEa+R2p
	 XLgzY5Pa7hSsPaA18xQ2brUVaB5Za2a0XcEvgY9vRSfKiaeEPIR71nc6BerZT/lkgqFnJ
	 fhAWnQBhP03I3+saALZCeSoqNLawKWjlEXXmfhX5ZDfD+zEd+tI1ABxN3KTybVCZCboP8
	 cfjjRZ/CTQItFoS7pZgAy1d1Xt2hc42DVxRy2+Ink5xxsRMKzK3BeEy8r0JeZJ+joBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zElLKBjq;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C99606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zElLKBjq
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db5e13b0cso3076606d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258241; x=1797863041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26Qpcz+/es57IiISM4n2jjnm2iW+w9lvcoZN9u5goQk=;
        b=zElLKBjqA0JSM42P2CbRNWRPh3JV9ZSKaGawuv1Gjj4Ti7MvDrKBuLSBFuVBXOw3LU
         9M2V9Fd08UJYBzxSBG04QXEdoxm476zU4GCT/is/ah1nkMxLU14rxuFcVrQp/zAzTWid
         IaQs+m39uTjMCp04aIIMORaazL0h6uu/3zAiiLSS2WKziT+GutWZQmJW05T8uQy9eIc6
         yai91oAPuWrUnm+GRSDAt6tRb17dJlimaTNZiJmRcNvEU6jYdoRC5cET5gCquPyRg7tv
         RflF4CfDuOX0IOuv6DzXGVhb+MF8OcCa82q10trtc7YW6HO/zebzLzhYJSwnv7JxOgxV
         rrfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258241; x=1797863041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=26Qpcz+/es57IiISM4n2jjnm2iW+w9lvcoZN9u5goQk=;
        b=T0mC9amHXjGUon858hvkHBl5PNATYN6AhWD8x/cppOF13LlBpGvNbuDBRy5p8RQAKn
         Vsm5WDQRZUAwP8WcxwgCGGdVNCjkYT5zMLAp6ztdiYX70p9Br7b0GsDG03Wc8+6Z6Nex
         FHtmKDn9FdrRrjCs5n7y9zB+wkWtUGtXgoSe7qDjrMJSXT0X+MUhAQRJbOJeSpY0p/iJ
         qt8HG8Q1dkAyHFt/Cn0XYcEsUakVXxRm9BLoWFLdwQxoqa5AD3B3bw1QzlkHWrIznPky
         XRFjvHZlkU+kLzlDhE7Q3NWVa59dg0VEkpKIcFEDcnG6MqnMOZrxesjriDfc/As0XBfK
         BiXg==
X-Forwarded-Encrypted: i=1; AL+hErFWLQICR1r9D889rhAoI1qiJWyffg2TrvwZ9fsY2Cj1UT85w0eIRYLk95oCtS87FWLN76JCfzdWCy+Elvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS4UxYa2CMXtI9T9+TXQ1f3qROw/H2X+riMOx18hr4D9t8DO2f
	VHIkYBKrMnuSKdluFy0iUuSjfPr8Wm/1Z4HhugtQ+LIhoC7cpAMpWuqN
X-Gm-Gg: AZFdTZffDQJevsDCJQ2tSquHdnqVpUT1TkRwD+tEzGmw8eQaDnQztcwI81Ausz+L3y1
	hB2yjuyRlzcvPHWGxwMhyJac4tSZkhI+D3fTrQfuHMHmG10H5YVVhsCAhZLxExsw5l4OBu66XlO
	0DWT/XHbZoJazdB+u9ut8hZNI5r+wBsis0ho6c24qWcfzSdoBEyoSI1m2s9IcyrkCgj4Ti7w8Id
	vf10NxEGFnH3OfJ+BULOxK3JDGjD6aNPJJOpzw808Fq+cE7pP+QkVKtkzGZA52Itlx+G89NqIPv
	u+iBvIs+o3O3G6gXqclrZyT1Xb/KHe4QW9zdcAmjY/bu7yYPB2IMMFom3zwGvLWpDqzr7OTK8mY
	+JxvE/Z3mmAVLNw/k85zUBZMNMsZNzhjBtvK7Bepz97G3jMkQbWcW4Cj82U60KTofKVHs57UzyE
	wS41hj5+5aHl3g4OB4Tv7uKRB2dEokyvRgVw9grr+GqEQvP9PYOim3wlohYl75qP4oyjHxT+YBw
	tp97eDTg9MFveC0yugjUwZQv9zhCfCosnEykgJUz4lqrCKbkO3povv2JsCDE7M7LmqPVkUABuwy
	rbNfJU8INNDZoHo9hthCFSqLFN3ciTSpJzu14gHxzeCpcEATWsS4DPzJtOfH/F/5P1l3Y2qiPEP
	K4V/m6YReMsShTrfPCJObURdNj3ZSN0lTiJLPSWI5Hu6MzBTjRiK3rmw7Ju827o8=
X-Received: by 2002:a05:690e:134f:b0:67d:b3db:c88e with SMTP id 956f58d0204a3-68067e07005mr2049599d50.61.1797258240453;
        Mon, 14 Dec 2026 06:24:00 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069643522sm3052136d50.6.2026.12.14.06.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:23:59 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 09:23:57 -0500
Subject: [PATCH v3 1/2] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-1-27bdb51dc5af@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7643; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=+pAXtguncMyFl2PdWyYFfmWDbboM1ANP9NqfM8YDyqI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf//Z9DL39LppGvxFSr2P9e6ejm4UWeo9r1GALdqeS
 /9gR8X5jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnmznmG/7GO2k92vx
 EUW/bbOumIP8eq/qIL2st9btbH2Gt1/SjhCwaqCE9UzA4Ozt5nO+ViW5VduQvf3mVTk6LZGu+sN
 KyYXsAIAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_devcoredump_print_ibs() has several problems when reading the
contents of the IBs of the hung job:

- PRT mappings have a bo_va with no BO behind it, so an IB address that
  falls into a PRT range dereferences a NULL BO in both the lock loop
  and the copy loop.
- A BO without a resource (e.g. purged) is dereferenced via
  tbo.resource->mem_type.
- The offset into the BO ignores mapping->offset, so for a mapping that
  does not start at the beginning of its BO the wrong data is dumped.
- There is no check that the IB lies within the mapping, so a bogus IB
  address or size from a misbehaving process reads outside the mapping,
  possibly past the end of the BO.
- ttm_bo_kmap() maps the entire BO, which needlessly vmaps large BOs,
  and the mapping is stored in abo->kmap, clobbering any kernel mapping
  the driver already holds there.
- BOs with AMDGPU_GEM_CREATE_NO_CPU_ACCESS that have been moved to GTT
  are skipped, while BOs in CPU invisible VRAM without that flag fail
  in ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read
  as registers through ttm_bo_kmap().
- VRAM is read through the device of the hung job, but KFD maps BOs in
  the VRAM of other devices in the XGMI hive into the VM directly, so
  their contents are read from the wrong device.
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_vram_access() doesn't
report failure.

Read VRAM through amdgpu_device_vram_access() of the device the BO
belongs to, which uses the CPU visible aperture where it can and
MM_INDEX/MM_DATA for the rest. For GTT, and for system memory whose
pages are already allocated, kmap only the pages covering the IB into a
local map object. Skip every other placement: GDS, GWS and OA have no
CPU view (and an unvalidated GDS BO in system memory would have its
pages allocated by ttm_bo_kmap()), and doorbell and MMIO remap BOs are
registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 102 +++++++++++++++++------
 1 file changed, 77 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..a196e83bc1e4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -25,6 +25,7 @@
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -209,6 +210,16 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	if (!mapping || !mapping->bo_va)
+		return NULL;
+
+	return mapping->bo_va->base.bo;
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +270,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 
 			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			if (!mapping)
+			abo = amdgpu_devcoredump_mapping_bo(mapping);
+			if (!abo)
 				continue;
 
-			abo = mapping->bo_va->base.bo;
 			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
 			drm_exec_retry_on_contention(&exec);
 			if (r)
@@ -271,51 +282,92 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_vram_access() can fail without telling us. */
+		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
+				      GFP_KERNEL);
 		if (!ib_content)
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
-		if (!mapping)
+		abo = amdgpu_devcoredump_mapping_bo(mapping);
+		if (!abo || !abo->tbo.resource)
 			goto output_ib_content;
 
-		abo = mapping->bo_va->base.bo;
-		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE;
+		if (va_start + size >
+		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
+			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
+			 mapping->offset;
+
+		/*
+		 * Userspace can submit an IB at an address that isn't dword
+		 * aligned, which the VRAM access helpers refuse to read.
+		 */
+		if (!IS_ALIGNED(offset, 4))
+			goto output_ib_content;
+
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
+			/*
+			 * The BO can be in the VRAM of another device in the
+			 * XGMI hive, which KFD maps into this VM directly.
+			 */
+			struct amdgpu_device *bo_adev =
+				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
-			amdgpu_res_first(abo->tbo.resource, offset,
-					 coredump->ibs[i].ib_size_dw * 4, &cursor);
+			amdgpu_res_first(abo->tbo.resource, offset, size,
+					 &cursor);
 			while (cursor.remaining) {
-				amdgpu_device_mm_access(adev, cursor.start,
-							&ib_content[off], cursor.size,
-							false);
+				amdgpu_device_vram_access(bo_adev, cursor.start,
+							  &ib_content[off],
+							  cursor.size, false);
 				off += cursor.size / 4;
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
+			 * Map only the pages backing the IB, into a local map
+			 * object so a kernel mapping held in abo->kmap is left
+			 * untouched. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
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

