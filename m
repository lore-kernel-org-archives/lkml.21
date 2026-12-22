Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909454;
	b=SX0jrL30W09p0ao43EmqfOCVeRVGdMCQGtIFAr31Wsow/OPmh4B8jAzb5FCxLPvyAVsU
	 i2lxO8X6qn6S5EusLBxCAipR/4FBI4Wl+xYZVz9e2PNwm9NkSSNnBQwmmx3LF+uSmRkoP
	 lxCZic7FMphlIAzqoiZjcXEUKdDtMYLVn9eCxOlFGpuDmUPIEjuyq1yGSC0UZM/J04lK+
	 NoZJ4nAN0YU8NkutcuFvaS2mwQHvlnYfZupgS8xvU8QnDLdhCde0ds58o6udqHgwGRQ90
	 QNxC9ngqYLwvfLoAv5Pg3ya9ou7Jk23WpPHkg0nrIdQxSsOBg2dTrk76yR1XkqVPPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909454;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m/XCJ9Auug9upkO2H2pfZOyXLo7xjHPrrbQZtwq89FU=;
	b=uO7V1YU3zCsq5gK6zyoszOSrIqlZ3b7meAegg1+Vj4ZTu3QWkeKZI4h7fi4bcDobYVkr
	 tUZ/yyUISVKSMNEsbs/ySUJNaxK9bGoUAB7AhD8HRHQofI1XwQojO+JjWIKibihJqIoqb
	 9LXkZNoodZrL2kkUycFOHonidT+PYwx+VWlXbC/jJYeRzsemf84TBDVV2IzVNADFXYarX
	 Dh+6Z2cbMR4v8pKFzyN2VVW0vRxNWmoiJef7RqmPoBmEOhtzmIFf/zdA/py45MzKqmK9S
	 VhhVyr57yNSkubFEIlyoTdmERbYaWA/0So2mlVNb4hyLakFoRwpOHeo6uSSldCrzyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P5O4i2hq;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F45606A698
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F45606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P5O4i2hq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=m/XCJ9Auug9upkO2H2pfZOyXLo7xjHPrrbQZtwq89FU=; b=P5O4i2hqej3eS6OaiIWlRiNJRH
	zYDFcI/f0P7HgPUHz90Uz12KqPwfmF4z+R7KY9WA5r6H7VgY6gOU0in96vEYMkbOHSlCiTcZWOLYF
	wOFGRtV5ihqlIT2PqDcW1pMMILO2Awelty0V7bxmYw0a/crMSbu06DTHBs/EOneUqHJMXnAynT1kP
	DJQoyvWC/+T0g9m0MMf0P7ps7Q3wjXhOFiIi/P/MBCe5UDtRg3E5gIVGg+JVgXxb8TDbUunUGpkeA
	yCpdvVHo7MSm4jksryj3fANB1ldRQJcqizkHPKyCZISIcj6vaCQD0GJVnqripI9tumyCfzOcHKky4
	g9bsFSHA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNZ-00000009YUZ-3GRi;
	Tue, 22 Dec 2026 03:17:33 +0000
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
Subject: [PATCH 18/45] tools/testing/vma: test VMA_ITERATOR() initial range
Date: Mon, 21 Dec 2026 22:16:10 -0500
Message-ID: <20261222031645.121343-19-liam@infradead.org>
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

Sync VMA_ITERATOR() in tools/testing/vma/include/dup.h and verify that it
matches vma_iter_init() and stops immediately when max <= addr.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/vma/include/dup.h |  1 +
 tools/testing/vma/tests/vma.c   | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index 62b6451eb53c8..fc67c232e90ca 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -434,6 +434,7 @@ struct vma_iterator {
 		.mas = {						\
 			.tree = &(__mm)->mm_mt,				\
 			.index = __addr,				\
+			.last = __addr,					\
 			.node = NULL,					\
 			.status = ma_start,				\
 		},							\
diff --git a/tools/testing/vma/tests/vma.c b/tools/testing/vma/tests/vma.c
index e973e0a6d1a82..3480cfb8bce85 100644
--- a/tools/testing/vma/tests/vma.c
+++ b/tools/testing/vma/tests/vma.c
@@ -681,6 +681,34 @@ static bool test_vma_flags_count(void)
 	return true;
 }
 
+static bool test_vma_iterator_init(void)
+{
+	vma_flags_t vma_flags = mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT,
+					     VMA_MAYREAD_BIT, VMA_MAYWRITE_BIT);
+	struct mm_struct mm = {};
+	VMA_ITERATOR(vmi, &mm, 0x5000);
+	VMA_ITERATOR(vmi_clean, &mm, 0);
+	struct vma_iterator vmi_init;
+	struct vm_area_struct *vma;
+
+	vma_iter_init(&vmi_init, &mm, 0x5000);
+	ASSERT_EQ(vmi.mas.index, vmi_init.mas.index);
+	ASSERT_EQ(vmi.mas.last, vmi_init.mas.last);
+
+	vma = alloc_and_link_vma(&mm, 0x4000, 0x8000, 4, vma_flags);
+	vma_set_anonymous(vma);
+
+	ASSERT_EQ(vma_iter_next_range_limit(&vmi, 0x3000), NULL);
+	ASSERT_EQ(vma_iter_next_range_limit(&vmi_init, 0x3000), NULL);
+	ASSERT_EQ(vmi.mas.status, ma_overflow);
+	ASSERT_EQ(vmi.mas.index, vmi_init.mas.index);
+	ASSERT_EQ(vmi.mas.last, vmi_init.mas.last);
+	ASSERT_EQ(vma_iter_addr(&vmi), 0x5000);
+
+	cleanup_mm(&mm, &vmi_clean);
+	return true;
+}
+
 static void run_vma_tests(int *num_tests, int *num_fail)
 {
 	TEST(copy_vma);
@@ -697,4 +725,5 @@ static void run_vma_tests(int *num_tests, int *num_fail)
 	TEST(vma_flags_and);
 	TEST(append_vma_flags);
 	TEST(vma_flags_count);
+	TEST(vma_iterator_init);
 }
-- 
2.47.3

