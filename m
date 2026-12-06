Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522248;
	b=WnpmAAurIZWssMSRNCWa8j4CeuTx3MznCmDQ5XlV/2PH+gpoK0M/ylkSL9vXGG8/mbxS
	 Wt9GE/nuuJzZnBzo14jpUbWyeiWKsG24CjORAzR+qi74rxd3UTmOb7r1458VByoIYcI/Z
	 b0Dh2RtV5UYtodakvbdKd1VOFdA+j7vifivL8XYqT0uM12ia2J+3G8zS1Cis9sx6cTSpD
	 AtzhPeKoPCV1I52UDzdl2laawSD3Ey3UpKb8vLria9+LUd/fwAycRhG9pGUXAaIhfW7/Q
	 PP4wamksrsti60BLtCPj3h2kD05rSeUA3Y5az2B/UobaajYu+Q8tsqTG08If3KeGRDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
	b=pOD/oE8XrwUfWzBB1wrMITbMGiruDOOlybLGh7Sm2KFyFTIG2IhM1ih+JPf/5YgqUMDp
	 JPdlNvM62pYUFuascuiPfI39hSJaFb6eqFZHDZamlh+OVRD0Agk+3TsavBJ64JFlYlXVA
	 EVj0zg/MweUSFwtmUykWKobsNRLL4WjPV42AINAgpMZRrRCr8iDfhqoMgJ8b3Gm0nXSqH
	 vxThhkOUGBjRE144N6yMpAd9VVmtOAdGT+8BxauywtNd1vZ//3oPaJKQFABCxCQDE8rXC
	 OIx4r0X4I5uwGHhh9vFx4lwyuUfvqlzkM6aYVp9H4GHt9rDowfsQtqFbk1bkq3YnVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BfWsSJrG;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC85606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BfWsSJrG
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f048bc09d7so41075ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796522247; x=1797127047; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
        b=BfWsSJrGmfsA7hSQfA3bUoeZjaIxAyFz5k9d8MTtMjk9K/O2x2hukUHgF0X0hbUIN7
         VejYQaqYr1OWA2mLypfKFwUt+mUZMtSBSdZNXMmCqPbfbc9MFoA3xzBpqC7wScA5NFqq
         tjoh9xiK/0ir+qoszGC4tl6zx/81lwUgX1DHogfrsEJUk83B1a2nCUmzy0OohfI47GDr
         1VmUtOZorLuXyBHl6tuzr16f/FEtUr2hUEafD1MFW1QKy7y7UYDUEF7KmkCa0jtP7y75
         ZdBTPx5HjPIlhzzA7X/Bga+Y1Zjc5RTsq8gEpZn9H07mofChU90z/mNo0rvcKXrThV74
         Zrmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522247; x=1797127047;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
        b=W4CMIxX1EBkl933fGA/byg0ZssnSkEuIMC5u5LU4b1MgMIQBodwrWrAz7TWah9p4CD
         7K6FWtsoIipS3sntY50lCNncL60Uh5rUf4sLHbpZS8X+EyR3KO8eJ1CB+hu5xpa9XQmB
         6T56xC3Z3m5rauz7/kkehx2AW5n/rqSre/7bPzlkD6MeW+E2iCE/ZT4EW0EBP9ckVPRW
         cDhj3fu9gfW2BF4IQfWfilT9QJM1uOitqA0bXhYnaigkSulJOUb1/ye3r3Okk78tc9tj
         n6bex13m2/wIXsEkR9ZsRzi+6mMJyLgv1iP8NA7fznDK120o8yAsED4BcOsEqgyuWRCn
         z63g==
X-Forwarded-Encrypted: i=1; AL+hErEEcq/nYd/SCxzCZF+BiWErInI7gRUT3qSlJ6EnKR5YALWjfpNf/ei0DVW1OFt5pWsNuentcOulxu6XbWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4YH8OyBSSOzBlsmt9G2ihu8BwCdCOBQQ4LPSCKDE2nTNzI2D9
	RYASrerLCwVuFYZXaWF9iOvWjyQvqaZF0hITs7NMdfSFmcKNw4rAlT3vfGUoLCX+uw==
X-Gm-Gg: AZFdTZcKv7Tzjp8jL/HC5YVW6sruDIhW7aUQIAylJ0EwGRgzy88Ra1E8l2r7BnlrfgZ
	aIrWlQDmP4bD4boJuzGPNQOXqqhzKbTRuHCvbwKte1uCQ2mC/gMA4PKiOJVsQz6JItR+tm8YE+p
	y0Pg0SP1EZbKPqiqoeXl/GTaN9s6bu6lu0sKxYmgAMMA5NB2gC2/L+dka9vH/Eq2s6npIRBisdD
	IMQXJ43Pj7bxEKseTJQqwpwSAtX2yltRPGLAWPr525Y5Uu4rja47guPyLWswZlOoFYxbzsxtH3R
	yDNk2Nn+VXfWZzaqidcvuc75B3i2/raP1W7isl9j5w17YwzGx+O2Y16I9b4quKh6Slyw8yDBYGF
	wFoF832AX0ckHHWnKAfqJ+rYi5yddI/dFR6fwBmIXCqjNx81pIm+D8HY3TFxlndq8nnTloY+ePu
	XhxEKD9RC/x86ogkilTvda56jvXyqEfi2nAoyU7y2nTKcBLTXaaUWi4Lct5VVvgOiWjlMFE4tOt
	kD2B0X350RJC6cNT6/ikI8OxYUtnhenAYTGShD1eBzagZP//PVkw6pMCmyg8ckN8QCdIM+HCAFT
	gWtTNnR53yMWnLrPdBvlD/nGnl/YeWHLPIkJO+/AIqTiDjPkKk30IXjFotYkTFoWRaiHlNV4gs+
	B+XjrThQgdKkrvV3LIBq97FFjEkMCj4tG82rLelp6X++pn1/TWPMJC3vHyG+Cn20GfADytXVY3H
	UrnhSAJSCUeYbl1uXdOWEJOnP5Gs1Ochl/ofv+R6JBqA==
X-Received: by 2002:a17:903:40c9:b0:2f0:a102:c16e with SMTP id d9443c01a7336-2f1f4d5b069mr1389365ad.18.1796522246305;
        Sat, 05 Dec 2026 17:57:26 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:4af:b01b:ed89:6bed] ([2a00:79e0:2eb4:9:4af:b01b:ed89:6bed])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm16082956a91.17.2026.12.05.17.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:57:25 -0800 (PST)
Date: Sat, 5 Dec 2026 17:57:25 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
Message-ID: <114556d4-d622-b217-f572-32723b0e0f07@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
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

On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:

> > Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> > staged in mm-unstable.
> > 
> > These are two additional tests from 2009 that we've been carrying
> > internally since then.  They were converted to use KUnit just like the
> > vmstat variant.
> > 
> > Christoph Lameter (2):
> >   mm: page_alloc_kunit: add synthetic benchmark for the page allocator
> >   mm: slab_kunit: add synthetic benchmark for the slab allocator
> > 
> >  MAINTAINERS                 |   2 +
> >  mm/Kconfig                  |  26 ++
> >  mm/Makefile                 |   2 +
> >  mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++
> >  mm/tests/slab_kunit.c       | 614 ++++++++++++++++++++++++++++++++++++
> 
> At least for slab we already have lib/tests/slub_kunit.c for functional tests.
> I agree that mm/tests/ is a better placement thank lib/tests/
> But in the end you'd modprobe slub_kunit or slab_kunit, which is not a great
> way to distinguish those.

Ack, agreed.

> Could we call it just slab_bench.c? The "kunit" in filename doesn't seem
> mandatory.
> (analogically for page_alloc while we're there)
> 

Sounds good, will do!
