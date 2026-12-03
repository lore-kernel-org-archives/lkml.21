Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265379;
	b=qBDksvWR0QDiB7ES7QP8PSdOt0i2daol3NyCDogWPsHYJA/k4WPU0Hs+4GeQHwIyX3qz
	 MNJEMAo0FMuxrJJlASYDvLGDGXfWqJJf+BNrx12d+EfDEshn6PQMNaN6grdDcvK4WslD7
	 /CDk4rEoljE/puVHydvoUBQFCH/Vw2ne517w78GqHZGsSRD1JOkJmMd37oETH26nqQgO9
	 F2DEsb7EwIaQa15hbFAqYVAkpghcbtvDdbd4LovAG7BcLqv0H4UM+tYD6113MwdM30GWR
	 c2+mdjJhqWOUMD2v1AE7OcN0VFfg7hsHwYUuz4mHfEvg2zywCOxEGJMtBte9iUrdiOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
	b=F+cP2yZBj81WqXfNFFo3BvFqbOrJSpjb+ELddinPbIoeyW+aJ7Z8YTpn73aH2OrSZXAe
	 nYT9a3il3ha8THsqAhtKCXUMGg3Xkq1co03XIfPsKJALtHyyrC9GdmkYqnYA1f5/JZ476
	 HLFmYej7+hPsKd+D+dju+JVKt2X+2sMegQ6S5IbdiepyRWfxGFMPaTcGNR1oZvMiz8Onf
	 EelS5axXZPI3v3yitosUC+GVBNkO5BRo5fvCy9KOddmo4JpUhPqgw7Qh5QCBqxP9GA+ws
	 /4Bme0S34xgJ6jL/EGE7cmOBhpTl9scbKQGxTnr9LPApXLpP8sO9PRqn2QPS2BKM25A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUssh9dP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DE5606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DE5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUssh9dP
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so123193205e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:36:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265377; cv=none;
        d=google.com; s=arc-20260327;
        b=sgCXsf6+6vq43dvXRMnbp5BUGPXLNz7H6jMT2WordqH3Zp8CC9otwiVJoaPVsPQFDD
         yKMY8hdWKHJPNmbk0cQCSRxk08TU3aGD5y5oX4pWEIrEwzo7IPgcolfGjhV4R2ca19RM
         gBrLCOZyXCCnqpB3iK9gPlGfuLz/A/lDZNQfOsVtRdQHqIulXwCqHsnscwQbIAxKXIi2
         DX76fdk/hAis2sms6HjZvYLRNtgZDcxQumwphR1OM2qD4PcZTvylUQnoee9rDvKsCfVy
         rg+sDRoKCfeyO/eFno7z5i8rZT0F5LbdFwjtUW8X6/v8YKKv5idxw0tGoYWsGufFNIRs
         mprg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        fh=x5zB8OD9UCgDS7Jqesxe4Nz/COo+BG1Y8BGKOyn1jgQ=;
        b=fpNAc6801z2wUQe8xsAnOQ2InMCLtLW5EizOJ5HsrhTGGjgqYBAE4O5sWFt3M31/Ot
         k/nV6rUckZatPkZbb2KN0GG2yUBqFzhPOsVE5sEDbPTsOU42nBCDQP/xXmxpn7aP7kLy
         +80slMpTygAc1mflrpEl9E0dYwSKQ+WHu9ZC06pdrjhODa6bjsL9+s11p5V5F7HVHOQw
         4qczn/HtBKUswlGoEfPJma92ZbecqYbz67lg9jRdmjYxURNhjlbmQUr2v8TlG0gthrIA
         bsYT7l5+3YriqWRjGVq3hWGm5ZATDV86MwDBsIecCogUXuvzuJ7tqv3G7kOIpjiGs4TR
         al/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265377; x=1796870177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=eUssh9dPQxHYLDU6JOZ9gKR6cpz5/9aulX4vz4HSUDhFCSM1ebQ6GswukZsRLMRZEM
         BcZqEQNDUxl5djoN24w7YkcxMbFs5ARQSQrrMSw2+uC6kih57ZAmtztvTyZneAmaf31n
         h/SbnUPH4Az2SNx8axQe5rI34BoXSNlQmy2ja9RTeIENGo9Lqx+n/rn6hqtZ5Cdw9as2
         OK89JfN5bhhCPQAUsW81MlmvJBwqgtwlkveQ69iRZhbhb7HFqIE2dn7IjRCCKGQnhSDD
         sRh8dOilC5jH5780ZPQMAe7B3dLXUMfXYT3nbLWc+b8XtL0q0rlWdGf2REmxU9TGYdE4
         75yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265377; x=1796870177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=t8VOdJuetIj1WUOtODoO2BfrFzYaAuhfmFEwb97OdMhzYu2zi2eLwHSASkX5BxPSHy
         WHsmULf16g3qN8dywc8hIGMm/p70YDa8cfe7gY7mve/YHrUZK1nqsgzwctDLvWekZANm
         /yFkAoDxs0Vq8284t1Apdxfq0Y+abL7BxPpjASLW5nsp/nrTTZT7BvM2WjS44CVMjGJw
         2h5HGNrzouOx63SZaklN/ozbACJ/T2jBBlPZHccIkkLa5wp8r23geFf/ayawaLmdS97t
         zcmtZtrwHFnIO9ELXolMyU9IqZXEMgXI3tbkIbIZycjkSJt4B561HVbseIqFggMZDRSS
         hKSA==
X-Forwarded-Encrypted: i=1; AL+hErHJ6g2TVyYMAX2qqgZGDVibnYrPP+rB45MP1iFCZUbbjTfQqfqLAWuqgUD7Tkg0L7+QzZqEJH0HMiN4TO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qQLkNP9IMKlg9TRU2pmsQXUbB9ipVEKuvFcnMDxvG01cmhbjp
	PTFpHiRET/fOgWnYGALulzaO0F3xUVIc2uLdchHqTtv6T/FJTFd+u8etms78BsRJBmpXv3ebG6m
	Yl21fw0ns9AK7b+K0TKmhw+g38zKZfjM=
X-Gm-Gg: AZFdTZc+wNslNLfwrf0I3jJSYj7+JzaA8SCbIkhv48GrwuOt5VsnTR2EkCHkkP9MbIC
	m2mIi4EjHxl2GNFAUtYxsCUup9PG9WrK39/mgnpqvryzj+uSHdgjXgr/2eXlHUHD/VsHXkieLhK
	e4KrQWsWPbpc/9DFyacRCHyjnvlibPO7sNx1WooherYQRXxeM7BXL0VR0vvDBjy6JPpEMBkiY1H
	9KKPJiK+nmRgttbgGjC1hyfQxSr9uJqv3y3gHAyYQD/iG3wLUxNYuhqOvyQU6klk4wnPNcv5PkF
	tKbrNpt6XKBB5f8fNhUFGjKkNv9wQhQ/mcOTU3VYEU4Asm298qnPMNp1LWfgWZqp33mNwJ75mm4
	Oqol5kEJT8KRLv+WsO59DCnjJ9xfYtti8NmdWQA==
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr809276495e9.24.1796265377288; Wed, 02 Dec 2026
 18:36:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com> <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
In-Reply-To: <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 10:36:05 +0800
X-Gm-Features: Aa3M54pQ78yAGzdVb4jAp9qvV1dhLdy_0rWQsmzjlJczaoUr72JbVBBYZGaoaLE
Message-ID: <CAHKocdH1ff59HfGs++agfd9hY-qzE+YAGiMRhAvVYuhwxo+sTA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up huge vmalloc
To: Dev Jain <dev.jain@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 20:10, Dev Jain <dev.jain@arm.com> wrote:
>
>
>
> On 02/12/26 2:42 pm, Wen Jiang wrote:
> > From: Wen Jiang <jiangwen6@xiaomi.com>
> >
> > Huge vmalloc (VM_ALLOW_HUGE_VMAP, used by kvmalloc() and vmalloc_huge())
> > has two problems:
> >
> > 1. The size is rounded up to the mapping size. On arm64 a 2.1MB
> >    kvmalloc() backs 4MB, and an 8.1MB one backs 10MB. Besides the wasted
> >    memory, every extra page has to be zeroed on allocation (with
> >    init_on_alloc or __GFP_ZERO) and freed again by vfree(), so
> >    allocation and vfree() are also slower.
> >
> > 2. If a huge page allocation fails halfway, e.g. the first 2MB block
> >    succeeds but the second does not, everything obtained so far is
> >    freed and the whole area is allocated again with base pages. The
> >    time spent on the first block is wasted, and smaller block sizes
> >    such as arm64 CONT_PTE are never tried.
> >
> > This series allocates and maps an area level by level, e.g.
> > PMD -> CONT_PTE -> PAGE on arm64, keeping what was already obtained,
> > and stops rounding the size up, so an area can mix block sizes:
> >
> >   2.1MB area on arm64 (not to scale):
> >
> >   baseline, 2MB blocks available: 4MB used, 2 TLB entries
> >   +--------------------------+--------------------------+
> >   |         2MB PMD          |  2MB PMD, 1.9MB unused   |
> >   +--------------------------+--------------------------+
> >
> >   baseline, 2MB blocks not available: 537 TLB entries
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >   | | | | | | | | | | | | | | | | | | | | | | | | | | |
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >                     537 x 4KB PTE
> >
> >   this series: 2.1MB used, 11 TLB entries
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >   |         2MB PMD          | 64KB | | | | | | | | | |
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >                               CONT_PTE  9 x 4KB PTE
> >
> > Patch 1 extracts the mapping into vmalloc_area_map_range(), so that
> > an area can be mapped in several runs.
> >
> > Patch 2 adds an internal VM_HAS_HUGE_VMAP flag. A mixed area has a
> > page_order of 0, so vrealloc() and is_vm_area_hugepages() use the flag
> > to tell whether the area has any block mappings.
> >
> > Patch 3 falls back level by level. Each level takes as many whole
> > blocks as fit the remainder, and since the level only goes down, every
> > run stays aligned for its shift. It builds on the vmalloc batched
> > mapping series [1].
> >
> > Patch 4 stops rounding the size up, except for VM_REQUIRE_HUGE_VMAP.
>
> Just for your note, I had tried this, but with a different motivation:
>
> https://lore.kernel.org/all/20251112110807.69958-2-dev.jain@arm.com/
>

Thanks for your pointer, I wasn't aware of it. I'll add a link to your
patch in the next version.

> Now that you are doing this, and with some vmalloc-vfree optimizations
> done in the past months, we may actually revisit "vmalloc-huge by default".
>

That would be good. When an order-9 allocation fails, this series keeps
the PMD and CONT_PTE mappings it already got, and the size is no longer
rounded up, so enabling it by default should be less risky than before.

Thanks,
Wen
