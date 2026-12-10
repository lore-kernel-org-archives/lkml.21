Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870961;
	b=Ggsc9P1UycgcyspTDS/lNExsYuNyNm+2Y5df0Jc6H00Hggcz9Hh6bnMV2AuG87wFzR2C
	 tNelcDfuy1XnL+XD8neKzNvejX8r+QBXgFV+VhDY3qdnQgqdxb8aslRCP/LtvOH3xu4xu
	 NmE0YVLo0u8S0xyLluiPAqud9puE/KouSCocMofP4aeAElV+bm6KolrDOaxgsu7FVnTaZ
	 pP5OTTLY3QGwitjnu/ty5ixJuXq0zGcy4qis8RkyozDerBLPIQoxEnjZpC99F0G54aBQF
	 C8jQawjFgBDgjZplBuIVcpG+AYdbJPqlMkLX4dnzXQHyZlD/TLck11c4+IT7BMbyLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
	b=Bm5GgCA4MJFHPMc+32X1Xxr8xj+1vNTKlHKu15Rr8z18Uko2hLqR6pwE+0BzIUfvIEHy
	 9XQG5Ej37QpU5GZqXiSVo6S4BObRmIF7EposnvdIDZ8toVicUTzxzjayY5ZQh1BIHYVgS
	 DXBJTIgt48SfTjcPQp/pOnsjXBIwWse/UNlzHgk33i0MelTJUzALahLN2m5S33qGX00FD
	 LegIq3OsfQWK+B8mXCjRMYCGFLd54JynZTK8RRX95cm0rrP0MaZxdYFwLFMMu+ERmhoFn
	 SEfK9zYEC9FqQE48NcBlC1mcFn6SROZ42WOvIWk+diClP94k1g78d1t+9O0uLuEl0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gD1K5/9i";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E67606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gD1K5/9i
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so264074eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870961; x=1797475761; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=gD1K5/9iWKztTQaLWb9j3xG5DEa7hGvu/VSKQUTDVQpJPz2BFgsOYfVyVlvuHyQPf5
         85zkwoeHgLQ8s+VNGeJxiKdergx/CAM/PuYTaL38gfhZ4IpM5Ole5GMQ4nyY8LDt2Z0J
         R2JzO03rFRlYhOXnUcoIRkTpItNQltFgkfwCYy8oA6KGCYyctjgjJ3KZFuImXUXn+t1V
         KewzVaIdig3K/ioKUA8YmLv+U5yelbhAB1oWvjItcdb6fWSF+2PU8scQ9oBqk9ABbIsV
         eieXT4PHwOX6iWTR9bKQG9SqEb6foz6G15tP3GqjKym8GE1FKl6ORANyXwwVUXlVNtDD
         fqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870961; x=1797475761;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8loU8TxR4UpRGyuX4BZVpqWzmtNYe3Pxivp6vEt4m5M=;
        b=Hfg1H+ATMCMzWbEmX09NMsLIy0RoQVn5UjabKApqsDoFqwjP44UJtDFAqoFWJ74/Se
         YUoi7Z68xETZ+0zTZntHU3q+djhTsagf/bbBB1MkQ2IfwH1GfE+yZ1agkyDshgnxx77g
         H1jP00WX+/Bps42R6YHPrM2v0YuGGeMMpdKjDjcdq0jcgI/+zTLyPUGA7oMBS9JLCVVQ
         OMCnz6RAGROAhG9rKfJdrtwjfdnmcYP9yCNECOj9UCTamqwhRqpJTpVGN83t1r5n+UFr
         sMH7zsS5qohDqOTlzMlpkie/6F5+quKkyg7cfZJVAEagCCPDG1TUrGN4ENL+LhiW4ODH
         KGWw==
X-Forwarded-Encrypted: i=1; AL+hErHx7AQin+hwIPmHqk4U+4G0eX42CoKs7Jx1kMVmihBe8T+Odd1s2uYy1/dKwCFEEx5yZjHgU/ueSwHEW58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKdUYUy+bmSv5/EJy19nW0xiUi3PbXTkJh+V92qULaUt/r6l3Z
	CDe7yah+0eXbAVSB1jywVQulg41Gmk6OIgxUlO+FTwh4n1pZgUIIfwFQ
X-Gm-Gg: AZFdTZdY8sFpQQSLMD0GDsKCNANNjRTClD63qARsTJDc7jx902LMZacLfDvj5uGK1X3
	KQGXXqloB5yy/84aR6Ef4/czYeQhnSS0qlbhgKTZ/FzJbBDm1fncIqMr/DaSckyv+KWT5GWDnQS
	rLNR+I9tIfy+pSnMh8VkZuqPXYUAvJUd60e2miNKSTHJCYmdDKtaZ93HCWwWm89iYDqmZfz0USR
	zZcDJM7aGEXhwCwvREzyMqB/9w08vYY3wh/vA8JrQ7OOXAuZbuqWFJBtnfliwcocKD/M6lZUtmR
	fGcr4C6//7gkA8jmxm1XN76A1U8Zm2/zWo6iebJ/eHYyix17Z9uX0bKNAGX3ZMoZh/9um6CHErt
	rDZwcPCE+JGoKFqo9wUwh/qFegk8C8Xqt1+ryGhXqXsVqwE14UyIDzrbibCi8r79KM9kR5D1pSs
	PQ6ARmsmLdj/ghUxzrdJjaFSNf+Kx2gZTW4SDeFQmIX/asE8rzTiWzBGsgEvcRP8UT7OYW4KlTa
	LFYhOtZUrYYvbD/n85cVmd8esPMz6PhYoOqpt3RWQe2NdQB5uu/I23UjMrL0Me6VbnqlcUkVXQa
	wRkwOzZzXGh/qFuMVYmMrGEkCRk=
X-Received: by 2002:a05:7300:e92f:b0:387:428e:611e with SMTP id 5a478bee46e88-389bc3af3f1mr4267812eec.23.1796870960454;
        Wed, 09 Dec 2026 18:49:20 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14592009eec.5.2026.12.09.18.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:49:19 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Andrew Donnellan <andrew+kernel@donnellan.id.au>, Rohan McLure <rmclure@linux.ibm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v3 02/10] powerpc/book3s64/mm: don't count invalidated PMDs in page table check
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
Date: Thu, 10 Dec 2026 08:08:42 +0530
Message-ID: <8q1xvozx.ritesh.list@gmail.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com> <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Zi Yan <ziy@nvidia.com> writes:

> pmdp_invalidate() replaces a huge PMD with an invalidated one
> (_PAGE_PRESENT cleared and _PAGE_INVALID set) and calls
> page_table_check_pmd_clear() on the old entry. This decreases the page
> table check map count. When the invalidated entry is later replaced with
> set_pmd_at(), page_table_check_pmds_set() in set_pmd_at() decreases the map
> count again because pmd_user_accessible_page() still counts it as a live
> user mapping. The same happens when it is cleared with
> pmdp_huge_get_and_clear(). Then the map count underflows and hits BUG_ON()
> in page_table_check_clear().
>
> Found by code inspection and confirmed in QEMU (pseries, POWER9, 64K
> pages, CONFIG_PAGE_TABLE_CHECK_ENFORCED=y): MADV_COLD (before v7.4) or
> mprotect() on an anonymous THP hits the BUG_ON() with both the radix and
> the hash MMU.
>
> Fix it by only counting entries that are hardware valid, so an
> invalidated entry is skipped, as commit bdda2887cbf39 ("riscv: mm: exclude
> invalid THP PMDs from page table check") did for riscv.
>
> While at it, update the comment in pmdp_huge_get_and_clear(): remove the
> migrate_vma_collect_huge_pmd() item, since set_pmd_migration_entry() no
> longer clears device private PMDs, and add move_huge_pmd(), which clears
> a non-present PMD when mremap() moves it.
>
> Fixes: 641d47d4c963 ("powerpc/mm: support page table check")
> Cc: stable@vger.kernel.org
> To: Madhavan Srinivasan <maddy@linux.ibm.com>
> To: Andrew Donnellan <andrew+kernel@donnellan.id.au>
> To: Rohan McLure <rmclure@linux.ibm.com>
> To: Pasha Tatashin <pasha.tatashin@soleen.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-kernel@vger.kernel.org
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/powerpc/include/asm/book3s/64/pgtable.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

Thanks Zi, I too had the same fix in my local branch for fixing this.

The changes looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

