Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136666;
	b=f1kCBwb0CytjaEvwDlam1RZN7GiewdKqUE8IUWKNFYpbZmnENpeGpz2nxFcmn+lPv9Fk
	 pmDi/ULHa2C/Mzc2Cdaa1uBKF5W0jJo6EktTE+KAYrdwunZP3PsibwYmJFrBa32ydMVaZ
	 4Nf4DpKYQEWVd3Vm9dmGYodNxy3HtcCb0ey0F3ytCQsUrpsUT7nO6cbjtlefQNT8i3aGX
	 TbWTi258OZ+AuUpZr0ie+C5fZDDml9+BNFmqZyA0AUsCMpm/9x8t08SxE/nD+vqgMUlB2
	 6GtqVlQ1hc3c/Mdmn0xVumyexYEuqZf5GxRitljPC+ZhaNsdfBS/SoIh5e8LMUMyeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GlYX068GjVaemJylXe2VXvc564YzZ5G/BSoenEsxitE=;
	b=bDiDcxqaHnm2nr87nPaHjhqHQy3PmyTSp5A6vZtVgmNifDQNyG+WuWv7Op9kueI7LL97
	 nsNVHtV57Mwp8vfTbeyqSj9dP8VPq/A2QtVyf6XzI31rN9S9p/upR/E5PY0Eim7qx9Bjr
	 5cvrSUPYnz73xssTVwl+RHrxv1d08BDTHdGS6f0fJijGcY9P+2Ffbj3drWwNYAeE5S7tz
	 mnS+6TGyGK5Qch2PZkOPXKc7Xq4oNqAFaSMy2pJ7wY15I1gTbcpSyLlEHlc3YWfqMUpxq
	 XugH46vTOL/l1iQSPqCxwWlE3n7uHS3S2U7BC5vLvURZBnTdfOsegqimghWCjQ5BhjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fIa49+OA;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E169606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E169606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fIa49+OA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4o08eqbS1sZX05MH17k3QR7jDOTovU6YmCIx3VPhtXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797136663; v=1; x=1797741463;
 b=fIa49+OAxLwCJkDGkLAk5GhlKxnuv23bILBoUPujIN/kEh74bW7e4Gyb14zAHehhdMW7vaLS
 16ctqxSAye1stwcp1PckGObyZ47fq3HaHOfCRRKpXF4qt8u6ofaVBD2z0ersIg6UduKv0BMCewh
 BYrm+ei3IGZtVJ/su35RijPI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aff88e750046480b;
	Sun, 13 Dec 2026 04:37:42 +0000
X-Mizu-Trace-ID: aff88e750046480b
X-Migadu-Flow: FLOW_OUT
Message-ID: <6f712cc7-2bd3-4f7b-9929-d456f03c0022@linux.dev>
Date: Sun, 13 Dec 2026 12:37:32 +0800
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
Subject: Re: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage
 Vmemmap Optimization
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-2-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213040601.93822-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 12:05 PM, Muchun Song wrote:
> HVO no longer refers only to HugeTLB vmemmap optimization. The same
> optimization is now used more broadly for large compound-page mappings,
> so the old expansion is too narrow.
> 
> Redefine HVO as Hugepage Vmemmap Optimization and update the generic
> documentation, Kconfig text, and comments accordingly.

Make sense!

> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   Documentation/admin-guide/kernel-parameters.txt | 2 +-
>   Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
>   Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
>   Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
>   Documentation/mm/vmemmap_dedup.rst              | 3 ++-
>   fs/Kconfig                                      | 9 +++++----
>   mm/Kconfig                                      | 2 +-
>   mm/hugetlb_vmemmap.c                            | 2 +-
>   mm/hugetlb_vmemmap.h                            | 2 +-
>   9 files changed, 16 insertions(+), 13 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi
