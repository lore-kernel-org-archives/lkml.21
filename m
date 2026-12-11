Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018334;
	b=u9mhOEk1gvPYx3oRTy9+XuheH34qzs2YovHITk30T7q2q1LWQJpN9FVIDFa8IV/7miK3
	 tFqanC//RtqVnatsO+M7fLajMwqhPDd7gvbpWcU6hr/PBayNRihO5XerRErcIdPyUA1iU
	 BUhJj/r/saxzZAJtiu6sGY4iEPFpLw1ZA29D7OVGXNBPLzM4znsMUursrfUJiBOKDe3+x
	 MaCRzFwX6EZHBnjf5vCwBO7HRYgT1pW1FNjqNc28eXKbadN6mtZ2Tud2I8uwU0XRkZLCY
	 Y6pAiH+ZrW+5YZNzYS2+mLPOwDfDD3EdpgjuXYCpdPRVW+pnfjAF4OqUvLKvWHjGiIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
	b=R2ZmwQIlHh6NNYi+IER9/PAcpIovBi8CQAMrc5x+mjI52j3tkq1A0e/JKTDq4WeK8gEt
	 z7ltzSf3lDfV7whD2a5HdGOEc53uP3iLO2xU4hQuu6x0fMtag7Cp322W8R68rlZ5lN1yv
	 rHIGZdtUR+1rKW5i+U28fDNOA8tDkr7jLptgr9zryksa+hW4iwceHc+otdiNG85mZaqpJ
	 /y1WPTH2e+jxIBcTMYjG9ZSAbbNVugpFf6a9LnUheD3YQqfMM+nIi2EEvysNTbxJWThvz
	 sPlRVXjfRd+WMcMeGgis/Qn6aFGGufwrrYcGDJMTsCTwW9hlveM3E4LG59Lm7TFzIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mUx/E1qB";
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D713606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D713606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUx/E1qB
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b896e6ec64so871229a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018333; x=1797623133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=mUx/E1qBgT6lb2hNsHpTmOhmXHkgpeZ4tE7xPltfq5IYWPxw9hOiPjZp+QgKynziPK
         knu+IRqqsX8wxNaiDDBE0duNAfU0UtKtfZki5X34y8mjktPoOauuVQX8JNpMWOLq2Jws
         9Hljs7eX2+XnNNOuX3JD5WBT5sMxW0LDh4X0AUbG26/2d66bTvYaMkFQQCD9p0mWbYe6
         qAaIW8dyNpXGdMThqJyJz29SVBXGBIj+wM7vjLwfQyE0TTokCjCJrazSYi2e3jpMREqq
         +iVbOc5FpaZlglNhn3ng7X9C/tv3oy4uhBp8AuFAfgV0wQb5//rg7D775zGTcJLDpyZn
         BqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018333; x=1797623133;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=a19za0wHVuMpZtn3lopMud9b56PCkY78vQRsOavgdIfgdRcAb6K3ny+ip3wnEKVMwT
         1qWbzEVFlEQVci3Ar2SdUchL6SnajRn2l7E9DBkuvWYzSM+eE+1uOb5VutfPDfff8gZP
         y0wvV8sfpLO4s3gPox5LszpvR1imTKQne+Bd7XYxCtwhYXZq3NyftNy9oObZ35h7i5CS
         C1jkbNLPq+4ZjGI8SyE6SFvbItkmNsIC2Uc5O+XWDxWeZyZ/Z0MqwODZB6okuUk5OTvP
         CO2mVEpwT2Pezeevi3fukSgQ/C8CqwJ9TYf0ID85FMCfuxAZgB5V3dq3nh0qlDM4s58v
         Luww==
X-Forwarded-Encrypted: i=1; AL+hErHV6q2LkXWob3EPI8y4gJUuvpyBl98mpZ3u5P9J34M37a1SEvyRucwcetYI3inZ4Sq/S7I6ZIhLOauFcIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIIy1sIrzntv7SYw67d/DZ90FFu2d6TEO2WTdvx17hSzko5kZN
	lbOZM6liw42pPIxmEZwujDS5Vz8StsaytzIn760Sk0zGQMI1/Jppn01fGqZz6zLGjEhMgTqHkMx
	yOw==
X-Received: from edcpr5.prod.google.com ([2002:a05:6402:c1c5:b0:6c3:6a2:5776])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:239b:b0:6ba:7be9:ad85
 with SMTP id 4fb4d7f45d1cf-6c16c7bd1ebmr1654169a12.29.1797018332410; Fri, 11
 Dec 2026 11:45:32 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:13 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-4-7503207c0d31@google.com>
Subject: [PATCH 4/4] mm: Zero tags along data on anon PMD THP alloc
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On arm64, vma_alloc_anon_folio_pmd() deals with VMAs with PROT_MTE by
first zeroing them with folio_zero_user() (unless init_on_alloc=3D1 or
init_on_free=3D1), and then relying on set_pmd_at() calling
mte_sync_tags() to zero the tags in a second pass.

Instead, follow what vma_alloc_zeroed_movable_folio() does for order-0
by allocating the folio with (__GFP_ZERO | __GFP_ZEROTAGS) and letting
user_alloc_needs_zeroing() skip folio_zero_user(), since both tags and
data were zeroed in a single pass during allocation. The tag-only pass
is later skipped during set_pmd_at() because the folio was marked as
already tagged.

This also covers huge zero folio CoW, through do_huge_zero_wp_pmd().

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/huge_memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5d3abfbbaa27..78a65e5fc485 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1352,6 +1352,9 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	const int order =3D HPAGE_PMD_ORDER;
 	struct folio *folio;
=20
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	folio =3D vma_alloc_folio(gfp, order, vma, addr & HPAGE_PMD_MASK);
=20
 	if (unlikely(!folio)) {

--=20
2.56.1.987.g2ec0ab4260-goog

