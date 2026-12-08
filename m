Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768913;
	b=L/400gyPUc65G87YwvWW+xWjoS4I+PnOA4FUf2ZmKCyHhrOKp4eAVE2DvD+G00913ZXN
	 p+R9wy0MHrSzdnQXcPAWZ2V2jxWbw5XtSRv1h/XQqKGshhhf842SLCY5ZIkkfWeZs6m5L
	 1HV5tHh+hGdh4tBQwkTRnwkYPHXKpWUJ2QdK76WY4y1X6fblk3ewpKDIVcOS9mjNHiFZU
	 kYJSNwZXzZaAVzurRu4I3z7jlP1K4IebgSvHuU2TRrBu6VsovUoXm9JMNxPGVorHq2uuf
	 CKDiwh70LUZMI/IMbBDf2wSv+jGNbCGEX6cSdRYt4hrpQurFaa70mdXim8MsNOnVMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
	b=sxMnkaBC1R6o9clQKHah6dxzWUMQdiGO+1Kcl4BfuTc9Z74C8qFdD1/003MwACSJMYPk
	 OLBnRGqKT9pux2i9rze+lMuaOPVjlR0zfrrxw/L7HYqWZCOlDD/8HmVASZPDNX6qh2xuK
	 53mSqRQAxgu9OfEnnB4UYRFAkJ4FzNSLjRWLl9W61lGwxUqHYE8N8ejNYSHSxq8y9qm6C
	 GU5TgVSd4HLka+0e8zVS/RxVG25b6kZiIj1VQczqy2UfIMMOPWgT/FlEHlXECEhhjVA52
	 C/buPveu716vM2MFdzvi1exygXggvNMVPyC6BowFvvgN+7J/y065KV64w0PZFovBoYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yywh0KGE;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0AB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yywh0KGE
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so31371666b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796768911; x=1797373711; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
        b=Yywh0KGEGr6NLAbv0QWZ6sTClsfQuNtWdGhvZIC6Nowy9IdTKMbNUM3B8svPMqctl8
         dtOEgfncBVFYr93qZEn1lTcOGPQzzhPsdcs0hJk/JHFnKllG4+2LOmR2ZdR1fIYH1rp3
         MeDCnA4ppJwdeorShDqicMaajZC6vgvP8+SbDhnQbflhVtdyAGPSdhhV56YiH5ii6HMb
         eU+th6SMGDNcaqWqRMfErfKlXzNTQk0PvG1w8xBLj14dfD5Zb3ANRuaQIgJZ9LVp0+mH
         KC9Ws/8D/mrrFlwyhHkJMEAooKrWDn0zMESm8DG/2V62L/+iZ5OrOoDwOfpLf+ITxmxa
         6psw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768911; x=1797373711;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
        b=cMrCPxFX+pNUquj6ZUDEDW3CIS2mUzEsDFuLHYRbJEvYnJ3N/KA8CDt5+3MIss5GbZ
         ydJlHpI1KZtPZLuBnPwGY4LNiwatiPeZ7GAAogivxgC+FgklSAxK6IWIIXb0ZrnMFqKC
         aBmSbx7iev/tVtt01LJEI0CDfPVLjOYM6bTlLO7NB6wK+5pYT96EMRWWC9TtJcZHxyNy
         Wi9ebvDOIrpIFgmK7Iui/OfLw0ZxDXHxR6h4YYmP4ua9Udcp1r6KP7Sx48bqirP7I1GP
         Dgnxg3EwhAiLvATnUIeqPIxyDfXoqOQGqdkbuLH2Dkv3LiE3ljJ5CST8A7FksJHCKuLZ
         dGew==
X-Forwarded-Encrypted: i=1; AL+hErHKgzr33PrFs69hmIe+5lo6BYuPVyFRbctK+wamkQoSCR77ALrjvbrKSBC22GJggw/qvykKDLRg/CtAB3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN3S8J0xIBb+TRCvvLhR0e8tIYOCM4CJcvwtvIpXOXR62gZGjo
	n2tqnuMCpPAQJoxHwBHWDbCy1bhu1fV8K7Zqtj+kd1+oi3xlIaM/EMzH6lQU8Pq+aw==
X-Gm-Gg: AZFdTZcMBMHayFQbe682un+nOtdo9WnbXny+t7oYjzYP9rytCf3piLKEAcrH8MNBTAs
	ygbVs7MPIX+2dkCdqrPD4ibi+pGRaoNk3CW9K1r+AgssmRLBgjZRTOLUSO4TTATKiBncgH/pTWO
	LAwW5oigkm2TCSjFOw9RV/2TQgRIVQp4PdSq8ha7Ev8kNlPx5lSGjQZXxta3uoEShsFgZTY5W2j
	ujBiQCW8MiFWrdwyGFZ/Q/ZHh7pxm5OQJd7GeuhFWPUz2hwjICRtLIJf7L5ac9XfX6+tUFCh06K
	5aKrj/ONcRvkaTfbqmAAFoMKkFxPyigdsDfkFjMHKl1QgYtkPLNJUrZcDY0F82BXIIhJTNVb6Pz
	Q3VT6U/A5uGxLCdmdwXEOn46pCW5kKKk9DRDzICOZoZoRC2MnFCLs6moXlCmRnelOZzu+sg7k9j
	zcg92N2upQPsvI1xG6BilAAGjBYK+Le3VZNSqGUBH2+O8uHMf7orPdytKVyz0mG4f36dFIqSYqQ
	mQSJojWvWym3z3blHmCl/SVEpAJwl7A3cv0Ycm8s/UjqAhOZRirgqqNElbcI3TccEzbs+RiSjh/
	cUhTD/bjVXsI0TcXnhddYToqJL/PTHa9Fw/Ox3G6R8vspzv6IfJZaDshqxCFMD55n/IrOK40OU8
	cXTkjQUFM
X-Received: by 2002:a17:907:7917:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c5596236af8mr67897866b.11.1796768910732;
        Tue, 08 Dec 2026 14:28:30 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm17510066b.79.2026.12.08.14.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:28:30 -0800 (PST)
Date: Tue, 8 Dec 2026 23:28:26 +0100
From: =?utf-8?Q?Pierre-Cl=C3=A9ment?= Tosi <ptosi@google.com>
To: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
Message-ID: <axhwxRrbALCq1Zto@google.com>
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
 <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
 <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>

Hi Andrey,

On Tue, Dec 08, 2026 at 08:50:38PM +0100, Andrey Konovalov wrote:
> On Tue, Dec 1, 2026 at 5:00 PM Pierre-Clément Tosi <ptosi@google.com> wrote:
> >
> > [...]
> >
> > diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> > index 8efe6b1f88a7..c25268b76569 100644
> > --- a/mm/kasan/hw_tags.c
> > +++ b/mm/kasan/hw_tags.c
> > @@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
> >                                 kasan_vmalloc_flags_t flags)
> >  {
> > [...]
> > +       if (PAGE_ALIGNED(pos)) {
> 
> Do any callers pass unaligned start? If not, shall we WARN_ON() on
> unaligned start and then always do kasan_unpoison_pages() for the head
> part?

Yes, unfortunately there is one corner case: __kasan_vrealloc() on growing
reallocations, which calls __kasan_unpoison_vmalloc(addr + old_size, ...) so
that it skips the older allocation while unpoisoning the remainder.

I like your idea and this motivated me to look deeper into __kasan_vrealloc().

Specifically focusing on HW_TAGS, I note that

- its call to __kasan_unpoison_vmalloc() really only needs the kasan_unpoison()
  call guarded by kasan_vmalloc_enabled(). The poison_[page_]redzone() and
  unpoison_vmalloc_pages() that follow are wasted effort because the first alloc
  already poisoned the redzone and marked the vmalloc pages as tagged.
- the shrink case calls __kasan_poison_vmalloc() but hw_tags.c makes it a no-op!
  As a result, I think that OOBs could be missed (TBD if that's reachable)
- the grow case uses round_down() instead of round_up(), I'm assuming because of
  the lack of a kasan_unpoison_last_granule(), but that makes HW_TAGS re-tag
  what used to be the last granule twice

I was about to suggest that we replace the common __kasan_vrealloc() with
"specialized" variants, like we already do with __kasan_[un]poison_vmalloc().
But I'll first address the above issues in a separate series before introducing
the variants, and then rebase v2 of this series on top, so that we can drop the
PAGE_ALIGNED(pos), if that works for you.

> 
> If unaligned start is possible, we can still use the optimization for
> the middle page-aligned part, right?
> 
> 
> 
> > +               unsigned long nr_pages;
> > +
> > +               size = round_up(size, KASAN_GRANULE_SIZE);
> > +               nr_pages = size >> PAGE_SHIFT;
> > +               kasan_unpoison_pages(pos, nr_pages, init);
> > +               pos += nr_pages << PAGE_SHIFT;
> > +               size &= ~PAGE_MASK;
> > +       }
> > +       kasan_unpoison(pos, size, init);

-- 
Pierre
