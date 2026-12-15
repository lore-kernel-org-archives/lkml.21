Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358164;
	b=aeoWuMl0srxwwowbKBEDM2l+qfU5waet1zIzyY5fpEQPO389mnnR6huAPWgIdkGRsWux
	 qAcllSNWYrdIqvS4cxccH6yN2NDTW9WVEXtarv1vZU9aqtSxCbYR7svJa8nc548BzyLBR
	 fyAlL4+yntcmFNyey0AVpN68hl5BNPOQ7WKXhu0zK+zEIboGNC7lcquQCR4Od5ObZcGdj
	 tcHiP7uWv5xj8dfLDpQI1x9Z5gUCtOXAq38LXVCfy1gnsj6M8XkocEKHUzGBK03uUbI06
	 52IHLQnyWdcUY+nBML0JNmgBLi+UdSRSlwgA4RBJIaLHKUHpiNKakw8Q/gM8YkL4B8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
	b=SRSN2NfQO1yWIc4pmSz2mXT09LBXI0JJEnPg/uKiS0DDBKjcvr9Lt+U452WhE3t9LMbY
	 p0TE6Fid6eRNKsnS7UDkFIkVp3kdSNwBaZ44GBb1yGKl0JtXGHn5VMAllAtkod8zPovi7
	 E2ecRRgK/NlCal5GucfiEIISr46dSfGKFnJhYLwWtczcrITV0AmvfdE3B0NFbLgMROTTC
	 eFIy1DbhyOgLE+95YwnGYsusRGAVdYv9OCVbMDXP0uS2CbHtMxki0rmjTZZNFi1AW8RvS
	 KeTqrubRE+FoIUEDNur2v+h6suaRAwul/4ReU5mF98snEtcF82YT3IYPBrOJhVWgEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y9U/nOIQ";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562E7606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9U/nOIQ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b503e2a87bso13199597b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358163; x=1797962963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
        b=Y9U/nOIQBT/g81cfZyIaUJgSns89o3DyqhDRqA25HU+sxivrCE+QgTClqSOfSN73Ce
         u6GcTSNMZtg3U3Cz6QUT10pn0lGKv3eW40eqMAVW/HER9ITMY4La/CwrXlegWt6uAQrL
         czVmNwOh/tb0DqKFPZgsOgGGG7mVm7ctOyulCTHrhWW2s09xKp4+OvkFaQe/alN1/z6d
         ZaHvL/Of3R3H41eYYjRBx7rhon51cum6fwTpkcy7z8UwD1ancYN1h4YZ83u/cYjo34Dr
         erCjbLPnHqHXG9WJ5wMdNFZsmAHnQF+GTjTtKf2nNFfOXBnqnKCdZ7sEjK+DegYmlBjH
         BJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358163; x=1797962963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
        b=L8nS+3v37/9TBW9p9qTk12mlJbA529SzCQDWaguXXsp9DvjtO0ieaDaf/AZobXjDAm
         6nuONw6j6+Nf2FGZ/4mAtY7SuS1jijhF88nkLB4CASJVGXnpPswzDPn37jh5NyaYeH6b
         4nc2uAAh1Yh8Pv2lhK2O/HXiDqUvb5HyRXLKxFEyuIFMxJTirzjz41bdV0AMFjQAxL0C
         LXD3xyrj+ma6n3LsmL7lVN1E+JOGghJdo3pj43f3HTGFPbAifIug/dkt/FasyyOcAQti
         CFE3InxgCMuG7gcABmbm+YgwfEPVFxGQ3L8impZ6EIIcRVOTfxydY8CxhMJ1xPGRJrev
         gh/A==
X-Forwarded-Encrypted: i=1; AL+hErElJ0dgSe0XgmFRJwz9Y5y9pgehE9Huo7AJgfJb04BXjBSQu6lkZnqgQeuYxae/xNxEjbseQrCW26a9iak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEocJW8ZF475uEXjOzZ92FZKdAiMPYmxF+b7SUkYd5UeMfHQooA
	h839+VaDfEQ3WAmjUEjZXcZ5m7+uviiRqvvpd2cEO8R9N6R9Zz7URKBM
X-Gm-Gg: AZFdTZcZ0xKQavIPaqXkTpXxhTmFSyO9E+XimCnYdpFyFjCsljx9SCWLs1hQhAV/Ibn
	KtiFOVMHinjstmtm6CFRu6rPHg5Z/qieuyrZ0ejDGux8lLy839ZpsQdgYFda/pFZMULir42UiJP
	D0OjgPwXfhkY4p9ApaVWnsJFF6QMHBOPRfZyyOJUWmuBzOBhyUJtd3j6jVcq5yL3wbe3u/8aR3B
	e7dd3R48SEzMixGuYlYD/dTLAYjdSJLpbHispaOfUd0jAny0GAGNoEYBKmouNGE5s2MV7bif62x
	ohyU5CryFN2bbPP2tHUBG0fCr5QjFjZErC4y+e/4zN9O5RN/aOS/LdbjJHHYhjsgJSyFquLxYMK
	ABdjcCQT4haXLBSdJwGvOAaU4417Rsl6IuvsAJdQw6nqZrIY5uIYtNsK3IwCHXx3QIFWNKe/w1R
	mUjob+OANtbtU8ypdkKSrOWLD2yqfNUGP0LiS7TQkX3ZqmWWD1DYsG9V2pVimTjG6iIzezqHnpi
	ILV+4lM7+HA+8B3T1x7LYP9cCe1f3/mui6vNqWvy1+IrBszldPROllhwwBL6LtqgQyWS7k4xlEI
	hOUUIU7W8wyLl7FEl8MUgYIjtnlKvua66Tog5XKMMsVvqB1KVa8ySeYXmsu5thh4OqA79gZBSas
	KaifxFaUK6TOIDtY6GvkohM2LQqRIq7RB7G+yX9aIULXfUz6UnHHmFMHSzqj6lps=
X-Received: by 2002:a05:690c:3344:b0:8b5:6595:7977 with SMTP id 00721157ae682-8b7a5c7956emr16576037b3.62.1797358163235;
        Tue, 15 Dec 2026 10:09:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm12607187b3.3.2026.12.15.10.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:20 -0500
Subject: [PATCH v6 1/5] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-1-c26b64697cb3@gmail.com>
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
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10067; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CThxGeSwFqt+V6mdNT3zvo3IyJpHcKLohOb2D7uiGMA=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGshgk+hVXNp2DUnVV3rIwRTSb93Y5cEtCheDRzE8ugxrl3H9
 YjxBAAWCgCZFiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmshgk8bFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9wZW5wZ3AuZmlmdGhob3J
 zZW1hbi5uZXQ1RUFGMjEwNDlBODZCOEE1NENDQjFCRkFBQ0VCMjk3NDBDOUE0RTk3AAoJEKzrKX
 QMmk6XvUcA/AmOfeIvmnVFadRqHQo166ste+o7VaSM+YNl8ldRi3T/APkBU4m1IDTzKLvEcwXZF
 YIHe7yw9lCfhkDXSWIexWHmDg==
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
- On a big endian host the CP and SDMA swap the dwords of an IB as they
  fetch it, so the IB is stored in host byte order, but MM_DATA returns
  each dword as the GPU sees it, which readl() swaps again. IBs read
  from CPU invisible VRAM are dumped byte swapped.
- Nothing holds a runtime PM reference while VRAM is read, so the
  device can be runtime suspended under the worker, which runs after
  the hung job's fence has signaled.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_mm_access() doesn't
report failure.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does, and swap what MM_DATA returns back to
host byte order. Read it 4 KiB at a time, within drm_dev_enter(), since
the aperture path doesn't check for unplug, and only if the device is
runtime active, holding a reference meanwhile. For GTT, and for system
memory whose pages are already allocated, kmap only the pages covering
the IB into a local map object. Skip every other placement: GDS, GWS and
OA have no CPU view (and an unvalidated GDS BO in system memory would
have its pages allocated by ttm_bo_kmap()), and doorbell and MMIO remap
BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 151 +++++++++++++++++++----
 1 file changed, 124 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..3ebda0ccbe98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -23,8 +23,11 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/pm_runtime.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -209,6 +212,33 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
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
+ * Read VRAM into dwords in host byte order. On big endian hosts the CP and
+ * SDMA swap the dwords of an IB as they fetch it, so an IB is stored in host
+ * byte order, which the CPU visible aperture gives as is. MM_DATA reads a
+ * dword as the GPU sees it, and readl() swaps that again, so swap it back.
+ */
+static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
+					 loff_t pos, u32 *buf, size_t size)
+{
+	size_t count = amdgpu_device_aper_access(adev, pos, buf, size, false);
+
+	if (count == size)
+		return;
+
+	amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
+				size - count, false);
+	for (size_t i = count / 4; i < size / 4; i++)
+		le32_to_cpus(&buf[i]);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +289,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,51 +301,118 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
+			int idx, pm;
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+				break;
+
+			/*
+			 * Nothing keeps the device awake once the recovery is
+			 * done, and VRAM is evicted before runtime suspend.
+			 * The PM core disables runtime PM during system suspend,
+			 * when the device can be powered down as well.
+			 */
+			pm = pm_runtime_get_if_active(bo_adev->dev);
+			if (pm <= 0) {
+				drm_dev_exit(idx);
+				break;
+			}
 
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
+			pm_runtime_put_autosuspend(bo_adev->dev);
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

