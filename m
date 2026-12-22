Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909473;
	b=37ERvjgXLYzAIPLSy1oKacP7qmd8n6IKoME6onSwzVgwDLBJ0dAow1F46x8hy6x5C8nZ
	 8awlTLIYqb5HD+ikAHMlatFvSMPqvFS9Ge985xO9XvFdtql6N9BWDkV7ydNRxcl4VueXF
	 Wq02puWfUSreRxhCYgFQyojs/ird/il9cwgIjIIdg5LLdPDHMk2WmnGTZREyLq3f4RdCp
	 4QYHxs2i+ieyFlHIWTQF6An01vs5cZctYjJdZvm4PFrpeXyVekjsWg/oQxUccHFUsN3vE
	 Tmu/M+3bVr3YX/+f7FJCLK7mUEFk/QnkAwObCUoTxTtZWFxGUfDySVp/yZ0Zw6Ba6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RcphwOqPw8RP6w14O3AA6bWReRfpYszxDkv1qrRQiOM=;
	b=2o2bY/isqhzm6G9DG2zamwibaJLNcwdKCLpooncs6Z309z7/6EcKROFSRVlIjKxQ3Dzl
	 LDokAdL797JO0mLo+dFYRSpL9aMYx4tOKyPT2e29uLZJ26m55YPGBAZg6sHOREAW09Ic5
	 tQCJnuFWVK/AruQCUJn1wC/0nLYe2Xh2ij9Sku3/4Hb3nrExb/39fLLVEu/zB5zHgm2iK
	 r32iMs22U4lRWkyL+M2aRytFqI9vNf2XhtQrlQlcKJi0LQ5/rtTraaEdgnOCUPjepoMJC
	 lgTJvU4pqO53A+AH9e8ENpDPoAwu3NnklcK55rX/o21HN4/bA+HK0JH0i3S9l77JtKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ihmT5JO0;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE2C60A260A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE2C60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ihmT5JO0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=RcphwOqPw8RP6w14O3AA6bWReRfpYszxDkv1qrRQiOM=; b=ihmT5JO0OFZekSCnHkU8l+IsGp
	+UhOoKa2fxdpFFMcD/NXxsj17hYZExIrHw6KYrBGI7Aj3eh+kylNXnt9EY9cgS/D5s4Qhsbu/8/US
	ykKaRoFr70v+/HJbuvtQgJnqiDzRluBYOqCI9BSIkhvdUJSLd7mBDeVAlUDkP+lf4yVRBp3xboqSF
	GiV9UKq6JUx5h20qLhUz9z3ZnuGZ1fnWDynZA6HS/4+cosarkPKrZcRYd55k1T1tuX4SH8fixKhEj
	decfhgAap5VoUnqe7dtn3CT6D8Xv3B30J8CIY2wVlceP0OFhg4m7hcqr+pyYeIZtseCmigwfGLoan
	47YwFEmg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNs-00000009YcM-1SMd;
	Tue, 22 Dec 2026 03:17:52 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 27/45] maple_tree: document non-blocking gfp requirement on mtree_dup()
Date: Mon, 21 Dec 2026 22:16:19 -0500
Message-ID: <20261222031645.121343-28-liam@infradead.org>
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

mtree_dup() holds the internal ma_lock spinlocks of both trees during
duplication, so callers must pass a non-blocking gfp flag such as
GFP_ATOMIC or GFP_NOWAIT, or use __mt_dup() under external locks.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index a08e10162d920..3c4ac73e24003 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -6425,6 +6425,9 @@ EXPORT_SYMBOL(__mt_dup);
  * The user needs to ensure that the attributes of the source tree and the new
  * tree are the same, and the new tree needs to be an empty tree, otherwise
  * -EINVAL will be returned.
+ * Note that this function acquires the internal spinlocks of both trees during
+ * allocation, so @gfp must not allow blocking (e.g. %GFP_ATOMIC or %GFP_NOWAIT).
+ * Callers that hold external sleeping locks should use __mt_dup() instead.
  *
  * Return: 0 on success, -ENOMEM if memory could not be allocated, -EINVAL If
  * the attributes of the two trees are different or the new tree is not an empty
-- 
2.47.3

