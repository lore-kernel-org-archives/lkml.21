Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913402;
	b=s2S8/LCTilrCEp+G+55HJJFegaSugJ45moO0grXKpuZRIWBUUJDxKgkZZ9Av1g92S2/m
	 +uwy12bVMtRaRqEyuezcg1L142rwGmbkP7m0fcWKinLxQLvp82dx65MVz6wdZX3o0kBvo
	 nWR9XChBj9diy5InJbr5WWUlK10zHl6e02e0xAoofn6IMfeL0h/LxcWhbpLpyB9CJak2o
	 zT2dV7zRR4HGiPuXCttuQyiNNm513ppE5En38z0UO9BcPyOWudlWdLS5dkx2CvHWSu6YS
	 6bq32K2ZHpQDY3nbaYdnUNYuhTEO6acNfKIC+Nh4xosFwI237zsQbWKkQIcH19XcUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913402;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=e/TmKGdgXzyIwWLNnIhYkDQ/zlQ0akUWM0uqpBU0pmg=;
	b=WWAn+RswN4vKT0wU0+iNYiH9f0PXYbAcKPn3AgAzfyFZaLjs9wtvDbgg6te5BnEEYCDX
	 PnExofHA1n/y5dBa9AkHqe2KEifCMhSHCgC7mP56ici/BgKv4s/c1z7BRvfmBAXsHoWdD
	 uOi685KQqct0vA0ziSf5ZbERsfyqU5d0jVOnp9D1rZ2g1mwYibR5b4xfLZAanHJaYbQEF
	 KbxCxPG1ninLarUAheXcwmcIlDdI3ns2cFOGfYw949x0JdzH0r5VK93MjePpNIRvQa2l5
	 fbE4bkr1uMJjPq7xb/EFxrBlTg0mKO8kfh8HvYHzlHDJ8ltGLK4GZSJIpmTyDupzYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fBvaCuXg;
	arc=none smtp.remote-ip=91.218.175.37
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BF6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fBvaCuXg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+CPZlOvAo9BdN3zOuoYAbRtZSemo9SWz4xQRHJ38vNU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913399; v=1; x=1797518199;
 b=fBvaCuXg5nYF4vKIiX6svMOHBS/Cgd9rFTlEHNuvm/70RFcg89sD8EXyFrB7uYnTz4oiXrKD
 rn18gxqoTs5lvnhgClbLk8tOodYxGhmbRHVlpqb2hiNJ0lpUQ7qPjo2VRmxeTh5+z9oubRrPBsy
 0fNlfSve2lH0vf7lYRGthiAY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 20f6ac2c8e458857;
	Thu, 10 Dec 2026 14:36:39 +0000
X-Mizu-Trace-ID: 20f6ac2c8e458857
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8e7a7a9-a42d-4d3f-9ff0-bb6977f6e52b@linux.dev>
Date: Thu, 10 Dec 2026 09:36:36 -0500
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
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 12:54 AM, Muchun Song wrote:
> Hi,
> 
> Patches 1-3 make the generic early page-table paths honor
> architecture-specific allocation orders and initialization. Patch 4
> then converts s390 to the generic vmemmap population path.
> 
> This series is based on mm/mm-new at 74c1390e0574, which includes its
> prerequisite, "mm: Generalize HVO vmemmap population" [1].
> 
> Heiko's HVO series needs to be rebased onto this series before testing.
> Luiz, could you then retest the boot-time case with:
> 
> 	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
> 
> [1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

I can test it, but I'm busy right now so it may take some days.

> 
> Thanks,
> Muchun
> 
> Muchun Song (4):
>    mm: make page-table allocation orders generally available
>    mm/sparse-vmemmap: honor page-table allocation orders
>    mm/kasan: honor page-table allocation orders
>    s390/vmemmap: use the generic vmemmap population
> 
>   arch/s390/include/asm/pgalloc.h |   7 --
>   arch/s390/include/asm/pgtable.h |  40 +++++++++++
>   arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
>   include/asm-generic/pgalloc.h   |  11 +---
>   include/linux/pgtable.h         |  24 +++++++
>   mm/kasan/init.c                 |  13 ++--
>   mm/sparse-vmemmap.c             |  18 ++---
>   7 files changed, 134 insertions(+), 92 deletions(-)
> 
> 
> base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
