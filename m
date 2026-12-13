Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123291;
	b=jS8FIPyAjl36Lr5pXeF5uX8Yqmu+ZLTr22dUeqG+1uS7+tgp10/XWUyqz6cm4KuTgHfd
	 cdvkgaB0qlbxv90bUbOi2ou2XoSXcPhd3pMNqytPGLf/+w7uDMWtGWqX3+QMSCdJXu9Ha
	 n9uMSy+HUDO8jVJd+JsXhvUXnPOK2UXHRD76kmUrP+C1U5bEeeMoNcQIopAlpEirU99ZX
	 g6v5OTm8Wxee9VpX4rt3j0UfNbowAKQ4LERV+mCGbMkb0qWW97PYvqA2yge3+fdDASjS5
	 8bJzyYjAqwlPrdlA+0f3pLlqBchyM0OvZMArSCN6oTX/mWFRRs+HWoY6di7CIOIlh1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123291;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eppQRZPCj5b2xy/DCI3OvGODCtpXM29l6obxPfthJQk=;
	b=vM7XVT0/CaGP+GVlaAQpRtxRYLOMNuNM4lI94qiMyY4v2Fn88WpxhmmIta35mIEZJ990
	 p0Q8eGDV8yLBHP2x93c0X85Cle54e52QPC4XFtEOOUB6bF4uqfF6Z5F89qjO0bQJU+KNL
	 ouMudeNdqDiw+4QWr5mQF2qW7rxS9vouzM+fo9lnk1oWyKPjLEsG3TU19SeVBAvivMmgq
	 YqggMs9jcODOx/rmMCTgBJ4TQRDycc8EQTXhqcNdgmM53dbYNNAKS8VwuQk7+4MuAvMXS
	 xJ/VKJ3vrY50sKF7iqR69xUqInwxTFW4sxxveSsUZUpUCeOt6Ju/MW8mKLVY4w85K7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4fTTN4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0F3606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4fTTN4o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797123290;
	b=Xl1u8pzTwTGbhqxsgdIzyYYg9uf7lh0IvaLZ0v11hOI3QjGj9HzkBToX6oU1LJlf0E2M
	 9lxK35w8zRtTdplBzrdYGZGpFQaQ3cg2l61Ktw3V5Xmj2OzM2efb72JcqVlEyW/sQX7kh
	 dfZfl6feOaGIAHE92WFSLpo61WenjcfLCN52rFBXiMrLvLXQ171BeXBz49IQdCfdgP5op
	 iV33WJN/U7MlPwKJ0An7ymkm4Z05kggB9AYuMsNYmU7lZrb6TdaNpeyjJHiA3oMO/IIgl
	 cIXd2RdL7jf83qoh7KzJO1GPjrAi4YFKMJnfhdamItMuc4LJ5O5Su2OIc0zKOAd4v9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797123290;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eppQRZPCj5b2xy/DCI3OvGODCtpXM29l6obxPfthJQk=;
	b=fhe7mvdlKV3zQ+rUfuoN92q/r252CL+O3BN2VyCucNxKbQuUfC3apPVQaX6LcLrmmvaF
	 PzzQxMjIQdwXUtccGA1tn6DLC+HQ7/Z83piRJ3JsGtmK+9k1Pqdy0ADNYt6HuPNz5VJAi
	 3WRyXhqYlXIlLOEd8SiKPQRKJgtx0JgS7cwtOuuUJSkRHGXImyz0S2TCPLLqAFu8Rxv61
	 SkJDuQc16hhRfy6gGGmoPOO96dS52kU9rQnSxM31xtHFQ0U9lXu8WC/mfkp4M5KxIhnsa
	 bNk4vREnf3j8OHcaJ3IuW75BrhBiHF9hN6lPh62r6+rMo6LjyVJ5nEieusIiMht5AqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438F21F00936;
	Sun, 13 Dec 2026 00:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123290;
	bh=eppQRZPCj5b2xy/DCI3OvGODCtpXM29l6obxPfthJQk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S4fTTN4oE/YK+1LqJLwm6Bog7uQSRc8mK49/VT5/MbKZkyI3J3s+FUtcoeDy7gmHH
	 s+2g2/xy6xbC2t947yvwoxrJysAcroQXeEy41mPMLLulV3V+UR9Z2yN2qAZJcVMMfB
	 niCjOM73v8Y+7HX5oTw7zv140IQoLwNXrVs/BjJVQkSrVUm03/0okBScQdORSBmV+D
	 yiK/baT00GY7imxeVOThui+jhxdXJZaUEgp5ru7xukM6+nfB5MsM5Uou5Y/UoiuDt3
	 wMnoTEQxzAXsvv0WjxuHpBi6Mp8xIxED4XrHSReCPF7CMN1Aa8qHr2/RR74AsPGjg1
	 FxJ0WbP8hcnMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95EBD53160;
	Sun, 13 Dec 2026 00:54:49 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 01:54:49 +0100
Subject: [PATCH] jfs: validate nextindex and stbl[0] bounds for internal
 dtree nodes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-jfs-check-internal-node-nextindex-v1-1-d79662f1961e@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ7CIBBG4as0s3aSUtSFVzEuKPzYqWZqgBqSp
 ncXdflt3tsoIwkyXbqNEt6SZdEGc+jIT07vYAnNNPTD2QzG8hwz+wn+waIFSd2TdQlgRS2iAZW
 t70/ROTvGeKTWeSVEqb/H9fZ3XscZvnzDtO8fE2yLJIUAAAA=
X-Change-ID: 20261213-jfs-check-internal-node-nextindex-3c05faa3bff4
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 syzbot+2de68371153f0da8af8c@syzkaller.appspotmail.com, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797123289; l=2526;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=zZvGJ0EfYwEemGr0lqFWD0hfZlOb/HRFLrxiQ2Comuo=;
 b=KxiotWwc3xC6nNbcI/s+HePk+yLnoC5GyC5T867OFgotKZPhOdods02CEnjWsVB9qjqW+trm6
 +EiQS7OTlJKAZ3wd2xbABbatASpxv7JKWSmAPN2jt8w9oDkL+QDP3cV
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

check_dtroot() and check_dtpage() only validate stbl[0..nextindex-1].
When a corrupted non-leaf directory node has nextindex == 0, stbl[0] is
never checked. dtReadFirst() then checks only stbl[0] < 0 and indexes
p->slot[stbl[0]] out of bounds (e.g. past the 9-slot dtroot_t in
jfs_inode_info), triggering a KASAN slab-out-of-bounds read.

Reject non-leaf directory nodes with nextindex == 0 in check_dtroot()
and check_dtpage(), and check both nextindex and the upper bound of
stbl[0] in dtReadFirst().

Reported-by: syzbot+2de68371153f0da8af8c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2de68371153f0da8af8c
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 fs/jfs/jfs_dtree.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_dtree.c b/fs/jfs/jfs_dtree.c
index 8ce6e4458..7dc6a2e82 100644
--- a/fs/jfs/jfs_dtree.c
+++ b/fs/jfs/jfs_dtree.c
@@ -3061,6 +3061,7 @@ static int dtReadFirst(struct inode *ip, struct btstack * btstack)
 	int psize = 288;	/* initial in-line directory */
 	struct metapage *mp;
 	dtpage_t *p;
+	int maxslot;
 	s8 *stbl;
 	struct btframe *btsp;
 	pxd_t *xd;
@@ -3104,8 +3105,9 @@ static int dtReadFirst(struct inode *ip, struct btstack * btstack)
 
 		/* get the leftmost entry */
 		stbl = DT_GETSTBL(p);
+		maxslot = bn ? DTPAGEMAXSLOT : DTROOTMAXSLOT;
 
-		if (stbl[0] < 0) {
+		if (!p->header.nextindex || stbl[0] < 0 || stbl[0] >= maxslot) {
 			DT_PUTPAGE(mp);
 			jfs_error(ip->i_sb, "stbl[0] out of bound\n");
 			return -EIO;
@@ -4358,6 +4360,10 @@ bool check_dtroot(dtroot_t *p)
 		jfs_err("Bad nextindex:%d in dtroot\n", p->header.nextindex);
 		return false;
 	}
+	if (unlikely(!(p->header.flag & BT_LEAF) && !p->header.nextindex)) {
+		jfs_err("Empty internal dtroot\n");
+		return false;
+	}
 
 	/* Validate index validity of stbl array (8 elements)
 	 * Each entry in stbl is a slot index, with valid range: -1 (invalid)
@@ -4456,6 +4462,10 @@ bool check_dtpage(dtpage_t *p)
 				p->header.nextindex, stblsize);
 		return false;
 	}
+	if (unlikely(!(p->header.flag & BT_LEAF) && !p->header.nextindex)) {
+		jfs_err("Empty internal dtpage\n");
+		return false;
+	}
 
 	/* Validate stbl entries
 	 * Each entry is a slot index, valid range: -1 (invalid) or

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-jfs-check-internal-node-nextindex-3c05faa3bff4

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


