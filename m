Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415516;
	b=4X5erIq6RUy+NVSCdIbdFf3X8MBEboagb69tusCaG9hVz1JmeYpeAH/Fg2PYhfF+JGCS
	 3cJHb0t3u4bTwwTyK3iNUwWoIZeuGUjhAGlcA07GOA9rCVHtJ5I0zdZLYMPvGi0ulAzzq
	 8FQ6vVG6fT/Ivq0lJG11Va7VrPzJI6qPjYOApPpQk5/Paqs0cb2Nz1lWT7sLtBiSCURsd
	 yXbxKmd8+PF2g7YhUprSXWp+LCqqI2WsTnaBhQyW+GpYRdxOUHJfKqaOvZK7Fcf654Y8h
	 Wd4L+A9uNjPjfgs0fxUenuqrD5Yp3fgDZfRWUIq76LN5EE76XjFYhjkf1ZjVMwn2TNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
	b=sCFcOlnuH959n6HcbT7HkO/RsnQsH5DtgELLf5NNfq2KoStAXmiZWcqjzmHw8rr53V84
	 eSLZ8ZN4bMlDl5w0jk7b9f9DW2nzq6ZLWSI3dZxBYdJdHijf0ag07Fi7pjfHW+7YBut+V
	 RNnv59wytrhlbprKHZVlYC+3KU1oSNfZLyaA9q/3qoRzeuq24BA1bkGB6HgKb7XpOdVYb
	 eGm7N5JjeEEPWGksMARgyc70QcQqYtc/PT8Vg2QDFjmftltFv5s+sPy97zjg47uY6fJD5
	 30cdxg9YnzwBj9B7x2DZ8uroMXG1U+b8im8e/SZhIUEyMdCuDa2Wn65PjdDKXLN2xSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKEgXa1E;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060C5606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKEgXa1E
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f11330e550so10648245ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415515; x=1798020315; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
        b=zKEgXa1E0FN3VdinTH21lOUw4cWnwfenG5unFwcdrV8VG2WRRqnYSH/hDSZjK/QheB
         5/sDupdC5ZW0/6ZeUbvlIhPnzGwLjszdCHoZ5rwBbVBeWS/+HMXhGUKC9qr5kw8VxWpc
         AIJ/INtz/RJxyTH+wBAcyqNL08lLc0iojtDSXkHMZSl2NfjhXMlBT8D+yr18QN3ujMp4
         iuLDn7Yr+Ovnz9nK1d/wTAS3XumW7usqTtveq+mCOP+96PSlmz9VUJx4RSnrRtQvHzd2
         EJgRWefvfa/WfErNw+TXZabE9MocUhR8FDaJtGJ11DiF0t+pKkJJrghynbhCVbBfEItD
         TNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415515; x=1798020315;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQ0yLQzw+Vb4i+yYLE/n+AqB5+gk7e5AytsI0HbKuA=;
        b=i6EgRU4LDNJNoXIfn5/dj91QFbfe2dx2ql23ypWkLeB4gov/610qlgQu2ymFuUm/iS
         rZB/2Iqj7PEnYxtBVZlRxraUW8IpHG0N0H1WcRbppK/raOhS/TcHFmHupGK9BO2hkuZV
         N5EQNzow9wA8/SHO+xK+HVybbSE95dcJvv+GyqCxcQCXJJ6fBbvQW2e/c5V5Nwa5ZvuA
         vW8V8Ehrgnw5VpfERXKsHRQfIRdcYUT6cjjrIxAZ6V2zsoA1yCB4LUlg/ceRBC150y/6
         2aSlGPXYURq3ZQmUgTHSGKRoOnbhEVF7cEPAhr/XN9dyHUbrub2jR0Mr3p2emUXa3hjK
         RsEQ==
X-Forwarded-Encrypted: i=1; AL+hErEaFkQ1R8HiuHWvo7NSSse0PL3/CUWOcyFjfRGWI5T1T0HFiqC3G/gw5kZ9AVz4QALerYlU0O41v+kTv60=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFI7KpGZT8KGGHwDjxSq266VNPH8E2sdymwDt2XlNTc+PyDPvb
	x8Ou5UrzVHscNZrnv/5DPJSRAMO6S980hhEA+XnPzjFviHeuFg69taB4
X-Gm-Gg: AZFdTZeEstUJ8Uq/4yvUVHIfGJVXhUgUNAB8TGvgyxbHzVv2qTPZ2Mif+btfzvmFyK+
	zEMMC0jIaF1Dicut9AaVbJW0olKQ/iq6tFiTZrHChCcjOy3MbeCmjWCL5fx6AKAjOIv0WIp6BtE
	ZHQw+5bJ29jMx2WhLRoqS+s+iXQnEyINyFIQlmrBD//O23mZtl8bg4kmkn5grWIg4nsAG8eZjjL
	ABdlO4yLskB+HCmS6nOuNjzh6QPWrAspsQbAPG6NYAqzF7iLBENk3xQBXNOdFTHSmIthKBSSOSq
	7KBmRjMFZX8dhdZzQsXnWy2GeT0z/ziSDTJ3lhmn8r4bNKn4IdqAYXE6eWzuuxbZyii9HPugOOV
	S8dbPJv+d/GMutiXZ3BzESQMFkGWcdMu2BD9F1JzeC+k3scJ2KhkKEYlxOp8gBqPRu+m/hXZeSC
	D3vMg3FR0NaoVdPbnQQA88yniQoP9+HT+CYU19WAfFli9C08B3/AMM08vDqtxMFBnNuRrkbH2Y4
	0TzID3uzzRCmU3miDjc4dAwlHQFxazNZ5YiM9WWXWJfSh+KM8+NhED57YiAiCuG9djAiiwAO3Os
	RM1Wtn3K2C8to7tNws/XLocylV6XgXHaWZ/TDr5U8jNPeCPjEYPwSa6ZjgWEH5es4a095Ciw7xm
	DJczpYAsmJJYSrtJ7tqI=
X-Received: by 2002:a17:903:1b6b:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f51f416b5dmr18409635ad.20.1797415515236;
        Wed, 16 Dec 2026 02:05:15 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm43768745ad.53.2026.12.16.02.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:14 -0800 (PST)
Date: Wed, 16 Dec 2026 18:05:09 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayJggLuYCea3ONGi@KASONG-MC4>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>

On Mon, Dec 14, 2026 at 06:17:28AM +0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> apart from waking kswapd, the retry can't do better than the atomic
> attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> In theory, another task (e.g. kswapd) can free pages in the meantime,
> which would let the second attempt succeed. But in a VM with
> vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> succeeded.
> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the free
> list, as the existing failure path does. Callers outside of reclaim are
> left unchanged and keep the fallback.
> 
> Previously, the futile second attempt was made without __GFP_NOWARN,
> and at Meta this led to O(100k) warnings per day across the fleet.
> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
 
Hi Joshua,

Thanks for the patch!

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..759bb5746aa11 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
>  
>  /*
>   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> - * then fallback to sleeping allocation.
> + * then fallback to sleeping allocation outside of reclaim.
>   */
>  static struct swap_cluster_info *
>  swap_cluster_populate(struct swap_info_struct *si,
> @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
>  					      __GFP_NOWARN, true))
>  		return ci;
>  
> +	/*
> +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> +	 * watermark as the atomic attempt, so it is unlikely to do better.
> +	 */

I was reworking on a mempool for the allocation here to make it
more stable and hopefully get rid of the sleep allocation completely.
Too many things piled up, so it's not ready yet :P, we used to have
more NOWARN at related places.

> +	if (current->flags & PF_MEMALLOC) {
> +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> +		spin_unlock(&ci->lock);
> +		return NULL;
> +	}
> +

This looks good to me but as other comments pointed out, maybe the
first allocation can be made with GFP_ATOMIC while you are at it,
especially for the defrag mode, right?
