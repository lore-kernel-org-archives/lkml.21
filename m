Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418915;
	b=2DFjR//yEXTZxxRHnTuOfxafKTbs0vy1RKAvMUh2Ig1CqXWnH787UQP8eaqNoxYhyiXP
	 NVUhb+3DRZpel2BxkV0rNDS8Q6xK2S4eHbFM/rpdnfN1aL82me9fBVktCJvJqIglraj57
	 W8N7LyO9J47pKXa46M20c5qf3tML2waxuOky3gSL30c+MYq+8VFjqHtCcriIijuoKqzKA
	 3tNpL0850hiIFHaTRQIiZBtVdGJwokwsowUZjXUcOQs3JwmR9HfZSOZd/JspWjblUpXm4
	 3r3BK4APECM9tfU06guP/TCo1MxEdp8c/JO+KN/ckglYyfsxPUi07bUQ3AcHBTNl9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
	b=ILYaA7bm5fT9bZ+eKEVb8J61FoPrgptgShcdTbZbx/1cYYKrfvKPrJLx9QxH/wXTgOSA
	 LTwWnJa19hptq7rkxtDEnxmGRGenHKiEGrv4HmRidiV49MAMQKriCeVqsJ9YQ5fPCvtOl
	 ViYwZ+lEqGijJwuekI/aDLacInpI44HGNEOKypkLjrAFewzi7tzJCHr4QJA57w6L099jT
	 Hu1sS8nsDMeqOfuFbUeXPkCnACvpYLDtmngO6SNC6O04K0IGVmD8dLqfoW10LN1uRBX93
	 f+qEv4f69vx9FrcZ6j98mvITQx+lGUpqr4neBALGL6Zxj3dw0zLcOh8Ajds8fBW2MXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHaAXRqX;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632F5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHaAXRqX
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d59aa5d2so12355236d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418914; x=1798023714; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
        b=zHaAXRqXjdrTBymBpvIVwMW/nLgdA8L1QRkYRavsn9/HhWHL2wmVi88RYt8t5J8S/A
         nj0l34HX+f2+IP9GcNhY9kfJdGfypcnwYVPIg3RT65ervol1j6sFkC3oGTs8cCggkEH1
         GWfYgCAsbiEipB8SijkUkELsYycxU/m36pygSOZWwly+WjRSvHS0D8ZO2Favg7e4qhsI
         GgkSgzrmDf+3rgImqtpQF3qsBgaHbkSszqsZFlRBbqO7RFI726qF1wMqRa98rBPsHyQb
         DpNVx2UW9Gopl8U6CZ94zYjwrC8GRMUMjwfDdZytKleTWMbwIOW/SjzPji2oFHosEPhA
         0w/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418914; x=1798023714;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
        b=o/kxghPJ2MtZUDIPG9vSR4cVjFTT4D5nfG+leBuDij1m0EomuAjCmJppFIv5/jS4SW
         936AY2k0o/23GSL4rf1CMEh9jiD0BNmYy1VevqVaYMKRG9uRYnD4gOABsKp3YbUk9B8V
         9BjGn73ED6aPpJWMqdlhS4W1zE4k0NjxR3EgHV8QyHbhpHTpoiITkeLMt0Sx9FknzSnH
         nj1JIXlsJ3hy3566xxlJX0rDkMuzg/9of0o4meuRLmaChMqPu6rIbMlTTgnGKSSip/gj
         iVjqfKNPdhuemcLGhMLIHk1ucyY7k6Jp9z8rfiiwVjnS/zic2l6D9iLgqwnIFaytvoUv
         wazg==
X-Forwarded-Encrypted: i=1; AL+hErHxspNaeilCfwcTk0XTvWdCSiCHde5m4qH/q4Qwe/AKYr2ZfuDck1jZpxfIrrTha4C8eBE+BwBKvOy/lBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJtD40iFlKfGdhLkWXmfhKoAn8gytUX5tILwu41cpwIFLRF8AB
	oB50JP6vc1rXnXcNqPr9XPdWvs6gS6HfJQRqp3jGUkLOADcRC6uE3mYR
X-Gm-Gg: AZFdTZd2+RBegMMk6afVk8rRdHkWvVx6U3RwrkP1zS9tKrKRWfBjIPEZbLBQaQXR+ZO
	8oSbBbiZT/HxmmAUx8oJY+WZYYZSSCqrufw5lZ3W07xXyGXnj3OnH2Ase9f3St5ZE5D+dlUZdz8
	x0kZFCzBWyW2hvTnYIgKu27Lq39rum/osnl5iyz27qrFYNVU8vB1kwyhXlP/dFCJZawSZQ3RedE
	J3sY4JYx7xpNOCGbz9QehwzG2avdQ/+qYR2zFbQq1acWy70DjEuY+Z5UrUfKOrJcQg4NZ32wJM9
	C55wduYjwJClB0C+5oc0kUwTOGw+oriXe9RfVHvXHdrGps5cundG4c2CR75PavG46q70b+/XOTi
	5/dcjuAAKbl8EihtEMnB3Sb3J7ws9K51iiL9/Uhsf1gYVQ1NqqM8xz6xpubg0Y5foRwuLJssIJA
	ruTdC0bdcFP/WG5bi/I/DZMmnpwnn8ZTec9hkM1ClMjSXwECxpcarCQUztcq8q0b6yei3IssEU3
	QJz75enirwAGqHqQZj4SeNADoqYygM6W2q5YdzTD2IW2oQ7NXiC5TBw5pITCLBh4k2N0Ulic0as
	IP851ivM71OXVewvZLFtYtFetf8w6vyyUUYoVtkvttwh6CjinwgsmhjT7NP24aA2zCZo7y1hds5
	Eb+QXUA==
X-Received: by 2002:a05:6214:1c4d:b0:921:6e9e:2fe6 with SMTP id 6a1803df08f44-92436676040mr35294746d6.19.1797418914026;
        Wed, 16 Dec 2026 03:01:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm16277066d6.5.2026.12.16.03.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:01:53 -0800 (PST)
Date: Wed, 16 Dec 2026 03:01:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261216110057.500509-6-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <ayJggLuYCea3ONGi@KASONG-MC4>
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
In-Reply-To: <ayJggLuYCea3ONGi@KASONG-MC4>

On Wed, Dec 16, 2026 at 06:05:09PM +0800, Kairui Song wrote:
> On Mon, Dec 14, 2026 at 06:17:28AM +0800, Joshua Hahn wrote:
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> > 
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> > 
> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> > 
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > ---
> >  mm/swapfile.c | 12 +++++++++++-
> >  1 file changed, 11 insertions(+), 1 deletion(-)
>  
> Hi Joshua,
> 
> Thanks for the patch!

Hey Kairui, thanks a lot for taking a look!

> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
> >  
> >  /*
> >   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> > - * then fallback to sleeping allocation.
> > + * then fallback to sleeping allocation outside of reclaim.
> >   */
> >  static struct swap_cluster_info *
> >  swap_cluster_populate(struct swap_info_struct *si,
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> 
> I was reworking on a mempool for the allocation here to make it
> more stable and hopefully get rid of the sleep allocation completely.
> Too many things piled up, so it's not ready yet :P, we used to have
> more NOWARN at related places.

I will be looking forward to the work : -) Hopefully this change doesn't
interfere too much with that work.

> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> > +	}
> > +
> 
> This looks good to me but as other comments pointed out, maybe the
> first allocation can be made with GFP_ATOMIC while you are at it,
> especially for the defrag mode, right?

Yup, I'll include that change in a v2 (I'll send it out soon-ish).
Thanks again for taking a look, I hope you have a great day!
Joshua
