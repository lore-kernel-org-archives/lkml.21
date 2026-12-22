Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909443;
	b=ujEmjVMfkQdIvCrw0ioNruxmA4M/cZUNeRX6TVLG0BJR3iNGDLzZZdIzyRLzhoHGjv1h
	 ocNOIEMrlB/ndU6+z7fWzO9vYS5O2hGrUVYl1/g1C/ySGOfjuWaoptxTb/eUyG+tjNOV0
	 3A2lX+Arbr1s6spHymUIPEu/4PTS3XDEPPBMpEbI1cFt/mrhHMd1WoPhWp9AcVJO9cncG
	 rPbz0W8uO2+Jts8vQdEsS0K7f7f1TDixSt/VrTMO78p86iL8KgCV4lfmKabXwon72EcEm
	 Ivy6OKSA/p4PkSSd5Ymu+9C/oLKy9zIq+oGH9xFzMktPWHSq9U7EkoHS53GPVI6hDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLoTYHGkaGRCdT8jyeDgt3kvlWABkzFSlNDpvSAhtGE=;
	b=I/VpIzhAxSuyCRteoZjVnE78I+JLg/4xunislAxDZE7BQWWuL8nF5qNTFyzXzG+uaLml
	 3pHFH3Dv9XfnE7AjvaeDtCE/DTpkfAywkAVIJ2b5lVF9Er3Kv94LcuXlbd8heQY2zSX3z
	 cYJTLKddCFFSgmHahjoRsA0ucGCZwvbOpCbOvLLuLzq+K1XIGI5o4RmqOwMm/0Vnw/2Wg
	 66llPxokaPRPsOVa+IUeYqf7GtNdelAvmTZ9s7uuMU3cpcF3sNWe9OkTZq1pA9QSQf/Wa
	 qERkZmuXriyMp40SZj5NRAptQoQLWyBciMTgDCqciZwpqqV9EWtH8ZO+NBXx0+9qohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mglysFdX;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374A9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374A9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mglysFdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=jLoTYHGkaGRCdT8jyeDgt3kvlWABkzFSlNDpvSAhtGE=; b=mglysFdXT9CGtFzWqt+Kx8LaFA
	h5DObVnL9M2FxgYBQSAPwmFWQg2Nz3Ov8lpNKMukJ2x6MFCXruOgGz2rTTxdQXJq/cqav9rVxX/mh
	2DaV4uFjYmkKscGUldK1Tp5ylvgWHnFNi4Ek+SEKArp7w66pkdFOVl8sCUBenSNt8IYqr54WyKxB+
	FspfTHCabQBAqItVgC3JyARXoEd2QP67FHIPHEwfBBRhhmeaEsC/j/jJ3AU5RmasUBCJdMvhWOhd/
	kCB9ODRLjiJzPm07E7rksKoNm5a/J1OEGG4jn6562HnMbnq3dwYLZcm+LXk6GlilwtRHk76ZnycUq
	Am2+uJrA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNO-00000009YQ8-2lC6;
	Tue, 22 Dec 2026 03:17:22 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 13/45] maple_tree: Ensure entire maple_metadata clearing
Date: Mon, 21 Dec 2026 22:16:05 -0500
Message-ID: <20261222031645.121343-14-liam@infradead.org>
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

Avoid any unused area in the metadata from leaving uninitialised data in
the tree by implicitly clearing it on set and clear.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h | 1 +
 lib/maple_tree.c           | 6 ++++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index 3892201d7efd5..5fd429e055fd1 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -75,6 +75,7 @@
 struct maple_metadata {
 	unsigned char end;	/* end of data */
 	unsigned char gap;	/* offset of largest gap */
+	unsigned char pad[sizeof(void *) - 2];
 };
 
 /*
diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 0dda9b2e1401c..d5176522f8583 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -761,8 +761,10 @@ static inline void ma_set_meta(struct maple_node *mn, enum maple_type mt,
 {
 	struct maple_metadata *meta = ma_meta(mn, mt);
 
-	meta->gap = offset;
-	meta->end = end;
+	*meta = (struct maple_metadata) {
+		.gap = offset,
+		.end = end,
+	}; /* implicit clearing the padding */
 }
 
 /*
-- 
2.47.3

