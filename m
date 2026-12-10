Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872457;
	b=bxjweJgj7uI2pP1N5xMeDsXulCdXJBiIU721L+v6TtPaAAq621pvuMqQIieAYZimIEcf
	 ihJxmVO2vlau5Hmno0RkU/4IhCgAJAyWrH6U2eWvQDea7kmjVEs9EU38zcidFv2NTI5d+
	 78dIO8wtjDsdPmrsQrp67tAnus20W8XA1YfJd0nUk1RaxvcyzTnZGnIHeaxLNRdGFpmQ7
	 bid6NkJF/Zo4ADr7IbqOUb/8cNVbBUBmz4601TTDe0vwlgv9xpsyELsTnpv/5fdWOm7MS
	 ZH/b8sU8zIDEQ03qtjsIqbCusxSqLVuII6DE79NOEGArVMiRRn+bsGAjqhE/bseefcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
	b=j8VMVjveMKD3M1C/o0n32jX9hPqRemznu6OGPFCVJNmxV84M0BfjigCmj+yrQgXkBS/n
	 6zGF/iv9M6y8Z1xsQmWB6+41nsWUWxrmOxcQ6dwnSsgJU/J2mNrxjvE9LHfE+O3sZFU6S
	 +dGYGUGljNhx9LUNLhSibZjEYuq+Gydga6xfELzr4gW/TXLWKLAMCd7wjSGh8msheMNct
	 8PdKHAPYR3sphWI7riy8QUU/KFk5bJgpD8ThpgLAl05/XsdjXWjPtAP7jIjNFMUs4T2Zc
	 S99vQSJfxrMi4iS6KomUSVGseU8BSQ/aHO1X1evUHcq0ywOwuKhJ5o3qYhJoq7X1uwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rUKF+q9a;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A54606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rUKF+q9a
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2b4a99d4so15729261cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872456; x=1797477256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
        b=rUKF+q9aHtFwHFcaTj6VzHDorHrhUh07yliu/N4ZcExyiu4LKWk/dsE5hld/v9BFh8
         gW3FR67rUdUJC8dIcPsl/o44mhqW9LRh5CbGFn7CghHE24RMfZ5bVawtwBUm9pF/waaN
         /5g2kTqFomsMKnb+MHXlo9+DYnrnRgwGXFrtdPEnhLotT1mOCkyJiOK3AQ8Niv3eIKej
         JHJ2X+nwkuskk2PAmUCxMW+vJ+e+a3dlxGZTP3rjcAic20/NTAddvDNrTaTDrT5eLLVj
         FL9+2KcWEZw7Cu5iPXrAsn6TQbTeKf8rYllGuzSugxjE8YYlzSdPDHYY6p9En8mfePxM
         FeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872456; x=1797477256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWQPQuDjgZ8JTed9DWTU92QuxDADdWJTfhHnd6BdGyo=;
        b=i7RX9wJdiC3rN4wH4LeWUJy8VGzcRfSOMS19rzOF6ooks7yRiLls6m99OAi7QZPwzq
         00Qkjnf+z7w4l+L/hmhACjF6h15eK/7IGtJUzDYPqRiDn/Ih/wsMcRhI4LrXqZED4oha
         7ci3rDw3bLucNr4/9o30P/m4dMG38VVVX5Z4T15OR++5lEc9p9VRLAEMTSdrmnnBsBtl
         7ZePV19bNI+nUXQ0TMxS5X/xp/DHjMrX+rVwSwolEyaNPaosHX00xpJudV/Sc3b77XgG
         wKukQn/kHM0ArO4lsiqnxPA4UTIXcRkyc/Uwy2Lk6ci48j+8s9L+IGIDxm5J0+7qBzSc
         0rpQ==
X-Gm-Message-State: APuU4Z8JQf2LNyOpVh2e55Yv/Xvn/FFk9KgMy4bcl0kj+loNJZfHXr87
	1oam8sgTuH53VNJesCrYda75WYXMjRMT4mSF0su2EYlQZHIBGHGWJIL7pAH6TTDq/Vs=
X-Gm-Gg: AZFdTZcMgstjH+67um2i1BIBUROx+H6UGKrvpxdQ1fuoH1rfttvdo4P7tROr4knlJ/r
	9J380BO3+9gSV6zdtL4nSxl4uP/+91uexVy/uIPcNzDt7VHHWbRni4etjjrsbtOqxlo4/lUq6np
	uk25Mbb8PCGSKWNPrJ4TV5nPaFIvXO+2MoeK7haaq/rZHohwo9NTODhodlIU9TGGcUbvwgqmSE+
	523Xso3nIGuHBIJh/7JR0uQY6CeYbNG6gU+hiIpFV/aB0EwujADsiQaOvq7nhfC1fEVV/DqJJed
	8wgIURqxi+i7IOx/0TzECJheUZWDI6FujHZWKINrW/RODRaD4pr5IgIkE7ipxB7tAp2c7h4gY4u
	zO5yfH5bpMuoEA7RPouJT9zTgpQ8R0szmw2sAwSpSN6FxCXH1Yz+iIPcjDHj+vwdtzsJI0QlSY3
	tHTp9R/LsW2mhzF8FRXPT20rUEhUngZH2qtsxMZIZ5ez0Diy4bcQj7HYM9wFn4nnW6XVTdlaxCg
	KsnBMZF7qAn+PvothkVXDIBD3kL3LIYhYfaKEIVcbxXb4FAlPPieNenka1SKVhq219Hcxj9hQ2y
	DqaHwCG5M9HZovCnagyTIi0SIX0596m6rEtWNRLawj1eoFZgmORuRZOYyJZgYfQbOASrUPLjZLj
	1X0u/LQ55b8Yn1LOWAtEi/xg5MJPE
X-Received: by 2002:a05:622a:5a14:b0:535:1f5c:e489 with SMTP id d75a77b69052e-55e7d8ca725mr75401981cf.5.1796872455687;
        Wed, 09 Dec 2026 19:14:15 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:15 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 05/10] mm/madvise: factor huge-PMD folio processing
Date: Wed,  9 Dec 2026 22:13:58 -0500
Message-ID: <20261210031403.3567263-6-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The huge-PMD branch of madvise_lru_pmd_entry() decides inline whether
the PMD maps a folio worth advising: it checks that the PMD is present,
looks up the folio and applies the shared filters, all between taking
the PMD lock and splitting or advising the folio.

Move those checks into madvise_lru_huge_pmd_folio(), which returns NULL
when there is nothing to do, and move the MADV_COLD young-bit clearing
into madvise_cold_pmd().

The split stays in the caller, which owns the PMD lock that must be
dropped before splitting.

No functional change intended.

Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 55 +++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index bc3ff71c9f5e..37612ce7fba6 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -440,6 +440,37 @@ static int madvise_lru_split_folio(struct folio *folio)
 	return err;
 }
 
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
+		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
+{
+	if (!pmd_young(orig_pmd))
+		return;
+
+	pmdp_test_and_clear_young(vma, addr, pmd);
+	tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
+}
+
+/* Return the folio mapped by a huge PMD if it should be advised. */
+static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
+		unsigned long addr, pmd_t orig_pmd, bool pageout_anon_only)
+{
+	struct folio *folio;
+
+	if (unlikely(!pmd_present(orig_pmd))) {
+		VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
+		return NULL;
+	}
+
+	folio = vm_normal_folio_pmd(vma, addr, orig_pmd);
+	if (!folio || folio_is_zone_device(folio))
+		return NULL;
+	if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
+		return NULL;
+	return folio;
+}
+#endif
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -465,6 +496,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	if (pmd_trans_huge(*pmd)) {
 		pmd_t orig_pmd;
 		unsigned long next = pmd_addr_end(addr, end);
+		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
 
 		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
 		ptl = pmd_trans_huge_lock(pmd, vma);
@@ -472,22 +504,12 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			return 0;
 
 		orig_pmd = *pmd;
-		if (unlikely(!pmd_present(orig_pmd))) {
-			VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
-			goto huge_unlock;
-		}
-
-		folio = vm_normal_folio_pmd(vma, addr, orig_pmd);
+		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
+				pageout_anon_only);
 		if (!folio)
 			goto huge_unlock;
 
-		if (folio_is_zone_device(folio))
-			goto huge_unlock;
-
-		if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
-			goto huge_unlock;
-
-		if (next - addr != HPAGE_PMD_SIZE) {
+		if (!spans_pmd) {
 			if (!folio_trylock(folio))
 				goto huge_unlock;
 			folio_get(folio);
@@ -497,11 +519,8 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			return 0;
 		}
 
-		if (!pageout && pmd_young(orig_pmd)) {
-			pmdp_test_and_clear_young(vma, addr, pmd);
-			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
-		}
-
+		if (!pageout)
+			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
 		madvise_lru_folio(folio, pageout, &folio_list);
 huge_unlock:
 		spin_unlock(ptl);
-- 
2.56.1

