Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362712;
	b=N+IPs8qcEZDj4tLAca1eZJaL25PsN6/yFyUx8NDvMbmKEMnWihYJAnoh/dAxVusftHeS
	 IuMAm8kUgO3CYs6wNfQvd+e9aKlSA36zA67joB6m3Fxd1vxi4625ivAB/UjZ4YWW09RBe
	 dRcwtKbvQRHxjL82qCJpJNhMB8Oe+NHJOMlZVSEXESuROs0cN9jHfiJnedg2FL4jqOyuZ
	 u9ABQzcste4uYWCzr1P448UJxYiNMjhmL/5bIyzxlJJL5V00jjpjexsxkvq2wVD7YqOl/
	 UbUS3j06CLbL5qN8kWtM6kcRRGc/ZUFGj1WeNaI0HHUKL3WzzhgCUr9gcOrfPWpXwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362712;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RTNb3+JIY+3fpUJEcVek51UY6oBZbhckRNUp2197eJM=;
	b=p1LmyfT60qn2+Xd4iecam1T5n8Ql6+b+IiJsaHZnzHaqMcQzcY4THILJ/Of93ssGvHQ+
	 NiM/Nq+q9UuK3A1dO9PFMxuiovkjxlMB0HfFqKgeOTdbQP7yRxutjfKltRCpsTfelLuL8
	 wtJzXIUjnoo/lZaj/eCnTVgA2e/fAEZwYFMJe+B7hehFWXaI9/x/CvkhxjiLLYRvjUANV
	 tOUAXKcm3ckrUGsnUSjK126WtO5PgXol1HiBjQt1H2kK5LmA1FM2DAcqlZhP3EvBqpBWR
	 Oe2/SO6XZ6WvvvEVXu1/H4/XCFa1+3Gmin6Jzok3iiY6dFbWClUjALRdgCu+KzJRm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=auv1ojfi;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="bw/p+2/F";
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A3B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=auv1ojfi;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bw/p+2/F
DKIM2-Signature: i=1; m=1; t=1796362712; d=talkjune.com; mf=PGIxYXVqeDQ2
	dXZoeXdtZ3JyMjJlcm03ajNuZHNkM2hpY3V4eXhobmM2NXZ1enBzdnB4Y2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:RD3jh5e8aKVTWfqfQ9qnVuV0CVGDPj5WlleQjOGw4M/nB/A65rcE
	6qsGCS6EccYu90p9L4wpWggbAVAnRWqhqxM0XbYND1uO+HCEQWtWiFifSUNWeUIopwJJ6a4J
	2PDzTjZ+kHU13yyM00mnmd3DbhFAKfn6FzLys8Mqh5RzAG4bxVwWkm8b27plxEXiWFCYTsfn
	1VZ1WbnbJOBdrjuwFPlbPNUlrVJ6+LTbWQA5NuXjMKqd6qP6I30Bo3H4BY77zooLqaSw34/G
	Nl99NPktMVaXNORFhCstmMQvhzQI74btXdTxIpejqYb1Ph86wuM2U/P6aHEZDC4np56GZxtT
	7Q==;
Message-Instance: m=1; h=sha256:5Fy2PBVCU5SvkUO502xd3507wJZ6EJNc7IT57Hz0
	nKg=:370/qK/sFIPOyqhQ1O7MXLSEKzpXUZM30FSvLFu+hRA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362712; x=1796967512; bh=
	RTNb3+JIY+3fpUJEcVek51UY6oBZbhckRNUp2197eJM=; b=auv1ojfiMHv7tyQGBwfRF/L42Lm
	A2uzlDHjhRiTCRpoqHb/LBlQkmdyt5ZNMhomOkigE/6LiPo2NmE8e9zncOm5t0R5i5AemyMKxvH
	akGhEmRPyMhQJ9IC9j70d0oRcnvpDisaqECcTr1jyTQjTYe7LWJ5ZiFcl5QpvzI0GZTlikLrzcf
	w40+nTnOO3DsioCsVi2GrGSWAgG2bs3iE8u6RPKTXyNCnXWC//Xf9355qVxYg647nPNBI7ppTzO
	R7IANMcRzV0HuoGCMBKH+cztI8eDORdhUZkan8aiIfwgU+y6OX5cFnD0zVVIhtN0OzMFa4NGZii
	N5INVSAsM6Wd1sw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362712; x=1796967512; bh=
	RTNb3+JIY+3fpUJEcVek51UY6oBZbhckRNUp2197eJM=; b=bw/p+2/F8Krsb6aGfZYJgXh9jKE
	gg5C9e0Ju5UywzRE+zTYETUH0nbwkgqngRH8Hi3EzO2CBEGawn4fRxzjZP7V9fW4PEkV3p5VRsa
	Kgv0rFNpxhvYL+kT/LMikz3lhwCZHTNHDEX8oM45So0OqUuOdE14UGUmerI6W2PFihPBddWg7Mx
	xLW9r4cqr05rS3CEH0POlLY/dwQMbjsohyVG0HuW+2op7z7gHk5jvmFW/zpzcDnkzGRguA/iwbX
	xy46AhkLjbpGGDD+6JA/wY1I1qyXSsaePEv4DnuiV7mch/Ju1UnGPfsa8LXg/H1fqwFoqoQohL+
	8g6En1wGCwplUUg==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <Bo5V5Bzv4Gyq0jyVRt3zbUkpYfDJRjJDRBcn@talkjune.com>
Date: Fri, 04 Dec 2026 05:38:29 +0000
Subject: [PATCH 1/3] hfs: fix b-tree node writes past the first page
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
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

hfs_btree_open() accepts any power-of-two node size from the b-tree
header, so a catalog or extents tree can have 8, 16 or 32 KiB nodes,
which span several pages on 4 KiB page systems.  hfs_bnode_find() and
hfs_bnode_read() handle such nodes: commit 54a5ead6f5e2 ("hfs: fix high
memory mapping in hfs_bnode_read") made the read side walk
node->page[].  hfs_bnode_write(), hfs_bnode_clear(), hfs_bnode_copy()
and hfs_bnode_move() still use only node->page[0], with offsets and
lengths that are bounded by the node size, not by the page size.  Every
change to such a tree then writes up to 28 KiB past the end of that
page, into whatever memory follows it.  For example, hfs_brec_insert()
updates the record offset table at the end of the node, and
hfs_bnode_put() clears the whole node when a node is deleted.  The
node's other pages are never updated, so the tree on disk is left
inconsistent too.

With CONFIG_DEBUG_VM, mkdir on a volume whose catalog tree has 8 KiB
nodes trips the check in memcpy_to_page():

  kernel BUG at include/linux/highmem.h:552!
  RIP: 0010:hfs_bnode_write+0x4c5/0x560
  Call Trace:
   hfs_bnode_write_u16+0x6d/0xa0
   hfs_brec_insert+0x3c4/0xb60
   hfs_cat_create+0x3bd/0xb00
   hfs_mkdir+0x59/0xc0
   vfs_mkdir+0x2b4/0x710

Without CONFIG_DEBUG_VM the pages after node->page[0] are silently
overwritten or zeroed.

Walk the node's pages in all four helpers, as hfs_bnode_read() and the
hfsplus helpers do.  hfs_bnode_move() copies backwards when the
destination is above the source, because the ranges may overlap across
pages.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/hfs/bnode.c | 124 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 106 insertions(+), 18 deletions(-)

diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
index ec1b0189a4..d12be972ce 100644
--- a/fs/hfs/bnode.c
+++ b/fs/hfs/bnode.c
@@ -95,6 +95,9 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key=
, u32 off)
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len)
 {
 	struct page *page;
+	u32 pagenum;
+	u32 bytes_written;
+	u32 bytes_to_write;
=20
 	if (!is_bnode_offset_valid(node, off))
 		return;
@@ -111,10 +114,22 @@ void hfs_bnode_write(struct hfs_bnode *node, void *bu=
f, u32 off, u32 len)
 	len =3D check_and_correct_requested_length(node, off, len);
=20
 	off +=3D node->page_offset;
-	page =3D node->page[0];
+	pagenum =3D off >> PAGE_SHIFT;
+	off &=3D ~PAGE_MASK; /* compute page offset for the first page */
+
+	for (bytes_written =3D 0; bytes_written < len;
+	     bytes_written +=3D bytes_to_write) {
+		if (pagenum >=3D node->tree->pages_per_bnode)
+			break;
+		page =3D node->page[pagenum];
+		bytes_to_write =3D min_t(u32, len - bytes_written, PAGE_SIZE - off);
+
+		memcpy_to_page(page, off, buf + bytes_written, bytes_to_write);
+		set_page_dirty(page);
=20
-	memcpy_to_page(page, off, buf, len);
-	set_page_dirty(page);
+		pagenum++;
+		off =3D 0; /* page offset only applies to the first page */
+	}
 }
=20
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)
@@ -133,6 +148,9 @@ void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off=
, u8 data)
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len)
 {
 	struct page *page;
+	u32 pagenum;
+	u32 bytes_cleared;
+	u32 bytes_to_clear;
=20
 	if (!is_bnode_offset_valid(node, off))
 		return;
@@ -149,16 +167,65 @@ void hfs_bnode_clear(struct hfs_bnode *node, u32 off,=
 u32 len)
 	len =3D check_and_correct_requested_length(node, off, len);
=20
 	off +=3D node->page_offset;
-	page =3D node->page[0];
+	pagenum =3D off >> PAGE_SHIFT;
+	off &=3D ~PAGE_MASK; /* compute page offset for the first page */
+
+	for (bytes_cleared =3D 0; bytes_cleared < len;
+	     bytes_cleared +=3D bytes_to_clear) {
+		if (pagenum >=3D node->tree->pages_per_bnode)
+			break;
+		page =3D node->page[pagenum];
+		bytes_to_clear =3D min_t(u32, len - bytes_cleared, PAGE_SIZE - off);
+
+		memzero_page(page, off, bytes_to_clear);
+		set_page_dirty(page);
+
+		pagenum++;
+		off =3D 0; /* page offset only applies to the first page */
+	}
+}
=20
-	memzero_page(page, off, len);
-	set_page_dirty(page);
+/* Number of bytes from @off to the end of the page that contains @off */
+static inline u32 hfs_bnode_page_tail(u32 off)
+{
+	return PAGE_SIZE - (off & ~PAGE_MASK);
+}
+
+/* Number of bytes before @end in the page that contains byte @end - 1 */
+static inline u32 hfs_bnode_page_head(u32 end)
+{
+	return ((end - 1) & ~PAGE_MASK) + 1;
+}
+
+/*
+ * Copy @len bytes from offset @src of @src_node to offset @dst of @dst_no=
de.
+ * The offsets include the nodes' page_offset, and neither range may cross
+ * a page boundary.
+ */
+static void hfs_bnode_copy_chunk(struct hfs_bnode *dst_node, u32 dst,
+				 struct hfs_bnode *src_node, u32 src, u32 len)
+{
+	struct page *src_page =3D src_node->page[src >> PAGE_SHIFT];
+	struct page *dst_page =3D dst_node->page[dst >> PAGE_SHIFT];
+	void *ptr;
+
+	src &=3D ~PAGE_MASK;
+	dst &=3D ~PAGE_MASK;
+
+	if (src_page =3D=3D dst_page) {
+		ptr =3D kmap_local_page(dst_page);
+		memmove(ptr + dst, ptr + src, len);
+		kunmap_local(ptr);
+	} else {
+		memcpy_page(dst_page, dst, src_page, src, len);
+	}
+	set_page_dirty(dst_page);
 }
=20
 void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
 		    struct hfs_bnode *src_node, u32 src, u32 len)
 {
-	struct page *src_page, *dst_page;
+	u32 chunk;
=20
 	hfs_dbg("dst %u, src %u, len %u\n", dst, src, len);
 	if (!len)
@@ -169,17 +236,20 @@ void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 d=
st,
=20
 	src +=3D src_node->page_offset;
 	dst +=3D dst_node->page_offset;
-	src_page =3D src_node->page[0];
-	dst_page =3D dst_node->page[0];
=20
-	memcpy_page(dst_page, dst, src_page, src, len);
-	set_page_dirty(dst_page);
+	while (len) {
+		chunk =3D min3(len, hfs_bnode_page_tail(src),
+			     hfs_bnode_page_tail(dst));
+		hfs_bnode_copy_chunk(dst_node, dst, src_node, src, chunk);
+		src +=3D chunk;
+		dst +=3D chunk;
+		len -=3D chunk;
+	}
 }
=20
 void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u32 src, u32 len)
 {
-	struct page *page;
-	void *ptr;
+	u32 chunk;
=20
 	hfs_dbg("dst %u, src %u, len %u\n", dst, src, len);
 	if (!len)
@@ -190,11 +260,29 @@ void hfs_bnode_move(struct hfs_bnode *node, u32 dst, =
u32 src, u32 len)
=20
 	src +=3D node->page_offset;
 	dst +=3D node->page_offset;
-	page =3D node->page[0];
-	ptr =3D kmap_local_page(page);
-	memmove(ptr + dst, ptr + src, len);
-	kunmap_local(ptr);
-	set_page_dirty(page);
+
+	if (dst > src) {
+		/* The ranges may overlap: move the end first */
+		src +=3D len;
+		dst +=3D len;
+		while (len) {
+			chunk =3D min3(len, hfs_bnode_page_head(src),
+				     hfs_bnode_page_head(dst));
+			src -=3D chunk;
+			dst -=3D chunk;
+			len -=3D chunk;
+			hfs_bnode_copy_chunk(node, dst, node, src, chunk);
+		}
+	} else {
+		while (len) {
+			chunk =3D min3(len, hfs_bnode_page_tail(src),
+				     hfs_bnode_page_tail(dst));
+			hfs_bnode_copy_chunk(node, dst, node, src, chunk);
+			src +=3D chunk;
+			dst +=3D chunk;
+			len -=3D chunk;
+		}
+	}
 }
=20
 void hfs_bnode_dump(struct hfs_bnode *node)
--=20
2.53.0


