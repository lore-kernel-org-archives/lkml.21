Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909504;
	b=yMHDB67ObPxcBODKu0YrnWgVXhyIGi+guZ0wtP2fhKRf0iBbEnUFP2hVQkpFxOqB1UnW
	 bVOspa6XUVeth2ClyOWp3qhGVSZ4xj3nZ7Qh1JnTndJKR7tf2BQQ8L1tdMEjdQWgKM0di
	 T4yP7Rd1M/gC/UGGLfI/Kt06fI8aCSM8iEpm3Hd0lRVwqY/N1smY851Fqoa3cBSaZlJmJ
	 lYeKBKpUFQfgINNWDBVN1y6rSs61yoki4qyNdixW3q0T/07KFlF8DWA8Y9TTham+j0ZXK
	 1NBoZRyQXzPYfOKolLdo1DVt4mJrQgw36KkOJ+Qaz3Q0TmHIWGdproMEkM/xuvPnk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909504;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTYrFAes1Hod47V2otHPavKHygxSjVZtSNUdpKdhCaY=;
	b=EbxoWvcD4Pc+gsE8tPcU47xiilJE/A05677wbtwXx1mUo7/n1alAd4K+cyfO/A99hcVx
	 ZkPxIpTczJ86lGva5m96Y6v5TCFrL6C5cbQdl+WJd1FOKAiJcDnm8sM2x9ziSCnc61uxB
	 hdMSOhqXUiwo6uY2FVxkeX/M59FKyD6qBWSFAWkpSqeX14Hf6CPYwshLdSEFjkPVzmWJn
	 Xu8SjLaehcJU15Juhh6qj91G3Jik6vYQFUz9ETQREIOvl8xadcv4xvrs5cf4K/lSxc7N5
	 VWFAtx2GC29j4bEZtqeDkf+XV+/iJ3rcfH4mbIXgX+ckdLQkyE+rq2kM5QLIozrwi1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E0WS0aRR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFF60A3806
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EFF60A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E0WS0aRR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=mTYrFAes1Hod47V2otHPavKHygxSjVZtSNUdpKdhCaY=; b=E0WS0aRRStBTUG2Xv4WCDOk9Y7
	FduasxFJYhYV6W+qH8SLKeUEkd3sOQq3314svWBYcFJI1J1nOkYJOlVGIto73tNvjN/WngC9HBp6E
	myv3b6Tu6bIQlmJNK2kIfVTw88bhOzMexHF3POGW8cw/0HHoqCHtg3aPNSnz4wgrkKXowWE2MEYFh
	slYT31twuNwdoyYMLGPHb+QC79Ol1TbsM6KWdEfBysiddEs4ToeE49ruFVz7JcF9JOj0UT0ockDGj
	cW7BFyy8CZFHexGVaMzAymprVaXJskUwZ33hX4Dm002nmvJrcn+tcDKSU9n3ZZJDizXZw1gRnMrNi
	o1pwAMSw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqON-00000009Yot-3ppT;
	Tue, 22 Dec 2026 03:18:24 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 42/45] mm: use mas_replace_entry() in vma_iter_bulk_store()
Date: Mon, 21 Dec 2026 22:16:34 -0500
Message-ID: <20261222031645.121343-43-liam@infradead.org>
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

dup_mmap() is the only caller of vma_iter_bulk_store(), and it always
replaces an already-positioned VMA slot in place.  Call mas_replace_entry()
instead of mas_store(), and invalidate the iterator after erasing a
VM_DONTCOPY VMA.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/mm.h | 12 +++---------
 mm/mmap.c          |  1 +
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6a..be20ffbb9cbdf 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1894,17 +1894,11 @@ static inline void vma_iter_free(struct vma_iterator *vmi)
 	mas_destroy(&vmi->mas);
 }
 
-static inline int vma_iter_bulk_store(struct vma_iterator *vmi,
-				      struct vm_area_struct *vma)
+static inline void vma_iter_bulk_store(struct vma_iterator *vmi,
+				       struct vm_area_struct *vma)
 {
-	vmi->mas.index = vma->vm_start;
-	vmi->mas.last = vma->vm_end - 1;
-	mas_store(&vmi->mas, vma);
-	if (unlikely(mas_is_err(&vmi->mas)))
-		return -ENOMEM;
-
+	mas_replace_entry(&vmi->mas, vma);
 	vma_mark_attached(vma);
-	return 0;
 }
 
 static inline void vma_iter_invalidate(struct vma_iterator *vmi)
diff --git a/mm/mmap.c b/mm/mmap.c
index 43e2a1ede9b84..c0c2ebc99cd81 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1749,6 +1749,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			if (retval)
 				goto loop_out;
 
+			vma_iter_invalidate(&vmi);
 			vm_stat_account(mm, mpnt->vm_flags, -vma_pages(mpnt));
 			continue;
 		}
-- 
2.47.3

