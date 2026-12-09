Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803529;
	b=aEVJD8lGcBEzoylky0ibWcp6zrTs8KJG9IU+mPOcUNk4nxmBOrko/4cI34FwZM2ElXO/
	 rP5Q+lqnLpahzuoM5Kppg2w7ratBEUwnffhGYdSowrSiBFKDv1/fSVUkEJsq9mo9hDnVT
	 wrP2gIWeQK8J/c1zWvFoAvpnH1ybJnW6ho9WTnIGOxpjijuYlc3tFX51GjHKabHxkZPXd
	 u0sAnLg2LEKHF9L2MOm11ORSrb7vMFhClBhoopjdCiGjmg0yrkunqH72T6FfJLdsp1coI
	 Esy8Z9R0ZhbwKl7KlcHmAapHRCwUUIiG5GGGDAHKW5sCkob/xApq0NjJz+l/Xek16xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803529;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=sgqkIiAeMkiON1D1k3JkjuiLpilX0q8xlTrA2EwBPAo=;
	b=bDtamjJzwmEiaM8ug6fPEa0H+AXC+QnxFomTyN3mJgQyN8teSZz54+c74ttd8QoYvquZ
	 Ixf4tsyrplP5mYhKWSs9ozbNhJpk9eIiIOeI2Pz8IBOKT1PtNe3PU7zV04UnOykYRq4+T
	 5mLnfv3FVa7gditZ2MNGnzPtqLhW9kqDbRmn+lWlNcT7c0Zssvc2XRtMYJxBV+9nvK98B
	 Qo/EDg8ckAUebT2qnSNz9yox/qfSZnpyjAxSXoKZgv55uknIlj7Az0FIKSfMKCY8Tr5gd
	 eIivPyWAMifLFlsAs6mxlxPVdl44+Y1gBEwcnUqi4J8AbnxPXut91YTQggi4ysaBi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ea4mX/NG";
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ACA606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86ACA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ea4mX/NG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sgqkIiAeMkiON1D1k3JkjuiLpilX0q8xlTrA2EwBPAo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796803526; v=1; x=1797408326;
 b=ea4mX/NG/uqC0PUv/5h8QXB8JKcUugWzq11XEzsbypJ24hmjZt4xGzCqXyN1ICgwV/1A3Bxc
 YomvkuOGLo0dgvyiaJmvEDXx5HguzEZ57y23jEg9iOqNp+/FrDKjWwKVAw0YbRtYuvQ6OkWRH0g
 sRFzFago7pTRKi1o9vs8lRBg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9468745e2ef5d767;
	Wed, 09 Dec 2026 08:05:23 +0000
X-Mizu-Trace-ID: 9468745e2ef5d767
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
Date: Wed, 9 Dec 2026 16:05:06 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 Gregory Price <gourry@gourry.net>,
 Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>,
 Usama Arif <usamaarif642@gmail.com>,
 "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <DA334701-548B-4D61-9822-4C526198FBA6@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> =
wrote:
>=20
> With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
> vm.movable_gigantic_pages sysctl enabled,
> alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
> PF_MEMALLOC_PIN during zone selection when faulting in a gigantic =
HugeTLB
> mapping under FOLL_LONGTERM.
>=20
> This can lead to allocation from ZONE_MOVABLE and later fail
> folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
> but alloc_migrate_hugetlb_folio() does not support gigantic hstates, =
so
> the pin can fail with -ENOMEM, even if contiguous pinnable memory is
> available in ZONE_NORMAL.
>=20
> Fix this by applying current_gfp_context() before gfp_zone().
>=20
> Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages =
sysctl")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

