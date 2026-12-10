Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919224;
	b=BJGIc3I/tLjS4kono/jE7VcWSEtvdd+kx2W5DA0kPMRxnEyM2fCjo1NVd+zM3SsCpab6
	 yQ4aXccG8Ws6aQGMf7y1JLwgcQBt09aAhy6Bfa87dgjY2TNsOzD4hnNfp4VDv/jc/kKB1
	 6OOY6cPtmWtuy4g6fhEAEl89qKevGr7kghvBYiNFN/2bogrlcEpFs+ZNhprPR97GkDGEc
	 UOefBIjz/7Vlma9L5bD9/3RZQ/t4V33KNkGKEaU1bypzR6mMLluvAZPX/fDOChmnwpdMO
	 QOhB/4a/dvkpq4Hy8IHhcDkd2ekk9euLtGvh/xTIc8Hs4mAAHb9VE7Glyw8PlHVjHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4qq0oz4kdiCQ31ENaA6UVU7g8jVMggR+OOIgFyqqz4g=;
	b=2oIbTI4qvNTHhctF+kzOJ2S/Utj58fVzudXEt1P9nTo+8VO1qrPQVNqh4B4FibfqEZyO
	 Ws9R2CPCY7uLVrrmhz4w52wkvOqX5I6nUncCPD6cnX5zgQikl4Ou840VFM6r+CQNtCLho
	 9nSMW57Tqf/lEfeipsuMKHohCReDgwVy8lYxQmRte9lLDfEvkTdOxH4BwXekPbgEOQHiO
	 hJEAKLmfZkuGqgy6F9A9xgN2wyGuB+nivxqmQZj33LKXmwZU29XiJk1IcarPhlKulPbwN
	 gPylimJdGtrx/JHbB4dLimSzF/u0Tswf/4u2PxV1uWK0uixipE0ufjaIl89VBbSZhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCB6W+mp;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B48606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B48606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCB6W+mp
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d543b6b6so5572207b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919223; x=1797524023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qq0oz4kdiCQ31ENaA6UVU7g8jVMggR+OOIgFyqqz4g=;
        b=JCB6W+mpTxjN4wkZzEKz1J0Kqelipuvlu/NwRP81aD1WrioWXKHxKrxtJeHOUbFS4z
         +01yfuQy4Joc5FZdERxuuW3G+f2d2BLy/Sp02T4fqtJ4nANarAszI0BFuKUtzPMWErvc
         XSqVC3ObUxDyKvCTdqBj0yhmu4KNR9rtUkhlUcsLKqSp0hKt8cotDkO7lpyFpeEltpq3
         MLJfPkU1mK4i+KKvyHEmXnluGQxhwMDlvro2gbmD7UtdE7bGUdcSeHqbpnxbzq3CRz+1
         mGp2gmKPPRDttL+WDUqDWo5bZ/k44G+myQL/fz37l3wuoLjDDwDGjeg0M+SJP+g+xjkA
         7H+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919223; x=1797524023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qq0oz4kdiCQ31ENaA6UVU7g8jVMggR+OOIgFyqqz4g=;
        b=AYnZ8yLORWzX3AXfOcVcruMQCb+02CMBMlqvWdaZS0+qyboLtTvJohdT9KBcU+JLVL
         CCPzTGoUugwFpHxKI4ZSMcGlaBL2UhlYjUnUscQDs0l/8sLzseQnTB9bd6oZTy/71Ccg
         /m+vhUe8PWe7wntXe9dALfKjr0IMkHxguecmmuTWGvIr6TEqU6rSoV1XtusAkh/ETijW
         Vv0sVELWlqXcCdlC4Hj5Uopwz7EIBdp8etCOs8gbzn78eaXDseeBlYqzdVNK3sTAQDeh
         rTijV2QlxMTxlFuCxlk5dxCr1/jmVQxp/sSJfgCCqK1Y3BxBPhqsg0C0AZkj7Tg11IBw
         tGFA==
X-Forwarded-Encrypted: i=1; AL+hErHZ5+3CatTbPgdKM8rY7Om4iTwEd9owgh87iauf21XGsABE5Amo3ln+IQytbm50bbmiwAqOPy3E22k6Ddk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eJldHMOrdcnGfW0NEDzkP+ByzJma0f1SIP1toOmcb/FjfkJp5
	Ap83UXUf7wDx+Ne/UETgZqDFNHYYIEsP/Qmjc9+kP4Lbrr/EvcuVasm4
X-Gm-Gg: AZFdTZdK3xFvbGU4MjxhJJ2eFFhR5y9xQVVXpyzxl76TtSde1eDw/1M/x+HQU+k9WGv
	0FcrciyhAEYhOyeeTwfdDOQVTESuskhMpVu0D34ezIr8d2d3lNRHA3t0Q4jkX5/3XZBkwiBP+GC
	l46K/Ao8Zw8+8HC8RuEHsw3deO4diEOAPCCH8/fh1h0BfPYfmd9r+PUy88JZopZRh2U8ZpaF5qP
	iEzDlmnY70sIkRAoIGsnQrXhpWQlKhxKhEx9rTv2Mucf/3KksDrNQNQQIc723L6WebVe97I3qqV
	48+q4ykEMfemPkLv328dkfj5PKjs2cNoY4CGvDOhIIuTNU8U1SIaTMLlj7RvB5DOinKly0p94Wn
	6jAbIywkz09d39apRZisFD6TN9p15NLhIdi1U/zzXthnFmdsqSxKR+qA6f8dhUvLaqPmQW63lNr
	IQv+KYvmQTZ1UkeEErVxH+pY31fox4+J/byPZwFfIKixGf/HsYqL1OPQ5S1crWYMb/rfqAg/rlh
	W8ZZPozIxgwADfN7QQicDbAp2XC01PdFNt0aPMuyZrS80Uq9eiK4970lYePFC1ePUqq+0E2cafb
	IWju6eyWMj/RbkD892P0DczyO0uSm+mnm45QOhzAnHTrgqpjXDiBYo5yHwHsoHpDiJsKkM6kfUc
	MGp6pfh36ZPqi6J8nwJUmTPvJABPCiOlgrgq46gwsHPRTsNOpHesKld84Z8VpR+M=
X-Received: by 2002:a05:690c:c616:b0:8b3:615b:71d5 with SMTP id 00721157ae682-8b735b92b45mr18661157b3.107.1796919222644;
        Thu, 10 Dec 2026 08:13:42 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73690b611sm25910427b3.0.2026.12.10.08.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:13:41 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Thu, 10 Dec 2026 11:13:39 -0500
Subject: [PATCH v2 1/2] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-1-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6297; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=WTinNh6Bk7Kt2uEXq9IHtVAxUu+KzSJbrDgKTI3Zp7U=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm+eImuTMW2v96bPS901Pvt/0f41R22J2xedb97/L
 /gvyfZw7/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrRAIY/sr2ZSpJur
 jWL5ddo+KpH3NK5cTZ4v5rby5HLe3yLZToecfIME+/Z5LZ+yqr83tvaiS3Tpx+YRHbUWmL9hD3D
 V2mIq/WMwIA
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
  in ttm_bo_kmap().
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_vram_access() doesn't
report failure. Read VRAM through amdgpu_device_vram_access(), which
uses the CPU visible aperture where it can and MM_INDEX/MM_DATA for the
rest, and kmap only the pages covering the IB into a local map object
for everything else.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 79 +++++++++++++++++-------
 1 file changed, 56 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..693c05cb845c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -209,6 +209,16 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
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
@@ -259,10 +269,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,50 +281,73 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
+		if (abo->tbo.resource->mem_type == TTM_PL_VRAM) {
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
+				amdgpu_device_vram_access(adev, cursor.start,
+							  &ib_content[off],
+							  cursor.size, false);
 				off += cursor.size / 4;
 				amdgpu_res_next(&cursor, cursor.size);
 			}
 			emit_content = true;
 		} else {
-			r = ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
-					&abo->kmap);
+			struct ttm_bo_kmap_obj map;
+			unsigned long first = offset >> PAGE_SHIFT;
+			bool is_iomem;
+
+			/*
+			 * Map only the pages backing the IB, into a local map
+			 * object so a kernel mapping held in abo->kmap is left
+			 * untouched.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
 				goto output_ib_content;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			kptr += offset_in_page(offset);
+			if (is_iomem)
+				memcpy_fromio(ib_content,
+					      (void __iomem *)kptr, size);
+			else
+				memcpy(ib_content, kptr, size);
 
-			amdgpu_bo_kunmap(abo);
+			ttm_bo_kunmap(&map);
 			emit_content = true;
 		}
 

-- 
2.56.1

