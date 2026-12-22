Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909469;
	b=pTzPE5T0VwsZeC2lv9tr6LB/FVb/xr2ev4imV59KYCjc4FuANhD/+e6kPzFGTbbDEMMF
	 H+57SP6Tz6PXSkpQ/KtxYz87sX1kr28j4bwZ2oZmLzOH+hFgN+Jmw9Ln2uAF8Nr316hO+
	 ROpn3157EMFply3DOIzhGXMyMBpy45BjzR+SqPLZiYMoykH3FeutagunwjdYsQdoBCmAr
	 gGgmojKDi/8q/UrMRZjQ4wJ/hFfBMP5LPtT4jif4Km6GKUFabpgq2hIY3tkv+f5in8dXR
	 BdxTId60XrMsXj42wBh1pR5TOXPa5pu4iB5z/1pdinYMqelCIb030sx3/QVnT9B/K1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dta9qJpebIMu1k2jBRplvvLDeKAfGU1Vi8qygffTicw=;
	b=2il2EskCgnwDebou7rihaegl4/KB1q1a7e+mdrfuryBrP2HjvKQni2jxi9UtSSY6MKXx
	 5YqMa6er0jLfHv8GAKFdacXgWjU/P/ihCgsCI2XWJTW7qSCA3lHi7VG18HPRloMSxJhpI
	 ANoAvahY1Ef+lQe57hdCi+Y56Kd+sRf4fDAh57RPkLYTcFx2giKsQVkmjwc6Eqk8PmCbY
	 9MR5yPOi9Oj5NGecFeeR0Sh6gEmagjFq0wJQy51drIENlNJg1zIa4hsGkOqhyzJRkFL8w
	 zEpwnGh/gfj0Q0b/g0kptsDQD0JvvUY4vjbdxtnXBSiPs1ozWseAC/Kf2z5Sa/MVTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEx9avK4;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7647B606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7647B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEx9avK4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Dta9qJpebIMu1k2jBRplvvLDeKAfGU1Vi8qygffTicw=; b=gEx9avK4/nZkCTmkCTBPWQgYSm
	2msMGPlwgNcryVgYEyuqFIpWXI1HZ3Kk6zVtf/Bf4sqkx/q1NZVG9XDXB41m8i5RydQlbba4hue+p
	G/KH2tGRaNUXHL99sh/wd/XfPRxlvh2ATVV/VCV2VNJDmBvDkAJP/RFg+gsDJsmPP54SxlRClFqqJ
	drXnEt8L2WmjUJpSsQcPbj1kcVccHtwKrHjmeJWenCqc/ry5UkExg4ukAuZEL+OrHXmn63ny0mEbW
	dUyuD+1RFYtQzWk7RtDovByi7SRkIgrAg2/dYDMmM7FAOk3pu0f/sgApepye5/L/Js9zgt9ndnnYG
	V0z7W4yA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNo-00000009YaI-13NN;
	Tue, 22 Dec 2026 03:17:48 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 25/45] maple_tree: stop mas_nomem() retrying on failed sheaf refill
Date: Mon, 21 Dec 2026 22:16:17 -0500
Message-ID: <20261222031645.121343-26-liam@infradead.org>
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

Clear mas->node_request when mas_alloc_nodes() reuses an existing
mas->alloc, and have mas_nomem() return false if mas->node_request is
still non-zero so GFP_NOWAIT callers do not loop when a smaller sheaf
cannot be refilled.

Fixes: 6bf377b06c08 ("maple_tree: Add single node allocation support to maple state")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 19c2012238217..a08e10162d920 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -1047,8 +1047,10 @@ static inline void mas_alloc_nodes(struct ma_state *mas, gfp_t gfp)
 		if (mas->sheaf)
 			goto use_sheaf;
 
-		if (mas->alloc)
+		if (mas->alloc) {
+			mas->node_request = 0;
 			return;
+		}
 
 		mas->alloc = mt_alloc_one(gfp);
 		if (!mas->alloc)
@@ -5823,7 +5825,7 @@ bool mas_nomem(struct ma_state *mas, gfp_t gfp)
 	 * not happen as we try our best to reclaim.  The user would need an
 	 * external lock with a non-blocking gfp in a low memory situation.
 	 */
-	if (!mas->sheaf && !mas->alloc)
+	if (mas->node_request || (!mas->sheaf && !mas->alloc))
 		return false;
 
 	mas_reset(mas);
-- 
2.47.3

