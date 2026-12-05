Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449539;
	b=rWVqIUVtLMZrmkATfRHEK/2pZhW69ZYCM5TogtOM/ce1Culs8tjvucaLuQKAtwVEnOvI
	 wVGy8dHGIengVcSFmk/esMuHcJ69enM6R1+OqWzvAp6MgjT1X8np+L9h06DXb8QJYHK9L
	 xO9Nn3CVg9J22VdMC1/yKI/++HCPltcPWp2oS9s50sOXwhhZdl/KdtsbpxYx6vAHp6zGV
	 SpOruvaR6ZFmNOcb6WMd8gCQEjr5mDNCCRmKAEwsTQe9RajsG9fvJypOP5/onFtD1AfoA
	 F01OUyadoAKGalWr0eQh5VABAp1mbtsLWuPAJH5z6Mrwoc8R2pvM/oOwVv5zpJmMtzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449539;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TuH+pLdbYcDndspOAZnZajtS1MVQ0wtwIVReSE7Ybxk=;
	b=uKu7/UDfQTQExiLm6lqSMSpsGsyhSsoNcNRBRklNZp0ZiOn6ZUt7jLxhSal9FNfUeud8
	 nMwPwiLJ/kDbqPQDpYrPloNJjOfxw1QkEIIB6lhdNNFkUnbho6gEsN8wvAYyIeYynpp3S
	 owLNBokYJoVdXCPrl6BekEdVLebREKxqEzQjLoQxxfr/HOQxlMhmlK7mDPaI65k6LhxCr
	 kadH/4B1h9s+W10+5KT2K3Q2/nDcnr3c3Xzj/frfZ1nB2WssERncg4Wyoc9LYN4FjRD31
	 E4ONmPn2OyGmu9mv8ol3DyaWYB828O4snsmh/tJutu2jiozJlyspEBYXjKQt+WGUn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nywG2Bhh;
	arc=none smtp.remote-ip=91.218.175.177
Received: from mta0.migadu.com (out-177.mta0.migadu.com [91.218.175.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67AB606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nywG2Bhh
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/WRgyt+wgSGy7kT2w85Eoyx53OInT1wmhKe3dRGvKrs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796449535; v=1; x=1797054335;
 b=nywG2Bhh3tBmy4UTm7WA80QAwD83JYanm0/OZJMUyYerD4KOOa0WNnMtMGcdMn1rGBjsFc5/
 d6BDpX8FfmUNNO+pRbglQDRhEjESgtAs0WVlOqdTTyySEKAnnbT43mOCFlR4C4TmQafK2OgcWxi
 GEEx0wFvZzefNd9ciWCuoX/M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed4b888e33cace84;
	Sat, 05 Dec 2026 05:45:27 +0000
X-Mizu-Trace-ID: ed4b888e33cace84
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	kylebot@openai.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	aarcange@redhat.com,
	surenb@google.com,
	peterx@redhat.com
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
Date: Sat,  5 Dec 2026 13:45:21 +0800
Message-ID: <20261205054521.95611-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
[...]
>--- a/mm/huge_memory.c
>+++ b/mm/huge_memory.c
>@@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
> 			goto unlock_ptls;
> 		}
> 
>-		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>+		/*
>+		 * Invalidate the PMD so that a concurrent zap does not skip it
>+		 * in case a restore is needed afterwards.
>+		 */
>+		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
>+		/*
>+		 * Syncing against concurrent GUP-fast:
>+		 * - invalidate PMD; barrier; read pincount
>+		 * - inc pincount; barrier; read PMD
>+		 */
>+		smp_mb();

Wait ... we didn't even have the smp_mb() against GUP-fast here before ...
good catch fixing that too!

Just thinking aloud, since we now have the same pmdp_invalidate() +
smp_mb() dance here and elsewhere (and it's pretty easy to forget the
barrier), wonder if it's worth wrapping that in a small helper like
pmdp_invalidate_sync_gup() (not a blocker though) :D

> 		/* Folio got pinned from under us. Put it back and fail the move. */
> 		if (folio_maybe_dma_pinned(src_folio)) {
> 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>@@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
> 		folio_move_anon_rmap(src_folio, dst_vma);
> 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
> 
>+		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);

LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>
