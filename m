Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267956;
	b=QwXP9pVShwundAAMNRl8ILWaaekL1qWXPuZkiijt9nH17TnOxpqpecAfTv8N3Vubytrv
	 P9DMIC9tWfJLmsGH906lSftFFPUR+bv9Nm/pOk1M1/yXhcF5FL4sWpOTfvmfPf+4N3pFR
	 RtrikGA0+9SmGwH0vDYrox+u58EzjOn/GV+6u7mwqJa6luCdCckh+9Rj7stjM/dk5ZUun
	 rXAx1kfnQwEcH8TGmQZazIYrqT6nCBc1RkhjtFKpxaA2kEXg0mSvAE4udcdn7vRFxpUaJ
	 gSipi3wNpnJtx5nxRpuTyRFNAPkOdZojWkdSmdku24iMYuASuFG4zQ1k96/89AVROlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=P+ZTm+9BpYMShx8W2cr2V/WJDEre3LuZhEL5OTRb/as=;
	b=I9B9EbFmhGW82b/fK9895OEGob6RRbXQae25h7+ocGcPerLuFRJZJ5sLnm4EGUtcYS1l
	 uPSEN5hClb3RpX+CmfZtBODJ4RlJBnVOim1MdUIUf6w3t5/w2OnYTmpNmyMZarWWRfibY
	 0eqwbhwUm+B31RKYo1bCgvL4bRa2hppHfTxJRgzL8UixMfBitHnillog4jjFNzB/Qyy88
	 KXdPtT5lRZkn/rwOaPnIz0Gw38p41HTZ/U8l4C1CeRy0yPJ5ZaJ9+VP6ff1c6QtsSFobz
	 QgiAN0a/6DDmTRNW66QLokrwM3rsWLLzF1ScqmrhuY9/rTx8mjg8AVlEGo8lyzHcz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAi+3hFJ;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC09606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC09606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAi+3hFJ
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so25353687b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267955; x=1797872755; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+ZTm+9BpYMShx8W2cr2V/WJDEre3LuZhEL5OTRb/as=;
        b=yAi+3hFJhjrMfGyRSAP/tOZcmSD7NXYULN3qPe5PH01c8416t4NmgVv+1G6/cBOXK/
         7Y2rORjnlZbB/TurgHY5xTWVlmYZgA67IcfvIMoAWrFZgnEYTnkPp1VSOmH0+NmQ4PKM
         nGbPfunJMCxvvW0uOar260Eaa5TJhN1z9Wk7l9PixQPlyRUZJ1uqAzG0/qqNHavVRjxM
         PHCkWxggkHGLOA0iZIrYCoxkxGwHvaxS8DRr98IXyLv304I9/N5jTTc7gUBLuz08vxnN
         rT37AOsRjOyUSolVIJ6asBGAWyobz90paA/LKY3RncNKyO/fzOHbqoaEf9pQRQenXSK2
         6Veg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267955; x=1797872755;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+ZTm+9BpYMShx8W2cr2V/WJDEre3LuZhEL5OTRb/as=;
        b=egPSY40CzxXjofSpJiR7Kc3zBuJTvpLpo0ZamxVJkijls5yUw8zuFD07OA+4HxGb9y
         tvvY1w1FxCC/r/u5OIDsx8v40d2crWmi6OCpa2FM8IuxNej3OUJmVne1YpFHzB9QyurC
         b2uo/lwVuQEBiCmeWGuFQHXduChL5nXcWp/JWAX3S3L/5xAtCwo9d7Ngz8P1jFlRLtf3
         uDMflzxNMwjo40AXfOCAVegxhuD5VzWF/jYW0QFGYyUk4INHq4IR5U5rqhL54lx+1Pzf
         9JCVpkyxOzBjXQzkvsXC8b/3mCgNXrX6NQWIKorOe28CGIAxAfVx4ZD3f7NQJSPmotrR
         aMSA==
X-Forwarded-Encrypted: i=1; AL+hErEhsvmV/LuXXVqCQeecaOao7JoFbQiI9UhENm9WWU8ylBvFKx6MiFCfEvlEbxHwQFRsSJ3WZHZuC3eg21Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCQCF5KuZshBK6dFmB8f64KWWkoE5TNGfCDOf1yGEU4W/PANzV
	3UZ9YtLuYYa/5OEGH1KuFQmmQS5wEKXJkaWVV2LCrZdRwzC51aHp8uxl
X-Gm-Gg: AZFdTZeLVIo3+2xBxHVlLYsoVqtU2dwqiAtB7zQRCGK6fFcM3QjbqorxTxcw+YP+xLJ
	73hJ/9/PKgMJSfaMpAMkBJNBq7GQujad9ZHTdhsblcWouim01gSrOIg5AIsVO0Hb3dleURu5apJ
	Y9J6Rn0AlvBEfMsTueqQiy1MwDHuaTy6m8GA59ifAXpgo6o1bp+E18X25RtcPDqeEmMLbhgpnle
	efI0RkrM10kc0ssVLAczm5+C6QD4UAJLQxLzsh2i7eWlyOmbNNL9bFbCubjySNwYny39TjZgGb8
	wsRLTcGS6h3zsta6jvtHZoIpQAsPzXcJ2fr+/QJTLn07WeJsXQ3hOKYP8Ku3Nn170hIiW2+nslc
	dV4K+NEHEmCMBgvyeMBdTiZshAuBCHg53TchqqSsC99GnB10ZlnGMRa6PG+NcMn2xJOwj9zxQwb
	0YJmr5ku5eOCLljiLGSaubfoz4sAS0IlbicGSTu7lW80ImAO8izNeik7n1p4c9jOZxSAtuJjCZM
	10wYsVn5oRMaMLTWzdSccc10QmqYe2mXFQyoewco/jeZ1vND9H/D7OfGsVv4Snxorlbi9gl6cIp
	DMeqWva2dqxaoWY+hpPjlSkdFMVAHA72e87LCd0n0w9jj37ewVS9hi9rq2Hv/lJFR9xlrDsoH7O
	kgbBgDc384uPFc2ZU3zPFo0E6AAgoL3o+9BFfwYiZg7cJ00Qt69gEwRH7UfHppbw=
X-Received: by 2002:a05:690c:6605:b0:8b3:3854:c291 with SMTP id 00721157ae682-8b7726c13e1mr33699087b3.22.1797267954468;
        Mon, 14 Dec 2026 09:05:54 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b844537sm27573097b3.31.2026.12.14.09.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:05:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:45 -0500
Subject: [PATCH v4 1/3] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-1-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8437; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=chW4x6+zPnnJHSgexP83edEWOvJ1HDDYEw56zsi1wMw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF8UeFk2rTxnz5fHnHLRT+R7xyLDw9322qKTCmcnc
 zdMMPzV8ZGFQYyLYaaYIkvcekWWWW07lvqclv4FM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RvEQOT0Gjczi4tLUIt20giKHvPySxJLM/LxivfyC1LyC9AK9tMy0koyM/KLiVKARenmpJaa
 ujm5GhgYmlo4WZk4WjqYmzs5Ohk5ujo7Ork5GluYmBs6WjiauluYMXJwCMNf8NWVkWDx53+STBx
 adCL4s2R6rWJem35hY0bt/1/21d5X2vdTymszwT+f3j8xkXfnrIh+9v4b4t5+8fKHuUJPj9m9zu
 h4Kh2af5gEA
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
- CPU invisible VRAM is read through amdgpu_device_mm_access() in a
  single call per contiguous block, which keeps interrupts disabled
  for as long as it takes to read up to megabytes of IB.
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
MM_INDEX/MM_DATA for the rest. Read it 4 KiB at a time, and within
drm_dev_enter(), since the aperture path doesn't check for unplug. For
GTT, and for system memory whose pages are already allocated, kmap only
the pages covering the IB into a local map object. Skip every other
placement: GDS, GWS and OA have no CPU view (and an unvalidated GDS BO
in system memory would have its pages allocated by ttm_bo_kmap()), and
doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 121 ++++++++++++++++++-----
 1 file changed, 94 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..ae8cc076b635 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -24,7 +24,9 @@
 
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -209,6 +211,16 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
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
@@ -259,10 +271,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,51 +283,106 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
+			int idx;
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+				break;
 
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
-				off += cursor.size / 4;
-				amdgpu_res_next(&cursor, cursor.size);
+				/*
+				 * The MM_INDEX/MM_DATA fallback for CPU invisible
+				 * VRAM keeps interrupts disabled for the whole
+				 * call, so read 4 KiB at a time.
+				 */
+				u64 len = min_t(u64, cursor.size, SZ_4K);
+
+				amdgpu_device_vram_access(bo_adev, cursor.start,
+							  &ib_content[off], len,
+							  false);
+				off += len / 4;
+				amdgpu_res_next(&cursor, len);
+				cond_resched();
 			}
+			drm_dev_exit(idx);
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

