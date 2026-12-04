Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345523;
	b=hKAaiLVGBMcPm6viv5bgovnHXnj43CJisMrKXRu+gevbPVBwJJI2zkETBB/w8Hk7Bm2Y
	 8mDSF6n55fMBYqj/RVwoj5DuZLmwrH+hSGciWbTSHMb2ZFb2NOnEUr17M82PrEfrg1tot
	 cpIHbLGE0h51tkK83z6H/qzbfJ0XO0HiBHTxMw9JGbyqSikO0HGZYRrBVU9oPcaVD7+dj
	 27IfdvuMYPcfERrALhDrtHJu+Jph3nmGLcA3d+ytOkRSngFodAnO9Cy0WBzWu37zKkuAt
	 AATh0R0zJdu6LMuaI0zwJqSK9R/GO8JCb+9iHQMUPGyna6K6nRmDYj29cuPwODLB05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GviT57byWjC7JnRlUVsajpmErVeV1jCtSpEzKGWx15o=;
	b=VcHUmRbnbfSadqxrWW93ccD27ED1Gz67x2L7JBOYqSWHqzNV0we+0c9eqpXu3Q5FSzlY
	 pIr4/B4hiC24GIeO/EDiolJt2+788C+kA4OM5hPFAYapvmAvJWdixL1LilizW6IX3kP95
	 hQsuU+tMJiarV8WioArRMQm+YSRN9Hw+g8ZEs2T5C8VktK9a912gAyznQ8tsx89mZSmo5
	 NzXTvmKbqVlCdH2NgHPEnFNZrgZihUu8DT3NHlG75adKkeTI0Qqiz366cCy1likQLbnL4
	 LEGEaSgG4Ki3MdEdSndN/a71VTZRlaDo4KG1SAccESuCFTt1DAv+6nVBYyYGmZ0wFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arista.com;
	spf=pass smtp.mailfrom=arista.com;
	dkim=pass header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=google header.b=UlauP63N;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE481606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE481606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arista.com header.i=@arista.com header.a=rsa-sha256 header.s=google header.b=UlauP63N
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so823674c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arista.com; s=google; t=1796345522; x=1796950322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GviT57byWjC7JnRlUVsajpmErVeV1jCtSpEzKGWx15o=;
        b=UlauP63Nyk1TejSxcfo54a1Pw9z3ZAr1r1vUtXbompXMb/1FfsLPvdVXwL1hOrKg93
         8bmPwSiG29J27gV23RzSiEdct0orhAj8xQd5Gss+rlB2uxO5xO6U8Bw3DbuQXe1VyJLQ
         e3bLLD0Lj8KDOABuoytauyLiQeI4qVujWM5lMWi2Dv/w7tJtOmdxiYfbM+26gsC5tGZm
         vxGnRMs7wOu+SQUyUM7xmp7kOmyYD9USwk+osFXRlWesVy+p+9cfUmdtWLF9D6YemzhT
         KhK3kYuYOpBIU2bjAG//ZevaYtyFEmVb5AISzxh8f/xILWIoYWzw+5GOfyP2i43GQnik
         gewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345522; x=1796950322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GviT57byWjC7JnRlUVsajpmErVeV1jCtSpEzKGWx15o=;
        b=xlv7nrjim7e+qWR91fC9l6PpZCHWUCVHwoJSkKDFsQKZ4mbeP0/GAObtAldrxtYZdV
         SN3MLOW9EnzUh3O+T8/R/+hWkI4NjiI5HJdQxxAZQTGq+VJrydK6TpzXxeMLDPUpwjGh
         2cLavRA20LIqIX6HgjEILGzrQnz/YW8eihFvnTJ0lhis2qmEN2nWSO8W/qWUjyE5Swbx
         MF+XNFoP7BgQMJelUM6rOXEh0mcztFFbQsOU79MAIa6rRXQ4cEhCoFiWnFKnavEKpLw0
         pq2Q8sWzFp6MeVj1hfUTFAGukiEPOd1ApdKPM3TYec7HEJSOjquif2utpHisCs0Rl56y
         aS8Q==
X-Gm-Message-State: APuU4Z89R92jS0wLfIfauOFRhlg6GiprUNXVvUHRLnkLMLpH9gHn5ZEL
	Um/4yuO3kjJWCWNxUqa+k07ny4HStbIc8HHQmNYR7ZcuCyC/SC0dfgmQfdBoBDe4+g==
X-Gm-Gg: AZFdTZd0vOi19sGD59qVZytCZgDDHck4MVx6NgAc2fWwEJwIB/stWkG+sd4JHUMvR7k
	bzec8e6RuvKd73aeGdHtlH0Q02eafdLZqAmcuv9YwQzpVZqc68KKeyqrA+DlNN16HYOyaHmNWly
	OpzrkXfeR1U9AdCTsk6XvGWn+t97sSKpkv0qlEgv9B9z55t+7fVc6Yga6LM/LjLvtsDVfQ5ByFN
	kA/EjB3L6O69Zy9TEXdiiSuF+bxX/v/0c+5i364rI0Lci/LnAWrNWKvXMAL/iRw4F11sMc6btum
	op86be+FwkYhyPJTfsHMw+DKKqRyWPKuAabLjI3OyTYWyVlY6NzLhMYOoUJaLku9v1GitGz9EWS
	djHeqq2ezaZjn5nVftowAw34QYqYfIcljpbdiUcIOXofC/8uQfrh7Bgndq/gDZc+KSUXwpYxD5i
	Q+rbpaQmeqGWkjJ//jM6oJjozR0cdkcb2nNcVGfkntux9LamU0ncPS8ixjfoNigfoXZrmYCt8QZ
	CTgURkrE7bOI6amOgTKALpuf6jXf2witFQTykXqEUmCbptNdk2SAZvrBP0zGMvdMwm/3vRHu47t
	pr+c3NWcGpl8EkJtq85620trR8T0WtWD45RxUJRScYI0D5h/3/BHksUEwuLMmX8vr9f2maMq2Ua
	sA/s=
X-Received: by 2002:a05:693c:638e:10b0:378:314:4042 with SMTP id 5a478bee46e88-387520d0588mr488319eec.14.1796345521409;
        Thu, 03 Dec 2026 16:52:01 -0800 (PST)
Received: from panchaWV6M4Tm.sjc.aristanetworks.com ([74.123.28.13])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm1346894eec.25.2026.12.03.16.52.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:52:00 -0800 (PST)
From: Prasanna Panchamukhi <panchamukhi@arista.com>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	dave.hansen@linux.intel.com,
	luto@kernel.org,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	hpa@zytor.com,
	dan.j.williams@intel.com,
	nik.borisov@suse.com,
	gregkh@linuxfoundation.org,
	venkatesh.pallipadi@intel.com,
	kiran@scalex86.org,
	toshi.kani@hpe.com,
	suresh.b.siddha@intel.com
Subject: [PATCH] x86/devmem: Honor O_DSYNC when PAT is disabled
Date: Thu,  3 Dec 2026 16:51:55 -0800
Message-ID: <20261204005155.3394-1-panchamukhi@arista.com>
X-Mailer: git-send-email 2.50.1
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

Upstream commit 1b3f2bd04d90
("x86/devmem: Remove duplicate range_is_allowed() definition") introduced
a regression by adding a PAT-disabled early return to
phys_mem_access_prot_allowed(). This skips the O_DSYNC check and
cache-mode selection. O_SYNC sets the O_DSYNC flag bit, so skipping this
check also affects /dev/mem mappings opened with O_SYNC.

Userspace applications may access memory-mapped device registers by
opening /dev/mem with O_SYNC and mapping the register range with mmap().
For example, accessing device status and FIFO registers requires
uncached mappings to avoid stale reads or delayed writes.

Previously, with CONFIG_STRICT_DEVMEM=y, the local range_is_allowed()
helper returned success unconditionally because drivers/char/mem.c
already checked access permissions. With CONFIG_STRICT_DEVMEM=n, the
PAT-disabled early return was confined to that helper. In both cases,
phys_mem_access_prot_allowed() continued to cache-mode selection.

Consequently, on systems booted with nopat, these mappings can retain
write-back protection instead of the requested UC-minus protection.
Disabling PAT does not disable CPU caches, so selecting the appropriate
page-table cache attributes remains necessary.

Gate the range check on pat_enabled() instead of returning early.
This restores O_DSYNC cache-mode selection when PAT is disabled while
preserving the behavior with PAT enabled. The separate permission check
in drivers/char/mem.c remains unchanged.

Fixes: 1b3f2bd04d90 ("x86/devmem: Remove duplicate range_is_allowed() definition")
Signed-off-by: Prasanna S Panchamukhi <panchamukhi@gmail.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Nikolay Borisov <nik.borisov@suse.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Venki Pallipadi <venkatesh.pallipadi@intel.com>
Cc: Ravikiran G Thirumalai <kiran@scalex86.org>
Cc: Toshi Kani <toshi.kani@hpe.com>
Cc: Suresh Siddha <suresh.b.siddha@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/mm/pat/memtype.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/x86/mm/pat/memtype.c b/arch/x86/mm/pat/memtype.c
index cf94fb561310..15e4df64da71 100644
--- a/arch/x86/mm/pat/memtype.c
+++ b/arch/x86/mm/pat/memtype.c
@@ -786,10 +786,8 @@ int phys_mem_access_prot_allowed(struct file *file, unsigned long pfn,
 {
 	enum page_cache_mode pcm = _PAGE_CACHE_MODE_WB;
 
-	if (!pat_enabled())
-		return 1;
-
-	if (!range_is_allowed(pfn, size))
+	/* Honor O_DSYNC cache mode selection even when PAT is disabled. */
+	if (pat_enabled() && !range_is_allowed(pfn, size))
 		return 0;
 
 	if (file->f_flags & O_DSYNC)

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.50.1 (Apple Git-155)

