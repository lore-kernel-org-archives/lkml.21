Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213345;
	b=GBCtSCc6yiB/ViSM+Mjq3XkXNU2OZrXLOgzHU3i7KYYTAw9QfmrjJ7hCYkIErNWVFPV6
	 N6BSU4qLVJAuZvrwof25wGtOUXuc7piP1OgWiRAyd+ip1aeC3vvHOTy2woDecz+aviDaH
	 TmH2LAr6tt2FlLhQj9UuNuMGApmhadOkE1WmbogIJ2iEXs2nIPMA89o7o0gN5YyhmoFK2
	 DSfA2SaiWTNONDFoaJp67O14pcOytB9LIIn6ssS8yqZUb8lVBgoLWkhAJ4S+cB8oX48/E
	 rtiwSMsk4Kcvv6ttOY6Lzw6Xicy7oMqANUDCFod07jQykNjX6eqZIYEMLCavHvkoRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213345;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=e+s2JHZMFTq5l/IYiJtbOP4ev987okE+eXCsd+QQgSw=;
	b=mUAZ9hDYnJWHoMnPBLlXG7xFAPArpwKstey//GIkNpjl815hPcOm+D2qltkqTcE7x/52
	 FtR5j/JBzWg0bkaxEztLLcidA6qh6afPXEgDOR1h5CFFpQAegbzf6iepaTYleCVKJOORv
	 lczCV1VmbOZgwTAAOAdBY874qcfJ50HB7VQLVcBKNgjQR3fqz45K9C5VgXxl5aSYM1Bda
	 CcOaMCkVgYrDX2tyaZGxE/di8dGNSz63hqxGaSxgUgpaX5r8lOzqXwp7utKGG5vxuyKSz
	 Vytj6c6IdCOFfAG2fsN36CzFrJx7wLVFebvljzUeqF2T/8YjL+V4xd+AVSFcgCimDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7HABUhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE03606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7HABUhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF281F000C1;
	Wed,  2 Dec 2026 12:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213345;
	bh=e+s2JHZMFTq5l/IYiJtbOP4ev987okE+eXCsd+QQgSw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g7HABUhR+qnA1qfZ2WgQICpBgIX/QKRQpbSP0sfE1hP2WmIQCMeF/C+8lpOBqwDs+
	 FumyPIzYOKqdFhBnYM+K9/3saHFyIXcK3mUh90LIlD21Bcm2sXrRj6QgmIIPNgUzjH
	 GRX+UsEwro0Yudt9OFZLMrW2Gu0aYXmRkgiJwJyLec8KOWWzIidaw0CL15fWYVvwQZ
	 SldgS394kTrpZetHqOhMoEBHrEhjcmxV7F9XQKkLj6HdfxoEdkOTorTuvAsec0G8jF
	 l7fdRDqwzKlilJaNXVHancxZfNZU+vjc7TsUD/YcDe5ivaSRV22jRN1TZrHt3X9hgm
	 VJnhuKN2if4pg==
Message-ID: <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
Date: Wed, 2 Dec 2026 13:09:00 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
Content-Language: en-US
To: David Rientjes <rientjes@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261129212551.1812084-1-rientjes@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 22:25, David Rientjes wrote:
> Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> staged in mm-unstable.
> 
> These are two additional tests from 2009 that we've been carrying
> internally since then.  They were converted to use KUnit just like the
> vmstat variant.
> 
> Christoph Lameter (2):
>   mm: page_alloc_kunit: add synthetic benchmark for the page allocator
>   mm: slab_kunit: add synthetic benchmark for the slab allocator
> 
>  MAINTAINERS                 |   2 +
>  mm/Kconfig                  |  26 ++
>  mm/Makefile                 |   2 +
>  mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++
>  mm/tests/slab_kunit.c       | 614 ++++++++++++++++++++++++++++++++++++

At least for slab we already have lib/tests/slub_kunit.c for functional tests.
I agree that mm/tests/ is a better placement thank lib/tests/
But in the end you'd modprobe slub_kunit or slab_kunit, which is not a great
way to distinguish those.
Could we call it just slab_bench.c? The "kunit" in filename doesn't seem
mandatory.
(analogically for page_alloc while we're there)

>  5 files changed, 1134 insertions(+)
>  create mode 100644 mm/tests/page_alloc_kunit.c
>  create mode 100644 mm/tests/slab_kunit.c
> 

