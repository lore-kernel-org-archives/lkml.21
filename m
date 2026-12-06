Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530515;
	b=C7JTEl5IJPs/o82BiYP+flRs72o9B2N9q+5AxQacEVUNaoUGBRPg/9jjB6A0kks56enq
	 tZLimAirxWufQlTD0P1BY+QPejqUFPdwYDTBPBPSfiTVwvTF6yW8zXcrKsge2ojFrygdF
	 CcExqNoci5Va0an11obtVihsXhI0sOVG5y05xrYbAs2cRcJPk7n2iZLK0ic/IJEHgiOgX
	 S/2un1CzKGGfE89tjKjw8aXL2HIPbBBXsQKo1SvJ1A7s002sPPDxuLh1B1QU9jedJzsXc
	 Do0Jmmy7BmEo7xzJl+JpAqqD34YqyhXiNHrPdVRx8bNR1OntkK7WYN9uKyxzVTaPcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
	b=1sAok3WvP+Z024N/w9i6gelr63fmBVrz1gofRcs3/qS8tfoJdnRH56UDElONzbAOc+Km
	 xKKOps93j2pqBIq2YFs2Y13iPCvzsUIoWSfL/VJImUypXNrTfQFzr9EiLp9edhnqAbfHP
	 37gtslVlhl3gsVrp6wL2S6+EuFPCD+BrGLoRbyBqokkI5m/zSy8hYeKNrLZk+nhEKcRwJ
	 ABSRlA6AbdCOrs1PwpVbQvSBPRUyI6zgzT7pXzkgFMcT2TCOFFrOYwpoOWLKtPk12e+N1
	 zsHIemDd4l4xHVriOlneKjCToLTgVhonRBHoqBqLOa0jl56Rc+AEse3LcCe+2PdrG6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=b8fvAHTR;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741D1606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=b8fvAHTR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso2104419d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530514; x=1797135314; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=b8fvAHTRINUEN1PVzHKssbBRF+L6O6j0Q22A9aT/B4sw6PaY+o0VEl5973SP4ItaXg
         xGVKmxU8hXvMErJgSogkUj+WXoLTsggWShdE92crRFwM3YA8MEtql/oNxigyJwmmfY6t
         s3EzgCep3uLevGEcvxIhsIVPO3nDRdG8rRLzc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530514; x=1797135314;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=uzXA1w1BfXUe5tmOyG0//vp218tZCR9Lz7Y4U93UlZ8MxPoqiJOS/NQC5uidJAb2U+
         L7jwfMNyOFsSLiSYSju1gx75UfnX2Yt0JLHammg76gLagm0Tg4ZJt1pYRUui8bCzIZOB
         TqOeTvN1FJCrvrm4It01p5PzkeXtin4hxCxBXjE7tNCe0TC5r34LP5Tg4uL5NDftYLy4
         UghQnBO54EYVovWzqj6c+SipmVdGnS/leOe53tmKQE84GtHjl9tHqT7Ko6c20bEHmibG
         77fPwdMTnd7ZeFqq2zN+66IxLY3i4Go1Qg9qWATlTSTm9YEXtxeguuzhFYXRC2WBNc79
         XrFQ==
X-Forwarded-Encrypted: i=1; AL+hErHvgFhxzNtHbJwIkBvWlj7BmH29FEV1xiInwXGO0Uv6BqeCpwrAXKYR3mBztCO214oJM2KUnuLDDq9Z3xA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0qKmqdBlABHiaXI36OR79t37VP5lRjLKmZ1He5YFju1fC6hf1
	ehzCcSGe6yi61s2UFOV+cyTO7ukb377MtaS3sChHu4aLIeDE+2hzCMZ88YnbyeRBBUE=
X-Gm-Gg: AZFdTZcTGjGAEbXF5qRfzkd7NTsx5heJdRZoz51eb8P+zhvnJVpFHUJbqflRz/hqRSy
	mHpKiAYmu9ogB9wK9Qcla3UnwOhKNCYdlF4aEemwElBg8agMt5goNPsQVnHg7i8Sh7MkP5FOkKS
	xLp2zEHTIEIYIaK58FQwzzYihtJG4mRgZIO0+7TCPIl0/tNv8gW4/OC7QrBYmof8wp4MetMRAMc
	O4DUCL/BOW5GPiu3N0WsVKa2yDXabDYcJg0cVqwsYPo/e6VnC0ZcupS52GjL9KKY+PuaZdoKjUS
	VLYok8r3uzZuFXdcaVkYKK6QkZ+2EnuicNMGvfWK2fnDfTMU7aobWEq0NfAZpEs0Mml1upy4UXf
	CTnj2/myKx3AxTsZiaebwWH60Dkv97J+boZFTqLzF6akhU9yXpZ/bhcQtb15L7N1r7MMeJVqylE
	3IbQXvoVb3SEs8xx8Dg7EbJPwskQTwgZDORr383bBQnKoLFPLpm152seudIcXEBCWGJwV6uBvZ2
	y7cFVy6/etqZf5ijlAAmvK6J8uAZkLD9XVfOJz2MNKuUiEqGNUIgriPRRQqfm07gGGomZBVbB4Q
	W6qst6SoYcIiULHzL3gqhzcwD7+wHsv5+5qJbeLM1ciBfxYgwKuREnegT6K1SJbM5Q4UXboe9iJ
	KD7Zq9Uy4XQw25Ks9we0XCx00SgYD+i4Yo4SGu8NtO23r2zk1aJgEj99zwcfxr26JA+u4PulM5z
	pbLqyHcmJ/p7HhpC3PdBL+jpbevZiPyfUn0T3ZA9Pv6ulg9Gvu85+vpjtWhQoAXF1NX5Mqaiq4b
	wGpCk8rN76aKEQP1dJuTqE=
X-Received: by 2002:a05:690e:43d4:b0:67c:1d73:fd3d with SMTP id 956f58d0204a3-67f72473ec2mr2140638d50.108.1796530514443;
        Sat, 05 Dec 2026 20:15:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm2855553d50.18.2026.12.05.20.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:13 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:11 -0800
Message-ID: <3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] kho: leave inherited bootmem alone if the handover
 fails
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

On a cold boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and kho_init() later releases them to the page allocator as
CMA. A kernel that was handed its bootmem areas by the previous kernel
boots out of them instead. kho_init() must leave them alone.

kho_init() tells the two cases apart by whether there is a handover
FDT. That doesn't work if kho_mem_retrieve() fails. It clears
kho_in.fdt_phys so that KHO users don't treat the boot as a KHO boot,
but the bootmem areas are still the inherited ones. kho_init() would
then run init_cma_reserved_pageblock() over memory that is in use.

Nothing makes kho_mem_retrieve() fail at the moment, but the next
patch does. Test kho_in.bootmem_phys instead, which is only set if the
bootmem areas were inherited.

It doesn't always stay set, though. kho_memory_init_early() has an
error path that drops the handover as well, and it clears
kho_in.bootmem_phys too, since kho_memory_init() uses that to choose
between retrieving the handover and reserving new bootmem areas.
Nothing should reach that path either, but let's leave
kho_in.bootmem_phys set there, and set kho_bootmem before anything in
kho_memory_init_early() can fail, as kho_bootmem_overlap() still reads
it afterwards. kho_memory_init() now retrieves the handover if
is_kho_boot() says there is one, and otherwise only reserves new
bootmem areas if none were inherited, as the kernel is still
allocating out of the inherited ones.

The next patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 39 +++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 342099d4dea2..959413599073 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1928,10 +1928,15 @@ static __init int kho_init(void)
 	if (err)
 		goto err_free_fdt;
 
-	if (fdt) {
+	if (fdt)
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
+
+	/*
+	 * If we booted from the inherited bootmem, this kernel is already
+	 * using it, so leave it alone even if the handover failed.
+	 */
+	if (kho_in.bootmem_phys)
 		return 0;
-	}
 
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
 		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
@@ -1986,21 +1991,12 @@ void __init kho_memory_init_early(void)
 	if (!is_kho_boot())
 		return;
 
-	/*
-	 * kho_get_mem_map() should always succeed. If it fails, kho_populate()
-	 * catches that and never sets kho_in.bootmem_phys, which stops memory
-	 * retrieval.
-	 */
+	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
+
 	mem_map = kho_get_mem_map(fdt);
 	if (WARN_ON(!mem_map))
 		goto err;
 
-	/*
-	 * kho_bootmem_overlap() needs kho_bootmem to be initialized. It is used
-	 * by free_area_init() on KHO boots, so initialize it early.
-	 */
-	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
-
 	if (kho_radix_init_tree(&kho_in.radix_tree, mem_map))
 		goto err;
 
@@ -2010,11 +2006,11 @@ void __init kho_memory_init_early(void)
 
 err:
 	/*
-	 * Failed to initialize preserved memory radix tree. Clear FDT
-	 * and bootmem so KHO users don't treat it as a KHO boot.
+	 * Failed to set up preserved memory. Clear FDT so KHO users don't treat
+	 * it as a KHO boot. kho_in.bootmem_phys stays set, as this kernel is
+	 * still running out of the inherited bootmem.
 	 */
 	kho_in.fdt_phys = 0;
-	kho_in.bootmem_phys = 0;
 }
 
 void __init kho_memory_init(void)
@@ -2025,9 +2021,16 @@ void __init kho_memory_init(void)
 		return;
 	}
 
-	if (kho_in.bootmem_phys)
+	if (is_kho_boot()) {
 		kho_mem_retrieve();
-	else
+		return;
+	}
+
+	/*
+	 * If the handover failed, this kernel is still running out of the
+	 * inherited bootmem. Only reserve new areas if there is none.
+	 */
+	if (!kho_in.bootmem_phys)
 		kho_reserve_bootmem();
 }
 
-- 
2.56.1

