Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530518;
	b=xNOKiVv/WJgyBFoNJyxYvdlHnyeUd4zobc5d+3coD2c6EzQRBsJVURigpN6lERxJpLw/
	 IhbGDTV/HZFPXsSYYzK1SJTthAiIfeF5Hs4gXQj6/3RXnMEoNzkfHpNPJ5FNNHAQ94CC+
	 bq31DV9jcqyI1k7rR+tKbTrnfMx4hNptsUbPd9UB1aTvLQVVfuDhkoaGKEZHrQIq4vI0v
	 K5XLa9xbzdMb743bipbvPJFVqLEn58Fvu0eSdvvr72mDzz74rRpNQ9ZddI861CbY4kXDx
	 0XHYA3ffEBbW/x06Dm6dRdrBL5c45yY+gbeESqJEbxppStyiwI8hCdmraUeedz22sgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
	b=WN0Q0ukZ00O6LX6/pzhbhgGvOGFKiKqNqJjjg8MTx9T4quaDHJiELa6DWV02sNppxOAb
	 /mm+LNTxCU1tvowmw/HHQGWEVmvXb170pvUEypJo4sdo8Y3MQcYDVAnOjUJMtnIcQIn7S
	 tfU+RjlKq/+kbqcLQMA4qfREXKdibwMCPqYN/DksleY3SIErxwDx6rjvT90cP3k3SoQdu
	 kNEobQP5bW8cO7mPdYFrnhkWnMrdmUJFHOObWMlT3RdABkams9roXh0Mi2k2WXLciZgof
	 8y9oBIY9aoSbzJUjIQG+5RgylboFuBZu8ePxKA2AnIYi7o5FVEhVG4sXuoNrrD2My1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cf4kUZSR;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDD7606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cf4kUZSR
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da7d18f2fso2502220d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530517; x=1797135317; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=cf4kUZSR+4BWaamT5eeI/1eSZeEWheXoLPLYSatFjQe9WRD002ai0tiwp45uExKvHm
         tvDICvaM/+Uqn5SZUM3I1Dj6SI0KNKHSg8YSCaF16IpkgJDLsjLjF6TNUHUTE8d0/eX3
         dlrC/ei+kV4G1A//JcadjIbreopNgeHXGSrjA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530517; x=1797135317;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLZywBlN/4GMPqYIMkJRA3dlzzAvNiuLA9UMLYpIH2g=;
        b=BihxZRBEpaDW+Xsm2tStaQaKxjNaPg+uOYmgD8jjUFscEFui6RSxngcLCnU+9gkuOj
         QvNP3SOq7nAxvjie+Bflyc8cdfKpYNsO8LrBV8P85yDdXt2CHe6TgRNHK3cR6BApUVVn
         Dabfun5aWEbnjqmEKudlUCv3ogUnOvqI/Z4nDoXuQOMmPZ4SUKf2jH6UNNI0eIJ8vP2+
         bOmhVg9UunV+p/9+2afa8LURfu4Rv6SsiwPlImyy7jIuFLI8c79UauDAcDEHlDKI5INu
         Yrfsf9L1OGxOjRT7/U57te8cSTQY2j48BqlOTFQp6jfg4TjNJG7Pz67s85AsOILJyTTw
         Fn8A==
X-Forwarded-Encrypted: i=1; AL+hErFJddmDbnVKatUXkU001zE6Y3JVP1lkAoZS7T1V2tekSG8mtdbvrScO6diwHturFgkOEbZyph3Q6FI85fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOCIO9xwT5ChgKclufGCMsm37spsZI6+QwOuH1fdG24KG8r2bC
	Qvk/55GdcpkyEncRE4pGEVZBMWm6RWPO2HW+z1JnZgjrKxQsd0oHDOfM1DrCfAPyNdM=
X-Gm-Gg: AZFdTZfh8zHnnRDA6mbPbFYbgKYJgv/crVsmQMxKkAU7WIGlSSIJ1skgTmjdeayMMCl
	9Jgzup/rAjUG0HgvYpCHDUc99vgCCbrep38wPyMI2gu/2QFTULY5MzNfTEVFvVPi1Fj8Scn+PQP
	uxz4JEvLFJp7XeEwXqV0l1m1sSSFd6jCVpLy8vwujaiuodL2F/IUxiCg30hgOQtiGRQ4bMWns2t
	ix+3yZqnbep/M7Fvu1IDC+qFgpmA0BbOlCr1P2zkesTTD88daXmbhLFNiVuRlBOue4Z5dHb7Oo1
	WbRFaUNSALkwMn2sKyXoyDadWtydKLXFSRIEtPIgr8avxTpxdcjZ2K/8hpuDftqFp3ZpyQDddgk
	RDKjskVC7mrspHjPTdTU3+lIxODjoi7V4qkG7X8Ss0UhHdfVUPFSQ4no4E6jEIpYDQy2NAYTxH8
	OLkODe4YotEMK6AHvbalaqS45CZfCBO4gzdXOq68hG2Q2YKk4cyHFwVCX/4Z0xXAx3fRl1rr5MT
	qyauUj4J3NDP1tQEtqHMJT+Z6sbGcrtHKoPTmJgWc4KD1bT0/f5Bwgew06SIFUxpAoTkIb7YEuq
	DO64qsBzkHlMrWAVz1+hIoEFdMNaNmAqfCsy5TN+AOm8mMTuPB7J0fd01hp1ICuIpefxoYMhpV4
	v1ye2OLaWQYNeVVbDyDwTd57RUDu7CmZMbIHdilaA1mRG4eqoYIoUD6Bq86kHfIiO1wCEG5xiNY
	r241vspHf9JG9AMmWMZOMWIRHC2MoLA813hBC1VIVTM4MIgIE01gS0TWt5WZQBVy7e0hMuSsNbk
	3oylmteC2fkie2OQBZKqM8=
X-Received: by 2002:a05:690e:138a:b0:67b:f56b:4a4f with SMTP id 956f58d0204a3-67f6ec43c2fmr3046136d50.26.1796530517566;
        Sat, 05 Dec 2026 20:15:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3073485d50.8.2026.12.05.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:16 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:13 -0800
Message-ID: <f04330ee4f635c5de6eadff66ad88fd8c1018141.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] kho: drop the handover if preserved memory can't be
 reserved
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one. At this point in boot, memblock only allocates
from the bootmem areas and from blocks with no preserved memory in
them, so for that to happen the bootmem has to be close to full and the
preserved memory badly fragmented and spread over most of memory. It's
unlikely, but possible. When it happens, the boot goes on as if the
range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

You might wonder, doesn't this not matter because the boot would fail
anyway? But, in fact, it can go on, because the memory map is already
allocated and nothing else needs memory from memblock between the walk
and memblock_free_all(). For example, if one preserves a memfd with
140000 pages interleaved with another file and then uses reserve_mem=
to fill most of the next kernel's bootmem, one gets this message for
each range that the kernel can't reserve:

    memblock: Failed to double reserved array from 131072 to 262144 entries !

That kernel then boots to userspace as usual, where retrieving the
memfd fails with -EIO:

    WARNING: kernel/liveupdate/kho_core.c:531 at kho_restore_page+0x157/0x170
    memfd_luo: Unable to restore folio at physical address: 7fe62000

Let's return the error instead. The walk then stops, and
kho_mem_retrieve() logs the failure and drops the handover. The boot
carries on without it. Ranges that the walk had already reserved stay
reserved, since freeing them would need the same array growth that
just failed. The rest of the preserved memory is released like any
other free memory.

reserve_mem= revives its regions from the handover before
mm_core_init(), and relies on the walk to reserve them. They have to
stay reserved when the handover is dropped, so make
reserve_mem_kho_revive() reserve its region itself.

Dropping the handover is only safe with the previous two patches
applied. Without them, kho_init() would release the inherited bootmem
areas as CMA while the kernel is still running out of them, or free
them in its error path.

With this applied, the same boot logs the failure once and comes up
without the handover:

    memblock: Failed to double reserved array from 131072 to 262144 entries !
    KHO: failed to reserve preserved memory: -ENOMEM, disabling KHO revival

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                | 11 +++++++++++
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 959413599073..055e0fa3e604 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -623,6 +623,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	unsigned int order;
 	phys_addr_t phys;
 	u64 sz;
+	int err;
 
 	phys = kho_decode_radix_key(key, &order);
 
@@ -630,8 +631,14 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	page = kho_get_preserved_page(phys, order);
 
 	/* Reserve the memory preserved in KHO in memblock */
-	memblock_reserve(phys, sz);
-	memblock_reserved_mark_noinit(phys, sz);
+	err = memblock_reserve(phys, sz);
+	if (err)
+		return err;
+
+	err = memblock_reserved_mark_noinit(phys, sz);
+	if (err)
+		return err;
+
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
@@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
 	const struct kho_radix_walk_cb cb = {
 		.leaf = kho_preserved_memory_reserve,
 	};
+	int err;
 
-	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
+	err = kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
+	if (err)
 		goto err;
 
 	return;
 
 err:
+	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival\n",
+		ERR_PTR(err));
+
 	/*
 	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
 	 * users don't treat it as a KHO boot.
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..3e356299167c 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/*
+	 * KHO reserves the preserved memory, but that happens later. Handover
+	 * failures can leave it unreserved.
+	 */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
+			name, ERR_PTR(err));
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1

