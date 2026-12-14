Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282593;
	b=cv1R5qpxos3XZEysX6/2pw9ujhbppOTb0DzGqw8VhWnOGI2SYe2326x1+x7HT649+c5O
	 cub+hP3YF/2q8oI/Lpi3x4KzXEDJrdvnr0KbN99qkESCby8J+xhq8+Yob+nIsucE3PkST
	 RV9su0/AUo7zJp9c15xt7MCcQnViy6CsXYcmgnm6mGsCCOuTCoIuDSzXISEaJtgoezQHm
	 Jza8lXuKKWSXr25lD7UBlLozw+6Ke8ZkEwlH1awa7r1UK3fTrdEsVIpcDtr25FTyyr5RG
	 LASERzVpgcWKPJ9roLwFGLSEF0QbwvKiMH6BeOa/jXWK6wC7g98eqTr3Zwz9XJJ/tRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RHILfa2REZLuwtgUKVr6pGrGhWpbYxLPfxjk5UmTYRU=;
	b=NOC+ydQ4F9U3hnbszx/S9UW3UNLoOFhfUnapgoCrpjdK+rLssk1+xsNjW2gn0tmAw53x
	 OCyqql8iLn7k/U7BI9YFjCj3QJA5iSiuYeG+d3pCaOoNfDJyUXSl7Bo8i03rdH2i0H71p
	 ZYjEDpJ+RlT63DFSjMSNfoRPltMFMKJ7yVahsjN4KMi3IYQOLt2V45LiUxkL1WEk1aVhQ
	 FREs/gEYIa9onAcjbIefRL3+EgnbSfYXke+DGZIPnxpJjbLyDxbvFLyAVMHL/eE4HxNd3
	 an+ZrXByystsNIOqg1jRtAlR45BiKtYryoCscNpkwHafcN+rDXkK7Tmwuh6rW6x3i+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7epmm44;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A21606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A21606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7epmm44
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso485697b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282592; x=1797887392; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHILfa2REZLuwtgUKVr6pGrGhWpbYxLPfxjk5UmTYRU=;
        b=N7epmm44Iamg58Vk7Ilj1ajMHIr/0doEMblmmZg25pTnYmXYkuqv5qLHzssTtgTINC
         WVEeiRcyWzh0m9CyXZgMyJylMJYYTHUlyQD+2DAbQDx5ueqNfwUpoZVgAh0dEyMq9/vG
         /3aBzWmL7RGhVkfmrDBkC5IeKmnRlBuj0TQpcuUKHeuPKPOpCDzfFqHQIMuMgCNKwpQU
         TTpZNbs1ZWxgbROnc4UhTJidZqBRZjq1x7+i32ZNOPl77612UT+C3ZuHa7rHU1wES0YN
         wiht+QTuYpuTqCJVtEg5+HBfvzif599zfTI1nCvlkGMxphoKJllcfovgjCATW6UTW8WZ
         b7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282592; x=1797887392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHILfa2REZLuwtgUKVr6pGrGhWpbYxLPfxjk5UmTYRU=;
        b=NvyWzf0IURqvLcHvogu161VGaa3BPCzqPLnPCj3zUhW6WDM4pdf6FWw8wp/uj/2qKB
         jXEV/0Hz+T/hwYC9xYEMG6GIdsr3Z2xrX16X618PXy4NtRGOdn9FGVWorYK5sy+1svWN
         hXJzazuzIAMskX+9b4b4Pc/T8i0aMUSFN9Lx38SdIXLVx9xbJGEZzOgYjfMmh7F7VVJ+
         UUOHpzfQpzk8vfLdKpgtCLZy+myYp3EOr9vIx6ogZr2LUOZkXzZAJC1LWPpgoKgOOYZr
         0vzpGA0kc3F19I/v+/ptt52P9JlNU8lKqYwEhvTsEKbeuaQYHc1N6o0y7sWYtXV0oUZl
         R9hg==
X-Forwarded-Encrypted: i=1; AL+hErHT10PwNBZqisi6VkyKdWuludU52Sk2qaZ1Nee8iKww1H3fO+9KEptmHeDQLkocvgQRccicThhtlJAftVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAl/lZzDMxaOQD/ktvHwRxkNw7ivQeWuypPwL5Eef/A3fUqLzI
	0N3tXsz0HnYoOYxu9wskLJpleZxUsecLkE8+4zH9SGdH6mh+K+pnOttn
X-Gm-Gg: AZFdTZfaKE4/3X79lTxkUojcg+l3qp044W6ibbkJ8J3ShTgLkP5KdDVmBcN6erF4GJs
	wv8472GxFSlIpGgfO4uX3J7ALvvHFNIt4b81+UcQfovtoZlbXSPYC00MDmoHieHBYPAkD2mN0mZ
	6h0TO5x3qiT8jemAUd+3bnfqhspR5/14Jtw55ENo1OTfRWLxyuoAHM8dooRnXRrNsqoV+xFJD8f
	hJ4q8JWZ764pLFu5pOc8w6Iq0/CBD4YJADyNlyOk27u3SEHGn00ntYOnI17Pez9XE5fp5Ctxq75
	XW/4KSpNAQ0gbZ0d6GMEkTx9EAH/MYhLFtZ4lRQk5taeFJN4N8dk22kNvR40aetE9ST6yvgzguV
	E8Xbp5pC9SQ3t4p3rZ5mnNqB5Ig/CMRneZpVNodjFINot8Uh7GsJh985/eGavWY6RjvzaWDhLB1
	ERDJ5dhgk8ZcT/wogr+sT2jxzw0Xrx4p67ftUwMOLjHzjZyGa9vGTT2KF/x6rvw21ZGxTxUwJAe
	bpYAZvVNBaCafwM+hpm0Ur2KGUCFMY9KZAk99MHN/yn4O8QnVqtJ8ZH6cNlZXG31xm4ByGY5t7g
	wzPxZx5FfiUnXQEw+7SA4lA392aJ+R+tFbVXQcqg8W8yRDnizvnd4Nv8Z+6ZzplOma8j0Kifn69
	Qz/FW9zs4i7TIrLLe+xgk7jnvsA/V5eXYPJaeEAi8YQ==
X-Received: by 2002:a05:690c:c3a4:b0:8b0:a352:f994 with SMTP id 00721157ae682-8b7a543a939mr1070007b3.10.1797282591670;
        Mon, 14 Dec 2026 13:09:51 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b67a37asm30476947b3.3.2026.12.14.13.09.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:50 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:48 -0500
Subject: [PATCH v5 1/4] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-1-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9310; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Fe++M0XMzktngMczf16RFKA/hCiZ+3kaaJ9zrbuJTxw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomWkXXo3mdu8yP4kaS9wRsdTyqLWQdlY7GXrkQvhn
 0Susizu+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDZEpIEBCFgY+HIT80qNdIz0TLUN9QyB
 DB2jeIicHoNGZnFxaWqRblpBkUNefkliSWZ+XrFefkFqXkF6gV5aZlpJRkZ+UXEq0Ai9vNQSU1d
 HNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dLcwYuTgGYa1Q8GX4x3WwyClwj/+
 PhJd8pK9/PXsYbelypKFXi7Fm1AGeHvPvLGBm+2J1PlHvveE7PoKtwx7agHa3njrLXbT/Q8GZZr
 p70dmNOAA==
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
- IBs in system memory are copied as bytes but printed as dwords, so
  on a big endian host they are dumped byte swapped.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_mm_access() doesn't
report failure.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does. The aperture gives the bytes as they
are in VRAM while MM_DATA gives dwords, so convert the former to host
byte order. Read it 4 KiB at a time, and within drm_dev_enter(), since
the aperture path doesn't check for unplug. For GTT, and for system
memory whose pages are already allocated, kmap only the pages covering
the IB into a local map object, and convert them to host byte order as
well. Skip every other placement: GDS, GWS and OA have no CPU view (and
an unvalidated GDS BO in system memory would have its pages allocated by
ttm_bo_kmap()), and doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 136 ++++++++++++++++++-----
 1 file changed, 109 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..f093f924986b 100644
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
 
@@ -209,6 +211,30 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	return mapping ? mapping->bo_va->base.bo : NULL;
+}
+
+/*
+ * Read VRAM into dwords in host byte order. The CPU visible aperture gives
+ * the bytes as they are in VRAM, while MM_DATA gives dwords.
+ */
+static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
+					 loff_t pos, u32 *buf, size_t size)
+{
+	size_t count = amdgpu_device_aper_access(adev, pos, buf, size, false);
+
+	for (size_t i = 0; i < count / 4; i++)
+		le32_to_cpus(&buf[i]);
+
+	if (count < size)
+		amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
+					size - count, false);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +285,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,51 +297,107 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_mm_access() can fail without telling us. */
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
+				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
+							     &ib_content[off], len);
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
+			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
+				le32_to_cpus(&ib_content[j]);
 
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

