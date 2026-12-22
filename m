Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909507;
	b=A7VRRNwysfTgHxqZvzoP6WT5N2BK6XOhJrgelguMxqgGdQF87Le5g4ky7/dWHtBIe1sm
	 YziL0cstiwr1uk+ibCbjvX8Ua7O8xr2V8IT8cvmG3UHE+qjRut1LMkd0lVekpL3y0GrBP
	 lmeNBcGyXGJ+siXD3jnYzv8hDy+7V00PVckbojOAYb7vRjLZvx4PDaSTVuo9JRr5bQR3B
	 JyEfjQdVxI8NmSPT7iQYD1+ufAIub3dZNFVcXx1sxgiLQbTdVVeUYotEPT/t0CPPFaRLF
	 1yMi1LK9VOpshu0r3wCV+ANl3U0yjdLj+YYXzAL8SoeMke7z1eWIIc2Pl9OxrAhl6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vt0N/Zt3IRn7VO4BKWFlZVAR+V+A8FiLPGVIhDDuD9g=;
	b=2Oc2IYdBQqZYWN2wRfId6MOPLyxvMPrw2HSagnb9CIJXO4EbOka3ZNwlyL8Igclj992d
	 XYpfiA8gpayC2PI2A0Jw3YRSQwat9B03q9JAIk1CM3JD+xsixNFOsp1dqZ9aGIDshME8W
	 EtCcNjxnphpJMT3TQuNQWnGRIgEcHR2tKphw7ldx0Z2j94hgamu2OdbZp8O3piggTTkWl
	 H5R/KYkmN6926s4Dh/XDZEogd++LZQs4e8bWm5y9N9Uk+v7BRz1e/8dOstyKL0Rej8nWN
	 6iKFTfIWG5kFGb88VaKae8olvdLG2of1M1nvzcbDK418HdzpMUv3lPzuI6IXO877liA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXbu1+jW;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEE9606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEE9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXbu1+jW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=vt0N/Zt3IRn7VO4BKWFlZVAR+V+A8FiLPGVIhDDuD9g=; b=qXbu1+jWS7jis9MjUe8WE+bhby
	7aOUTWw2x5dltYhf3Ep4Tm92jPf6QpjXT4t2EVxFSK1q2oMZkfJnc3A3upbBhTRuqjydoINRFl6LJ
	oBIbepJozp1nNdJvjIPS7uPjaVTJXKvwhRt1g8xJc6AOkDBL/7RetgE5unggYN0Q1kr2LrqQ+c1Il
	MEmD/ZYxd0GDt3UDY1H8iPn4svXVGjJFW7mPeuB0WbxQLQfOPgeBOjnPE986Yphp684s4+jcDbxJm
	RFantLEQnDWSn/pHKpWHJt0NjTU5KP6T5EApkTD+Pd20PHbjcxD5LjPiao/XT14tlgMoNrSZgjtdh
	6n6oTxbw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOQ-00000009Yq0-0OBq;
	Tue, 22 Dec 2026 03:18:26 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH 43/45] mm: use vma_lookup() in lock_vma_under_rcu()
Date: Mon, 21 Dec 2026 22:16:35 -0500
Message-ID: <20261222031645.121343-44-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

lock_vma_under_rcu() set up a local MA_STATE and called mas_walk() even
though it only needs the VMA pointer.  Use vma_lookup() so it takes the
lighter mtree_load() path without maintaining a maple state.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 mm/mmap_lock.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index cadd85b304eaa..f989c5aa49dd2 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -322,14 +322,13 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 					  unsigned long address)
 {
-	MA_STATE(mas, &mm->mm_mt, address, address);
 	struct vm_area_struct *vma;
 
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
 retry:
 	rcu_read_lock();
-	vma = mas_walk(&mas);
+	vma = vma_lookup(mm, address);
 	if (!vma) {
 		rcu_read_unlock();
 		goto inval;
@@ -341,7 +340,6 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 		if (PTR_ERR(vma) == -EAGAIN) {
 			count_vm_vma_lock_event(VMA_LOCK_MISS);
 			/* The area was replaced with another one */
-			mas_set(&mas, address);
 			goto retry;
 		}
 
-- 
2.47.3

