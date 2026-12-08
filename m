Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698295;
	b=HMorxKpkAP57KQAxOj+Ya27+bmHxh0fjM+cJZa2wFx0zu+TgkUfARf3ds0VSq+iSeVoB
	 Sl46ApvWKYN4vBX9hfZb1+CVpj+Vtw9BNNg6otJURpmkUZgm7xWAOT+X3nZEGWkyvgIPo
	 Nsr0zj5/0paq5EBRKzItamuoMxYLpXp3Nu2QdrJSmI+36tG7I4Rdv9bfuwOiVIWXIITdu
	 jw3QF7jDTM9UNkAvC+JYKMThbhrNk3DwOQg+nsshqsgl+fzdc7+5E59N1ocra3PPODNLS
	 Ajq675ctteHMLRvXN1Z+BZEoGNM64jVn4mNvh5PI3z5IY47ZUsOV9bkzuHWaLb9U95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
	b=ql0faKqBgAtmGH+NYDnfyY3lVcuVBjsmO9/hmk448mPiiwpD6zSsStXlxMmJrSiB/dPF
	 T8xHGD9GIO9FWbPaUoyGnNNF0tfJNGAOTK56/rWoNIW2/eDHPnSieyiKDsJDZX16frXU1
	 DjtDQrZEFpGD8jsUbfBQ2ttlzuWXDeIvZpjFbmQtV9bBI1H3UbiUoNYfJf85IjtWGj7ul
	 mr9UMVuA6QnZ3akOeNLa+FDEYUXw8W08tADKMTcafxa41y7a8+KH8wnKLHwboOBvCIOwA
	 X5JhV6XwQNgAu/1ZWXfuHQNcwoYbAemC3jjV9VgoCp4B1kcbfHF/nLsMb3GTnCpmbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uo43Z/O6";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2580D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2580D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo43Z/O6
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230757a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=Uo43Z/O6imVXkZeqEZwIFl6miqXVyallKiio7ZJrh8GsAOQPG+8piJ4VSYrdZzigvf
         RdfPKArTJvlSP6KGhR96Q5mlWAylfHyOmfxl3td0uLeWQfpnzqcBNi1iet10laREQomT
         oJWT32V8RfYf/FFkce5FWjEsP5BxIHGmYve7SP7Pkm9gcXhotTvuaUK0pYxxaHjWo/Ay
         cC0lUnCP2o5RaIZ0GMieS+6Gilz9yllq3uph0pTJ+/tHPF78kQf8z9OTK30rjzgGDtfK
         fZAfs0ohLbIU7Qcyqwb5FS0VbkLlY86QeCWkLTjXLSSGNuZOj9nQ1LSMaw9Gcuu2wpJy
         m01A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=nYqbNRwmSBigaWzvEJb7SHwI5rdr6tfVamGR9lBWurD3nc5E8TdeCab+pOaVxhvbWd
         TdGtQQRxkhJePFdmF6BhQbtBxp+DcoGBVM/0JgjEveyKcezvT6Z52Xetxe0ujrO/xs4d
         0vdYXljlftT5/6KVQWFAdiLFR80nYxe4ZJRl7gzVaeyr2vTqxYWEWhwEBli2lPJ0Jnvi
         piIRUnRetNsBzvZLp19I4l0l56mmh7tvTOUz6XdX71iJKJ8O5QvnXVswmmeb9CCkC3Sp
         rhSu3kDjHLjxbutZOvv29UG7MfbTPhCXSE356ldq6/bgLtBMJAUIspycYPV5IqZTVrqA
         mgjA==
X-Forwarded-Encrypted: i=1; AL+hErGsg70HmDMlbN3olX3aCWTQuoactjBXRDzm8Yv7EBKij+Rux8jigw78NpRVSIYBcnX5xJjjhEqLrBQE3TI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmh85BgwYcea11ioYZTcCbHVHcqPRtMPDvZUSJh8mHHgK2zX90
	x9ijOc1OePZhoLSYY8Hku8BqR3vcFRcaqpZskDm3VFvFpF6iF6c/SgMO
X-Gm-Gg: AZFdTZdfKSN2X4b36owSK4QMeG8WKsc8/4EhR+OuzGFJO4dsaeXWAFoh8bLVoZWRdAU
	xpc28NP7j0VU9nxXIJuIAApVLpiPT7UZA7UQYmRIcNjOfOH2o89tKUuBLNAsSJpxZknO385Fedr
	d3j1YArhuPthNol2t4H/9TWXSAJ4w6AWIcfgPsLojdiXk2EG025VuMI5oTrcY9J7+XkuQd+A2RY
	lAc8rNWHiJ+jZMJZVG1SnF4WjQwWV/qa8E2AbHJVpjb9IgJGpsd6L0112mJ9CmmMd4ALg8t+eYt
	tNVYwdK0KYpsojSSkQzU2jvh3oYGPtgEUr9D5PGwlOgQAc94JzE40Yua6nq1amfCtCkVoxu6X6t
	ZyRrh4+QJJOh9L0zFnkSZO/d750c0c3K8iHaug9h9TLBj7H5MhoZUqeeHDY6jas5AgpqjHuLKLA
	ePpuyWI6ARDi5iSRTXWvANW2hW+vDipdqv68uOXoLm882hUsEIm5mTX1dV0MtYHlIxy/Y+t0GAN
	+acUzaaxKQp1x0NevfWGdegh4evau9ltau/DrKXdUtHM8AKZrCkpeMjb91HwaDq9HYngJuL6mLT
	4vp5JPdW/Q5ZX5BzvKplPKOzXmAkKKBoNC0Cw5egbA==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0

