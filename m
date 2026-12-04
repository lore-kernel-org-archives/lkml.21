Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422876;
	b=l+O/f2KPuBsuchaROvrvtD9+TN0rEX4jOxcnq5G3eRWXk0JaBgEuCciR/0VdfqVM+rzj
	 zPPpna61QdhtocBQkXiAU3DIF/8cSybg9dB4e8eXyHQD71z4bonl1E3sYx6wAuhykT8fM
	 zJpJs4iIqjOkTOVMkrEMw9QWcDFMbiPKyykWzsoZrEaJMPxPAPgOb7SOAEaBgH6qW2tQ/
	 MjwyX/3xsKnJgyk0f9P8nI17pxur0iNeSLAybNGaI0dd1xN4Sn7idSlZHytx0k9Fz9Qdi
	 JCBUtwHjQXKp/7GHPpDFJyY8WND4sJGazMpDjy/KndIrsubmzipzHMGAl+UDA52DYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422876;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=;
	b=f4GmaKY6UnQCi9Wnpc2zihRY/fEvq818Mw2EvHufDXRbrR7YOcKVFakaj9AJxs8CEqM2
	 jo96Dl4B+VcUYKdSbD5dmz3muayfcb+zDq6DUbKboJkuMhRSB23IjCEsbMnrnNvqp8OAG
	 rFWU6Zu8ca34WTi70kqyN6zcH3mtCVNM5VP0MrfBGXgSC4tOlZYeoMuLKfBI7E/c+MBwi
	 i9yvUCmsFJOfC36KRix09Z16DDp9+3WmaivXXrmc5BmBkUbPxA4SHeKtyWyogWNIyCHml
	 RZyfCndjEGfeF2fh2TL6qUix0AXKFVR1nhEwazT1rSpIAnMHPyKVy1d2sIyzoLWhk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Jc6OE8SI;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZhU3HLpM;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3EF606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Jc6OE8SI;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZhU3HLpM
DKIM2-Signature: i=1; m=1; t=1796422875; d=talkjune.com; mf=PGIxYXVqeHli
	c2lpY21rdW5qM29zbHB2Y2pqa2FoNzNleW5oazZnZDJyb3p0NnQ3c2hzNWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:QPfB9rLSWKniii05TSnD9qJRXvYJZdgYWhJG232uD3ZAyuRCKqfd
	lgK/WXGrGX41QxacVXhJBLh0nZCRPTwuVf76tDqy3c4DPlDIBEXoxrzv2xQFdCZRAQZaEy8j
	juWv6njcwf3A+meM+raVrOflpjyWg6IwPNYQmggBCuHQgYGos/jOj3q1vJWunV1R3TMiv6Tm
	bshm5nwfP8BaVmkrQhcAMbjxcaQTWYImclFlW/qurR1frnFbHAW3BoIfPdorg0SIS4rY20IL
	65Na9SP7mIkMKs9/Tp9hkhtCyytkmAwf5PdohEhbOotvyrWopFsSuoSCTgYxR/XEatQHqYMB
	qg==;
Message-Instance: m=1; h=sha256:pAGwurhUbIuNYJthGQgdcwSaYtBy+1ONnvy434RW
	yD0=:0gIrnBl1F4kkC5xqp8kO6Mg4EUfAPNcXNAennmZXLaY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422875; x=1797027675; bh=
	iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=; b=Jc6OE8SIHmBvQA2QB4osW5ySCY+
	tN1X9NnTk2vyeD/2vWWXXuSyPtWjXGwIeZP+bnkfGk2TkgP+AiZZ94TpLworw5BbbCuDl9enE5i
	B7SxX41mggZNBC1p5YLOLPOttjla78em/oucLH8s6gBC2U8oxq4CN9oqGBmj5Wjb3SzvKPNqGUQ
	MObrHm4tt1GyBKdgJEyHobNMj1I2NUu7MyZm5RHLkG2dnc4RWkeaGoRhZX4BNxeMr9yGNedqr0C
	UJugYsXkBhk7/GWXdQ/Cen9IgEZBO3ZIuCA817+3Ed5XoCbN7tE3OOkgkXAjFTf4QK9mHF5fv8c
	IsQIi1Tw/IDAK9A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422875; x=1797027675; bh=
	iqWr/FY60NksKCDHc6ec1xok3dbJqiOa2IXKeSetqmY=; b=ZhU3HLpM506I0vDTYXl+aykS2fp
	2G3JvxkFZ0QpYOlOLX95pr3RiHAn2omRHzDN7N4F3iQKHBYUYK/CQXLfSTHzHowcOOjrXznNM4a
	yUmYzZNY6q7gvGVYCbjyu2u+JBSoRs+AFOP+8fCtSD7dcKKe+YQD925GYy4fXYAfJSV570ohqvI
	RuDuSdT9m72KMnuZjEUaKrP5W+oijrc7g0zQKK51abdLrwpkxGkctH4YGfPboSz3xMG99Rb/CJo
	gvu9z49L+UjJ8I6gTDGEUHNyBrmuniMm8SkQGRV6aYgDl0eQq6hVVP0PFQswmDeGqmhlS1Zm34A
	zU/ibxmfsCh2CSg==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
Date: Fri, 04 Dec 2026 22:21:10 +0000
Subject: [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes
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
Changes in v2:
- Accept only 512-byte nodes, as Inside Macintosh and TN1150 define
  them for HFS (thanks, Slava), instead of making the write helpers
  walk the pages of larger nodes.  This replaces v1 patches 1 and 2.
- Drop the KUnit patch: its cases were for nodes larger than a page.
- Link to v1: https://lore.kernel.org/linux-fsdevel/MNEd8Lar2cPfPtaOkVL2Pis=
pJ3ysmgFipjnu@talkjune.com/

Tested with an x86_64 KASAN build with CONFIG_DEBUG_VM under QEMU on
hfs/for-next: volumes whose catalog tree has 256-byte, 8 KiB or 32 KiB
nodes are now refused at mount ("hfs: invalid node size ..."), and a
volume made with hformat (512-byte nodes) mounts, and mkdir and rmdir
work on it as before.  The patch also applies to mainline.

 fs/hfs/btree.c             | 5 +++--
 include/linux/hfs_common.h | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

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
index eb119a1c5..7260bda49 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -532,6 +532,7 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_BTREE_NODE_SIZE			512	/* The only HFS node size */
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20

base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
--=20
2.53.0


