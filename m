Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809769;
	b=swgHnRY+WWINftuSETyYAl19KIFdp/kdS6w2YUIavp/LESYvHsk0ZjtdAH3booOQAMsS
	 JJ30QRzjQoUWOxTKUdgfm8tlYBmUggJONkXqHKF6KBRnIUvGcau9iY65g1/iMmuu1M9ib
	 05KRVF+0nnpqEO0W9sHiH2yt2iPIuPDT+ayuql2Avs/KnjDJQzK2efGbyk1HJVL65/upt
	 C9ktGPuKawtn8Rc7yp4xy1PxFYhGoYuGhTI2Aw5RXDwZL+4WiUVE8DRcrrG8ply2VSNhC
	 NgjpoeOMmWsBcFpPrtaO1w1zQSzRdr3iyI+zte6MUtyRaQgdhmD5aW10A/L9MN6cDzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809769;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
	b=Qhm1dARMFtLSXRsoK+M1qs2G8S1CE581bm820dM5eoWtZbOnkq3Sh2DPYnSgqgVeavAm
	 xj8zgd2Q4S22Qg2qRq3euKEjHlZSC70IxGXGz3qVHf+vo2874fGIMi4AcsXMhFQN4B+ft
	 bDxPeLrlZ4FAj7j7qVorXqlcnRRLrQZ86sM/8gWB62gw/AFBZVBcIzwFpIZuLjCK7CAYq
	 MH0SoT5hAQ0VZWhwOxzDkAnjT5CWA+w5rF/ZiIxYXT9qU7zw+s1Os9KNpS2lV4XDdUdmR
	 O+rqJNQjdpEaIIpT6eMqj3wG1EeKc/d25xcJt9AsTv8Q7yG2u2dFoEJExMgt9gXz12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FpeCxA8Y;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aWFcDwRT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435A6606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FpeCxA8Y;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aWFcDwRT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
	b=FpeCxA8YoMLRvgf6DCNa3o/6H6FKVg9Nz+tNLw5tQbJ7wP6N51a4jHjvBp4bi3NvFabKQj
	skSA/41J8c+IuY0iTU96x/LO7fTnWGMK8bMjFp9h+Gj5XF3EkUAOJtZzu4MKuJGucKN1yN
	OuGfLHCawFYkdUqisqyotqWiigOFOXU=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-6eqYtGz0MIaf_yaRUpU2fg-1; Wed, 9 Dec 2026 09:49:26 +0000
X-MC-Unique: 6eqYtGz0MIaf_yaRUpU2fg-1
X-Mimecast-MFC-AGG-ID: 6eqYtGz0MIaf_yaRUpU2fg_1796809766
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso5729445ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796809765; x=1797414565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
        b=aWFcDwRT7pcKH9uTy60+kgdwwUB/UjU8kJ1auoYlT90ZD168MFpkMsIcT+03X7WvMe
         PnvKpnCYPizKG2C7h672nMGHxz+5oaZ2zGF3kD6mlpEGcoI8dMWA4KwOf9eEXv3VDlPM
         STT15sLWHxk4NVCqXdfqkqgWDaxOM7NWBsU3Ijso/OwpwhCxqz0DbJrFq/Vr3lQTapGw
         J62Oee0Q3AU5jXrSHn+4+fL6olae/9ML/YZQP8fgID4JTBosNZaY3HLm4Iygt78qPn16
         fYheyFRXk0DeEl4P1oo+kS0h+br2MemcBH4Oh6vPNx9ZtFldhKOKAAcUAsjApB3qVe4Q
         Scaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809765; x=1797414565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+Jgu149lZTJuy9FQFktbY4c8WkwHflGLdzQaBU/oJU=;
        b=Y4jEjd3olRLaRZRLIc9qYHp0ICbHzZ5NdJ/X3zuXtFJ4YRW5kDzx2x10mfoUmzlU/s
         2NrOge4F2wvSIXW+ppoRlO+3VuyYS/0qRy3MtueW6yWRqxmzTnIaQbWsD6ox0slkrzJb
         3pIRk6W8mN/IcoXeIGcds1yqY2HOjPYY5+EKtGNAV23wT2WE/sLde6ZYxfUMvO2r95sw
         aQ3+O8VBpMdXGguNUEyaL42+Hg2bxsgsLi85F5pbzV52HUVb3ihymSrYzHIHQWI4Qm6v
         u+n6EU6qsAVFJe7ztAy/I+G1PF2L03kOCl9TxlhLQ4oNHSHhVuepIXAMdsGTGCfZifML
         jl0Q==
X-Forwarded-Encrypted: i=1; AL+hErFdhsH3Oh6vhxxsMgoIfppA8Y1vpxaR0DGsjigsTWWzlz/rDPPvY+em/kEpIEPsJkBUP1xlB/Qq8Cu3FUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzYlgyy6qJkw242x9KPtrnxcRjGUs1UwpqN+cL6v4jrZWqQvZl
	gBTEE7bYrSWx0z4N2GaL9IAIssFP5vBuN3rWcP0dOkexD9/fIyrfGzKPidzvlS2v38szkhYhC7o
	tPh7P+e54BkHn8PbZVCuF/m7Ldc7LD8flmT6TCHrrL3bFC4AEqgmaCPhzoAU4AIG9sw==
X-Gm-Gg: AZFdTZexPMu6ZDWffAAbKe7ZCtTZmuU7j2l9VcaqVlaKcp0oeQFrEEwLyqnQoZ2PIx/
	VWM+EPhSIVadX55Ln31ZHr1GSS1ll4N4Wzdv0mCghOOW82SpTkCof3O4jHQdwuBF3AZhy9JivOR
	GfzZn2thLUpfWAJUWZ0H6Q/PnqOfAVsGAzvg+7Yh7Q9MTIa13gQV5t+WDV7jtzRir/iOd1gWMSr
	h4T9xZHZeQdl0BADzpvG5N4UWP/tWE3TXbabaCw1XS4cCgOYsYwluGtbfkCxtvYFvc+/0Pdl14T
	yrTv74BLlOiVKdT1MkZq9Pmvy9Jh0JQaBfkmdAjUZVZddDfkCTZgrw2VbnuaA9EPsTvwNmnKlXy
	UshJZ0LZ8hhE40cahy1zr6m+QbnyhmyNHr/+521Kz72e9aXni6vQnWcm1/NZelY8v6Mq8dRLSIy
	R0I+3j1tWULBJnimB/M4Eps0Y9JEkSu+PaTNRwOa/UHEs=
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20252965ad.44.1796809765507;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr20252775ad.44.1796809765011;
        Wed, 09 Dec 2026 01:49:25 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0? ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm12630885ad.74.2026.12.09.01.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:49:24 -0800 (PST)
Message-ID: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Date: Wed, 9 Dec 2026 15:19:18 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 09/12/26 8:29 am, Chris Down wrote:
> early_memtest() writes its patterns over the free ranges in memblock.
> After a KHO kexec that isn't safe, because the memory that the previous
> kernel preserved is not reserved in memblock until kho_memory_init(),
> and the architectures that support KHO call early_memtest() from
> setup_arch(), long before that. So with memtest= on the command line,
> the preserved memory is overwritten before KHO has read any of it.
> 
> For example, on a 4G x86-64 guest, preserving a memfd through LUO and
> then kexecing with memtest=1 gives:
> 
>     KHO: found kexec handover data.
>     early_memtest: # of tests: 1
>       0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
>       [...]
>       0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
>     KHO: failed to get preserved memory map
>     WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
>     BUG: kernel NULL pointer dereference, address: 0000000000000000
The panic quoted in the changelog is a latent NULL deref in KHO's
error path, not a direct memtest fault. kho_memory_init_early() leaves
kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
free_area_init() then calls kho_bootmem_overlap(), which dereferences
kho_bootmem[i].

So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
NULL check in kho_bootmem_overlap() alone is not enough because it
leaves a stale count behind.


>     RIP: 0010:kho_bootmem_overlap+0x27/0x60
>     Kernel panic - not syncing: Attempted to kill the idle task!
> 
> One doesn't have to ask for a memory test across a live update to get
> here, since kexec --reuse-cmdline carries memtest= over from the running
> kernel.
> 
> To fix this, let's skip the test on a KHO boot.
> 
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  3 +++
>  mm/memtest.c                                    | 10 ++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..7159a96b81ed 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4054,6 +4054,9 @@ Kernel parameters
>  			fills the memory with this pattern, validates
>  			memory contents and reserves bad memory
>  			regions that are detected.
> +			Memtest is skipped after a KHO kexec, because
> +			it would overwrite the memory that the previous
> +			kernel preserved.
>  
>  	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
>  			Valid arguments: on, off
> diff --git a/mm/memtest.c b/mm/memtest.c
> index 520d41534cfa..1bdee49451bb 100644
> --- a/mm/memtest.c
> +++ b/mm/memtest.c
> @@ -2,6 +2,7 @@
>  #include <linux/kernel.h>
>  #include <linux/types.h>
>  #include <linux/init.h>
> +#include <linux/kexec_handover.h>
>  #include <linux/memblock.h>
>  #include <linux/seq_file.h>
>  
> @@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
>  	if (!memtest_pattern)
>  		return;
>  
> +	/*
> +	 * Memory that the previous kernel preserved is not reserved in memblock
> +	 * until kho_memory_init(), so it is still in the free ranges here.
> +	 */
> +	if (is_kho_boot()) {
> +		pr_warn("early_memtest: skipped on a KHO boot\n");
> +		return;
> +	}
> +
>  	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
>  	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
>  		idx = i % ARRAY_SIZE(patterns);
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2

-- 
Regards,
Mukesh Pilaniya

