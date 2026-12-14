Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281526;
	b=KnfArZap2r/Z1cxFMsWyHyQ0W6crjCO6phNFfUHODWFDvnjA4cuk0wZR8oqw6N6m3/IS
	 YxNuKlIdZNQdZHcHw+vq6n1yOYNj59MSWS9AtzuzJOklTQYNiyMWPuXVJKpVnQeAeB8eI
	 YNtGATB2bjEOBOZbU5eoWViUmRBhfw+BBdLAxHLTU31ywmxUVa5Fw8QhF0tQuSxbiicc6
	 UxRozfEGuJ10UGelesn6HdKT9rOl5/FHl1DUMr4eDcn4rOIysZ+RA1Fd9Aw1zIqvvC96m
	 rS7/NuFoxen9ljh1TnHfB2ygAMBlTlWKlsFdse55I3CUjec0VRcHQMG7EMOqQWGNCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
	b=tZ/pxXJOMS6QWbY4fZxpVrHlP9wxVCX3OOIZcQJM8NNMdoa8K07JgOMdV1oFPPM7ZYwv
	 tymhtu/X9R+bl1j0F1Iq9gMSNVIc/8cS/LGSRRSKkqzCeRFrz6Kfuo6aXhrB0l7Oahsxi
	 kNHAgTzkmTj26NNuM1yrKQmEDwPJ9klC2wOGHGJ1bB9kmk7UXVEN2GhyB50AUPZn11Fef
	 NMr/SuqjhGXXBEBu86D0ViOAs6zcqILWFeK5IrVGZY0E8itOTZmMt9s1w2R5vZ7YFnhSk
	 L2HTGcC9ZdauX9qntyWnFW9CVM40JUS5Q54OKx7dVaeBARxUUxTcI3b7cueEw4m+w1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697EF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so392135e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281525; x=1797886325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=Helt1ETY/SVg6jPc32yuWWdibP72YArzBjW1ULBXbmKd9cuczfWkBJzY7s1KxQQZ5p
         hw6NRR2FEucDPiPNjbxABRN/bbnJC+WbAKVHzp6T8tnypB2TSARiT2sX8nsn4aamf9sf
         XDKATRqXhEsHiED/S+ymYcpA3JbbD1WVXoRN455Z9OW6dU5Zr7iO1VQZrA7QcBPDt4Z7
         zBbJN86psuNaoXMiozwTyXLGv8RNrVw453+aylh62N21/UCyOkwSQknG2soRSIdksh4u
         XTYnqacFCt3NbpeqSU+edK9VU7Gyj/pH9a1sPWSIk+Dgpe8DKZ5IE/F/dQV6SCZ4n8YI
         +Kpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281525; x=1797886325;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=OGAxvFi/qF7kKM05cZGXf6q1avPq1eJFJk0Kef0LWmAl2gdXtwu5cbQXFo4sbcSSsp
         kTpWY7AhTnMhZPrt4hnUM0qtO9iYH5wEP8nyu2oK7jUOFDd759MTID7s9pqHRNkXKasj
         0gsy1XVsePHeqSEmGzfr6yFaDijjdEFGQVvrOWQAwpx++yq1Db98sCYJ2ZIG/YY94UiH
         AWyuCV5ffZWeZV92Vuj96eg4XhDLVDNohXx0+EFwNt/Iqs7x+OFywfzqK/pb/tugP+F0
         WdC7fXdZJX+GQ1q7qJmntUvJg4q6NuPjppwkju2fV4+ApOsApvH2cppunZv2/b1rB4s+
         9RTw==
X-Forwarded-Encrypted: i=1; AL+hErF+V4NY8fG9QtQiOK9muicuridpS8TjxEi+n/4nrscS7+pNPxyCV1yIKUPUQLq622QQBAhnU51QIOjUn18=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HItrE8q/xSqZjsAbxAuLg5ELgsosdZTb0AiyxxmL4nAyTOHDx
	otYD+Z8byFjvYkggtYa2MdAmnmBn1OsWzed/oC39bHY/fjvINwW7hZZJ
X-Gm-Gg: AZFdTZfQWeJEGZ52YSVC7d091jxce0/txXUaFEuM0XJps/QgMu2QU5bQE02YZcIE/Xt
	SujfqaSlyDhaFsa0thJBt09G5zcI/2ZrhKHeg0B1bMRjeUyFpb8vaL5jXbAPWPonppQgDKzMP9C
	uQu+ApZvBgUkBrU8jWSJ4mBwZU8GJzsJ6ltARpguFZP6HNHP4wuwCFn+GvPtjx5irVYQPKCqhsi
	AXV4c9XEa5MXXiZpBhsnQni9pKO2xce8yAOFHW/KvzEPv70PLPVarLAxaN/vmsL0rRsVKHgZNeb
	uWryo7qYHgn6tsy0Xi1tRQb9EvgTDw44nVLxlNQAyO/yP8DAW84CBMHqRLBMEGMiz37L946h2zf
	5EgrNeEdpSmsvLMEUfV+gLxClw7fZ3k0YerqBVPOo/QJkAXPzNtMQTX43Uol9EUWJOXL9OUQBcN
	1g92Rwa/8bZMO5xneat8mF2zXGmxMns1P/x6jqoH3BwtMcRBcqr4YhYMEuq4s5EbpH+J4FN8lGV
	9OhCKI63ri2pjVGAflX0U7sDunJ6LMDJDTec57gYTI29Ag1abccqZItpk0Qt66DY+7mNgxG3VXw
	STqWTHNp8dhoXD/wfuIimXu3cmX1cLfRnfI17hTOBTcq8IB2N/AN8VjxPtdw+mF5F2Q=
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc34d6468amr157131905e9.25.1797281524613;
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1817sm17608125e9.9.2026.12.14.12.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Date: Mon, 14 Dec 2026 20:52:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Hans Lin <tsehanlin@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
Message-ID: <20261214205203.5c6a6896@pumpkin>
In-Reply-To: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
	<20261211035632.2181390-2-tsehanlin@google.com>
	<20261211170344.192f0297@pumpkin>
	<CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 21:55:05 -0500
Hans Lin <tsehanlin@google.com> wrote:

> On Fri, 11 Dec 2026 17:03:44 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > >  	if (watermark)
> > > -		rb->watermark = min(max_size, watermark);
> > > +		rb->watermark = min3(max_size, watermark,
> > > +				     (unsigned long)LONG_MAX);  
> >
> > I don't think you need the cast.  
> 
> Good catch, thanks. Indeed, min3() already handles the non-negative
> signed constant, so the cast is unnecessary.
> 
> In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
> signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

I doubt you can have one of those - there isn't enough kernel VA.
I'm not entirely sure it makes sense to allocate 2GB to any structure
even in 64bit - but others will disagree.

David

> 
>   if (watermark)
>           rb->watermark = min3(max_size, watermark, LONG_MAX / 2);
> 
> I'll wait a day or two for any further feedback before sending v2.
> 
> Thanks,
> Hans

