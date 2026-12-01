Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102233;
	b=ccIw3s+15Z20aUEBe4FZ0KhzZ9OsivDX/rDqX1cCC5+jrKzlBLgVdxwKMSXof4dG9w8o
	 vqM/HZ5+17TxSFLzHOWs/FO9iviyeYApR4JJnxd50/SnZuFRsDzYRAdYTBLF9OwHmLfmx
	 Gal0R+JKcZP6wiiula5X9MwsrnWLrqR4zt+jEwVCImaaPg5Q8a1nwK8HfEvWxQOYKu8AE
	 GosqZG6ipwrGRhqcl1OW46ARwBwMI+Nvbh0qFbKDNSzrawdxjWmUivRtwsHKAd1ItAGSC
	 ppTcrzWajrvsEH9zUHQgFSko8LAPrqpSFP5I1TqZgfCnAIMrv23o7l/I5KlaVO4QKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
	b=UUIT/5bt6KoQOmLwJdtEDiG18OuTrU04t9ZnaRWE9ofjAps5H9ZiepnuS2s9tdCcCj1i
	 Q2eR/lTBL9utDgvm9Pc+H3ucxA8J4VMT/+n9mPwDw7Oi4fg/opT9BJc5xLDqKdB1FuA1r
	 7tcvPMdeuv+mW1jyOnExlgbexbaS+qC6vsm2AvWqlPfzyzlF/Q5fsFrTznUilQ9lS8L7X
	 f7PK8iUvKar6OdosVLOACngBLTGebTj1VVoQ2jzT8j5Eya64ifjPTp/mMGEt5Z6E2o41t
	 8M43jjwbAqJY0kW6rD9Q1PglgfCZVwsPGWJmFNXL+3LrlGdwRXxSIP2A15OngQ27wHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FyOFe47s;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A041606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A041606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FyOFe47s
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3297132a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796102232; x=1796707032; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
        b=FyOFe47sWd+3xn6tTssfnwEC4yTrxZ5cmzVwYOuZJ+ORE8SgX5dsrEk7P3yl8QiNts
         DW7HRARKfH6GSeoRHF/0zGnlDN+RuS3ivcjGh4xu82DoufcgjEESHzfG5RRHcD8mNoFt
         q5mbuX7OFTxHagQB7w1ifFk50GtXmckRbjSYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102232; x=1796707032;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0A6cmVO5BKdTM3YLFhpTJdCv4od1D8+6BjEVpW38hrg=;
        b=zBgn8kb7IB3EAysAOOdo9EDI0qQ2qX/s8j6izSEOJm2KkyY4AKZn+gFqwyq/9xNy0b
         fMiqlhiQejAy88ByvS4CArga0lo8DtOIAPhKwZWwjL5//nBPVD54Y8KNMQitK7VWYOyt
         NhHkLSDTnpWwW1D6vr8XOcJv/ss5m12/4YlyJ91O2ZaNvBWXpO9pSHcKRjWUWwN+pGYY
         Zg6r/vWkdofNB4FnW8TITEnortiFRXYcTPskFm91AXZBwsCqEMmPrwTtDfupZE2bGuUM
         bp9MPa/96DYOmr1mXZ6JsPOa49+BvNXApIQTa7duvfwPBCwfSPXQuZqm+y6x/kxSLsNP
         3lWg==
X-Forwarded-Encrypted: i=1; AL+hErG7zKEl4Fq+2LWV19rg63XgY0aUlSWVQMLKQgOMNVwIHtUNKA/Ei+g9T6DCihNGYKZe+q8KVmK1SXOJLNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YxblK2Tuh7nooJ8WdOYT2DYwIXo7vkyuVvxr0fM1GDmMVL6P+
	2nji3zu5j9gUwexQ4WSb5vaxFGF6yXwW4QCaEiB+UFhYKqcngvuMdtRzwGY9LxBomg==
X-Gm-Gg: AZFdTZdBwfTHBtbZrgDImiv50reNo1umxn5383l23lXVphlZBL3z5C6I7zwuCGMh3Om
	CcPM6N7b9vYtOQZH7YElJKtqEavicM5FlkUA2DHHMZrANXkirlPxBVp+phqIGUDwYzEvswVcmJn
	xrzpqYeNrX6Vqhg/7SKX9BHacPArFLCBL82wfLImrnrmZDnkkVXAdXdc1IzLFIp9IY1SEXTV/He
	/HaOTHhMyfRFo4/9tgVPPV/CtY2qP4sYwzLCrk4KrCoMr7zexhpVDGi2LktH76rfTQOdB8Yk1bE
	LerU8k43K4fqgHmMquDA2ePSpbGQ0rqF3voqnVxOMV5kG4nncKfbxiGXEYkFB0xhqsabr09ShMx
	n4IvFKo/hk9VzIjp3epD06MoyM2bOMoQrO5e00Ll80eN4vyO9+jV3q7glE2Go7SceJKWsI7pkdj
	SreMfT0qn2KJ+1zcayoPbxUZZwp+a3UzRpRgEbIH1FzR0YwMbCJR67/Um3h+d5KTncESjuNUOcw
	2RaL6hhN1knuTjuAK7fhzFDH3DMVNcfeNU4Is2Sr9dkvZbcOuqlILYv2dvq6FQ3iSc3oexyRo5C
	bIYWHYiyYDh1WL9ejuBpdWqzYm7fCCvNSeEVJn74WUjlPwJNs/UGcXrgYnbZnMiEAjmC
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr36932397a91.2.1796102232492;
        Mon, 30 Nov 2026 21:17:12 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm58759461a91.7.2026.11.30.21.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:17:11 -0800 (PST)
Date: Tue, 1 Dec 2026 14:17:06 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction
 budget-aware
Message-ID: <aw5X4jq174p6GMti@google.com>
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com>
 <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com>
 <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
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
In-Reply-To: <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>

On (26/11/18 03:19), Chris Wiseman wrote:
> On Wed, Nov 18, 2026 at 11:25 AM Sergey Senozhatsky <senozhatsky@chromium.org> wrote:
> > On (26/11/18 00:27), Chris Wiseman wrote:
> > > Nhat / Johannes / Sergey - good with a 2-patch series that just removes
> > > the zsmalloc shrinker and adds the unlocked zs_can_compact() pre-check
> > > for manual zram compaction?
> >
> > If there is no shrinker now then does unlocked zs_can_compact() matter
> > that much?  I assume zs_can_compact() is now called only from external
> > code, so it's not expected to be executed nearly as often as before, or
> > is there some other reason to make it unlocked?
> 
> Ha, fair enough - started this whole thread trying to shave 70 us off
> the shrinker and somehow talked ourselves into deleting the whole thing.
> Definitely not worth adding lockless reads just for the occasional
> manual zram compact.
> 
> Happy to drop the pre-check and just send a single patch removing the
> zsmalloc shrinker once Nhat and Johannes are good with it.

Nhat, Yosry, are you fine with zsmalloc shrinker removal?
If so, let's land it.
