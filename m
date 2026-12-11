Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018333;
	b=xEm7Irs9zT4icJELDl+Y7KftuZA37LQb0KR2sQsfDBJAw74wRvBlyf5VvsAaqxFffqeE
	 p0FucO3oXi+r5e56tkHSXq5AKYI7wVedoeV30eZIQCZ8+qXMhM5QMDqM5YdZVe4yn5yYM
	 w3/CLZyFmDC0MuuudkWzLqlwVoB4Pn69F9CzoYAnfCDE4kkAw1CmUE7M3DySjTpj8aOA5
	 gj8owzSk/zWIc2V/vxBFhRVJu4nakNGaEJ7pVehCEKJSCrpeQIVxru3kIQ8uf7+G0T0bH
	 zGTwzIOzWdUsi8SF212EGXTfRpLLqp3wQngIsyi89OHsV0PgxWr6ebaqJPZVePtHF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
	b=45Td1M/oxLci+Mnm0V6dTSSIaWDCYeCJ9fr8qJyY995KiHuHW9u1iMTiPWHPsCzMfAUz
	 cdCuKCVZAF+rBD3vCjxcumxZJm+pM1xP+y12fO6ligWVqy7clErpzYV3RegQ5r4ozlYee
	 RebIx11U1/S2YSI19YHB58lHFRbVINJ2/JSZYw6meHaPKB8c6BWinb+myRgLsQDQ/+v/J
	 0uuzRtIyEcPwbYDyDZQZs40ynunPugx18TvBYUpyNc5NuHJQAVX5ioWE4v1Squ1r2fMQK
	 U3tYm/OxKxD71Z0PP+uSXPdb/BtjlIZ6UMdP9Z0gsRNMUKxZwWW+l9V2lLcpVi1SUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bpNrYK6E;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B788606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B788606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bpNrYK6E
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c542cf1dd12so121518466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018331; x=1797623131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=bpNrYK6ETAQYBTDDApNGGT8tS4E/UDEgKM9vhOVY6gDQyo+kEx7AOcZxbYDY+jwYte
         JqQcSfTERjkyNZl7JmlhD4M+66XMU6l/EwVVDyAZiRClUJAk5alP7RsXtzwzlBvl04st
         c8eEJLgfIdkS+VI5FKFXiLCY3mlH6P1KHjEu4d3hjuU9p+8jRegnPjrJxWOWJSaZFmp/
         +jy38KXScs89xjtvyF7WdbDSswIQCKOgrBQ2dfemrfnaYmAYvZnLMx+Gze4FdTjYoHEA
         dqm7wIK44LchElRDfuCynUNJHQPKYfaLw5gCDi96MyJx0mchvFMBsal1Otp/KGIRnOOO
         0p+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018331; x=1797623131;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=ARb7EkK8YVPk0Ov5SK7orxUsBWoOXySAim1gceyFgmOQn2cbL1jgq3cCdtTWc3sGwk
         m4sHsY1JsyVRQ+JvVU+tztVR4XX3B4xMMaGt5XdQPKQDcyE/cNQxIDE66lG1lf8po4O1
         XSNcySkZMhW6sCPml5xYwKspH1/jKBEleiDMVapP6HlH5f3yr+4+nQd4o6rwukyND2Ug
         MGnPfqiU96xrZAUbt7wBzrfqPeTaBvsUGnBZpiSeUmn9KfoSIcFRHVOBf1CKZvIlUSHn
         1P/lUMk2tbHEeco6Z62hxTo8cpkXAOLD9gfGeKLE1/gL5NbAYmL2/+6RjzcIzGs3JPpN
         oDgw==
X-Forwarded-Encrypted: i=1; AL+hErHiOpHfZdTKkxR9YmB2BeR6xf4B01Ny2BFpozVMdAq9DxVt8ftz1HY9UZba/jOYvBF1mHNOKE9eqNvQVxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpg4TDULq1UI5BM33H7JeajwssPl0wvs5Nqn4HbioMnAbOWcNf
	O0OP9hIBhk8DxkMpYXgwXpwJh+4dTKZkdabFljA+d6jNkKBRlFMaRe3WgiMRg76ixSfSyDRiUZV
	QHg==
X-Received: from ejbqt4.prod.google.com ([2002:a17:906:ece4:b0:c33:12e4:e7d0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b21:b0:c55:6e5d:5972
 with SMTP id a640c23a62f3a-c55d154ce00mr242573466b.44.1797018331300; Fri, 11
 Dec 2026 11:45:31 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:12 +0100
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
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-3-7503207c0d31@google.com>
Subject: [PATCH 3/4] mm: Zero tags along data on anon mTHP allocation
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

On arm64, new PROT_MTE mTHPs are first zeroed by folio_zero_user()
during alloc_anon_folio() (unless init_on_alloc=3D1 or init_on_free=3D1)
then have their tags cleared by mte_sync_tags() during set_ptes(). This
is wasteful and can be folded into a single pass.

To do so, use the newly-introduced vma_can_zero_tags() helper to detect
PROT_MTE folios and allocate them directly with __GFP_{ZERO,ZEROTAGS}
and skip folio_zero_user(), which has become unnecessary. This matches
the existing order-0 folio flow from vma_alloc_zeroed_movable_folio().

As post_alloc_hook() marks the pages as tagged after its single pass
clearing data and tags, mte_sync_tags() skips the second pass.

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/memory.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 19b689889455..0d1718006119 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5497,6 +5497,10 @@ static struct folio *alloc_anon_folio(struct vm_faul=
t *vmf)
=20
 	/* Try allocating the highest of the remaining orders. */
 	gfp =3D vma_thp_gfp_mask(vma);
+
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	while (orders) {
 		addr =3D ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
 		folio =3D vma_alloc_folio(gfp, order, vma, addr);

--=20
2.56.1.987.g2ec0ab4260-goog

