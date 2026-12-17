Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511751;
	b=jDseJfyAixtSiPVo+6r7pz5LGMxZnwb4JLQHcTlHnk5qBmIVRkKhxJ8MBH7kuR0HypTO
	 ZxDx61ZPWnMTvmxGr1vUOjV34sEnyAy6p3jH5v3NE1jckir+XiGvIPCkoWPCGP9yHUWm9
	 2FD3rrYsj2z/ILX14c1KxdbfQgIUt+Q6A67UKFk2qFx/dRlP8Oj5UYsHU8kAVlGRJS4Fy
	 9Zk4u+bDeXk8l67P0nIOhgDLHwYgBJTCHiRGz60nMKM0Kof63iOGYjv115p+3NNAiWewh
	 P/rRfIZagFu7G4igqqlObgCgyfyA0I4EwGLa5z/Quq+/nG3IuAfjWK5NmiKBh40Zwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
	b=JaxdVXkPqmdbtcHOsv5cD2z+U7UG3YndC2qKXDJk2GzNagZzlv7l9OTrgkYTxNCAKY4c
	 GdPNntJfSmcE/oDsSRhyIflWliHcVubZFFcMs6gwmB7qVA3m+4HvHNfSqwcGFHcIVrcFh
	 bT0G3X/Dst0C3IaBOGvawrrrVMqrfsRRy6gsgl0Q8TyI3Z17aPtiA+4MoX/09wnYRjrA5
	 tO8RyWQ/C/sLKQTIjpgQQipeWP01+ohSr0Uczofl/s/dgGf/QofelEoprijQYb9Ow4KI/
	 Zb57XxUnAe+SPzmf8u8bMkhX8jY53fJaf9mEM8d4J+gHjTsyvPQnQ2rZQjT0EsWNf4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ComdLeVT;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58A5606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58A5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ComdLeVT
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91f0274f88cso7122866d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511750; x=1798116550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
        b=ComdLeVTkP11LO0MtWgENZDjk+qFRusx18ZCAlR82M65DRo2PR6H883vvHqoKHebdo
         VbIF3zZW/gANETXdU8rMvugnuD0FH+hER3melHuQZlaGCyT2DSbDo+78OwXGcd9aX6En
         o6RypMp4IM6ua42QLh2d83w41GKk0RSoJ+/yCT7967UCRxEgR6dUat1UEepbxhwkGFER
         3oT7caQc+4vYOsHvws/a4GYrJ91kHGOPupzCQ2yFUb/+NWSY6BZAbfPx4/w8xK2lZxnM
         u8SVkEUm42itxPa5FTuhYB8qx+Wg6oDx+3B9R5zzTf85GsRY9k8anZz1S3KzH/Z52ouJ
         mEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511750; x=1798116550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
        b=gV/1cxErlzhBFv5p1+dDTBsZ2dnnMkE8404MiEIwHPctMEAm8uSxH4Ae4PRud/GRI6
         wrvyrWfKNSiYa8r0lt7eibiNxUNUrUA4nuL7VBnA4CG0HhXG6Psg6WL/tkBE7ynGXlmW
         WofrUM7LWYtsYM/aRsWhCNrq0OaGECred3zYfGUYnC8LDuIX76SOv2EPUWfR3zu+z32q
         VvGm4nfNOjiNENayhF7P+KkQG48LwjNpAhmmb0cY+Nj7avwxKSkrjeG+QFiKvBK5pkkK
         f4v0E5nTTo23OV7dEklcqepRa1N7zLxIQT6Mh6Xwt802DoB/xq13xsQA0TXnSFXkf8Gt
         qxRA==
X-Forwarded-Encrypted: i=1; AL+hErE7lP+ruODtZqtkVzu8LWUFUE/A6X7ElEUP4LXS8YdA1FJCvCXGCJlZoCQxVeF7JX0hPOgOPn+wGucNHgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Apv0K27f3qO3jLb34nnzgvbgkPn7Xkw0Lm86i6ZDwncbWXxA
	Z+ZtfujlS6CNpuCT2Gb7RXYNI5SH0pEE3hYd2ciO/Dyo7rXcR3djpUdd
X-Gm-Gg: AZFdTZfaIFWrASfSV+m+WA6gxB7nfPEXZLkbM1bOLQQwS8Mkl6IWX87hUOJ2xdCV3xe
	F66Ue65awULCXhGCXkPK+SKag28WYQ+Zdl2iPaxkNjq4nSS12EFyGWR2+EU4MB2N3nozjO9WdQX
	QQm8hIomlFCZLmQ2RzfqNT7bsPgfV3xcn4gamxWTOEPpYKugQkuKTNy/K8XgzvIwKSKse2drTQP
	ovTkzJgraFc8gTez+0zDTTAxI5WEXJV1eEpZHCzrAcBtZ9URiGg8J5eU+YYxfy1vsrNf1m1neVg
	rCakWzCBKDqIZ17L+MQuWoXHNCnTD2+dGgnEFun3W2BtTecLHjUXv2kISQXPIVTsAkPAP1n7Vk2
	qx37E2611qgQ40t4PM8X2OFfgIyb2TW2Jxl2rndnlBrEqzkpDdkc+utDwX+wcocIFx3SCt7FXPd
	KhOqUxF0WSDxh4qNoOaf2aSGRUL/9gN4JtL41CtXwFOzXBpJ4QQP/+rKKW4iOhzfPKkzrLXQ7Dt
	BjpOcoyJfZZNUP7PkEayxqySiCHopUrOrbEL0PfJSBsyEQPnmnZtNhOoiC8PhYIpPnq3QsrQqnR
	NNNa/3zUMNmt/4QJvSQQ2txBVdZ1mA4UiOjxFROXQzz5OdW8ELjAqSq643Xu/EMsaRMUh3+WP4B
	MJMgqBQ==
X-Received: by 2002:a05:6214:448f:b0:923:e74f:65 with SMTP id 6a1803df08f44-9245338e5a0mr32781136d6.44.1797511749686;
        Thu, 17 Dec 2026 04:49:09 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm43307996d6.14.2026.12.17.04.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:49:09 -0800 (PST)
Date: Thu, 17 Dec 2026 04:49:08 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
Message-ID: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:40AM -0500, Gregory Price (Meta) wrote:
> On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
> maxnode == ULONG_MAX returns success but leaves the mask untouched.
> Rounding maxnode - 1 overflows before the output-size check.
> 
> Check the bit count before rounding to reject oversized masks with
> EINVAL and keep the copy within the existing one-page limit.

An easy to reproduce issue, although I guess it's not likely users
will actually run into this issue in the wild (unless people are passing
maxnode=ULONG_MAX just to be safe?!!)

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced in a VM, get_mempolicy() with a nodemask and maxnode anywhere
from ULNG_MAX - 61 to ULONG_MAX returned 0 and left the passed mask
untouched. With this patch those calls return EINVAL.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index a126c3292727..bc05562ddbbb 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
>  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
>  			      nodemask_t *nodes)
>  {
> -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> +	unsigned long copy;
>  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
>  	bool compat = in_compat_syscall();
>  
> +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> +		return -EINVAL;
> +	copy = ALIGN(maxnode - 1, 64) / 8;

Nit: Not sure this move was necessary but I guess we can skip some
unnecessary calculations? (But maybe same for nbytes?)

> +
>  	if (compat)
>  		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
>  
>  	if (copy > nbytes) {
> -		if (copy > PAGE_SIZE)
> -			return -EINVAL;
>  		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
>  			return -EFAULT;
>  		copy = nbytes;
> 
> -- 
> 2.56.1
> 
