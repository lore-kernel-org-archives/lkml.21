Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683657;
	b=XLUCm1fJ7Fhj52ZQP+xKJqNrsbhppzaSRzd5aTqASbNqzl7VIFsz3njsgXM9T35k85eC
	 LU1XUOu50prM19ii1ROb1J+rJEFer7+muAC6hHdpNSuwXa45/wbI+Dks1FXEo7K+JEX/z
	 dxb75N/rNccqNyKgtU4FG6ks1t0yrky3wy+0Wq0iXmI4l+vB8Y/tQPBlbqL68M4sXMRpD
	 djrfziFoI1v7GdzCsldaPrawIxHjsRCjH28e/zZEsemLe7ZYeJ1tBYpQJeWtMxo076TyA
	 lEGhqiVIo19SmJjQMQZU1CXwR8Ma3Ii0zgAckII5jHECkJcu5f3/kGJhJn1RKcRoVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683657;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=omheIKL+5m5rhrO91qUnVy2VzeJMY+vC7rMMtH2Epo4=;
	b=Kokbt27Se1GhgOiwNha/eRzcVox3/8pniCb7iVbWtY/1SMmQ1KsJGi8l74zdUXMVOr0O
	 keQBIYphS5LsC3RkwbWg471kAg7U5QKMXj9Veo+5E+V9GesY5r1fSJcIok4LXgXsF9Jwb
	 /IqJKqzSrjll57NTV9GaFXPYw6ll7ZazTQ8jR0zcOn2Ed6KSGd3I9Pscf9QW3bNxHWhpH
	 9zn12IzyV/lWzZuYGT+UK6jVG0TOp5wncuGBobpU0T9z2GCioYA59Tn4/DqGYsxgueah0
	 2RFlX9JLWv/iKLgXtRjR8Gdka6jAyRvKkr81Mgqy9bpoff34qg68qVwSaIVIr+wOH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Z1ZuOXdu;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VJZHR3Bz;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B1C606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Z1ZuOXdu;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VJZHR3Bz
DKIM2-Signature: i=1; m=1; t=1796683656; d=talkjune.com; mf=PGIxYXVqMnE0
	dm9lNm5ydHgyNXd5MnlsbDdwY2NqM3FpanZrcmdodHB5MncybzNxbmpxN2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:T2Qsoqkp7Z1HRDaogCAqAjLxIgerfeK/5H+BvxZYfAmKzumJtmXo
	uYqbQHYFn42+gMvEgDsbG7wcvQWol07b9cVL6SqHi95qyqJdL0aN+04GBnuSbZYBFZVgMOui
	MXfSwk4iyiiq8pdB9J0dRHIEY3rbg54582vGjWBWJmC2IhwcOcceVlrkO1NFeFyIX0ZKSfhW
	cw1RkWOXSBLhz9M9+LpNtrpMFioSstVvp4+B8AcN4ZygjUPW9EyzgTU/AxE2cyRSxEQF9g75
	1vwCRHNCihYS95Mlh0gj/BZ6ulZ/OlENjnzDR/vg3dnF88ikEi4Z32bYGD8MWmGF2xWZ82d7
	fw==;
Message-Instance: m=1; h=sha256:uYTg02J5Oqv0sldt7V9xMpCWv4ut7SZn6rfRbV6H
	iyQ=:1lLJx4ED/PAOJKepFb5xYxXQGjConLQwfsTtKb6P6ak=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683656; x=1797288456; bh=
	omheIKL+5m5rhrO91qUnVy2VzeJMY+vC7rMMtH2Epo4=; b=Z1ZuOXdutcECbfUfwTdBpSmWbUl
	IoLWrqSZmbFRBKbR/ZV4Bf7X3P62kpRoeyMFHcncY/xtmxoF/psWzuiElVEDPCFGDJX4WHxdyuI
	aAAtZ4qr6NhoR8fb5xoQeQGgyzaluh+uCHo618RUSX4tEl+FRfthLwbKz2iX+DHNNeioQRnkaJu
	6kGyNY6qrwUmfUTbyiR6lUE+GwqqEsl71/Arg/OCF4CdWZaa0BBAyGa7K0aULjmh+yLpnM5D4zB
	BYE3R4K8+8AQji4o8qD1jlSc0dw70djS6HMGeuUDWJ0MtAANK6d1q48ZpqVaHiFyzxDuIseh5TX
	bP9qeh+wERQQz8Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683656; x=1797288456; bh=
	omheIKL+5m5rhrO91qUnVy2VzeJMY+vC7rMMtH2Epo4=; b=VJZHR3Bzb/GoCK6IVOUYLWti+rn
	IHGoMGEl7nLx9KW6KISBfTVbJUlDM8vaVm0uZkLUhArlr6FTeXReNBEqaEaLy9eVn/QfZQpp4lg
	x3E6Unzj08MUMoOAHUN8XSVQ4H68HzfNYOwSIYg/pFroHTGPyvFmlUtQ+uUpbFqIGWNsninCS8k
	IKySKGJEx1olISxuxJW0olP7G8aNZ07iJ7myo+wcyoVVi3Fam3mjw9f4g203qVFX9Vo7KaBiAh4
	mVO6A2yjdJmVbC5UARuXKu6DbYydM3uj2LUOPA3KNTriICYaDbQBDijkLnHYyuKD3JWp3vcQF6i
	AW2KxkqHRd0WsAA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <SQ0YV5B1ImbWEu7em5UuJu8XqNUvyvEANxTD@talkjune.com>
Date: Mon, 07 Dec 2026 22:47:33 +0000
Subject: [PATCH v2] hfs: add KUnit tests for 512-byte b-tree node operations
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

Add a KUnit suite for hfs_bnode_write(), hfs_bnode_clear(),
hfs_bnode_copy() and hfs_bnode_move() (along with the u8/u16 and read
helpers) on standard 512-byte HFS b-tree nodes.

Because multiple 512-byte HFS nodes share a single page at different
page_offset values, each test places its node at a non-zero page_offset
and fills the rest of the page with a guard byte, checking after each
operation that both the node contents match expectations and the
surrounding regions of the page are untouched.  The suite covers normal
ranges, overlapping and disjoint moves, copies between nodes on separate
pages and on the same page, length clamping at node_size, out-of-range
offsets and zero-length requests.

Export the helpers with EXPORT_SYMBOL_IF_KUNIT(), as the existing HFS
tests do for string.c and inode.c.

Found and written with an LLM coding assistant.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Rename fs/hfs/bnode_test.c to fs/hfs/hfs_bnode_test.c (and update
  fs/hfs/Makefile) to match hfs_time_test.o and avoid module name
  clashes with HFS+ (thanks, Slava).
- Trim the file header comment to a brief file-level description.
- Use HFS_BTREE_NODE_SIZE from <linux/hfs_common.h> instead of a local
  TEST_NODE_SIZE constant.
- Link to v1: https://lore.kernel.org/linux-fsdevel/tRHvNuoAiBLt3aKUarIP1sT=
wJoGpSBPJHRtP@talkjune.com/

Notes:
Depends on [PATCH v3] hfs: reject b-tree node sizes other than 512 bytes
(https://lore.kernel.org/linux-fsdevel/KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS=
@talkjune.com/),
which defines HFS_BTREE_NODE_SIZE in include/linux/hfs_common.h, applied
on top of hfs/for-next (a2c27efbbd43).

Tested with KUnit on UML with CONFIG_KASAN=3Dy (kunit.py run --kunitconfig=
=3Dfs/hfs
--kconfig_add CONFIG_KASAN=3Dy 'hfs*'): all 20 tests pass (hfs_string 3/3,
hfs_time 13/13, hfs_bnode 4/4), W=3D1 clean on fs/hfs/.

 fs/hfs/Makefile         |   2 +-
 fs/hfs/bnode.c          |  10 ++
 fs/hfs/hfs_bnode_test.c | 343 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 354 insertions(+), 1 deletion(-)
 create mode 100644 fs/hfs/hfs_bnode_test.c

diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
index be68c5305..3e57d9f26 100644
--- a/fs/hfs/Makefile
+++ b/fs/hfs/Makefile
@@ -10,4 +10,4 @@ hfs-objs :=3D bitmap.o bfind.o bnode.o brec.o btree.o \
             part_tbl.o string.o super.o sysdep.o trans.o
=20
 # KUnit tests
-obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
+obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o hfs_bnode_=
test.o
diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
index ec1b0189a..1d84e0809 100644
--- a/fs/hfs/bnode.c
+++ b/fs/hfs/bnode.c
@@ -12,6 +12,7 @@
 #include <linux/pagemap.h>
 #include <linux/slab.h>
 #include <linux/swap.h>
+#include <kunit/visibility.h>
=20
 #include "btree.h"
=20
@@ -54,6 +55,7 @@ void hfs_bnode_read(struct hfs_bnode *node, void *buf, u3=
2 off, u32 len)
 		off =3D 0; /* page offset only applies to the first page */
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read);
=20
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
 {
@@ -62,6 +64,7 @@ u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
 	hfs_bnode_read(node, &data, off, 2);
 	return be16_to_cpu(data);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u16);
=20
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 {
@@ -70,6 +73,7 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	hfs_bnode_read(node, &data, off, 1);
 	return data;
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u8);
=20
 void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
 {
@@ -116,6 +120,7 @@ void hfs_bnode_write(struct hfs_bnode *node, void *buf,=
 u32 off, u32 len)
 	memcpy_to_page(page, off, buf, len);
 	set_page_dirty(page);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write);
=20
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)
 {
@@ -123,12 +128,14 @@ void hfs_bnode_write_u16(struct hfs_bnode *node, u32 =
off, u16 data)
 	// optimize later...
 	hfs_bnode_write(node, &v, off, 2);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u16);
=20
 void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off, u8 data)
 {
 	// optimize later...
 	hfs_bnode_write(node, &data, off, 1);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u8);
=20
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len)
 {
@@ -154,6 +161,7 @@ void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u=
32 len)
 	memzero_page(page, off, len);
 	set_page_dirty(page);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_clear);
=20
 void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
 		    struct hfs_bnode *src_node, u32 src, u32 len)
@@ -175,6 +183,7 @@ void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
 	memcpy_page(dst_page, dst, src_page, src, len);
 	set_page_dirty(dst_page);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_copy);
=20
 void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u32 src, u32 len)
 {
@@ -196,6 +205,7 @@ void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u3=
2 src, u32 len)
 	kunmap_local(ptr);
 	set_page_dirty(page);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_move);
=20
 void hfs_bnode_dump(struct hfs_bnode *node)
 {
diff --git a/fs/hfs/hfs_bnode_test.c b/fs/hfs/hfs_bnode_test.c
new file mode 100644
index 000000000..fc02e49a2
--- /dev/null
+++ b/fs/hfs/hfs_bnode_test.c
@@ -0,0 +1,343 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for HFS b-tree node operations
+ */
+
+#include <kunit/test.h>
+#include <linux/gfp.h>
+#include <linux/hfs_common.h>
+#include <linux/highmem.h>
+#include <linux/mm.h>
+#include <linux/overflow.h>
+#include <linux/string.h>
+#include "btree.h"
+
+#define TEST_GUARD_BYTE		0xa5
+
+static void hfs_bnode_test_free_page(void *data)
+{
+	__free_page(data);
+}
+
+static struct hfs_btree *hfs_bnode_test_tree(struct kunit *test)
+{
+	struct hfs_btree *tree;
+
+	tree =3D kunit_kzalloc(test, sizeof(*tree), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, tree);
+	tree->node_size =3D HFS_BTREE_NODE_SIZE;
+	tree->pages_per_bnode =3D 1;
+
+	return tree;
+}
+
+static struct page *hfs_bnode_test_alloc_page(struct kunit *test)
+{
+	struct page *page;
+	void *p;
+
+	page =3D alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test,
+						  hfs_bnode_test_free_page,
+						  page));
+
+	p =3D kmap_local_page(page);
+	memset(p, TEST_GUARD_BYTE, PAGE_SIZE);
+	kunmap_local(p);
+
+	return page;
+}
+
+static struct hfs_bnode *hfs_bnode_test_init_node(struct kunit *test,
+						  struct hfs_btree *tree,
+						  struct page *page,
+						  unsigned int page_offset)
+{
+	struct hfs_bnode *node;
+
+	KUNIT_ASSERT_LE(test, page_offset + HFS_BTREE_NODE_SIZE, PAGE_SIZE);
+
+	node =3D kunit_kzalloc(test, struct_size(node, page, 1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, node);
+	node->tree =3D tree;
+	node->page_offset =3D page_offset;
+	node->page[0] =3D page;
+	memzero_page(page, page_offset, HFS_BTREE_NODE_SIZE);
+
+	return node;
+}
+
+/* Offset of the first byte that differs, or @len */
+static u32 hfs_bnode_test_diff(const u8 *a, const u8 *b, u32 len)
+{
+	u32 i;
+
+	for (i =3D 0; i < len; i++)
+		if (a[i] !=3D b[i])
+			break;
+
+	return i;
+}
+
+static void hfs_bnode_test_check_guard(struct kunit *test, struct page *pa=
ge,
+				       unsigned int start, unsigned int len)
+{
+	const u8 *p, *bad;
+
+	if (!len)
+		return;
+
+	p =3D kmap_local_page(page);
+	bad =3D memchr_inv(p + start, TEST_GUARD_BYTE, len);
+	KUNIT_EXPECT_NULL_MSG(test, bad,
+			      "guard byte modified at page offset %td",
+			      bad ? bad - p : 0);
+	kunmap_local(p);
+}
+
+static void hfs_bnode_test_check_node(struct kunit *test,
+				      struct hfs_bnode *node,
+				      const u8 *expected)
+{
+	u8 buf[HFS_BTREE_NODE_SIZE];
+	u32 diff;
+
+	memcpy_from_page(buf, node->page[0], node->page_offset,
+			 HFS_BTREE_NODE_SIZE);
+	diff =3D hfs_bnode_test_diff(buf, expected, HFS_BTREE_NODE_SIZE);
+	KUNIT_EXPECT_EQ_MSG(test, diff, HFS_BTREE_NODE_SIZE,
+			    "node contents differ at offset %u", diff);
+}
+
+/* Check node contents and that the rest of the shared page is untouched */
+static void hfs_bnode_test_check(struct kunit *test, struct hfs_bnode *nod=
e,
+				 const u8 *expected)
+{
+	unsigned int end =3D node->page_offset + HFS_BTREE_NODE_SIZE;
+
+	hfs_bnode_test_check_node(test, node, expected);
+	hfs_bnode_test_check_guard(test, node->page[0], 0, node->page_offset);
+	hfs_bnode_test_check_guard(test, node->page[0], end, PAGE_SIZE - end);
+}
+
+static u8 *hfs_bnode_test_pattern(struct kunit *test, u32 size, u8 seed)
+{
+	u8 *buf;
+	u32 i;
+
+	buf =3D kunit_kmalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	for (i =3D 0; i < size; i++)
+		buf[i] =3D seed + i * 7 + (i >> 8);
+
+	return buf;
+}
+
+static void hfs_bnode_write_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct page *page =3D hfs_bnode_test_alloc_page(test);
+	struct hfs_bnode *node;
+	const struct { u32 off, len; } ranges[] =3D {
+		{ 0, sizeof(struct hfs_bnode_desc) },
+		{ 14, 100 },
+		{ 250, 128 },
+		{ HFS_BTREE_NODE_SIZE - 6, 6 },
+	};
+	u8 *expected, *data, *buf;
+	u32 i;
+
+	node =3D hfs_bnode_test_init_node(test, tree, page, HFS_BTREE_NODE_SIZE);
+
+	expected =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE, GFP_KERNEL);
+	buf =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, expected);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	data =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE, 0x11);
+
+	for (i =3D 0; i < ARRAY_SIZE(ranges); i++) {
+		hfs_bnode_write(node, data, ranges[i].off, ranges[i].len);
+		memcpy(expected + ranges[i].off, data, ranges[i].len);
+
+		hfs_bnode_read(node, buf, ranges[i].off, ranges[i].len);
+		KUNIT_EXPECT_MEMEQ_MSG(test, buf, data, ranges[i].len,
+				       "read back at offset %u", ranges[i].off);
+	}
+
+	/* record offset at the end of the node and single-byte helper */
+	hfs_bnode_write_u16(node, HFS_BTREE_NODE_SIZE - 2, 0x1234);
+	expected[HFS_BTREE_NODE_SIZE - 2] =3D 0x12;
+	expected[HFS_BTREE_NODE_SIZE - 1] =3D 0x34;
+	KUNIT_EXPECT_EQ(test, 0x1234,
+			hfs_bnode_read_u16(node, HFS_BTREE_NODE_SIZE - 2));
+
+	hfs_bnode_write_u8(node, 8, 0xab);
+	expected[8] =3D 0xab;
+	KUNIT_EXPECT_EQ(test, 0xab, hfs_bnode_read_u8(node, 8));
+
+	/* write past the end of the node must clamp and leave guard bytes */
+	hfs_bnode_write(node, data, HFS_BTREE_NODE_SIZE - 4, 16);
+	memcpy(expected + HFS_BTREE_NODE_SIZE - 4, data, 4);
+
+	/* out-of-range offset and zero-length writes are no-ops */
+	hfs_bnode_write(node, data, HFS_BTREE_NODE_SIZE, 4);
+	hfs_bnode_write(node, data, 0, 0);
+
+	hfs_bnode_test_check(test, node, expected);
+}
+
+static void hfs_bnode_clear_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct page *page =3D hfs_bnode_test_alloc_page(test);
+	struct hfs_bnode *node;
+	u8 *expected;
+
+	node =3D hfs_bnode_test_init_node(test, tree, page,
+					HFS_BTREE_NODE_SIZE * 2);
+	expected =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE, 0x5a);
+	hfs_bnode_write(node, expected, 0, HFS_BTREE_NODE_SIZE);
+	hfs_bnode_test_check(test, node, expected);
+
+	hfs_bnode_clear(node, 14, 20);
+	memset(expected + 14, 0, 20);
+	hfs_bnode_test_check(test, node, expected);
+
+	/* clear past the end of the node clamps to node_size */
+	hfs_bnode_clear(node, HFS_BTREE_NODE_SIZE - 8, 32);
+	memset(expected + HFS_BTREE_NODE_SIZE - 8, 0, 8);
+	hfs_bnode_test_check(test, node, expected);
+
+	/* out-of-range offset and zero-length clears are no-ops */
+	hfs_bnode_clear(node, HFS_BTREE_NODE_SIZE, 8);
+	hfs_bnode_clear(node, 0, 0);
+	hfs_bnode_test_check(test, node, expected);
+
+	/* what hfs_bnode_put() does for a deleted node */
+	hfs_bnode_clear(node, 0, HFS_BTREE_NODE_SIZE);
+	memset(expected, 0, HFS_BTREE_NODE_SIZE);
+	hfs_bnode_test_check(test, node, expected);
+}
+
+static void hfs_bnode_copy_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct page *src_page =3D hfs_bnode_test_alloc_page(test);
+	struct page *dst_page =3D hfs_bnode_test_alloc_page(test);
+	struct page *shared_page =3D hfs_bnode_test_alloc_page(test);
+	struct hfs_bnode *src, *dst, *shared_a, *shared_b;
+	const struct { u32 dst, src, len; } copies[] =3D {
+		{ 14, 20, 100 },
+		{ HFS_BTREE_NODE_SIZE - 64, 10, 64 },
+		{ 3, 5, HFS_BTREE_NODE_SIZE - 8 },
+		/* clamped to destination end */
+		{ HFS_BTREE_NODE_SIZE - 10, 0, 32 },
+		/* clamped to source end */
+		{ 0, HFS_BTREE_NODE_SIZE - 12, 32 },
+		/* zero-length no-op */
+		{ 0, 0, 0 },
+	};
+	u8 *data, *expected;
+	u32 i, eff_len;
+
+	src =3D hfs_bnode_test_init_node(test, tree, src_page,
+				       HFS_BTREE_NODE_SIZE);
+	dst =3D hfs_bnode_test_init_node(test, tree, dst_page,
+				       HFS_BTREE_NODE_SIZE * 3);
+
+	data =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE, 0x21);
+	hfs_bnode_write(src, data, 0, HFS_BTREE_NODE_SIZE);
+	hfs_bnode_test_check(test, src, data);
+
+	expected =3D kunit_kzalloc(test, HFS_BTREE_NODE_SIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, expected);
+	for (i =3D 0; i < ARRAY_SIZE(copies); i++) {
+		hfs_bnode_copy(dst, copies[i].dst, src, copies[i].src,
+			       copies[i].len);
+		eff_len =3D min(copies[i].len,
+			      HFS_BTREE_NODE_SIZE - copies[i].src);
+		eff_len =3D min(eff_len, HFS_BTREE_NODE_SIZE - copies[i].dst);
+		if (eff_len)
+			memcpy(expected + copies[i].dst,
+			       data + copies[i].src, eff_len);
+		hfs_bnode_test_check(test, dst, expected);
+	}
+	hfs_bnode_test_check(test, src, data);
+
+	/* copy between two 512-byte nodes sharing the same page */
+	shared_a =3D hfs_bnode_test_init_node(test, tree, shared_page,
+					    HFS_BTREE_NODE_SIZE);
+	shared_b =3D hfs_bnode_test_init_node(test, tree, shared_page,
+					    HFS_BTREE_NODE_SIZE * 3);
+	hfs_bnode_write(shared_a, data, 0, HFS_BTREE_NODE_SIZE);
+	hfs_bnode_copy(shared_b, 0, shared_a, 0, HFS_BTREE_NODE_SIZE);
+
+	hfs_bnode_test_check_node(test, shared_a, data);
+	hfs_bnode_test_check_node(test, shared_b, data);
+	hfs_bnode_test_check_guard(test, shared_page, 0, HFS_BTREE_NODE_SIZE);
+	hfs_bnode_test_check_guard(test, shared_page, HFS_BTREE_NODE_SIZE * 2,
+				   HFS_BTREE_NODE_SIZE);
+	hfs_bnode_test_check_guard(test, shared_page, HFS_BTREE_NODE_SIZE * 4,
+				   PAGE_SIZE - HFS_BTREE_NODE_SIZE * 4);
+}
+
+static void hfs_bnode_move_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct page *page =3D hfs_bnode_test_alloc_page(test);
+	struct hfs_bnode *node;
+	const struct { u32 dst, src, len; } moves[] =3D {
+		/* overlapping, towards the end (hfs_brec_insert()) */
+		{ 102, 100, HFS_BTREE_NODE_SIZE - 200 },
+		{ 260, 250, 120 },
+		/* overlapping, towards the start (hfs_brec_remove()) */
+		{ 100, 102, HFS_BTREE_NODE_SIZE - 200 },
+		{ 250, 260, 120 },
+		/* disjoint */
+		{ 260, 14, 200 },
+		{ 14, 260, 200 },
+		/* small move */
+		{ 16, 14, 2 },
+		/* clamped to node end */
+		{ HFS_BTREE_NODE_SIZE - 10, 0, 32 },
+		/* zero-length no-op */
+		{ 0, 10, 0 },
+	};
+	u8 *expected;
+	u32 i, eff_len;
+
+	node =3D hfs_bnode_test_init_node(test, tree, page, HFS_BTREE_NODE_SIZE);
+	expected =3D hfs_bnode_test_pattern(test, HFS_BTREE_NODE_SIZE, 0x37);
+	hfs_bnode_write(node, expected, 0, HFS_BTREE_NODE_SIZE);
+
+	for (i =3D 0; i < ARRAY_SIZE(moves); i++) {
+		hfs_bnode_move(node, moves[i].dst, moves[i].src, moves[i].len);
+		eff_len =3D min(moves[i].len, HFS_BTREE_NODE_SIZE - moves[i].src);
+		eff_len =3D min(eff_len, HFS_BTREE_NODE_SIZE - moves[i].dst);
+		if (eff_len)
+			memmove(expected + moves[i].dst,
+				expected + moves[i].src, eff_len);
+		hfs_bnode_test_check(test, node, expected);
+	}
+}
+
+static struct kunit_case hfs_bnode_test_cases[] =3D {
+	KUNIT_CASE(hfs_bnode_write_test),
+	KUNIT_CASE(hfs_bnode_clear_test),
+	KUNIT_CASE(hfs_bnode_copy_test),
+	KUNIT_CASE(hfs_bnode_move_test),
+	{}
+};
+
+static struct kunit_suite hfs_bnode_test_suite =3D {
+	.name =3D "hfs_bnode",
+	.test_cases =3D hfs_bnode_test_cases,
+};
+
+kunit_test_suite(hfs_bnode_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for HFS b-tree node operations");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
--=20
2.53.0


