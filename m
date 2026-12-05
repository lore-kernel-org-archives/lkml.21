Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796454349;
	b=M0IKEcNK8/TgOOuEJSMS5942adMH4a6GV6oDDWGHe+zoANlYLCK7AYA9J9cA6w+jDWeK
	 D5dptqh9t7LbfYhWFftCOis8MawaunTupmacyf/9wsQd9Fdmx32HPcnwXaLU3G+1MpijO
	 vALRHqy9eNuVjdGfRRT0Cj3MzE9kaAx7+7pyiX+Vj1GgmkXHF5Wq4W7nPWH/TakUaiczi
	 Pis/IT8m825KsiGU9DCpgBQNGHPEegXqhewN+vo7CXy5dJoNZjHkalZwOolDeoGgV4jcW
	 ESz1aubyVMfOHtax4zAN+4HG5hEhNnz89lqu1r+frbn8xo8Aqs2GwC+49m7Y7HnfaqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
	b=YT9I9rZSdIXARdt/AbeCrDLb6rigFwU47NMX4ypAOl+a3OCPjjoQS/E7y1dVCzsTQhzq
	 ZH0plKvuy9Kngg/F37yNshIf4nL978SuLBTrnrfM22OhCCxLCKDLXZ7Ca6/1fkPMvokNk
	 FM6hD+8iIGrCFuBf8aj7wIse39LKc4Sal9aWCLnk1SLtanayCQq6UBIhqp49BhUr+Mqem
	 ppsA5xxfAg97XbcQQeCDX8oD7JwMj0opJKgA7swLyUEF7F07ufaYTr/bwjP3I+7tMB3Hy
	 dbkFbd2oBlRxd1p9LPG04PYXlW9GfiGrVo3KTW+KuVbP14ZLnCMGCM2mJtHFnoWaJNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mil1lfyo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43896606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43896606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mil1lfyo
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52748f6330so142288666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:05:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796454347; cv=none;
        d=google.com; s=arc-20260327;
        b=A9jJPaNvFIx1tKoHo3pVelvP82oftXaCPHx+sgwA7/LcM0GCp6bgmdELQv3TK+evr+
         NOPiQlzOPPLV2GvyYd+qQ+XKhI+u9ve0PeNsCmH73dEg80b5nqINmTX2sWzF+pqyymiv
         BlxDydoCycJIRSQGCGwV3KmqekCO58ks22hJn8I7tyWSXP8UYWB0cH9um7Sgn6v6yHAN
         qNK9cz9BkALgFQncZScqKjrn5iG8U8Ai7ZhiT9uEaVqAaj99JE1iD321Zjh9yIP2+ERS
         zxwdgpE4JLFMeXutT0U39shMWVOIoZExBJABFJ5eS725bXBCgp9nTH4VFZ8meFcP3RuS
         pwPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        fh=rvkNoWC5Yykn6syidIfgLc9Sm2UPLNu+Xml8P30gyFU=;
        b=JY7e2evfsjTIARYPUT6dcPutxtmlIIaotpqkLthp17E2LbkQnWhMgE5vzAffcuQJ+w
         AviX6oBic/0uadRdu5OGKvBbwXr5/9ZOH2V6P5B8/BB0U4dnLQW9Cr5+3IekdIEBh9Vs
         5nUvd/8pMrOf2u0uf+FKlPNEH3D/GiYhnEkT2LI6lerrJ/6vHdXncHqmiyrOYMkXxoVC
         +YmJ7yOCXqZDD4nr0Jcpti5vOVPQlDo7zUx153YqpjSccFzbDgEC0FOVUKIsQi6dCqH7
         hfKbYmk8reSsY85hI2eUMmD1x9HDC4Tc9Z0a8y9rv3Q8m/WQWFKJo8rK36EejedsofR1
         LIZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454347; x=1797059147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=Mil1lfyoPE6mkPzxcxoTzkNBctBGX+Fv/yg0VwQJ30Hsbp48ntumPk+NCYzjTK6NnP
         /yr4QAh/jDxmwhZNIc6dxln31iuSKyr5yryek6OpA13nvELeyfywaodbL7raPMuRrxRo
         olf8tY/zGZk+Sk0n1McLwyplsVdr3q3pklnqIcTXPln8stD586o4vEDE7jIQPeZ0BBSU
         UX3X2RLtxwpvB4yi4wcvXeuIpAeWYILIpWbepbxtNorvWly53d8x8RpcgVgqXHH7WdNT
         WfXFirn7UJJIqaYpQMvlRVdwkHwNunal+zHV1FxKuci5uSR/ZoxoWlQgedZF8wKpeZQ+
         GPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454347; x=1797059147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSxg57DQAGsPM8PYy7RlE3kH/+lTsET8g5XskNI62o4=;
        b=1xjZUQl4jxax1t1digysDRpTyqF4L5Py+21QqiMvUmK2nA5UBacClxuFvPzuSpW0Sc
         AYobHMYkMATH0pc5LcoP3hbrxszPK8lVgBDkvcLwbEGHbtRdpHHtl6NxXKtSHmM9+pw9
         CDyVCpSl1+WsaUnhlmbPHKkrmNj3v03vfFlAEVkClvrC9nujzOjOskpp9T0kwnS85tBf
         n1ViRbBI/PPIS0WPbErL9eSm0Fy6bDZRuDV6xtDwNvky0eaCnzws16agznJne6BnKEIF
         mtfFjSa/1ZGY6OpVxiAduHH2DviWS66Q080UqlxfQGxOrYJv5oR6R6T/BLbu9JaNhGH+
         /ViQ==
X-Forwarded-Encrypted: i=1; AL+hErEdP77cwUoPWBB9ZY0yAjoUWUN/Ud1D2GGZJTA44G9guBfv2lFaU89gEWTl+kOB6N9e+ATrSUpoPo8M4gE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g3+tOj4qP4vpiLw5ncQeVS1k/RGxcab9Y2DnkluWKedi9w/4t
	nti04FOShBe6UzFipIoUBh0Eu16H89p59h7wEgOhFaGlixQop6Cr8i/z6dAr7CAums3E6G6jI78
	O91WKlzfk5sw1xQm3lmTFhME8OVZ3pFs=
X-Gm-Gg: AZFdTZfhwSwUZKFi9JTZm+2nJMGLniMaTSIfORQA6BalJPqUWNPs29CyA5jjsMoFL4A
	TyIgsnkvGuyTirHbFnzglYJBMO6aFOZpzys4w/MC5mXWdXwp31Khgw3R3OXTTt4LG7q836PXWE1
	ALqewk7H6F3acnFGGxQHNs+l+++0yBbElVXDwXnr8PLFUMBS2R12q6TrsQCS7xcHvtyFBjYcJ1k
	L8B+/HNLknJTk1awjep69gaODdgHT8Hpl4xACO2Ekz8lO57vlJ9Pm9b9Tu0lCOOBTLC+LqCNFM+
	/6qi6qVvNbRbUcoem1iYQGLNLy/2T6gzWdCVkxM2HCjArR/FqF98SuxBP9NXn3L97+n4vgwN6KI
	Nv1mPggzhIMykpX98YkJIvIuAXL6Ws1n4ZYUgMUhlwaemr/uzwGqfQzugztmUWEmgHtYAsi5tks
	rtyTaKeAwfZ3fH+U9a
X-Received: by 2002:a17:906:794f:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c5261830631mr261303266b.0.1796454346443; Fri, 04 Dec 2026
 23:05:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031449.319131-1-albin_yang@163.com>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Sat, 5 Dec 2026 15:05:09 +0800
X-Gm-Features: Aa3M54qqZ2TmdgWCIVXpNAfLdWh-5LQNSsd8RXhKMI-TO3q0TtbnkCYve73Dt3I
Message-ID: <CAMgjq7DGHwB2cW6z=W89YHD4DaFjdnh8WVHVPigP=5WSbZCyxw@mail.gmail.com>
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, nphamcs@gmail.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, albinwyang@tencent.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <albin_yang@163.com> wrote:
>
> From: Wei Yang <albinwyang@tencent.com>
>
> swap_sync_discard() walks swap_active_head and, for every device, drops
> and re-takes the global swap_lock and does a get/put_swap_device()
> round trip.  A device without SWP_PAGE_DISCARD can never make this
> function return true, because swap_do_scheduled_discard() is only
> reached under that flag.  For such devices all of that work is pure
> overhead.
>
> Skip them without dropping swap_lock.  A skipped device cannot affect
> ret or any global state, so folio_alloc_swap() behaves identically.
> Holding the lock keeps 'next' on the list (plist_del() takes the same
> lock), so the plist_node_empty() re-check below is unnecessary here;
> visited devices still unlock/relock and re-validate as before.
> The inner check after spin_unlock() is redundant, so drop it as well.
>
> We backported the upstream swap sync-discard changes into our 6.6-based
> kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
> and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
> spinning on swap_lock here, with 25 active devices and none carrying
> SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
> tags.
>
> With swap full, each failed folio_alloc_swap() on an order-0,
> non-swapcache folio walks all N devices, costing 1+N+N+1 global
> swap_lock operations plus N get/put round trips.  The walk is over
> swap_active_head, so an empty avail list no longer lets it exit early.
> The same code is present in current mainline.
>
> Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
> swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
> 100% full), unpatched vs patched:
>
>   folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
>   allocations in 30s         916,734   ->  6,216,609  (6.8x)
>   per-page                   30.2 us   ->  4.0 us     (7.6x)
>   spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)
>
> The per-allocation cost used to grow linearly with the device count
> and is now independent of it.
>
> Semantics are unchanged: swap stayed 100% full in both runs, so
> allocation outcomes were identical, and swap_do_scheduled_discard()
> had 0 hits.  A separate test with 25 no-flag devices plus one enabled
> with --discard=3Dpages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.
>
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is r=
emoved during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v3:
>   - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)
>
> v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
>
>  mm/swapfile.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>         spin_lock(&swap_lock);
>  start_over:
>         plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +               if (!(si->flags & SWP_PAGE_DISCARD))
> +                       continue;
>                 spin_unlock(&swap_lock);
>                 if (get_swap_device_info(si)) {
> -                       if (si->flags & SWP_PAGE_DISCARD)
> -                               ret =3D swap_do_scheduled_discard(si);
> +                       ret =3D swap_do_scheduled_discard(si);
>                         put_swap_device(si);
>                 }
>                 if (ret)
> --
> 2.43.7

Looks good to me now, thanks for the update!

Acked-by: Kairui Song <kasong@tencent.com>
