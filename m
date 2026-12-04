Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397162;
	b=RGdewXZpApn/Fbu5SrjJvud1j8LNFwauKXHA+pCgxfqVyGS3UMW7sjXdxqbgHxrQBSpU
	 fjVxCj4NRItkwyLt6oYgqMGY2W4QDAGwI/I0+vScc+Zm/zpZNNkE0jNSxm4zIaQLzNLKm
	 AOLbs7i2ygd8ud/JUqLZurNhT7WDKsttldEUeUUhLjUTXgD03/9dTi5HCSCVdWtEZz9SF
	 0vpBmtHajfW4MFZYnP7Lwmi6ObivuFfd5FGR7qpPsn3p4LMWPagKYjXrlF+3cULXVEt9q
	 lLd3b2RNE76qTSJ5+NOp0IUX9khyru2xfp1SR82W5Y+SnZYWDnxfyBF4OhD/qWXw6wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397162;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
	b=zXSDk3eK27kYvotJEErQtk5jZ7tAubv87ACYhzmjHbkG8DIBgr1hoTdHAktO3aDUCOTA
	 Gs0IXiYgpIN2eivaJ5Flh+06iO0ZDPZMsUj6nS/4LLMtSZXSqVl6B74snBwoLg2ow1R/0
	 8LyVzPUw94CqlwqeZ4Q4tA+tYOuUZgv5qd3p5TbHCvH2+Q4xmweLxdJc3f1cPfDY+d9Bd
	 WzH7b2bznUiCrGb/UrZNMX/xm9L3jApFiK4RsZPLgfHNInSS2UODlWE7N7uzZYlxaBzRk
	 ld9lY4hU77gfQXckacwx0w/LrGcM4+vldABUq2BGshqGQsXhONx1OLD5y2bt303SLMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ULJtw+Kh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhGHXWTB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A3A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A3A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ULJtw+Kh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhGHXWTB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796397161;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
	b=ULJtw+Khvwmf9WJM2SLRQLwvatUPNpiVaum3VIeB1E7OAZ8FJnfIA8Lxkau0F+N6P9Ail7
	9awDRGUk7UR/oroqKkzNWP5YyaEcRxAMV6flboiDCZGAlAbbAJ/cZk+2Bdsf5KF2+y5EVW
	0EjSekZjeYcVUUOS9ZImtfJ/Vy6pv3U=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-0ff-VbjfPmqEDmSM2L9pzA-1; Fri, 4 Dec 2026 15:12:38 +0000
X-MC-Unique: 0ff-VbjfPmqEDmSM2L9pzA-1
X-Mimecast-MFC-AGG-ID: 0ff-VbjfPmqEDmSM2L9pzA_1796397157
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0bf2140b7so16125517b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:12:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796397157; cv=none;
        d=google.com; s=arc-20260327;
        b=n8H5v6YG7H2jqh8i0SWPOdY1vSUKLaPy9QSvvVYDJM7n4qlSt1GnuDI5xCzZu5JOYH
         rgzmT8yrPpFUCSfMy87yKYHCrZ6MsKS1YbqayA4i+xWTFpEcmifTpzuCwn0IefKKl1lP
         T8UV/JS3xIrWe5WKe4rYiWeDAC+n2tFMIrFcRXv/5kblxSfQqckTUuu8udtz4L7sdQkH
         Sr8zMh4Bgafao7917aWzNrIt+b1PZ2iVVK58UE7hscSS02JuQjhus1uFmJ5aVHBjkcqy
         30BOF4WOnrzqyfaKZrOA/XDAB/S4WzebBaHak7l7IIXSfFPKsjgNoFxHlRQvSUQT26lD
         qwKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
        fh=RBzBCAe6T//2FO2lImcuhOj7brBfno1iU30ItaNcnAU=;
        b=OlRvr98kLpeffTLPBsW0fuAO3ZoPTuFHQJrpl7WSZ9k0mZpvbNrSqG0X5AejDpBMdH
         g1ph4s2MKnzdO+ZS+tqMDIXnVpelUm9vJjbBYM8GcH9ZM9X84i8043rWKz5pvwDMRg7n
         e8vp0n2T1YO9ATue0Q6Af+ka0HjOQbn+v807AmOkEogN6D0Q04MP7zeoTjADxresE4fv
         hUFoihbZvZsyploiybj/M8bUQUXrI2mnrl9pHvil1/Leid03NVzjI3xNdSu4R/17+v6h
         My3rxvUb7M2KCyyx0yM4E7LmYEE16DWvpTsTTL5RN5jyBrXUPORwWqsCu+33suy1nTSG
         4Wbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796397157; x=1797001957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
        b=KhGHXWTBuLzth+KxOrO9XYx1yNgl6Vdm0BAJ0vGmeGiWeZiRrzXUAXaXYSQV6kDfm2
         G3SmV+OpDCbRE4BhJs9TZ9R108PgNHsrVJgxIda7kaeP0iSL4VbsH+eow0wYJzdD65QG
         9FOy2hhXV3tICjBpHKJ0QoeJeNn++bL2DO2BMx07HBPo3zOZaOp5KGxlDLCvMF3Wl5DO
         HY+V6rzCLz1LQJVcb/s8wr3ciP6YXQJIRf/VV11sABJfyuGS5Srop99WhXjdb2Pwn7/g
         FE7b++Zf/if6hCH1a6qdHjEXIBm56U1VGs1dG3CdW/mz79lRTQFdAxOG0hDZxQ+EXnkd
         9SHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397157; x=1797001957;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
        b=UJsmqJef43NDMx8njwJQuhjvyEiPxlAd1w+VwWH7QqFRo1cgKwzWgrIDDGs4FwFpt4
         +c5lMb29cKzNnbOke2vyxTgIPyl+ZfF3qsrFrwUQ4RhhPR2w0ws5bavphl0W4EfS1mnQ
         L/o7rS0OFoquIKWburhmp+E7Yhfgilacyv0MOveIEwnhe3y4U8CdWeL7mQESK378iQpp
         uplG/a4mj5ZWRPdT6kZeE9gMCBg7B2bgTwNNGPn6edYVSvmwljaoMCXZKUveeoW/Px1g
         kVLk/Defj2VUNbL2XTx9YV2zrCkC+GC+SziRPw5nno8kHuZAGYfMEk020sSx/2N+vyfg
         qKLA==
X-Forwarded-Encrypted: i=1; AL+hErEnwnYuLqBlDBgiU1cd3yur95tfHYoK5WD4mLNIlAt1FmXBcJV43qn9r6MS76i5wSPpXQv2KdeHU6ajSU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmLwV7AxSsfdlzA4xtncvXaHybD41LFbfwwfdtgmTlXlZCA6u6
	cEfUM3PtJywQjXfBbjSEReRmuvPo3WH0JC1vnph89unU70SuA5ExLopSbRE7GaS1hyDMhY3TDgY
	c8q8uOJRKBqBGmQbGyptsuspwkoCFHj6bhkTLjPdd+Qa+iBeoXFM82JPCcUU2s1ctFnRvtviIfJ
	qB6C604dkweUYeTzLtdZkvu4m+9A4iceUt/PbGyMrh
X-Gm-Gg: AZFdTZf82Gi0hsLUh0KYGzLuBBKZ+a6i+gI4OKijyATo6PJSREPN0blR0A/8ip16UrY
	J9BsXNepZTSmsCYmu+eSSOuz/KrzcUgVqQO+khpzquewHJnkG9xZXoqOSIEDPvHPQeCBwtnU6OF
	BrvjNKVE6PoOo0GNhqQAHEmgtlj+QAz16GKFFolK5SpJcFtmkLewGpYXq+
X-Received: by 2002:a05:690e:c88:b0:67d:e9c9:8e0c with SMTP id 956f58d0204a3-67f6ec69e0cmr1344794d50.25.1796397157500;
        Fri, 04 Dec 2026 07:12:37 -0800 (PST)
X-Received: by 2002:a05:690e:c88:b0:67d:e9c9:8e0c with SMTP id
 956f58d0204a3-67f6ec69e0cmr1344774d50.25.1796397156899; Fri, 04 Dec 2026
 07:12:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
 <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
In-Reply-To: <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
From: Jiri Vozar <jvozar@redhat.com>
Date: Fri, 4 Dec 2026 16:12:10 +0100
X-Gm-Features: Aa3M54rRP_fb2VyMAXC5OoExDkxRJpNS-tLytL52LRWrpbPuwi8euuLJi-gQ-iE
Message-ID: <CAMgFczBOz-no8ErNVh9KHyFiXzmqwSFK_37dXAvkAE72xUpPtg@mail.gmail.com>
Subject: Re: [REGRESSION] sched: 333238da9a19 makes 1-CPU TCP loopback
 ping-pong ~25% slower (lost wakeup preemption)
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 10:15, Vincent Guittot <vincent.guittot@linaro.org> wrote:
> > - Is this an expected consequence of computing the requeue lag
> >   correctly? Is the 1-CPU synchronous ping-pong case acceptable
> >   collateral?
>
> Yes, This is the correct behavior and this is something we discussed
> there as well:
> https://lore.kernel.org/all/CAKfTPtCJVBpZNm7bVUSQZ01Q-iStNZvdz6BiNw1NN9+7y0+=mA@mail.gmail.com/

Thanks Vincent, and sorry for missing that thread. Our traces match
Tianchen's analysis there: the wakee's lag is reset to zero on requeue,
the waker stays protected, and every round trip ends in a voluntary
switch. So we will treat the TCP loopback numbers as an expected change.

#regzbot resolve: intended behavior per maintainer (correct lag
accounting on delayed requeue), see thread

Thanks,
Jiri Vozar
Red Hat Kernel Performance QE
