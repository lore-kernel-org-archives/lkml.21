Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909433;
	b=Bx63sdz+QGf3I2HBWsDTFED1sevwvr/LLl8GoU1uSL8BtoUCqOfJ5hnCfCdaELldQcyT
	 vCdrnJtijdt+ogah1Y8l+MuQp8cKcVdCTZmopW0dK9xw+3kED1UPt69C4fwHkpUOhqsIJ
	 egF9GHZepDoo2h0NDcMTu43Sv9YBVOsSY5J3mEL+zOHU3sBX0ZLs9sWgYXUBSewA7TOdW
	 UFC2GOapMjVnIRtkLjspniLxWj77igKF+suQRQh0Faf3kLGul1p6POO4kHq5UN3u03LfG
	 nvl+S1NV1xLFh4Oko8Xkzc2+8OBgMngm5q80XetfSJUZvAWyOLWIfyeqGG0Ng9h8qWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909433;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1frpu61HMw4vWBJha7Ug17hJxGaUjlAzCdjb/6Dn2s=;
	b=hm49fg07q8llmWy0mhFPtMidb9ibR/D8HjCg+MlnJUhp5AQX6y5jpusU4n/8igVyQrC+
	 X7iWuQShn6poyEFJTOONEC0XeVq7Nw/AiQyqyxCLyIucrU/vaxSRZ9ShwBnbglpfrZX+r
	 BpYrcnKRpMkwxZ05c5fuJEViVS2A9N06pqExrAB0Rgrmi8mOwprGgGHO84Zs1/ulOCjRv
	 MmmfDIFS9p7M37NktvrVWZh7dWY3kCPTTLAkogPm3mJO/yvM3qyfx2COetooYM4xBBhnn
	 JvucacFVAZwNHbrM19aLkKbVNTgdQXuQw7LI6pnisfFMGWtThI9PulLUnRkDsSNm7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3nR6nIx;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA1E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA1E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3nR6nIx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=d1frpu61HMw4vWBJha7Ug17hJxGaUjlAzCdjb/6Dn2s=; b=E3nR6nIxgtMrQaJ9/bOvnQ8ctN
	VuFFcEW/1cQ1oPRp5Q8vjhEAdQFX6/djbMfAuYwvm9+lqgiYccWhrvNmNYxgLCFjcqWzdW2Z+5Wdh
	Uj+XgREZdnW3DkAOwYl10vWfJYiIcno6Ri3DLdxZ9zUkCjieV4SzR47NWlHBcGiTyz4yHaDWK+mWm
	2kkaD5x98i3bkoaXlqIQXdOylITVUYNYXtMN8fntgftV3jyBSOfFiiR0dutsZQWTY3RWz9SbHl6GQ
	Di5SlGYlqofX8xaBRXstI5pQGVxWPo+EZclXOVFJoXv/cLggRatysajQ1VIFwCreHCsF8JxhgbkfQ
	CeMnq6MQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNE-00000009YLu-1w6S;
	Tue, 22 Dec 2026 03:17:12 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 08/45] maple_tree: find gap under slot 0 when window covers whole space
Date: Mon, 21 Dec 2026 22:16:00 -0500
Message-ID: <20261222031645.121343-9-liam@infradead.org>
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

mas->last - min + 1 overflows when last is ULONG_MAX and min is 0, causing
reverse gap searches over the whole index space to miss a gap under slot 0.
Rewrite the bound check as size - 1 > mas->last - min; size == 0 is already
rejected before reaching this check.

Found by maple-fuzz.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 9921bd1b28e13..ec3a4e01c8225 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4359,7 +4359,7 @@ static bool mas_rev_awalk(struct ma_state *mas, unsigned long size,
 			gap = max - min + 1;
 
 		if (gap) {
-			if ((size <= gap) && (size <= mas->last - min + 1))
+			if (size <= gap && size - 1 <= mas->last - min)
 				break;
 
 			if (!gaps) {
-- 
2.47.3

