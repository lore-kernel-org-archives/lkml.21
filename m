Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305931;
	b=vzszb23CmMHM6P4JFfa8C8vBTeycF7BCnPHbgCe1PJt7C9eiKm+up6hay7Ibnm6e3LEY
	 ZLgDP1/NxjDTnoczkX65AnzKpt5iv+7UqscGpsSBisromWYjcz8dHo0gKftQAVtmRNC5O
	 tcEYruJ3xY7j/3hQJrDd+wO6YnCXeCOgn71TwS0AJGlT1tL38jDe9diR7WVpPigD3p8Cg
	 KUTxgiUQRFGsZIwpmNRIrMrpwM3ZmODuX83O04ZbyELivohjbSc6QDyX2Ihok/Vl8g5sd
	 /h6axmVDH5YF3eAnTofQDxEwQFm3aIIT3EiAclyZCRtYom3g8ANl0olitR8NfQc4zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gir2BUWKx5ThVKKKD0gzNTkLGafFYiv5Fz88BEO4eSw=;
	b=5MVUjkqcldbtBNfyINc7xSU5O7biq/mbF0wCzqkB9XDyqksEskH18kazwDDGDddPQoNh
	 rZik5cpAguntCfeNNwcN+SnEmLkg//x3Co0jcplV165ltCJKk0g36WQvKrDEyCR5d3D8s
	 ItA/4nMH5rczlEPsCY9oGsPu34TN/FAKfokkvFjkHOdvnryZuTZBTGh/WW969qcAsUuC4
	 v2il8TCbB8P0YyQTiBz6WGa7u6NoIevt9PPyy+/nChEACmc2v+1kkUteoSIQtRrUxUZze
	 Z2/DcCY1YdnL9jyLFqdVjV0/dLBzngQ88YGvpMcqbO1a461mVvfjtAnF67hrgDMRVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flM2JbwM;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEA1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flM2JbwM
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so1676565e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305930; x=1797910730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gir2BUWKx5ThVKKKD0gzNTkLGafFYiv5Fz88BEO4eSw=;
        b=flM2JbwM+M7HJNV6czppz5dJGumnfT9S/hVhG/4J3anlcahz0PyDygzB63eVEucQ3D
         YTpkzrufsLsKsy0hZftabNyfp7aarVDjxyz8GpYj+hKLyitLfHOolINR0ALM1g2XUbYK
         YexyJfMoJa+57AOICCojvVPMqW1wpNgJYVfJ0vONG9g+NQbP8zOZOkD6HHygBEjFhUNw
         S4Sjc3aVMlVsExUK207a5oF+PMElkDslIK41Bp+4OZGe+rN5mmxf5WZ1cLpoc7fCwdie
         7L/gi6qeQJhDrDkcNaITdd0VwyZZbzgq8CA61BNiKg3wCcl5xNTSjncN8kiVOh1bOVe8
         Y+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305930; x=1797910730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gir2BUWKx5ThVKKKD0gzNTkLGafFYiv5Fz88BEO4eSw=;
        b=Z8oH3xAjkTD9THU9DtgJ9Xk/cxG6ZfpCRR1KqRNUMJYLsWhWRzxPVhhbj6K94qOyoh
         SWlY/7acstxBfDY9XAhbu+jROnXm9Zc0U8/eO8R3jg0FDUEnZZaXDjPvyly8LgVXNbeP
         j8socp5W/u4z0uRdNYaDCaKMifEf16KdggPsJJwOWZzwdNTJn/JYehKFZsDq3C0+5Ikx
         Hz0KYhk/qOSzmlkdk8aK2o1ZlPl412l2yH9gAWh+043TFgwdglwHkzlMFqDPnpFrwH/n
         oJVw4s8aCQzQFcVcVKc0GLQSm8/LHetN7T6+wyfg4iBTjMH8VfPucmtosPIn4ldUQzwT
         UE2A==
X-Forwarded-Encrypted: i=1; AL+hErH4Khp8DDSmbWhbNNuoAholl6tVA7PgklPuLxvl15Hc8j3OVxJsSj4f/3YbG7dTLmDrWw2CLsJx29N18s4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lQYSJKRR7EhJG1181Wfh8rkpsUVKoTQWt12UC1S5FnHRSUmqa
	ZyEYzSjtUJuIg5NxdAHkxcl8Fllerrsf6PAvEq1D7qdM1hCeef9XC6WC
X-Gm-Gg: AZFdTZdfZirwzr7t5uhG8EImwgJQnnQUkePG25ApQK+AFZm86OMk8j4vMhFeC+tN0tz
	+x4MsKEsq1S6wb6MWDH9nttpIc/mLdBbhEvmQvd9vsmAoaMCBj0Ztk2H5gLn6Kf0ou+VC71oWT0
	RuqUDJIfDq8SdKL0PzyosCVp26fh+wvlHcSdG1EjySixAXRL5RigThCLNSAaFukzG1pMD71jLFc
	SUsNd81V6pGtr1qDca6KLDtq5esK/wLwGi0+og8SfXiVxqSBGJuGdoZ3vqQ9ZIMJdKOLCpgoL5c
	uX8+PK+PVKZR3cjtjkl8yUz3hmGk7WA+s81m4dIOE3QYgAIAInysxvWUuVDpvWUsuYtV4Bxqf3Q
	ZNtr6/J/JptNyZWYG7xjvxVA9GE/OyVSgjEkUqyPUl8ufqQzdBTJ6AaEOmG47LZBNl+4vbxpAUe
	4XE6DjX5dbiguoTFBjndB/R8mIh5TGLQ8flrWeIG/UE491R6gGglE3GKWFs7OryQwN3ZZVNGZmw
	zc9mucxUpwYnOECD13GGYku2fMje/V9Ek2sjjTQeLlUz6jt8yQtmhcns5AJiUNty7V8hYlPo36e
	dFenmNxDX5c3bXGTG0ZIXvvQ6+hJSDpKj5ft6viCD4qr
X-Received: by 2002:a05:600c:8584:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bc3a745ef6mr100977795e9.10.1797305929421;
        Mon, 14 Dec 2026 19:38:49 -0800 (PST)
Received: from fedora.tail081132.ts.net ([196.178.38.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm38655005e9.14.2026.12.14.19.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:38:49 -0800 (PST)
From: Bedis Nbiba <bedisnbiba@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org,
	alexander.deucher@amd.com,
	christian.koenig@amd.com,
	Felix.Kuehling@amd.com,
	Philip.Yang@amd.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-kernel@vger.kernel.org,
	Bedis Nbiba <bedisnbiba@gmail.com>
Subject: [PATCH] drm: Ignore device private memory in drm_need_swiotlb()
Date: Tue, 15 Dec 2026 04:38:25 +0100
Message-ID: <20261215033825.27519-1-bedisnbiba@gmail.com>
X-Mailer: git-send-email 2.56.1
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

drm_need_swiotlb() returns true when any top level iomem resource ends
above the DMA mask. Device private memory registered with
devm_request_free_mem_region() is placed near the top of the physical
address space. So once amdkfd registers the HMM region of a dGPU (just
below 2^46 here), subsequent callers of drm_need_swiotlb(44) are told
they need swiotlb.

On a desktop with a Navi 33 dGPU and a Phoenix APU, the dGPU probes
first and the APU's TTM pool then gets TTM_ALLOCATION_POOL_USE_DMA_ALLOC,
so all its pages come from dma_alloc_attrs(). All real memory and MMIO
on that machine is below 1 TiB. As a side effect GPUActive reads 0 and
GPUReclaim grows past the size of RAM, because the DMA pool path doesn't
keep NR_GPU_ACTIVE and NR_GPU_RECLAIM balanced. That accounting bug has
its own fix. This patch only stops the APU from taking the DMA path.

Device private ranges only reserve PFNs for ZONE_DEVICE pages and
impose no DMA addressing requirement. Skip them when looking for the
highest iomem address.

Fixes: 814ab9930cfd ("drm/amdkfd: register HMM device private zone")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6208
Signed-off-by: Bedis Nbiba <bedisnbiba@gmail.com>
---

Notes:
    Compile tested only (W=1, x86_64_defconfig plus amdgpu). I haven't
    booted it, because Secure Boot makes swapping the drm module awkward
    here.
    
    Lucas Frendorf's TTM patch fixes the counter imbalance on the DMA pool
    path [1]. This one stops the APU from taking that path at all.
    
    [1] https://lore.kernel.org/all/20261008-ttm-gpu-stats-dma-v1-1-8660b659fe52@proton.me/

 drivers/gpu/drm/drm_cache.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_cache.c b/drivers/gpu/drm/drm_cache.c
index 2eed55b46..98526b02a 100644
--- a/drivers/gpu/drm/drm_cache.c
+++ b/drivers/gpu/drm/drm_cache.c
@@ -201,8 +201,15 @@ bool drm_need_swiotlb(int dma_bits)
 	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
 		return true;
 
-	for (tmp = iomem_resource.child; tmp; tmp = tmp->sibling)
+	for (tmp = iomem_resource.child; tmp; tmp = tmp->sibling) {
+		/*
+		 * Device private ranges reserve synthetic PFNs for ZONE_DEVICE
+		 * pages and impose no DMA addressing requirements.
+		 */
+		if (tmp->desc == IORES_DESC_DEVICE_PRIVATE_MEMORY)
+			continue;
 		max_iomem = max(max_iomem,  tmp->end);
+	}
 
 	return max_iomem > ((u64)1 << dma_bits);
 }
-- 
2.56.1

