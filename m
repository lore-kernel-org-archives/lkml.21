Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113769;
	b=iaGvLURGoZ/z2m3fY/BVkJ82TBAZzJcwlBwNnde+aWf9hL3PwjQzvUFdd93tqFhq7kO/
	 lXreXIbFX2nIXtN4XIe8QR0KQaUu7f+iiMbhC+mglvMesXXfbyg9HNDA7qrwuw9xi6ha8
	 aHVLx+i4MhfZuTfejaXvwrqlLKjFIqJuAxt4uNnfvwJx+Uek4UyDCXj2AsbQZH//1OA+m
	 3k8dRZCIjHTXeJpwAI9VjLuOCanq2ygT6ZsIcNXyA9TsDZSPVIh9ZpSDYIUULaSJ+EoL1
	 AMTh71SIoSPkD8ptQ04spKKtOvAUcBF93rwUwXK9P6xF8ybW2CNidvaxbppKWmTiPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
	b=ymLRjwhWBXVMnVfvI3kYPa20vkvKO5Fhsm0Fk90g5yqyVlooiP5MFYdKmESvJ1L65Vyx
	 Ijhng8ahzWE2ABxKtkR2FGJ3SqprgnXY7Q7UnF8Rp/MQNevJzeokpTc/dfIut9+ZBDiK4
	 pUWEcNWR1CQ5QIApMzN4H/+etzCkqq+7EDf7WUHAXYW+S4ABSgdRT7LMq3N7OV9Ry6bf7
	 Hoa+v2XPa0gLjq30Qfc2nWtLQM3gfOrdq61Wb7+lK1GyTxkUR1Jm7nDKZy20224ldv7+C
	 jgoGPJSZUpia1dc8Ncpv5PpqvdoIikKA48q+OWjcaMlbjdqYHyPLzbwZF1aTgIJtl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bkl5/KeW";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E7E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bkl5/KeW
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so993157c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113768; x=1797718568; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=bkl5/KeWzxkgmKXUFH7YFIlDnGJ409aTvE3RMCuGlafCZ2ukwzxrBemrSgJitgKAFW
         XjD8f3p2+j9q9VLBs8z3iNdxD+csDFlvRZnMCSX8lbuHgZ22MFaxhEEURpC6Lfd3U4QL
         XOCldLcuoJ93e2V6MIb2+RwNcxt+atBG1WcLYmhRmZijXXuQNJGe4WYPZJ99CCTquQ1R
         f+QugajXIroKq2+mkVIJ0nOL6G87ziOhbgQF/p+YSdWMwYD6wqFf4/uKkn7VjQ3l7bsr
         p1WtntS/scTz0J6hzOdgyyuhNAgcc6BxjlJtoEpmbzg5LzxYwQZaRftsHy797snEaFPr
         2Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113768; x=1797718568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=PvsMGzQPXmur14MPpFoZ3YvIsfIxw0lYMwHaZF8lh5qSxJXwUeug29zarbOUgXaxfF
         Z0XGnnYMC87B4zAozzfMDFrsUhkHymOUXC44KXXvH0ycxNI70czAUvuAdsZgesVcfGnw
         QzkE+O9OzbOE+cpYuqDylnF96gC0uhyFdItfxDrYbyFHOaEx3cBEe6lHGVL3TyiF1LJ7
         pYobdCPUs7Im54U8nxi6f0irGIuEcD0UWgHrk9gkdjccXmmwWRvOtd2e5013aoOc0Tpi
         1U0uDld7YQaNGg4cCWII217xQ62Amy5y1j+/gyGs2LLHfQ4bM5CkYTBPbelFnzya84aM
         gVnQ==
X-Forwarded-Encrypted: i=1; AL+hErFjnsley9MgsdWt27VsZOsqBQ31CUxWkYebScI1SivYJJHN0XsecmYZEOG7eVjgtrk4LNFEZO4kninUehA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ojPP5Xib126gdO3cytAdEtP9yb6qqXN2YSCII9DUlGMDXXvDh
	Og/7Ur/tWgH+DYK4atIse36kj8ZZ1xb6GslVkyizyv61Kqw9+VTVeAaCDt22+kIfcdrTh/JuL5l
	t3yiZj/0jMl/VTnlGOwGDmQ==
X-Received: from dldyr3-n2.prod.google.com ([2002:a05:701b:4503:20b0:1b2:43f5:b296])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b15c:20b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b62532db4dmr1263953c88.15.1797113767625;
 Sat, 12 Dec 2026 14:16:07 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:04 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221604.2988466-1-nilayvaish@google.com>
Subject: [PATCH] arm64: mte: dump the tags of all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. mte_dump_tag_range() nevertheless calls
page_mte_tagged() on every page it dumps, which tests the per-page flag.
That is false for every tail page of a hugetlb folio, so a core dump
has the tags of the head page only and the tags of the rest of the
folio are missing. page_mte_tagged() also warns when it is called on a
hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() for hugetlb folios, and use
page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by dumping core from a process that has
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and the core file has the tags of 1 of the 512 pages; after it the core
file has the tags of all 512 and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/elfcore.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/elfcore.c b/arch/arm64/kernel/elfcore.c
index b735f4c2fe5e..bfae42d63b50 100644
--- a/arch/arm64/kernel/elfcore.c
+++ b/arch/arm64/kernel/elfcore.c
@@ -31,6 +31,8 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 
 	for (addr = start; addr < start + len; addr += PAGE_SIZE) {
 		struct page *page = get_dump_page(addr, &locked);
+		struct folio *folio;
+		bool tagged;
 
 		/*
 		 * get_dump_page() returns NULL when encountering an empty
@@ -46,8 +48,15 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 		/*
 		 * Pages mapped in user space as !pte_access_permitted() (e.g.
 		 * PROT_EXEC only) may not have the PG_mte_tagged flag set.
+		 * hugetlb keeps the flag on the folio, not on each page.
 		 */
-		if (!page_mte_tagged(page)) {
+		folio = page_folio(page);
+		if (folio_test_hugetlb(folio))
+			tagged = folio_test_hugetlb_mte_tagged(folio);
+		else
+			tagged = page_mte_tagged(page);
+
+		if (!tagged) {
 			put_page(page);
 			dump_skip(cprm, MTE_PAGE_TAG_STORAGE);
 			continue;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

