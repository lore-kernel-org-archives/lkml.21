Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798429;
	b=RQQMUWDuxTGYcbRocDm46B6VnN58V+bX7BtL5VdrNWO8SOvCt+Iv5hxHgYWZtDO6AzPU
	 q5VrOUV1qTKnMgOR2rnu2n1ToebBxon4hWeRspjraOmvnxLdLK8gkEHQO+P2UkOIf/sdf
	 F3S9D+X43RfJYYLBFdlxWKhL7AqYtddkwv7XK9Bj5W2OyjcOJA+nIl/CFfcWvzKG9zH/4
	 RvBS4awzwj/EBE1P5HcMODe6wbzb9ZNW2At7MA+a0vNpZW8p9B29XZAI4OdoGkc/FHKHz
	 RZyh69t9FwH7atxFJZ7mN10wDE/K98Q+gBwMb/1pJ42yjZzHTaDk7tYeET7p2hJOsvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798429;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=RZiZ52AdSlx0JgdAkXxBnTTMRALQ3Wggnti29sv1oXI=;
	b=Yau0j9vqdTt7wSBWxK5dOPYMA2UcyTyVqa/bQKzIuDZwuuQebZgHdgedEBivq4hVFWmx
	 rpLXVvUDnLWstgqZNSHObeOc9Zkc6YrOpRq13fhh1VXzKsoY4oTUJOXB3g+gMQA4y9Zi9
	 GDvRP3N1zM1RyeWqkgGm7oBerm1zFc+drhZYq2ZA6hBGsEtMZVXuI0+M4AThUoZoum09D
	 JBge9bkMHPi8xIVNAcalj79FcUub3C1dWDcZIOASjU71EZcGcQs2XEYA3a/NDPxD405Qg
	 YiVVFHY/UYxYD77omyU9JBMwLB2rxMFO2UHxdsgFugGv9uuq8hF1wz+z/Oodcihl7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v2vdNZB4;
	arc=none smtp.remote-ip=91.218.175.165
Received: from mta0.migadu.com (out-165.mta0.migadu.com [91.218.175.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6297606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v2vdNZB4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JN1UjwCJQndfG5PV0i2ex7iy0ZecjhLxsEGZI9aKuqI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796798426; v=1; x=1797403226;
 b=v2vdNZB4y7uwG106ZE8CyYeJUyelAnn4kWn1RVIAuOgG5BV2kpaq0DWyLUeeyE/30c5UBLxb
 p/yUj22N8A4PsLNky5t/6WJGqXdKsaNrAoFiHySZGcLVKZY8OT1K/mw7ZofWHZtnIWCh+gpL5o/
 ijXbwB3SpRQovmzsm5X1ZuUw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ba1303b91c387ec7;
	Wed, 09 Dec 2026 06:40:23 +0000
X-Mizu-Trace-ID: ba1303b91c387ec7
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
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
Date: Wed, 9 Dec 2026 14:40:00 +0800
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
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> =
wrote:
>=20
> A local LLM review of the fix for [1] flagged that with hugetlb_cma we
> can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
> pinning, but these folios are not pinnable.

Hi Vlastimil,

Actually, folios allocated from hugetlb_cma are pinnable, while those
allocated from other cma regions (or MOVABLE zones) are not pinnable.

>=20
> Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
> succeeds, the pin also succeeds instead of a previous -ENOMEM.
>=20
> This however doesn't address the case when the folio was already =
mapped,
> so the pin will still fail in these cases.
>=20
> There is also a user visible effect where pins can now fail with
> -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
> hugetlb_cma_only is set.
>=20
> Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
> fails to allocate for COW, it calls unmap_ref_private() to unmap the
> folio from child processes and then retries. The comment there notes
> that a child may be killed if it later faults.
>=20
> Before the patch, a pin-triggered COW in the owner allocated a CMA
> folio, so that path was not taken. With the patch, when the allocation
> fails, the children lose their mapping and the owner reuses the
> original folio. The pin then succeeds only if that folio is itself
> pinnable.
>=20
> [1] =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
>=20
> Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic =
hugepages")
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
> mm/hugetlb.c | 9 ++++++---
> 1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index da5d04edf7c1..664bacc41d59 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -1364,9 +1364,12 @@ static struct folio =
*alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
> {
> 	struct folio *folio;
>=20
> -	folio =3D hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, =
nodemask);

So the problem is in alloc_contig_frozen_pages_noprof not =
hugetlb_cma_alloc_frozen_folio.
We should fix alloc_contig_frozen_pages_noprof. Something like:

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..589ec20791a7 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7614,6 +7614,8 @@ struct page =
*alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
        bool skip_hugetlb =3D true;
        bool skipped_hugetlb =3D false;

+       gfp_mask =3D current_gfp_context(gfp_mask);
+
 retry:
        zonelist =3D node_zonelist(nid, gfp_mask);
        zonelist_cookie =3D zonelist_iter_begin();

Muchun,
Thanks.

> -	if (folio)
> -		return folio;
> +	/* CMA folios are not longterm pinnable */
> +	if (!(current->flags & PF_MEMALLOC_PIN)) {
> +		folio =3D hugetlb_cma_alloc_frozen_folio(order, =
gfp_mask, nid, nodemask);
> +		if (folio)
> +			return folio;
> +	}
>=20
> 	if (hugetlb_cma_exclusive_alloc())
> 		return NULL;
>=20
> --=20
> 2.56.1
>=20

