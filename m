Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121529;
	b=BFgUBEgkCdHhCp/h5vd/HVnMBVJH7OT+98m5LhCTgNEgbP5A5yZrKvwo/RY/3ob4hLlS
	 Y74nPgdzCj4gFnSQVBXS8sNvQJ7TzX5b9Ibz7eseqQ3KM7zfSlVvF/BduT+PqV0uVr+g/
	 YbmO5bCX6bu/oFurDU9LKICYyv78m0OXQb447/eh2KIulGf21djnR5HVFg1sFjsyAdlfl
	 sq6FIBXbL5pW3BUWGFx263MgAuooWB6m7/AUbrQAN3JGlsWkb6knoVX7FCLOy6JG4ur9Z
	 xaxQuoKs63XBs/LX1gO93+CNH8b2roAD4YkYv0h1T40EEYIY7FINC9O0IpdIr+I3RYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
	b=3E+ql19Z5AdFQbifNP4gKipgfag1rMXgPfRnMiCRJTYk9C9SAHTIRcDgCDtGiVcZq7aQ
	 FXzVo7vk77LIb3CfluYOnLVT0GofPlUa8e6csGc6q4lq2hE2RlVkqzkd+GbhhrpU6l2Vt
	 wxJOCEow4oWaQelm0AjTDKnnrHPZlbnNP91FXXxRKJiqMs8Bm8O44l18aHLDR2MeBhH42
	 acVPYnyRJQN30ug6OGX/ZxiICSXP5JGIM0uvUBbrdpsqoBWcp4FHnIZ9X36nOIR8yPfvY
	 VxSnXC+Mi6/a5QDrAofI3fMgMEXaVKsWqDalPp465KS2ZerjgCpwuI9cd8Ffighq3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="SgB/zLHk";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2880606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2880606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SgB/zLHk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9375205e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796121527; x=1796726327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=SgB/zLHkCkZaj2ARkLcfryT228xue2mMoyfoomKe4s0stLTMVt/xiKTdcfh1tiaftl
         mrLTrz4nTn77X0QLZ2hGukjINvFDMmAS1FiVF6qbcEiQpvsP7EUoiz2kgQ6QAYGAR+Fj
         ulzMx2yPbF+F2BuPDDUPYRLNB29pItX+APw4cXen9PibFisyq+RsFiuWL1W3cxa8/90E
         5Oywtr4e2MNUdtSgQo6IxMJduzosADKKsv4AIjSdWQg2Qsdn8DxWax/H9T6Aqr6wDWld
         FWW21VJeJ6tB4h0rBKm/Rpq8S8X/DsHsI0wrlusbYIXcmAHvH7phyiJnRLE0KvCBwdX3
         lEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121527; x=1796726327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=IAXsfTKnILgIdZL2gBrvUdy6TOd1KHbnachblCuF2M4znnSGsiJ+urMz/6lLq9xJ7s
         YT0YT0PgQq5Weyt0zSmGmx8Oz4yP5rv1q65D4Uqi+W5W5Jo3Yw6bMCg5UbKlyynga36a
         HtldPXaoU+us7BZI6+8gmfELBEcTn0K7mnszfMTAmty/XLA9GAStEYYa55pPdjjEVYb1
         kNiKc1hhuMg7UL309NS4k7+s0X5EETeNvCx7K8NIKtPur34k25xwbdnFiz2ceUATuyq3
         fbnxAnTcL847AEycK6l+/S4JXH4YQ8qvTXBs17Zku6cDBfabTcJwJTcAypUt8+HQJ+5h
         P5qg==
X-Forwarded-Encrypted: i=1; AL+hErEu2uEQvqUmtQnNfFKCBeqNx+C7dEn21k7THeMaNn8aNeD+Rp1BE+vVhRq09TqrX0onHZeXNtsB5ZF/MRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p0zYC4S2le6HfIs225zlWDZFjLFxhxOZGAbotXEwJsrGPbVsB
	86S2ivSe6jiNqrhIC4vqeaAFRJeptEq/wgPJzdtL6HnIV+zXlZjC2DBWvWI7Tql2qPw=
X-Gm-Gg: AZFdTZc+5Ya3FpPXRsqFxbdJ2Y18Pg+z+y/nm86OfOlho30GaL9ij/eK+BV/PJXuplY
	BRav799E0SZfz/Nh9W+Kmy0B04vh8/+pRiejdj94Da8kMGKfE/53jTiAqy6PE/BSF6s14hr66WJ
	dxVJjP9dRwgck8nUrJKbHcyvypSen4kFlLgyT7vKwwikouNmgq1RvbR7rFshHRdBLMmDCsTv1Pc
	qi7x3x0Olq6P0wFgV7CZsc9lSJ34tym3ZO59ti5tnN9asP1wP1fl+wFZ72t6g/rJ/mQKSU5evG4
	v+iEJO5up1tsbrd6587EUoMhFG2fDMMb15YPb9KAnewrEk2FdyMnwcReb6fIGXt3TM+8gYDSRb1
	lv5QLWa6TActrbywlzULi/4sIneBV6Nysj58qzP6T06ALEnP2MxnCO2ZhB9OurYkJnnJJNcci/H
	IO+AIrYmfalm6E5zqTevjvYyYlwMiJO3Kd3Pi6+ZLRX6XVpYO70l34bno5yh1gWOrPM04t8/CcE
	ZT/qCx5GPksVt+aOZAiNbZeAUbUT0u9uW1z3YKncSiTOP2JTxFRze7jitC8CufvR3lrGPMmDgA7
	HZbTfFvGa2OyscT+lweaivBPR8e40udWY1/NvYQ=
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr727320425e9.1.1796121527363;
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm817193485e9.9.2026.12.01.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Date: Tue, 1 Dec 2026 11:38:46 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>, muchun.song@linux.dev, osalvador@suse.de,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6jtnFk2fZi99-H@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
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
In-Reply-To: <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>

On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
> On 12/1/26 10:12, Michal Hocko wrote:
> > On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> >> From: Qi Zheng <zhengqi.arch@bytedance.com>
> >>
> >> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> >> unpinnable, causing unnecessary migration or pinning failures.
> >>
> >> These folios already own their CMA bitmap ranges, and memory blocks
> >> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> >> HPG_cma to be pinned directly, including in ZONE_MOVABLE.
> > 
> > Sorry to chime in this late but I just learned about this change
> > recently. I have to say I am quite surprised that long term pins
> > failed on their own cmas. Is there any actual usecase to require those
> > to work out there?
> > 
> > I have no objections to the patch but I want to learn about why nobody
> > cared until just now.
> 
> I previously had reports from people using hugetlb_cma for backing VMs and just
> wanting to use vfio for device-passthrough.

OK, so there is an explicit request behind that. So probably good to
have that mentioned in the changelog so that we have that for future
reference.

Thanks!
-- 
Michal Hocko
SUSE Labs
