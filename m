Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909429;
	b=x5EmkhLzkKlXU5A25ax9YAE8Dj+TmMHsPo06tpdFCxivgANlb3Bbm3J0mQrqwSoOj5DZ
	 tM20qSGo05VEZBYa3BE/7yWSt+th2BguWHo9spGtNNhkbjK87jZHUw+JOvP6E4Twcn+Ra
	 1gur2yuEBr5yv0IGtWrz2jWuaF/qoFqn6dqEj9E1SMyDL4kcGFwF3r48YBz7yS8arQtK5
	 q5/AMfs6w5Km1b+jZzkHGS+PCmFD3g0vnNuSqc7/QONrniJsMXMgl1s3mkbcda5m0k/s3
	 imyyKfM807dUBb6n4Lgx3MYGGStlvdOMRIgDmaceE04Ttb69FfFDqImJqr99Ygj7Y5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909429;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DyysWAUWCPvzh02egTfvM09ktYZC/rGEhnbG8M3aFdo=;
	b=gMinlcWBSbIhKtfDA4Tm54TS4iCzGHtJ/PtQWApPE9D4YHMBjVi/sf83cnK9HxPfcjtV
	 dBs1qDgbkheJ4qEIjmjqunBdiVWk5VHBggN4XZKlGkw8GVV7Ck2yU4Bo5LxwEYtAWgshV
	 52XOpY00+u19WNoHQN34LqrwTEsgfDaCN9TXEFDRr56fgGxZLRTlPJHhysErC9jJySVyr
	 aRbrTgioLbdrMZnc6vF56Ts1Sk3FHDU2XHKVTI5OV5nM3JFTIuFMst2kZccdd67a2o2hd
	 +Z3LT5oiyIhjzJyeh3g7Qp7t/h/i0aydZ9h5v715K/BkCFwrh4M2PTShETcR+ymxfDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LX8WBp7;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51415606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51415606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LX8WBp7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DyysWAUWCPvzh02egTfvM09ktYZC/rGEhnbG8M3aFdo=; b=2LX8WBp7RK4hD6lTHpp/NXaUI6
	oDFdXx0VcbPwuWVVmzPBxzUBQT+KV21TS9gyiGv7nu2gI13P5507HfeORMxU5p9rMwtCD6Vq0MDy1
	j5CC3LqgCsYdN1JX62Szw7fCpgjVpVTLoWvR3yV82RkzIn53hD+XELAx6b/Fr8ZFpBsE3ysnjHnB0
	Drs1lIQmbabhcdOQX0469lWFAL+4fixFZgB0Eu6w98RzUC9Z0Fom47fO+MTxfYuZRqEaOI7iKcrTn
	dQP8puAOLuaWV301oyV8Tp8LTjZWAJ7GXRXzTG/GX/3AnhpiPXrmOYDDG0OKPo9EGPzEvl2Yr3lge
	WGWtpCaw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNA-00000009YKX-20Ne;
	Tue, 22 Dec 2026 03:17:08 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 06/45] maple_tree: rescan node when mas_empty_area() resumes from low slots
Date: Mon, 21 Dec 2026 22:15:58 -0500
Message-ID: <20261222031645.121343-7-liam@infradead.org>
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

mas_empty_area() resumes from two slots before the cached offset, so
starting at slot 0 or 1 skipped the rest of the node instead of scanning
it.  Reset the offset to 0 in that case so an allocator reusing its state
does not miss the gap right after its previous allocation.

Found by maple-fuzz.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 9ef9126d18fbe..9921bd1b28e13 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4633,12 +4633,13 @@ int mas_empty_area(struct ma_state *mas, unsigned long min,
 	if (size == 0 || max - min < size - 1)
 		return -EINVAL;
 
+	/* Continue from the node of the last result, two slots back. */
 	if (mas_is_start(mas))
 		mas_start(mas);
 	else if (mas->offset >= 2)
 		mas->offset -= 2;
-	else if (!mas_skip_node(mas))
-		return -EBUSY;
+	else
+		mas->offset = 0;
 
 	/* Empty set */
 	if (mas_is_none(mas) || mas_is_ptr(mas))
-- 
2.47.3

