Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538150;
	b=UucYhI/u/rTeW2r1dLKMj/HhvmQ6sOeVtCvYbC4ow+Moo33atSDsuz3HvMUIhrPp1pd2
	 65LR2T6+SCqKTgwckRhGPtiTOjJJgvHrjsRBgv1dzzkospMbG5bEqgSgazStH7I0rsGMq
	 72gwsz5BOnnKHaCrOyu0fiatpKzC8/gPZJfvzY1em7pji6qW0ITHQ45/DgK/K9vwUo//9
	 khwLQGzs7/Rr3vN6Z3Yw3krWCHHiOQW2Py1GZOUEJMLAifduFKFEMBAZiUTxowW/79U6j
	 euOX0i0Bd1l/MxSjRJ9AExSCO91BvPTJ+aLBhHE4y11fCnzQUdJE90ciloWURz84OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
	b=w0GuhhF+b0RjQFU0Xq+j4ZVvbQWEbgKzGNpyIw3ST5S0gP3rlAJC/bMGGxzAtU1GiVdz
	 x33hap+F1yUkTauTkGu9ocBaFP6HjEKM31yIOKp9/+qGELhfhPFEb27vmX9jU2yc2JlXX
	 iNPzvDbBFX9JycFgUCOWUa47kVWh+qOMBYTl2zbT+J03l5vIzmqUlMXuKkBVh7zalkKzG
	 UrtWClvEog5g/41NVEq0x41NbjKZ5zQrFxFGChSA2cMUZT708CVG8U9N69ql1ougk9EKW
	 MobI5GSppjwfVYfmFttS+CB5KsgLn/RiV8DS43E9w4QNE4oQpLAuS2zg/sg6WAp33ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="WQ+G3y/p";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEA4606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WQ+G3y/p
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1156859c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796538149; x=1797142949; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=WQ+G3y/pR94f94yEscxB7SQie3RKRrG8P7tv8QPOZaMfADLRqUy2Lm9rsAeyfysWTp
         RoJ8LAnstynCYoYkuSvxBevnj9XPQXofLhyqg5GTCity8++cz/yF1UPSSTCurfSTpQxo
         4gzotsoGDCdDknsgBRhnEnx9IALEh3l5YlNW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538149; x=1797142949;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=fQ+vL5KPUS8myxJb7PsOrm/eTE1qmOyt4fCJJaWvmGepwSHtIt/O4YkzTMCmWXkSU8
         GEpfYwC2rSnwIt6rU3O+A+ue7MVc4LcyHSkXamIFNn1uIXs/E0UFam4cKWW+vuuo7uEV
         9WzaN/XbZco6/H/tbh1MlH6q1Cf33K8knylmKoYTOJlZeD0d0jJAPvQohmkFiLX3utK+
         OkSsoBa7GObQDxplY89DxobdJwNuuUkxO/mnHa8PyWhrVxWBVtLLxwrO6k5j73HJujzC
         dLcJWx0Pdqs4jo5tOXorLA8xbsedmKaKIT/9X9uV3HSSBRPl42VfV5pQjc4hEdTjoI1J
         Ntfw==
X-Forwarded-Encrypted: i=1; AL+hErGr1aGazAfoU3qabVGenASrIQ5xP9/s0wSAFTsS9CExZ7E5c3maSxiebV53f5AZcH8fjfsybWgKLWytRkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kdi96pbSKgFl3gMr5WaPYOTxSnyEoOFktlkiYpmuiRN7yKA5O
	pCkKYH1dKvMfq/lwMkmGExcxv5ev0BTEJrYoe8cFhMselYMIr3Q5FQP/6Qibk8jZLA==
X-Gm-Gg: AZFdTZfcrRdZ7elutQZ22sxQs/iIGgFIoZys8gugQkjKg92IINJac88yMQwLBzGc02C
	UslYVF/KPyu+w0iUDcNxSyDjq3p1SkcuLY/MJVCze3bZhA7hDhybJXXNLI3nARBS6eqqu4oA7IX
	ecSSY5FALqS5lR+mDThOlOvjVvbIGzqQ2V/je6q7/ZGwLFSOooNaYip433PO7FZOH8p9Ef9Tpmg
	vagKiahmOoSfu7zzHg0cciJ3tOm7KT/G8zymAXtY9Dbn4HLek94nufsGyag28MNKbX891fVZzw1
	MPNS1zobZ4OgNXZhMeoHo3JVS2pLuXV4jFXb6pgR1ZfnLBLe8PKspYTrHpvmE6xOm/pK1sTsioU
	02FGzYBTCiYy4g9Iu+MI2G11/mNxNvjoCHBYydW93IZoBoBTylB+G6NqC6HM20L/6OVFJ2aHoMa
	TE6tDWqd+4m4csr7m3P3nTF3TklzQwJ/Xd/2KWueCHsqLmxmNa6H6VjybF63W2KyhOOxOLXnoEa
	oMwAnXBa2zo4KYmtyN1rqAPWm9RL7tdaY0OIICMp1vtDcEXpraXWDRKswwYgolihP4dB9mgHYB6
	39kC2qJdtPgHC0zB3z9rCqUxv9yhbsa8KlgZteOpMyKY+TaDuWw5yjUK/G+ISaIeSySA
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr6529310eec.37.1796538149331;
        Sat, 05 Dec 2026 22:22:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm28423206eec.4.2026.12.05.22.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:22:28 -0800 (PST)
Date: Sun, 6 Dec 2026 15:22:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axT_AeA9CDrvtmW-@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
 <axTzkF6jZLzhC9aP@google.com>
 <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>

On (26/12/06 14:19), Barry Song wrote:
> > > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> > > index cadce71c2d2a..820e693f0593 100644
> > > --- a/drivers/block/zram/zram_drv.c
> > > +++ b/drivers/block/zram/zram_drv.c
> > > @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_begin(&stats->syncp);
> > > +     __local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_end(&stats->syncp);
> >
> > I did a combo of syncp and s64 [1]
> 
> Nice, thanks!
> That's exactly the approach Hongfeng proposed in his original RFC:

Yes, kudos to Hongfeng.
