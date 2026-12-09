Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805822;
	b=JtFTxhZot8+fw49iGECeuz9/2d+VjP6fHWTuGvq7eA22ysfHH095vEtSXsorCOUT9Hh2
	 HZMp+m7VO6i9eOveoXt2bcnxR1/CxBqUpX0kN03yxX/8AuM6FK9bNUWK5rPt6/QSFRIZ8
	 WZOjJxDsCm2XATxc9iWE2OcLabKz9o9qvOV677XZgt18OvVXRssgqnb/iQl5S0Tqft5u6
	 B6oE4IyvnzWEhm2ElqwPXgMlDwZggeTN8AhPTscJEOPHbXqX/KZs3fJLSlZD5PaQ009rN
	 LEcAc/a1VVrSpseRQ3YDp5qbstUt4RKpF3ggs2gDeWyd7HxYaS0w/Wacjx4lRE/iwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805822;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UdlHaRPvjU0D0xNIS/leN2KuCbQ9XUmqdBD8XklUePo=;
	b=U8xRWu6gqe4B5KGmn1FMieXPKVUOzPkJex0LXTlLQhAltd2wOgLsVox16j44QswOSQPz
	 wz8f0/UfhcyH7M8wl6WxdMGUK2lUeVLS5vR6224nAXh6BajAJOEKDlDHdizWrdAWKp3X0
	 /bUHWWt+khbp2FoYTNwpksAkJwUfUMjBaBlE2zTSfMlyllOOMloMBIWGTqdNmogRbs/fe
	 tI5R+BMNWpO1+NzxrTiy/U6Pm065IsDveRuqJp/k5AtJQSedZfTqZgr0UGt/tVolGAK3Q
	 BoLEmBMlHtBCov/0z5yjYF1u3r3cZjhB6DB4ZBkKLf7/LDR3xqjtzh4BuCe6MaPPO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KQZp39oz;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD68B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD68B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KQZp39oz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796805813; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=UdlHaRPvjU0D0xNIS/leN2KuCbQ9XUmqdBD8XklUePo=;
	b=KQZp39ozhqoB/5yh39nGVfXDyLR7yeDii8ch7mz9bCIKQvPq+A9q2qtVhTwu0nh058XaKty2mMVu5wKJXWWNV7pv9xqNMQFN5MRIq8cp/bDmXz9s7kHfByf7T44cIwUf5Xvn45pg+hX6QpD58YQWFoXLlnWLaoF3rP8d0w2dROU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R471e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGt.loi_1796805811;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGt.loi_1796805811 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 16:43:32 +0800
Message-ID: <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
Date: Wed, 9 Dec 2026 16:43:31 +0800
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
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chunsheng Luo <luffyluo@tencent.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

CC David and Matthaw.

On 12/9/26 4:15 PM, Chunsheng Luo wrote:
> From: Chunsheng Luo <luffyluo@tencent.com>
> 
> A hole in a private mapping of a tmpfs file is logically all-zeroes. The
> fault path nevertheless allocated a page-cache folio to back it, which
> accounted i_blocks and, on a write fault, was then COW'd into a private
> anonymous page - charging memory twice for zero data.
> 
> This matters for sandbox workloads that keep a sparse VM memory template
> in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
> guest reads and writes its memory, the template's holes are replaced by
> real page-cache folios even though the mapping is private, so the template
> stops being sparse and tmpfs memory usage keeps growing.
> 
> Handle the hole directly in shmem_fault():
> 
>   - read fault: map the shared zero page read-only, mirroring the
>     zero-page path in do_anonymous_page();
> 
>   - write fault: zero-fill the already preallocated COW page and finish
>     the fault with VM_FAULT_DONE_COW.
> 
> Shared mappings and non-hole pages keep using the existing
> shmem_get_folio_gfp() path. The hole handling is skipped when
> mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
> i_size, or a swap entry is present.
> 
> Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
> ---

This should be an RFC patch.

This is not just a tmpfs problem, as other filesystems have the same 
issue. IIRC, Matthew mentioned before that we can avoid allocating 
physical memory for zero ranges *in the generic pagecache layer*. So I 
would not suggest adding this kind of special hack in tmpfs.
