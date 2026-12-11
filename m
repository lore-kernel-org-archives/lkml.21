Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956523;
	b=mppKVHBvNqt2D1x172KfrqXuJ69BumJGo7YTOixjdZ63BHQdyWEWVtHIObGuSc+bbnLc
	 gHkHUvwolPFqHYuqXLx7iel4rVzknAOl85BMNH/4g5d3LlPe4KMt8ccrFs3jRCyUnQhZO
	 LXhWOjc3uXdAgnHVjjz6snxL2veQ5ufcKBre+rdtH8QJjEOWckTAZ2Ms5kfiSAEh98cEz
	 jChYidnzf80tCWpIFlpxuBUyOntMlDNPBgFiN8/LvnHiaKbFIcPFWQGnobiESt++QdE7W
	 bsCCy5/cd/euek5HmRhvY/dDRmglfXoeKlK/5NUz2SGnw8SwQGwLoSejJMv/eK/YmKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ucLnEQRPfddLJ2Trr/zL1xEbp8oXLeF9qX0EikNb9l4=;
	b=NZ6bsmOL8qNNmLw5X9IuG38LZ8AHnvNVE0nQ+xdVX2prd4Z8w0Z8qWLZZxKjjF0j2GxH
	 PYPfmfc5ZCtB+yGvj/R3X4ZXVwFBDEILzjVFz/SSKEz/1ICyD0vs5oKKks940/olb4reH
	 Yn5q8mtw/oeKC9uuKz3z9MU4UB+fxlT6XVnu8d7+WFpYgs98VopdfRxyoq+wvqOTeX9T6
	 VrsaR291BXsC3BtrpVmlCtZqCObxHuCFsA5tuG9HIvvYzPnT2v4GgHCqo5FGt6dXhMmm4
	 5GVMmoIZJYaPZtNwFjT+6bnbBtbR56ERsev+gmp/gi8IprMCRmKdHLj+tYVuL42k2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Uj0HTSvG;
	arc=none smtp.remote-ip=91.218.175.137
Received: from mta0.migadu.com (out-137.mta0.migadu.com [91.218.175.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186EB606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186EB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Uj0HTSvG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w/ryasNNOpfC6+nemAVYKlvoa/ERBGv2YBi8YnY3nFU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956521; v=1; x=1797561321;
 b=Uj0HTSvG2HwM8S+Xc4wvFFF1tpVS98NYnBh5EQw1p9XeGCtfpACkc0OZZKA5QuNbha2FoWSm
 NTPxwglPU3uEpDw3qdWDSLwW1CZFgxx7mD95OfcWudONbnxTb6EF0hLVt0xsFO6r5RH1ZIqHc4j
 q458sRWmv/ocseSqp/oXMxRU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd51420720467999;
	Fri, 11 Dec 2026 02:35:19 +0000
X-Mizu-Trace-ID: fd51420720467999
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
Subject: Re: [PATCH v3] mm/hugetlb: charge hugetlb cgroup and memcg in
 alloc_hugetlb_folio_reserve()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
Date: Fri, 11 Dec 2026 10:35:01 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dave Airlie <airlied@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Ackerley Tng <ackerleytng@google.com>,
 Gregory Price <gourry@gourry.net>,
 Daehyeon Ko <4ncienth@gmail.com>,
 Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D11A5477-E831-4119-AF24-C896BE3A3E3D@linux.dev>
References: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 12, 2026, at 10:15, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> alloc_hugetlb_folio_reserve() hands out a folio from the hugetlb pool =
and
> consumes a global reservation, but unlike the fault path it never =
charged
> the folio to the hugetlb cgroup or to the memcg.  Folios allocated for
> memfd_pin_folios() through memfd_alloc_folio() were therefore silently
> bypassing the accounting: they are never charged to the hugetlb cgroup
> usage counter (hugetlb.<size>.current or =
hugetlb.<size>.usage_in_bytes),
> so the limits (hugetlb.<size>.max or hugetlb.<size>.limit_in_bytes) =
are
> bypassed.  In cgroup v2, with memory_hugetlb_accounting enabled, these
> folios are also not accounted in memory.current and are not bounded by
> memory.max.
>=20
> Charge the folios to both the hugetlb cgroup and the memcg, just like
> hugetlb_alloc_folio() does.
>=20
> Test with a process that creates a hugetlb memfd and pins pages =
through
> UDMABUF_CREATE. The counters were read while the folio was still =
pinned:
>=20
> Before this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 0
> $ cat /sys/fs/cgroup/test/memory.current
> 1351680
> $
>=20
> After this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 2097152
> $ cat /sys/fs/cgroup/test/memory.current
> 3313664
> $
>=20
> memfd_pin_folios() can now fail because the memcg charge fails. Two
> tasks allocating concurrently against the same memory.max may see a
> spurious failure. That failure frees the folio, returns the global
> reservation, and undoes the hugetlb cgroup charge, so no accounting is
> left behind.
>=20
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning =
memfd folios")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

