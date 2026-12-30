Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620100;
	b=hdUKcvEIJAHcTCCNpmT76KkmOILbd0YIA3J0da7weoeSZ/ryLBjo7KxpG+EWYWdzwO/W
	 99wQvdrnmwt/03a2u7IMZL/37JKM8yNuJmWjagENYuFMSYbxTpnFjUgMJPx/S2efa30bu
	 4wBxz6/VMrM+EkauVqD6f3CFpoBLRTby/NEkwdcGdtMnleMvZ6+imtd+au+Pwdd+1aLSh
	 xGoaqxBcXxNjtqm/v12GAWEky9JPonvWOhv5Y6jdu21s5sVwWnUj3rwUnHljFfsL3iqmz
	 G6YQPVdisVVqmB5wPTopHAbMQJ1q2fGl/mjjd6glolwTkMUw1ivG080J0pavwo0+GQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620100;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F2dj9viqET/3oXokQyydocZpL944u29Alqg1LDmVHxo=;
	b=vN6znRUJ/rzDdrazYAnRZHkiy1rr5YSendrM4rNXR6vNfiPKxtC38ZlkfFEd+m/2KwgW
	 +UsTpX7vw0rdcn0y47zozo8EYFsLhDUtoBmxMRgXopN0Xhws3+71OzDLEVrBZO0HexlG1
	 fn6oBhbzpctdVURilZNety7CPCvreoD3BizYou3FPFLUxoXUIylo8ohVPlGSh5L8iDBFX
	 nfPxwdwzbJH/p3d/6L9wP/xr5Bj+M/csgyUlJErCAoL5KAbxn5pdLLe6gkN+Sr/wO5m7u
	 crij3zcE5od1QA9xBdi38oeooyQAygraePmSnh7Z9btISME0eu3ijYBnsuZczx+0/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oLb1kTyZ;
	arc=none smtp.remote-ip=91.218.175.166
Received: from out-166.mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E06606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E06606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oLb1kTyZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7rhxAQ3XsZ7jSaZg134EaOFu0oIjU5uJMFNBxVtmigE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620098; v=1; x=1799224898;
 b=oLb1kTyZ0b8EamC9flFqNXUQ/txBz0Aeim58hV9VZcepRk05OKIx3q0K05uuHjyIvsrmWaVq
 ZWXXHMvWzbJsvZfGXs5BEHbHwgeZa6mttsnhjrtWCrFoxBak4yud6RPKYmgXli+zYaJVBQmLWDB
 LcPYWOp+v8/v6nM3Yntv1Pe0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2fd0956c0947de4b;
	Wed, 30 Dec 2026 08:41:37 +0000
X-Mizu-Trace-ID: 2fd0956c0947de4b
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: Jingyi Sun <1045704958@qq.com>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Wed, 30 Dec 2026 00:41:18 -0800
Message-ID: <1b670bdb-3eb5-42be-a242-38c39a91f76d@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
References: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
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

On Tue, Dec 29, 2026 at 12:46:29PM +0800, Jingyi Sun wrote:
> In struct location, count is unsigned long, yet slab_debugfs_show()
> passes l->count as the 32-bit u32 divisor argument of div_u64():
> 
> 	div_u64(l->sum_time, l->count)
> 
> On 64-bit large-memory systems with SLUB tracking enabled, if a single
> call site accumulates >= 2^32 objects, truncating l->count to u32 prints
> an incorrect average object age and triggers a divide-by-zero exception
> when l->count is a multiple of 2^32.
> 
> Use div64_ul() instead, which performs native 64-bit division on 64-bit
> architectures, expands directly to div_u64() on 32-bit architectures
> with no extra cost, and returns u64 matching the existing %llu format
> specifier.
> 
> Discovered by a deterministic static analysis scan for 64-bit divisors
> passed to div_u64(), validated by code inspection, and compile-tested on
> x86_64, arm64, and 32-bit ARM. Not dynamically triggered with >= 2^32
> tracked slab objects.
> 
> Fixes: 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to debugfs")

It seems the real commit which introduced this problem is f8bd2258e2d5 which is
very ancient... Back then, the function name is list_locations.

> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  mm/slub.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index b7ed6a8..daa9529 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -10100,7 +10100,7 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
>  
>  		if (l->sum_time != l->min_time) {
>  			seq_printf(seq, " age=%ld/%llu/%ld",
> -				l->min_time, div_u64(l->sum_time, l->count),
> +				l->min_time, div64_ul(l->sum_time, l->count),

LGTM.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
