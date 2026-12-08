Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698269;
	b=mVAjwvAvZVbbuR+xKlcMNP4h+dBEogKlBdlD0zPAqS3TKOTKLlomJUJwAC+P63uLF7pa
	 OLoL+KhsytcoNdZYvhRKNVO1oHuEDgKKIJzzqtcFSCPp8IKPZHbw7G4G4YysuN0x+g0VR
	 Rbo4t401gm5L+1Eg0z/UekYdyataV/UWJBUFgKv2V7lhodp13iFt9N907gIu2qkn85NDx
	 oQS28XpLpZg80xJ6Tm4KcZ4vuhODx7qcSbC/xZVOZ7jKm9YLj0ZiLykLbgnvZ3zeDX41p
	 jJD9ovIL59N2fnoPamilfPCHdY8xtjsTKtVG+U3M+qcoRx0nVH23tdVLCgbikJK8rFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
	b=p7IP+kGwgyBgxd2QIm0l3rzo3jxMdujv71nTTX0OAuqDR3JXMcGL+lriTnA962hHZwOD
	 MBFt1YI1E5JwHt2Pd+sJ96FL1AxYMFcNpPTQWQlZtYCqcCAgYh5LbE0xCn04/vWTFj6bG
	 DiP0TtR7nhF/Ipu0HjZ5CX44cvsT7TzYVFUI5aGhcodiG0yT8YiWEmrVr0sFouQPRyE9c
	 6YWrJp3F2tnMiRJB0Ckjmyfan5NtLno1YeZsNoq4KB5NDN7yJFGzCwoxA7lQKzacrciiJ
	 OSItPOQMGjwMkZyVPw7N2NB0MW95CTPbrHXh/uu29hYTDNvym7/t2Z6h/MDNW277iDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acJNr7TO;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF722606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF722606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acJNr7TO
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so982014a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=acJNr7TO5nQhKaPsI0XtYtvtYycIH/ih6ekhyJ2YaHe/9NFTPB/noiWrovvsodHLwW
         HxMv9ik+jTkuAi3nnUTf3cOWE3QHU7DUSFsOlolVPcB0GOX+6+9ddIGZQsk0WBohhgxn
         BzPs5EhU1Zaa0zusqO4NI2XcLh3yR2WQ8r8T8tuPinRKRHAkXfSCcrfM34NxGIJPrx0Y
         3RaPsvQk09hyGD6+pvpyHMM0+4SvDoROI0uJR0Use3HtS8w3Wd8iq1MFkfuyZeKDIW+T
         WoVROkMww7LPVIvzJIQ5WjMJpFJ84FjrW6WvDI70hlnpdCo/cnAailwrblNa8AtCBEVf
         zYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=YyMhiiYC3iZ3yJP9Ab3MM0Mljl1X5CpT235rXCuONqepV0+secfcbT03D9KCNg2H4C
         eQZSr6AbnGkaQ5NhvLQBvi/qD1/4bfF1fTTb8cSjP3gY8ZwUfcNZPU7FfyQJMmtKYjKV
         EY0W41mmxJV9BLoBJMGUzWg945Mx4lBs+KCCvcmi8rIoOUpoj6F9GcZ0+JFN34F6Hf9o
         XNcCH2CJAwWrh7ofY605YliHZFbbRuhNuRzcLPoDsF77bAjIaEY6EDPncV8DtD1q2WGl
         w1JWRNgOYBk5r3kvb/bj7ncCVoPOCDC2upHbT3HyTs57xlEXWWOvXsx8aUC/aEc8RtOu
         Ss0A==
X-Forwarded-Encrypted: i=1; AL+hErGM9D3f+VT+NxHdv8evEnUUd5uERuRm7NajIVBKf0TgjODt3I2frt6VIV0u6l2TXU5R+ZQF03k/ma6GoSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPDUd+BlSfG6HBI5tTwAxLiEQSO1tbIvlY6gaNkWPru3Fe4L4J
	ra5EGxY68E5tQ1kBfTmK7OiAEQ7jTNyAdpQF3glyQizGIdcONmy6dhtP
X-Gm-Gg: AZFdTZcwCwD7mf6u1Cmc1y8b3ERvknzH4avC63JrqAcu+p/Bls8dCb7k6CmPuET4BaT
	5clJ/OkFfSoTFpmCQLKobYPC9On5zbiwlPDb64a0LKTxpNHC30howF3/rx6Alazuy7noLZM2qNa
	ZnrnhBC6NJ1IRq0CS1MdMNldSjLvTHfxGEXQDkk08NHK6uOksfOUJaYxBvaiG4qbmSUDzwceBZp
	dAaHUL38MQerc2JRlYTkuBfeHoDuSqwpj7yWNyuaZgpCDRA94xPHO1yL/A7qI0WOhMGzGY7YiBR
	SGpNcuMwk0eKf+NngZWapLdBhHvCoq2o0XvCw1kf7MFSnYWqvEfYKyA0zEo5WPFnlKGZMFRPcpj
	hlUKnLB5oF31uX6SLpRa6DzgCD6tOU/vgZVOWyC6oeWqm6BTk/8N2tF5xfxk5U4+iwMPaqtENm5
	niXZn6h2jeeVr6JzRz+tHvDpKl9EBpjUnq5VaUCTFkus9Z3SeSxai29QGHcGJ4q9p6Z9CmV+S2t
	cxIbXEaOkS64MY+Yb8ppkx0ubV3wG/C/1wKJiKVAZEK3eegjdi/2cHwSTlkA5kyN87wz+mbdmFV
	JaDU9vs+bPRB671NdpYpmRXez7Bsdu9cLsuWzuyUgA==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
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
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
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

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0

