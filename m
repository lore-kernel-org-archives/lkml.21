Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769037;
	b=2//9nwNpNa8LzyI8n5vUtsf6cWUeCsklgWnCR6NWAUu3sPsmd6IWAaZV90sEG5zZRBk/
	 VfBUisBYPUPP629sbpSn7z5K3A21r6Byq2eEURv6qSDtgB9i69Pb79c9M5t82/Qn7D0fe
	 spP2dvrei5Zm0pFGUg+obJFcMODeA565uvyxISG3yzcfHRJHQKund476Sp6V6j2BiwLou
	 hgyRW7FZd5cuYJDT2w1JGC9tPM2oHeOoEuBnaeEi85RdoW0/VPBJrUWqii6/sqnMTwgAV
	 JPQjmYywI58kBbduVMaJah5qMmJfgivFHr59wOcUpoaWoWnOSFQKveyxWs3dBV7LAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
	b=OZaOcNlBLjsIiPnf+NwTqLT1X/olHoFyIDr4Ux0kyW5lufxK+rt9JzvhSkCeuqLrjlZD
	 LsCCNuppiWCbDIR6r8XD65Q5JxeacArHuk0lwMQZn5m1jfibUPY2ZvfFc9T9PZK22UUz9
	 YdHgLtcfbZAdSRwZV79ZJy9284nk/QEcmn4uy9E6R8rFaF44OrF8bZoFmy4Voc12mzn/i
	 Vgs608/LUq7lvym0i6iZ8vg/KQjnMto5v8sGPUmT1DEbnnzura0XDgRQ7uxwJFwFD+pD3
	 2oL6dlfrz3poPl+ccwYdlXnbLvYdv8J2WHHfJk8/Q4m2bPcPFY067iAOIzBuhl3Uuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plQ8Fifn;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00E1606A691
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00E1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plQ8Fifn
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a574bffso21780966b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796769035; x=1797373835; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
        b=plQ8FifnMx+/F4fPqInM/7Mk8EAjdWsQBS/CUH48D8PUXrtzYdS5FlZNoZ7FZzDHTE
         gQ6DiWaTeIDNN/SFl+/bTv1ICIs69EqR3Q2WEVx1L6UqVSEIZJ6GjQvFxTTq+6oYCRFF
         J8JqxDkPp6uis+OM7RXSZvFVmaI51PfL9F5qO4ueYfFzGFsRG50ZtrMsKIBRViDqqhh/
         1Op+CFITHUGyW9hu6UBfmy/qKaPolfgCul3aFiDygLu7hbRRQm1QAzrREprTOvy7C90X
         +vn7O7V4FpBGKf1FsIF1qardhry9N633VnnG2a8TNrvJnWZka07mGt1nON/Q0aQwNBw7
         lW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769035; x=1797373835;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
        b=aRZMV4qRWixw6XB040P7wZ1jd6y/XEVnsFEDstpZUMyXwA3gxAe2DvSVUu/Hz6lun5
         WheokrEJTcERa+R7iLNPVEh1nI5k5P8envBqnAutJBGQi79435fw/RcYDi0d0K3mKXKT
         3FUH3TVofMf4oPM5zbJLomGQlBM90oLdtZH0K4w1rpPoY2e5/pJdqaQIw/Cwi5J0aCto
         /JiWvaw8v5ilBs2OvhECg/+2x8t3V4lIDticaIjk9p6rTuCqn6pX8q4vB2IOwrfyZrm1
         BWAy3cR794+MtGQF3cJMbnIkAyvvtFV9GpPYPxY/0F/i9/MxXMryF3pRXJFiTWR3js7m
         wr3w==
X-Forwarded-Encrypted: i=1; AL+hErHQT/MC8XjtpFTGexmtbXb7kp5mEuw/B1gfMJHVXp7Pjtq3WrXKYEkB9nFH6AjXNY/s/eqhD5Ddrgt4cGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KZVJMSY0lwUo84yUsg75RJ5owzGkc7//ktlxmdYon4GzhoKyD
	8M3hK0euCyuuJd6bpycPRA2klr/shLefWU1ijwlKKxx7x1mb/KOlk+3TODcN5trdxw==
X-Gm-Gg: AZFdTZdGjtPfs2XubPX4YYzCdtA4eh3yOyhJ1Dte3LQcmjEb3fKi7eFhPz/lydpBcFn
	niF3JBS1RxKyHQzPOWkFyJOjNGhQOqsNSFUep4D/CDmGqWvj9S88gbUlXzZO5PIQkN/AignjweP
	lR/0/QB5TzvLmaP+R5u83qioQAmvU/CvEutqsONaRq45c1amKtw10dby7pvxUYsO+TZFNTvCVWe
	Hs30wE8PHjx0QjYJqKV23ohyRlm1/l9SYph609dFoa+32Kz8t4MohCKdfOnoSijLAfwD39aS8K1
	QRZBqPmDjZMLT5QK09j+XfGaXRoFr71bLdOdAcfbetP99jjcJVVOhINydIkqwIhwGj91MOkRWux
	Qrjmuj1+c4TgdszR6RpPdFLsbtKcXt6YrvgNXkrDOMRZEY4YyuHFW9zIT4KAvQtRwIyoHG6TSir
	InIb0e3EVc8xuU1w43DyES36JNRlRAi7KPpssHkyW+f4kljC8CboBcsO2bMG3MvLmT83h6e5bFy
	TQiFPGvPjGel7GIMC08ipGv8W/mr7zXcVIw7DKc0sFDdnPRO14jGWdPbF+r0BP946uqaTK3kGQR
	h6vwMHVPbEIvk1ANM2PON0JrsOdPzAH8PzG+GANNGVi3qExOjLM4Yrx27NG8aWK1gBd4cYFavzt
	Q2Y3WRp8w
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr64870966b.39.1796769034666;
        Tue, 08 Dec 2026 14:30:34 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597981690sm19955066b.7.2026.12.08.14.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:30:34 -0800 (PST)
Date: Tue, 8 Dec 2026 23:30:30 +0100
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
Subject: Re: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
Message-ID: <axiEv_B55mcqaZAQ@google.com>
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
 <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
 <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>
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
In-Reply-To: <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>

On Tue, Dec 08, 2026 at 08:50:35PM +0100, Andrey Konovalov wrote:
> On Tue, Dec 1, 2026 at 5:00 PM Pierre-Clément Tosi <ptosi@google.com> wrote:
> >
> > [...]
> >
> > +static void poison_redzone(const void *start, bool init)
> 
> Let's name this function as poison_vmalloc_redzone (or
> poison_page_redzone?) to align the name with the other
> poison_*_redzone() functions we have.

Makes sense, I'll use poison_page_redzone() in v2, since it isn't technically
tied to vmalloc.

-- 
Pierre
