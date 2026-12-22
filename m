Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909484;
	b=nMuJTMSQ9sF02jBgdbwTcNU9VGPElkyKgCo+6yRmOe9i9QwB9sJUmHp8PoShOWjYW7NA
	 FnFRld3GVSqnQCYbl/HZqUZUXfg99UpuHZ7Mc2tW1vmaoqI2WXwDIOS+Bf+f0n1yIznDL
	 kHdk3FEPgtSYkKgOKoKvzpw0Es2ouINaOSvkCyzFJaRUrPEoFnMJk91uzlpcYRneDytUk
	 HDHTX0cnsC3wkWBZaqfMXo1ZA7daLEQ3eHZ3fPhck/6AvoPGiD52ZxDkNfSvnnLkRxjV4
	 Ws9a+8ioi67iilOznwQqDp0nMN23lUMNae5VC61sx4S/zf9zStwAro9B1MZW4pse2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DvNfi+cP7dSkgcQzY2HO4SFR0XWfVhLXXzNTt8r3HLo=;
	b=RbtJMISupFZEIdZnNakHVmHQPbHLd+4mqHPOXoJ6MoSUCj2ErAg0N/igTNX5NOxdj97T
	 UjT19QXGrYtzMpLa08hz0tm9VqwIg7GAhCf21lKBAt2GU/GYDXf51iuDLqsdOwRoB1BtU
	 FbUurpSEzBZ22hjjzo8eo3gvYNXAPWvCQECpySmknBs9SAwpbkPWQeEoLQkAtLaP/3lzK
	 /Z9xPNAB9tp1/WgwPIsJFq1xaC36SJBX+D1jw0AZbeD27yQWIYiWQjCV3lNvPOiqIXf2P
	 2D0dAf9MOr9xQMq1RL7dRP+9a2Vfw4OSqfPckWVnLotlvutkyUinV58bnRvpXiF/8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHruPbUE;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F5160A380F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F5160A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHruPbUE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DvNfi+cP7dSkgcQzY2HO4SFR0XWfVhLXXzNTt8r3HLo=; b=CHruPbUE4KbT/L689vnB6LgHVf
	C+Www3/uGa3kiw1Rk5PYy4cfCLJcGw+EKAdA3NCj4O+SAENoZFO/wJHMtJyH/8/LxFS2zBoNeXKPZ
	5wwF/4BY6JlyIYuas9Png/olRqp+pXei5mjJjEciz6C+ucchKD3FAtKtr0ITbq3/4HGtGyEhDfSFP
	Cn9gMDwcpDjkcTgsCvjnFlxurs4Hnar2mXLgVnMSB4PvlP+IFnN+90oCeNHgAyRT5qM7jJWGoKojy
	8t975JhIuN94yaoakBP9atlGz9UgUKGuEN4igav7P0H06UZxpki4uEZv9SvQpdKD+1+QJmhd4gmKB
	W7n7KpPg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO3-00000009Ygy-0xUf;
	Tue, 22 Dec 2026 03:18:03 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 32/45] maple_tree: set ma_root/ma_none status in mas_store_root()
Date: Mon, 21 Dec 2026 22:16:24 -0500
Message-ID: <20261222031645.121343-33-liam@infradead.org>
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

Storing a non-NULL entry at [0, 0] into the root pointer set mas->status to
ma_start instead of ma_root, causing mas_store() inside a loop to rewalk
index 0 infinitely.  Storing NULL into the root pointer left mas->status as
ma_root, breaking follow-up reverse searches above index 0.

Set mas->status to ma_root for a scalar root entry and ma_none for NULL.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 2796e41a3b899..a2b30201ea877 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2838,13 +2838,14 @@ static inline void mas_store_root(struct ma_state *mas, void *entry)
 	if (!entry) {
 		if (!mas->index)
 			rcu_assign_pointer(mas->tree->ma_root, NULL);
+		mas->status = ma_none;
 	} else if (likely((mas->last != 0) || (mas->index != 0)))
 		mas_root_expand(mas, entry);
 	else if (((unsigned long) (entry) & 3) == 2)
 		mas_root_expand(mas, entry);
 	else {
 		rcu_assign_pointer(mas->tree->ma_root, entry);
-		mas->status = ma_start;
+		mas->status = ma_root;
 	}
 }
 
-- 
2.47.3

