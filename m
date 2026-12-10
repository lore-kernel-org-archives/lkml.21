Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861217;
	b=ujMkIPg3VeT+IRMew3m1NJt72UF8++HFblPs4BQJeP3xI5io5jTCGMXYUMv2+vGJP1gt
	 /bARdArgzu7+xfRo78HXeFyw7ifo7QaNMKVJPlING6JHC4nisZFCX2AXyB/0gzwMhR6ew
	 WUEupHFqU2IZ+QTTSHIGKiJHGVKOKV+uMTRtBGT3tFlZdQsjhBz6cZ3KzFxV7wvwSnHcg
	 L7oz+no1qtJWtatls8lWrElnF1lHQn3fgaZx69GBmJEdJ1IBAWOxymNzhbBeC/tAPRURC
	 115x76EYXX21F75pRFyq4gSvGDw/OczeKgxhJy0Rlih6DTKf5XmYxD1/gym7KGHWNIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
	b=fZJ6djaxtalWQ/pMFNqVDnJQ2f0ceDa84HVgA8EsDYa04AEtzziLtZF2R85d43fNj1sg
	 3VDwqWXsy5RSO+9uNUmYrHy7d2Yy3Y3hA7D18htacsR3EDzPy26IDcOyCQkWeFLHjbs/N
	 zST4yBPcy9CCiuhrxSah6N6eiJnIAGf/O67iMqm/O01qkaqT6aGJODUlN0c/0JXM6w3bE
	 fRyz1ixfk/iSwUJRRkOxwFQvKE2A6aYd4igfOA/BY/RBTCviQBSssLEfkveyJnFz4+w0V
	 47VvYbpsc+ywk696ssK+cCE6v3Z3DclmEi1lsp68NImMUbIR48TvEhP4oKFklKYXKLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0oyXdae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE32C606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE32C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0oyXdae
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so38811f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796861215; cv=none;
        d=google.com; s=arc-20260327;
        b=VGb777zzpYGLO8Gor1c49q1YjxepOeIfrlLtNd9+ie/Nu/+1F0vgih/Vnz36DAF/8y
         7MwS+8kLU9A4e+tk+7Qq0y+s9uL6M7483uhMTOwBISdbo81dDQA+LDeZQNPAKYlVRA7X
         lDVBT5pp+Iwy5KFMqilglbknD8MpAhI8FbUKk1mLxJvWLEqSSAifek3D0NeO2oOz8aZu
         SHJozCJUklQV1+QF2zabjzYYEhPzfZvE85qBak06nRf0FIWpr9cFfqAiK8d3v9Szf9g/
         x0DhFof3Kc0SueO2tJ+d3sersclfk/jbTL1bfBhzgFgjl5otGpBHtQMmDP49oj+JoIRE
         PIww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        fh=4RutwFOMkWc9xb8LznNDl89HHpGTwUEINQcLc7Em3+Q=;
        b=c+Tck9UZeg+0Iq7u0OjNzGzr/6c1ToeCF0vmK+akS0Oejy6QfVFalw2ghr5gpp7iym
         q1u4TJZyUok4cEiN+VUvuSS6SJ4mfNPoPWQwlDtuLzwo4+1AVgwJtlFoSYWeZ0lsH8XL
         XhpJvbwH2UHZacXWFgbHVoVehZyXl93ky/f4v8xktniDHX2oBD5k3RUFTrAyXhM6dZ4b
         yh6G59GePczV0m30Us8lBLhxHUItdrFbFw34PyZGqhC4EW8/KGekzQfaKOmDQkEltfQu
         IeAmkotSXNlD9cP8aMLatzmhZS/JiLP0ly/9D/NeYx85/O/cNHEgnovUmUU7WZjFO1wi
         Kxxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861215; x=1797466015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=B0oyXdaedLcY/wYKHqbMoh0PN+uhIz0sFDswk3Nu1LYDAKFCKcPV1hi+OPB8Fy9spt
         5eZkbL9IwzlcjH+4DT5p6n2kgwxI9MWQ0kLMNCHnZnE5p1U9HN/WBukqyUSDbS62KIB7
         LdKL6GkB7WWkdTT+L8amnEj/iJPz94wM8WE6i6igATBqx1fDk40qci4EM2EfzIHjvTi5
         8hsMqA5B3jYvyM1N+nZr3MszOLJK/VdcecpTdp6qappCG97g5/tNxMo2AUM7saxSgguP
         rMkYOzqDw1Bwh16YQ6QOjNLhIprmTwcAlFBqF1SRv1rKGgpHYMa8WqvnWboFDJeSd9co
         4fUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861215; x=1797466015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=ZjIPaEfcP4PvuELQvskTdfmswgRCFSpMrZtZtRJ871rwuwy7goIgppvZc8Rw2+9TF/
         63jvmjhN8joz1CqUukP+iZ1jiFMSya57RidXCED0kBlnwPaS0WUN2jeSKvhmBOvvaoMB
         pRhakQwNulqSDBiyKRVa0pTWtROW7UPLB2mKvaHovRoyyM9rb0hCAo4Y0MslFW90kAiK
         QUFxj5ucFf35VitpnWwQSG6kINZXmBsQG+QZoUmXiYxWEq/5+2wJiJw1OP7YRf8RFQ5x
         kq5KfN/Jr8NOxJwJ/K2e+COCDyfr0jeXN9EnhiT6SYvJ7F/eS9ipuFU3X0yZdWf3bPlZ
         uc6A==
X-Forwarded-Encrypted: i=1; AL+hErEwo3LsxkDBvAhfjwterfbVZkw4gbWc6jT5ttttvd8pE6hfZ1AQkHPHDqimQ1sSHLigrCiNIQW+ZjkZ0kE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSVdjkkA81nOP3oW+TIaJXeElPTDQC/a2kOkdE6iZQ5eiVxuEA
	45XOdn7fGqd8Cvov7UrM+KwiKk4ulu1uQ0hMTcnTV+ZydCnE4KHQhOZTFVfzOYbNMVIvxuRptLi
	McxFzOaJM2iJYw1iJXcBE/2LwtWyh5x8=
X-Gm-Gg: AZFdTZe2NoXhdWbZcA9bjwbUPwU+G2TlcpTt7j6paEQZ06LTJXg+NSCe1WWR1nVrtNv
	lg0KDG3P8woDeGGhwTLUED+hPz30wZGkrmLpf0e0H1mjIzX3OrUgAWimSMlgl9LPOazUUDlqCni
	J09umrzbP5/h//hy7EEF6OzGy9VSJzgEEC/RAgQApIP8HNgocKso8FVmfj9hCbOxpDZB99REMg4
	llua6ZDMLFzJqAt5Wrgxz62SWgs+jhdw14MjwN2qKLxiofHLuoR8Y+rL4es3QL7bYmvIr1EWyw9
	t+df2Kqg2aX3n7f4gRcmrWgdGL/CPclV5/AxLMtnGm/xgePafwBbceGbnFtUIpiGkMD+jnm1TxN
	wmDbzRMS1vK3Ba9Azt8aCpHRL0bvjT4MxRIEfEwT6dkMeWQf3VTkYKo0DEG5ABvI9c18s7ntBVO
	hfKEpuooXiGPRvcP6wiD4Wwb62HE00UJfwESohgSxbns9Sv7hmZvZO
X-Received: by 2002:a05:6000:454f:b0:491:45bc:d69a with SMTP id
 ffacd0b85a97d-4e049f8a463mr5011962f8f.44.1796861214793; Wed, 09 Dec 2026
 16:06:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:06:43 +0700
X-Gm-Features: Aa3M54o4iCWgm8-srSOKdlBJWD-Z1C754zszA7FyXCH9E055oaFFO3Dt7nZFL80
Message-ID: <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:

(+Alex, who did a lot of solid work on zswap shrinker these days).

>
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Mostly LGTM. I wonder though, if we should only change this kernel
flag for the background shrinker. The other zswap writeback mechanisms
already happen in PF_MEMALLOC context and would not get OOMs here?

(Might actually ended up being positive for performance, who knows -
just trying to reduce blast radius for safety's sake).
