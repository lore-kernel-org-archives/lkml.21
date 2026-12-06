Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567096;
	b=B1FJlBPztVYBYDDkslioW2ItRoagCUtJV+w+PvlnSPfkAsgA+7xXNaLQKk0m6B7gsdQw
	 Zl2uc/mIQAiSD+5oax+IhFaSnIZ5EqHR08Lpm77l4SRTE3vav8iP3P9jhUgKm2s6J5797
	 kpPLRHZBSp7LIaUy675akNF24Jo0CJEIgG6FABtkODk+H7EskIj51HhM4m1q4t2EmGvrJ
	 TdwqrrFpmsovbZFnpzdfuAUg5NC1xkar1alImnJo8I13SmrcYb06vRKgBZhWzqEN/ttuS
	 LvKvDhxZXiVXCOfq/ElL6lnFF484vUHF389tJn+MEZ5hlWmJv4seyx1ypjnYVFMN/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
	b=RK2WdRQRJexIb/JQtaKk2wl7vlmVfEpQ5A7n3eywmUrxKr/DnNe/oYNHS3ABOtllrWrf
	 YREPZiZmR997YqalYYiNsS3jXCy2LEanY9XAByql2hV5jQJxXjwGIkHwxO/2Ngl9BHiOL
	 pau/rHR6YaOpSCHHTNRO9P3nsG1AF49m/zAMs5Ko3i+n8BeeB3BE98c6PDoL0gTQu/pHU
	 pNlv5iFSnfFjIsjSuGrWq9n1tfbjysVvR21i9nvp4sRuK+57SBcPhCbCkmMBBpslnMnNi
	 kwEd+wjuzc/B8ICQfBReSO8uxQvMTooetH4gakg/5VarhtXLlEyE99QYDWSSjSrC8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sP6UfKx4;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50171606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50171606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sP6UfKx4
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so352421466b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567094; x=1797171894; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
        b=sP6UfKx4BIzL6ynoWJezV7tG3JqheGQc83H6hsaHv4GPxVKoosO+L4DooDdXiUNh09
         kRgiNYnonM0N2rEdPJAfBsOXfe1OD+PZEf8lj8WJMKKA9mb4K+1vJ2C57TB20DH2CflD
         OXlKvptxo5odcBt1CpLpnEB2uWW0ZPrllxsJgesbbfhoCJdDngPeBdAm6yQT5vV1BR+a
         2qnrzWPO4W2n3JzJwVes0qxQ7xIZUIjg4qRKVYBWJBkY5Y7OBFnVUUcvz/2oATM2zZiJ
         MFSsKnONg7BZS5Ijv5PVZRanTsiQUuTIoy66lLbWDKedK9TGYEnw0WNio+qSHTvuiPL5
         /Z5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567094; x=1797171894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
        b=0ghlT3eZDX6rYE9BTNaqLT2u4z3fcO43QCxxk0ZYszBAAylUzkHWBu/zqU/vTwvmMd
         T2VjXu79DRRbxJKYJhY/BQCxP9184KekZ+4Plor+HtbeBLKWh/9Ep34NDgF0+cM1ygJB
         QAkZc/ztutzZHspOIylnOln4EJiCE0Pwnv4JD6SOZKZKxDl7/U3CSyNy6TEEvEOlh8My
         5jcJBfAfrvRG7yelD1Zxo/LoAaVsPkbLAHVLJTLpWopni6wOSiZLKmJJvU2F71liX7zu
         /aeofacbZjmQftpRIiuoojy0KowNDGGJtjI3R/R8SuRKqLvHo6zCRhOCZKp6B7Vx6eNJ
         3SrQ==
X-Forwarded-Encrypted: i=1; AL+hErE4/H/iNFUHljPMldBSV7fO1YWDdO/uB8KgtL/8bULW2yJ9FwkXA3XwjQiiURKCzSwy35TJHVH4XYwJVEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8An4O69Dy0Szu3NWMj+DMESvQo53ltmCYJae4x9D+wkFDaejV3
	G5awH4MlpJ9+hyeTZ9a5SQY2vndX9Qm1oKMBP+A/A6K1/NYJBLmkSOc3
X-Gm-Gg: AZFdTZdGMfGHwz5CrURl/Da8t3S/1scFrGv2CvbIA8/fSkKISRJv7Q003mU5rDMHae7
	aTXZLa7auQV2g4sSM9FO41yGt3R6wQO7KvUZMaJtWkw/6QZIzLpi8tCUJ9bxfW5099Jqhk4wOjU
	2y/eoIIRWwJzup5uh5MG01AxWZ8jlaxgQoG4AOWvr6UDjXYTCLW601FD8R/P9n2pMilnYuZEN/M
	AZnrUOMARbc198hwMH7srqaA4YMRzTf9VvcTRLOCDleV0bvbIDaV9JgUYv+sz9UaTjXMALn1gX/
	DuBOi1DeEfrEPq2NIvGWKJvrSOjPlSe52HRhIQMupUDtWr8ByFaGZyA36GLdJETZ4PmnCqbaYAU
	i6ZUXlfUHFiBwSr9qTRbnUcHSrXgLWHmbAD4Ee7M9GHYggbKBulW0c867w6SKHd5jotf1sJux2t
	upUQInWhRzEcDKBS+B0O6Hc/+pzjgVfV8xprQpEX4h8hKWg0fa3eEU1zVWDeCrc2eAB9rVqlWMQ
	pewdZ0T4mA6dTQbVlV0NXEdJeSKJSag+FVi7AVNLBZNhGzVKusLAmOIcsw9UedaDG3v
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id a640c23a62f3a-c55518543aamr69138666b.11.1796567094585;
        Sun, 06 Dec 2026 06:24:54 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm341212466b.42.2026.12.06.06.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:24:54 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 15:24:52 +0100
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axVwNK7amCufumCq@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <aw-CGePR8R5CkNA9@fedora>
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
In-Reply-To: <aw-CGePR8R5CkNA9@fedora>

On Wed, Dec 02, 2026 at 10:31:47AM +0800, Baoquan He wrote:
> On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> > vmalloc() is not allowed to be invoked from the NMI,
> > hard-irq and softirq contexts because doing so may
> > deadlock on internal locks.
> > 
> > Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> > on BH disabled context") replaced the deprecated in_interrupt()
> > macro with explicit in_nmi() and in_hardirq() checks, but
> > unintentionally dropped the softirq context check.
> > 
> > Example:
> > 
> > <snip>
> > vzalloc() in a task
> >  spin_lock(&vn->busy.lock)
> >   <------ Hard irq
> >    irq_exit()
> >     process softirq on the same CPU
> >      vmalloc()
> >       spin_lock(&vn->busy.lock)
> >        spins forever
> > <snip>
> > 
> > Restore the original context restriction including BH-disabled
> > task context.
> > 
> > Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> > invalid callers are reported without triggering a BUG.
> > 
> > Cc: David Hildenbrand (Arm) <david@kernel.org>
> > Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
> >  mm/vmalloc.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index a4c22c569b1d..fe5bdb4fde52 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> >  	struct vm_struct *area;
> >  	unsigned long requested_size = size;
> >  
> > -	BUG_ON(in_nmi() || in_hardirq());
> > +	/*
> > +	 * Reject interrupt contexts, including BH-disabled task context.
> > +	 */
> > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > +		return NULL;
> 
> 
> Do we need bail out for irqs_disabled() case? I saw kvmalloc() made
> this:
> commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs disabled")
> 
We can't just bail out if irq_disabled() because we will break the
Linux boot. There is a vmalloc() call during the boot where IRQs are
disabled.

This patch restores the original behaviour with one exception it does
not stop the kernel.

--
Uladzislau Rezki
