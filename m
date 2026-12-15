Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333649;
	b=yObGYGNvoA9qTJqkEGMnZsJdGn0sjm+PhacIuesl6+VIZu3E186vdPdDKDgczU1yd2dN
	 1lvZJt6C5FYrg8pMpWsBQoelrdNxkZLO6twwDf3UtLhGZ5TWvblO/ZFBSI+Bo2tovkTiK
	 LGaFKgdYizLm2XZ5wd/pAUwMeXVr3sOVLXn9oY3GyswbwSfQdUfklsyWqNrqEXtyATNQg
	 V/Go6wOb6o5NjguNSwV3mzfGkX62ZbFiJgVW8ykhsk7IpylXoH/Sz39LijzmcXamIwLiu
	 u+PdRCwj8bWetFBFDXwBDNfZf590vVYKbBpNSlICAlUy/vTuspgEb1i7x8WhREV5mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333649;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
	b=etvOuU8fG03hGu6ATZ8CdgmvoM+X6JucasGxdnNUr/E00GEPvPWuWR3C00aeUoxdG6og
	 KqbKjf+ov4UKio7kte2lWiT0Bu6XSLsBaBaZeBrIMaHCoVMv5No9TWqN3FOy9DDtV5u00
	 fyatQfsEkjKzrCuLIF8DHnMBNmLV4gjwM+Qwgh4tOzljgd1B+tS2M/08LZWkq+Y2C+vEx
	 1WbODqshn3euR6T+7sTbkMwUYAdLJY+nynxVkiu55+Vmb2GqiwRnb8qOGO98sblAYeW4N
	 GvbuYajiHBEtieESRCZnbfdU8b3x5uTl/28fq+jwh215jDbhGzWPMnH+g3bK7JFXhoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F2qkf60H;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mwwjn5Cm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB297606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F2qkf60H;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mwwjn5Cm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797333647;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
	b=F2qkf60HbLgP1Jjr+UzAnoYeVl//pt1wmFW3M8k/nHYcYOdmh+fai9g4ptFhSk+GhYszKk
	/OVGf4KiGh3U/OVVeqHZDkubykzTjMzTo1YfBj1yympIDjHN1gQu/JPaKtzw0jqF/tfsou
	0zI79lMz/MrWZZl8b50iV9r1TX4cy9A=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-414-BKdkM-rKMrOPo4ELcg8ixQ-1; Tue, 15 Dec 2026 11:20:45 +0000
X-MC-Unique: BKdkM-rKMrOPo4ELcg8ixQ-1
X-Mimecast-MFC-AGG-ID: BKdkM-rKMrOPo4ELcg8ixQ_1797333645
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso7646695ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797333645; x=1797938445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
        b=Mwwjn5Cmfk3MpUJyGjNVlCZ+56kEWtt7gY33wLNO0zVAwBhHkGDAXum+kDCjfxcJdB
         QOJbhQm53Lk01lEx9BEbjbeMhrNPxkc0skwn1rNzFuAlLdyGt6Lk2vQibTtsqfqplqGH
         mKUEY0rzTpCO0t+0Wmb5cizikeudwY6Mfs+xJbQtaHGLeWvwwYIAEuS0XEZEd614NkUT
         cRiUDj/nF86ftUXmxqPHm3WiCT6rXAaIQjrCt8rijTb2Bg4mwSNILbtaH5BPS58OFERL
         IAM38ACFPpbukTfaueSzyYchFFQgRXVHPBXd2a1RumB8f2D1zdEP3Qt8Wqi0RvXetQ0Q
         x3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333645; x=1797938445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
        b=U6DuRYVOIaT0uWKc9vT8o/gc1L1dgxkSnqu3I3BJUczxf1It8vnocvG444h8qMlx6y
         b/y6FF/mmg1S0kcWlh+ZoIP2WLHvyhd/cBzPcq9pDBDD9ZO0o/kvbRvdfLj/mC2D2zu8
         x0/WS1twkrjVarZF0k5/7122+U3vIwd6l1B/RPOxSm2Rgwo9ty32GxFmKD9vZnQZmiJ7
         pny9S0kTm2bjKoChieV7IMUuKk6Noj4873WW8zyJakFOAqlw7ORtqOd6WO91b4oXpmiP
         1gDJgdL7Bb+HGUusHyb6YTzHNenxNgsHGGi9js0qcZk6U0jBxEzj7LzWmDXQ9tPuCdhM
         6dUQ==
X-Forwarded-Encrypted: i=1; AL+hErGGhft5EmEpMk//J3YDv0dtZUP5wJeto/SUxvNsI/saCDfp5Nss9H9RK6gkkddwUFL49bOlPTjseqPutBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgkLqivPt8U7zmUWoIpC2kESvmtHJIBkZ7Mmo2fG8oTvbj/C4Y
	UAORua+UswqXn7Xao+mPrwBKxD6HOqBWigWXaqPe19JMVhekvDcqZMjIim7SsKhchyRMIHlgcQk
	IufabNAQcaUyCnBkI40uH4Px9RInIGV9DVk9kqvpEddHSfxcnctC7I8FfqTvNVSGrHw==
X-Gm-Gg: AZFdTZeBEJJW2GoeoXp4AyRcTqJh427jqqLzEf9oYdxr1rqWNNALUp8Hauo3VspzryJ
	NeYWL6pq1QqEq4IdyuNqYq6pWs83ksulWB7xVIjtNgq0iUFlqRXF52HEha74ZV5S9bfvAuI3fK8
	VKnDzMpc14yGxtnu/LGwFepZkDTWxrNoirT7DBNBDjtnf63FOwkdEY+vdnKRoC8qIsbpjyHgV34
	WIPTVVRIIOZH07r2CH0FydURLGkLOvdO9tGt4SiPx1hNSbZxnOtXu4bPQydJgJkGSSXkbAzYmtF
	zSMEl+ncIoqQ4bQj5h7u+arh5siKMBHBmvFD2hRsTc7QZD77EKGf5dvyZojqNBmDUmCe6zkrQe7
	xghk6ki9fu3/7kFyV1TCsx9G4eyXNuQWpcfKd23UIMBqCHaxRK1QNAP3FAbbdFADvmDQ5I++z8q
	FENDkR165mqImuK8DXTrCVjE6rjkCp/3Oiwl2SorWhWKBkvRYrn8jyiss=
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18344085ad.1.1797333644738;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18343895ad.1.1797333644265;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm16100585ad.49.2026.12.15.03.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:20:43 -0800 (PST)
Message-ID: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Date: Tue, 15 Dec 2026 16:50:38 +0530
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
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
To: Tarun Sahu <tarunsahu@google.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261210074617.442306-1-tarunsahu@google.com>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261210074617.442306-1-tarunsahu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Tarun,

I read the patch against linux-next; I did not run it.  The flag looks
right for the migration target, but the comment and changelog promise a
bit more than the patch does.

On 10/12/26 1:16 pm, Tarun Sahu wrote:
> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
> and MIGRATE_CMA (including KHO bootmem) before preservation using
> GFP_USER | __GFP_NOWARN.
> 
> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
> migration target allocation (including order-0 folios produced after
> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
> left.
> 
> Preservation is a recoverable control-plane operation. If non-CMA memory
> cannot be freed through direct reclaim and compaction, failing
> preservation with -ENOMEM allows userspace to handle the failure
> gracefully instead of killing unrelated tasks.
I think that is true for the migration target, not for preservation as
a whole.  memfd_luo_get_folio() fills every hole with an order-0
shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
OOM paths are still reachable.

The vmalloc array/realloc and the KHO metadata allocations are
GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
.preserve() never returns and a memfd that another task still has open
stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
to the migration target, or the other sites covered too?  Skipping holes
with SGP_NOALLOC would also remove the biggest source.

FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
mask, and before that commit memfd_luo went through memfd_pin_folios(),
so this was OOM-eligible before the Fixes commit too.
> 
> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
> full direct reclaim, compaction, and retries, but skips the OOM killer
> and returns -ENOMEM to the caller.
-ENOMEM is right, since migrate_pages() failing does return it. But the
comment makes reclaim sound more complete than it is;
__GFP_RETRY_MAYFAIL just retries while reclaim is making progress.

> 
> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  mm/memfd_luo.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index b8b995f65e8c..91aa938299b8 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>  {
>  	struct migration_target_control mtc = {
>  		.nid = NUMA_NO_NODE,
> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
> +		/*
> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
> +		 * instead of invoking the OOM killer.
> +		 */
> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
For an order-0 source this holds.  For a large one,
alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
__GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
Could the comment say so?  The OOM part still holds
(__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
here would be worse: the hole allocations before it need the same scope.
>  		.reason = MR_LONGTERM_PIN,
>  	};
>  	LIST_HEAD(source);

-- 
Regards,
Mukesh Pilaniya

