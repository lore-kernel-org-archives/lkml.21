Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872452;
	b=VriFjNtZI3tUeaAgq1p9bZ3Oq9Uio2usBbKCeg9N6KEnDaE3uVbEtKv3IIAtTjTGV5ib
	 oPP6vcppLQzKBBr1c33XtUHyX1S8J+3dW2at0bLRVxHh4qljWvcDGjjFv6N79vRjHb21C
	 f/y+CTELSMPEyFo3Gx49heWf4VdFyr0fEpfKTccDUVZ7RUUmXaTm0dd+Vf+TuwugwkjuO
	 5R634/y3ssuyHNku+5QHswBKX7wOQ3902d6uYleUKBV+sVaEFquRSUwOCi7JE6iWT1eHN
	 PGyTRs98q/Fv1QiN7KdXeTMCD0DWYH6ycWJWzKcXVXsXonasuz2IfLNIQTJasBS8yCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
	b=eBVDcDJMU86gWJisL2cryhENU3boP/gpvQZlmIU/j6q1lySxJW/J4iEqBE0uWb+vTULy
	 SWHnSJqdqfMOVFbfFYQ5qgp7tNpoMJIgBvcAkVMf0k7hpmA7gTubwHvjBknr9gFAtVAf1
	 9Npa9+gv4YnHXw0h08L/eFKx3fKGnZ4xgHR8gvf6y+t+vH/foRnj9fPihVDoOQDiKBid+
	 Xvi8AnYFV9QXKM2WT55bOdqHCzQ/nIYpjjBd2Y3F7s6s1s2L+6ZIs5BFZGqiWzTah/NRd
	 BbXm2SIlkgex8n+5WzoMIoyeBNsmDsxoYl01mnqi6yxW511K0JzrrIzGmzYya6A6dpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tEcO4nTJ;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4C6606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4C6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tEcO4nTJ
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c48582654so16022511cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872451; x=1797477251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
        b=tEcO4nTJR/Pn30e8mpWikqFDotJpXT6OUOo7wHJWYlAz5gv2waTM2SYI6OtwE7BbdN
         IAP2gNQ/PRcbsLg3eIaHG8B7MrZ+XMIMuGPGs6eeZWNitkjhLNGlP+SRy38yxXrltQ92
         vNAlKtUi330FL9sKVwkAA04JPDVNXLQLhBwdCCIlZa7By/TbHGTV/W2wPbWmd50cx7Sb
         68HdvpQifwx0T5o2CpicE+LRdHDRfTSqRWBbwLdJ8Lx4HN61J3vhT7TrxjkschKdV5gQ
         I2/gwU1MSAWhZP6YwLqZUwgWevT+3hmudUxHRQUTRRIMcCbc0QgcK9zLwMRPLViZc8Aq
         9K7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872451; x=1797477251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
        b=oTw+7BI6kQQ+kah0Oeek/ZEDk1V/wng5nX9/06dnJXoUkAt0crewEk2Pb/G53QDzda
         MX0hRShKDB8uBKiqGBIaoPYbvWbJ1YTYa7cnoe+HNbapuW3I8kN4WAvbUT7QK1su5w61
         m0Y3veHrHhiKtzIb3sXto2i1B+kWpjKEH04fBo+TulCizIDWf4KuSWsyJnc/k9+Ezc3H
         YTNz52I/NhbKcejpFg1NBhYs08eAE1d2wZAcMfo2MO+SlXAIiO9UPV+tksp56zbfhYiS
         HWN6OOYQhDdPgxYNWFlk+t9/JmvZZapJIlBEM9B5bZL+/fvaE/BuZBVJh0pghVmU7XJR
         nL8w==
X-Gm-Message-State: APuU4Z/fjddI15A+n/HRSxptKAzzKtcaCSbyEm3ErbJxcqeIYRC0kTmj
	DwG9lV1IoOtSqj9YiU8SZcIs9mdb3z8exQMGNDBJEmfibu0c2jQ3akG8HgX+xVkSwns=
X-Gm-Gg: AZFdTZcfkOUB8n9jfphTdzrja8PGgGhhkwiru033mI7s/1PIsUt8W+dMhslJqrY3QLP
	MIBSN7/YCgadFPrVIOHOPtY+1cuQk8w7GzsfSHCeiDcd9BiWKBMz1pQ1A5b5JrH8T/IULEVx2Cd
	nymIq4T3IxvyoU7iFs09ayA5dTULP6tuJJxV7NJeuJrk0peFDDN+3OcbG26WFdFOVoLZTyt7YM1
	RWcjD6SbS1JxRiB8kEJSHER33onBvIguUCBN8wg7vY89/u6flDGilkm/suElS4gA39gYgfu6dSh
	iEKnoINEbXYlLJfPoiS1JJRUjCrN9fZkkerb0BWvakbpvkoqZ6LmYuHeBR0gtjrG0lKlqZUspbi
	fHOwxD7l8Zw0qzbar5fVvp1KZ4izfr3l63VXWBz07zPvkwwzfjSAvE8TTGeCiTQZTIpXcBasivw
	Ym4HbY0nSaKXtHDM5dUttk4AqWsLjp0cgwUUgF0GitKi31SH2TELulhXwN44x/+1NsxcVQL0DCK
	cjYpkucVrLwIFZE7u+T4tpKDsH0IEmu+s2Y0plM0B5VSbRHkvASBtfFGUcIkNjRybZaQmEWE4Fe
	sAN04ri1q4MYo8j5Ib+KQbvlgZdCjVbvRdfdyX3XQr2jvVphvMv4UeE+ZvuJYRqieuQ4IDuolnY
	LQCpCsBsxgG7XYpufqjSuhC5idTta
X-Received: by 2002:a05:622a:4a8a:b0:537:af99:ad44 with SMTP id d75a77b69052e-55e7da61663mr71521321cf.57.1796872450572;
        Wed, 09 Dec 2026 19:14:10 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:10 -0800 (PST)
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
Subject: [PATCH v3 01/10] mm/madvise: name the shared LRU PMD callback
Date: Wed,  9 Dec 2026 22:13:54 -0500
Message-ID: <20261210031403.3567263-2-gourry@gourry.net>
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

The MADV_COLD and MADV_PAGEOUT page-walk callback is named after its PTE
implementation even though it is registered as a PMD callback and serves
both LRU operations.

Rename it to madvise_lru_pmd_entry() before separating the PMD and PTE
paths.

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index ff6486573e83..bbec43652cc1 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -400,9 +400,8 @@ static void madvise_pageout_prep_folio(struct folio *folio)
 		__folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
 }
 
-static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
-				unsigned long addr, unsigned long end,
-				struct mm_walk *walk)
+static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
+		unsigned long end, struct mm_walk *walk)
 {
 	struct madvise_walk_private *private = walk->private;
 	struct mmu_gather *tlb = private->tlb;
@@ -608,7 +607,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 }
 
 static const struct mm_walk_ops cold_walk_ops = {
-	.pmd_entry = madvise_cold_or_pageout_pte_range,
+	.pmd_entry = madvise_lru_pmd_entry,
 	.walk_lock = PGWALK_RDLOCK,
 };
 
-- 
2.56.1

