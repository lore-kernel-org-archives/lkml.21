Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678701;
	b=ml457kNR/nmwkFYyawD6Bw7euvrAdoeHzv6mPPQ52lZEu6hkn2o7p4sa6VqUdUZ2QMOG
	 U2jlrdqMD2SulQB8mEQlaM4nc4pEmWVdSdBF52AvKRh0KPELOF+EXnJd5XwMaZ9Lu36nU
	 IodbgzVdsEFubbpVyLiLEWEAUEVn6Bb5eKCz5d49qimXG1AvVUQWKS3+p1OD4ISr2Pj6I
	 W1OcR0mOMWpP9tO86t9BbVAMtOf3zL0RdJByvY8GiR5t36c7ySZMG3x4xkXYqtMcVZ4R7
	 UJQb1e4HeaKTONs6s78mGmlI6iIVhJRXOuCqwen8Q6rQd1fGLfAZMZrFmEn5VRw3QJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678701;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=;
	b=CjYfDVut1S48VHXPXi4nPsueLAsk4LpYUnIpm5QGrPlKQrCsG+Lbk6D9YY87GzDdK+eT
	 LfBzVG2NRa6hRn6M/kR8EWu8PKQfSKJ4CwEQTJIF6IB5Cp230T+L+lUarW5C/1JxGefcv
	 cc2RgSfBg6m0K5nHbAFBv5nO4vb4hYsHUPuZH9HcL6Hn/U9sL41+u79M/x9RhQZKpbIE9
	 fSRNreV+vGB0E/RZu1VBFjgnKjHN07YURW3CwvemdW+RhrL62V750pQ4kYJK/jaxJms3k
	 3n52knrlQlgvzImIRct4XaDkU4Y8fQwSmwojcZrUxLzMk1k7Td3hrf+AMskp6doK0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=A0QUwgYo;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=AUGlNum4;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F4606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=A0QUwgYo;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=AUGlNum4
DKIM2-Signature: i=1; m=1; t=1796678700; d=talkjune.com; mf=PGIxYXVqMnBq
	aW55cXVpb2NjaGxhaGlzbHhzZXZlemFtYWN6M3RwNWhpcHB3bm4zaHJ0aWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:cSHhVTWuvaBp+wxoIqPRYz1rygEnRsSKWPtsBrdLHpK+yO8zrREt
	JP/Z7iL7j6uegxYiJ5d7HV39vSy8+veRkE3gXKBtijOJ0XSREGBhNXpI25Ef4nkT8fBRAFTY
	kVg29yuafip+9niSgQV+XWnnC+nFCCiGDrsh4vqMHMVaC/mFPNmZP2Nnu399NZquyb6lK5WB
	E2uK22zI7j/3AiK8znIq4/Q9uGZHQ9ZkxoRpYkJGNddeRie3yCYHPPgnbTXV8r8ZBQgfSasM
	xgeUvGJwGPOPnDVWx4VIQFd7zovpQigII9o15CY9OBJTdzafL6HVjAdxXJLN3nl5Qbb90bdo
	AQ==;
Message-Instance: m=1; h=sha256:/xAcvemDEYqZtWo6yVt8lmbs8kxs72ALsIHeKmWG
	U78=:2HKJNIAWnMF4g80OIiLu4fIXy0Yu1RqDqEtK4IaHHaM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678700; x=1797283500; bh=
	3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=; b=A0QUwgYoh+E+E0ar7varO2+0mw5
	liNVH3sTM9xNRgGn/aSj6B1NPooHJsTi7pj4bZkonPeuts+JVnbzPies7by1iT0layzmPoGgdcA
	e23trjK/nqJfVerRG2MZDe8Mf+/L5L8pym/HmNMvEG8L7ns9y+Fxsp2sNGAPb6WBgAQGlJRtKRI
	gl1yO0ou7mn4B7M8z+qk2L3aw7z6XQudBamY1WjCkFaQnM1udDV4cimmqXgir+B9qmxDyhh15Hs
	vyWTo3mOHOdXwXSudmTGMu3OlcaLHATv2+Ov9mFf4EOu0pK+PPKRe/eFstHcjY0yWHbOE/id8xP
	hMEQOyAgE8Ykl6Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678700; x=1797283500; bh=
	3EzsDYS3DzluVtJFhuM+eAs0rZPNLgAGbpF73xGcVOY=; b=AUGlNum4gXtMKY72HJUPTv1LLDm
	0An3N2g59/DoWSGiS0xFMG6xjE3Mu3l8ptW6koIhKBVY3dOUhkhZx4Cqbglj/Cxe3Ds6+2mTjEo
	rK17VLPmToIEZVC0+F3d/q+xB6RSu+x3By767r7eDuq8V0svN9v3sqGUQhDPwTeLqL7wvyG7YCw
	pG9SHs6FoJ+gBDEu02TSVZSydVMsQJnfc+iCGGQze5moO7zpkwx7vm3f080xnRXKwe4I9WaNL2S
	dwBf1lfNhcyZwlK+3eIdnF+TBjuGFpeA4xsqWBZhdod/8/labXqJ5hW018CdXdVvByvgMZbf2c5
	zyhVcNUHZY4a41Q==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@talkjune.com>
Date: Mon, 07 Dec 2026 21:24:57 +0000
Subject: [PATCH v3] hfs: reject b-tree node sizes other than 512 bytes
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

HFS b-tree nodes are always 512 bytes.  Inside Macintosh: Files says
the nodes of a B*-tree file are "512 bytes long", and TN1150 says "In
an HFS B-tree, nodes always have a fixed size of 512 bytes".  But
hfs_btree_open() only checks that the node size in the header node is
a power of two, so it accepts any node size from 1 byte to 32 KiB.

hfs_bnode_write(), hfs_bnode_clear(), hfs_bnode_copy() and
hfs_bnode_move() only use a node's first page.  On a crafted image
whose catalog or extents tree has nodes larger than PAGE_SIZE, a change
to that tree can write up to 28 KiB past that page (with 4 KiB pages).

Reject any node size other than 512 bytes when the catalog or extents
tree is opened, and log it.  A 512-byte node never crosses a page
boundary, so the write helpers stay within node->page[0].

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v3:
- Use SZ_512 (and include <linux/sizes.h> in include/linux/hfs_common.h)
  for HFS_BTREE_NODE_SIZE (thanks, Slava).
- Link to v2: https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUg=
hzAOub4g70HWj@talkjune.com/

Changes in v2:
- Accept only 512-byte nodes, as Inside Macintosh and TN1150 define
  them for HFS (thanks, Slava), instead of making the write helpers
  walk the pages of larger nodes.  This replaces v1 patches 1 and 2.
- Drop the KUnit patch: its cases were for nodes larger than a page.
- Link to v1: https://lore.kernel.org/linux-fsdevel/MNEd8Lar2cPfPtaOkVL2Pis=
pJ3ysmgFipjnu@talkjune.com/

Built with W=3D1 for fs/hfs/ and fs/hfsplus/ on hfs/for-next (a2c27efbbd43)
and checked with checkpatch.pl --strict; applies cleanly to mainline as
well.  Runtime behavior is unchanged from v2 (tested with an x86_64 KASAN
build with CONFIG_DEBUG_VM under QEMU on hfs/for-next).

 fs/hfs/btree.c             | 5 +++--
 include/linux/hfs_common.h | 3 +++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index f07038403..21ab54585 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -11,7 +11,6 @@
=20
 #include <linux/pagemap.h>
 #include <linux/slab.h>
-#include <linux/log2.h>
=20
 #include "btree.h"
=20
@@ -229,8 +228,10 @@ struct hfs_btree *hfs_btree_open(struct super_block *s=
b, u32 id, btree_keycmp ke
 	tree->depth =3D be16_to_cpu(head->depth);
=20
 	size =3D tree->node_size;
-	if (!is_power_of_2(size))
+	if (size !=3D HFS_BTREE_NODE_SIZE) {
+		pr_err("invalid node size %u\n", size);
 		goto fail_folio;
+	}
 	if (!tree->node_count)
 		goto fail_folio;
 	switch (id) {
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c5..b2800721c 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -7,6 +7,8 @@
 #ifndef _HFS_COMMON_H_
 #define _HFS_COMMON_H_
=20
+#include <linux/sizes.h>
+
 #ifdef pr_fmt
 #undef pr_fmt
 #endif
@@ -532,6 +534,7 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_BTREE_NODE_SIZE			SZ_512	/* The only HFS node size */
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20

base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
--=20
2.53.0


