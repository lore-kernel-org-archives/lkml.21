Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909452;
	b=LVwOViBw51IUdTpYMeC12p37WdcpKj7fimPVNBovWCAQJLKl3LMBsuUGkRmHScw9vFmq
	 RcN2nLGWdM7UKd8pDOHD5pD/BJCGXCJ8bk3L6D/uzUl5oRnAEcxEOOlcyF1ggBBNWewtT
	 KhjybiwjtmQViX4vDlJaDGI30MuXeIcMshvKdx7eqLIGLTtqYqp63kuzrDBBCdVo7kZjY
	 br8QW42jV6Y6ZhT1RufzQC6BGCP6AjqzKGkOD2PBj+7RJ4UaYjdSGMyYQC/q6tx0FlCxt
	 PhYbQdPBOt2roYyQnMlaRSGa+YxE7fQGM6bFFkZ9L00LuL3EYP3/lIhVHVphX6OQJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909452;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QIDsCKHnk1Gfn2bkY59CAlIbsd5H1V/WdboxYS4pDaQ=;
	b=4wKE8JCsiQzuhSxshAWJpKj24vkd4f5HmrXnZyo1gD+6dCzzHqLE9G+mX4Vz0seElS6S
	 E1uPH3kHIZ7Typn6SRtcfAp+E0ptLtaB7VpmXwnaplXb+tIZ33KM/+1TlyaNx0Ps2qMi8
	 Zh2mjXXT5aOmmYxwObxlfUzA2ojSvtdvZMeecL0t2He5s86NfibZiny1voTNf7Ki+We55
	 Ea8koho6mwcatrwZ50WLOCdsJ79G5a6aAyL0i8WaVQVfjuXaF5j1uGHYZOC4wQt6M6v+0
	 USTbmrPU2oTjAxpiZDbyry+/oM6aiBXy0EmevGDVYis1ruv9JlPIFL2rllDQwWiyvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="E3p9muQ/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162AF606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162AF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3p9muQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=QIDsCKHnk1Gfn2bkY59CAlIbsd5H1V/WdboxYS4pDaQ=; b=E3p9muQ/cH28MqErFq1HH3SvJe
	+D+mVu4oor1DDhEx7C303NS23ezZb7ogLZ0pWLKMdA/FTeuUZjop2r6H15xF5otHXs6m9FD8DipZS
	+jnB7QbDqSwNAZtJH0EvlbIIJGBc8ixtifnv/1ZnbFhD7Y8IAh2WqIwmNbILzBaopeRRgxoc8zMYM
	LnKLU+HOjY/yKyljDyrTOseb9WjoF8oyCC0VcZ8JnZdeYZEk9m+2ilLn+cTljzErtB3ft+xvYH91E
	IkH38yEGx4yXRMf9enftG8wUS0bUIyYjlQcQrAdgySOjebJ2rnfM2MFxLl2gDr21dOOVIzXeNupNp
	3eQ7jooA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNX-00000009YTX-1sWD;
	Tue, 22 Dec 2026 03:17:31 +0000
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
	Davidlohr Bueso <dave@stgolabs.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 17/45] mm: initialise VMA_ITERATOR() mas.last to match vma_iter_init()
Date: Mon, 21 Dec 2026 22:16:09 -0500
Message-ID: <20261222031645.121343-18-liam@infradead.org>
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

VMA_ITERATOR() left .last as 0.  Calling vma_iter_next_range_limit() on a
fresh stack iterator hits a zero-width window unless vma_iter_set() ran
first.

Initialise .last to __addr in VMA_ITERATOR().

Fixes: f39af05949a4 ("mm: add VMA iterator")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/mm_types.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f39..b747b3c9a6421 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1591,6 +1591,7 @@ struct vma_iterator {
 		.mas = {						\
 			.tree = &(__mm)->mm_mt,				\
 			.index = __addr,				\
+			.last = __addr,					\
 			.node = NULL,					\
 			.status = ma_start,				\
 		},							\
-- 
2.47.3

