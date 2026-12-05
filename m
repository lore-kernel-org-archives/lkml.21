Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448626;
	b=QLTICJKuVwmUsocKK5A76+96yfJ7nDlQuXjSrMe/v2BF/H7HdJl1UXnuEsDPo+KTZZV6
	 U5UHtyiaPg/JNijqKdkgIlKk1PPXMwpnoJPfIKI3OpZtamCVFJQCIbuk+/hlcM+0OaU9r
	 1K47HSUqWAjpQ1MZ5PbBCMrJPJwyiL7N1PHXWAzc4L6M3PiEdLfj6XHRY5rGM7baJzbfO
	 IqXZsEUQXN/iXwQaE14eytWwfaVaaq229gygPHSprqyy2rDvYvn1EJyfsWYgxIbfxaVQl
	 Y1TzLZ/R906Ws77ia7KV5kbaXLf89yDgdEux+b6++jKe1HGt9IiI46SqKpxzOu+vwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448626;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9gShBiDEfBcxaC2ekOoICZeSR0RzuXbojB8GM7OG8Nw=;
	b=Eev2w7NnPWBJl1n+5udWofJbQ73ROMsOcoYvRQatlSRMqqkqoxU1KnP2SUZuLVqH/X8f
	 VNADp1pvrAAA+ZOubiaerNfOtTWALD3xu1IHG7rwG5tnst/oEavjCtZUqgZd+fhGEpI2I
	 gc/yQx0cd1v17i2afCwWmNNH1VqP4XbK8xliYkWqFZUDOk8PYMGkkL/84GNzjkGkqxms2
	 DPdNgN9RFjen3MTxwe4IYC3IyWGufBmauSA/GYE23qz5t2Qf6xSgkjcB+KncL/nYquVQc
	 OClgWjW/Laa2M0R8lQPnY7DYEVJdlZlKepeO/c4YHUUP3E2CMbVYvsOfoULH129Rfhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bFNkypSD;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77DB606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bFNkypSD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sOD1jKUUyhjeb18zj5EZa7e4c5OasihQja2NmezotWs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796448623; v=1; x=1797053423;
 b=bFNkypSDfdA2Qcx/KD3T5u/4mzp34tCl8Wu95acdGPDrN4fP1pNqe5f4a9Zns1iDQejECHRd
 Q0HGSWXC4qeEjIVBF4uIOCr495zy7g/EWZ358voWszg1ktw0OKESwdYVwIPs+BpwgYWAYG4h9zW
 21EXd964zUpR51h1z++y7/+A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e40b363205321f28;
	Sat, 05 Dec 2026 05:30:22 +0000
X-Mizu-Trace-ID: e40b363205321f28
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD level
Date: Sat,  5 Dec 2026 13:30:15 +0800
Message-ID: <20261205053015.90016-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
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


On Thu, Dec 03, 2026 at 11:17:56PM -0500, Zi Yan wrote:
[...]
>diff --git a/mm/rmap.c b/mm/rmap.c
>index f0c17d2e04847..32acae9efc313 100644
>--- a/mm/rmap.c
>+++ b/mm/rmap.c
>@@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> 		}
> 
> 		if (!pvmw.pte) {
>+			if (folio_test_lazyfree(folio)) {

Good to have PMD-level lazyfree discard back :D

>+				/* Update high watermark before we lower rss */
>+				update_hiwater_rss(mm);

And, thanks (x1024) for picking up the update_hiwater_rss() bit I missed
back then :)

>+				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
>+					goto walk_done;
>+				/*
>+				 * unmap_huge_pmd_locked has either already marked
>+				 * the folio as swap-backed or decided to retain it
>+				 * due to GUP or speculative references.
>+				 */
>+				goto walk_abort;
>+			}
>+

Assuming the flush_cache_range() piece from patch 7 is sorted out, LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>
