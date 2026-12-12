Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072106;
	b=zEZDT/596EpnjZGUgEcbu6OGA/TIZAgITVA+YqXR277+n8lkIVuA9cBpl48g+QhqBmlN
	 To1mnXUBR+eNXX7KkLYrGyjZnnBRFlJKGPYPvDHR7XSpMHg4Ann1Sn3ERnXvwFv2KKqJc
	 Q4o/2aELzpPehzEfKM+joZgc7En4fbcgXlpf+Mo8InVTf6iHWzayGRdiCV3B97LCafUUs
	 3+s0RHXWvMG1Tn+1uthkATx6b26WrHo/Gv7Mb3z9/sjSA4p+eT0XXI8Aj7xQMrIgmP+vu
	 PCqtgrSjx/Xv85Q4cQdkWG+AyBFE5s3L5RgH2TPqgokwQrht6dUwQUTzXJj6MYqXXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
	b=ReXzFMkkcpZL3ArozgLWMtaNoEAmAKbUEuuC3j89MUOmhDqc1LDuKYa0dupDWooGvlSX
	 ura+swAzLhF9EmfFd0zSXSK80NIZ0up5S9DjeM0+gfb2sK3l1AooaDiYmIonhuRR0ArY4
	 vSlTuW+8C+SasKvTz3zBB1ElbGhYI6XNOpyW/E1+uBpw0jvv3Fezdx9l+RqK5Wklow4I5
	 jh5kVt+TdM7VHys+wq78ZdY591E3WYs3cPuw+iGRM1K2nMgDCPjMCElTxINxvo3Up8wH6
	 65NcpveeFiqnMZE1UmcG4fiFBFjShlQEyLxeha3JdjbmosmaRSiGiSJDMpz1MmJ3YGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1W4rdn9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD799606A682
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD799606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1W4rdn9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so1850985e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072104; x=1797676904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
        b=I1W4rdn9y7IW1Joyv0R0+JhCEKdcztZYzw+aimzUN7mfZIcbOhLKMmsomCMfiigQNr
         SVtWtHr1IRM1j9t/RTxVs0s7mGfTuKqdmSZ7lf4cHPIff+db+1Bepl23Wxz2I/a96K4w
         DuNxPu/bHeW5Vpp8jvnSX+ShFwTvyKdYuukaDBFx4f04UXyRqnU30x0ZpJswkwmMl7oh
         qRL6VAtkkjjmFtkU+YmeQiFGelQ5xKRZudVTYU5QS4nzAyrExE4I4UQjzUraY/HIkHUg
         1xZLaP6izNms46o03TU4R+vV8UP6pyk27Nlfu172JhDu3wfHhChNf/AAdn+NC03ZACcS
         XyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072104; x=1797676904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
        b=Up6rUrl219Hp/2Hj7uHc5JAG5Mt9CXVIwbaA9/pMjfB9Y+09XyyQM6mVIFr+ncIxP0
         skopQxcWV8LnWG/g2AtznHdeWmKgztvx4m52caaHjj/NFITNM9R1BZzd0G+gdUdifuav
         ULghtrd0dEcINzis2hDegDr4CQCQ8x5QPBw1DySlr+M4rrXCfX3JME/1RqqI6A6a0Xm+
         E/u/3WzDnqf6ShrAxTueUgIPOI01N2pyO6L4BdpPm43DY9Fm8ai0gHvLfD3Lgzmnak/F
         8gmjqQVd0ZaBwLBXBpmy59cx9OuoseP7jFWtyAkxBc9K3m1oBBrLm5B/BrTue7wEWx/5
         j7tg==
X-Forwarded-Encrypted: i=1; AL+hErE7L2pWkdbhXdIX6DOSxRotPOPRBsXQTiojqayrZMPfxxW6sRBgMsTC1ypzNkkp6SlqSPkihAAG4Fnjj8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X3is3/a9k5hVGZ+C/Pn6jjeGoMY237DqMDqUg4YkzUJ5CvF7Y
	e0ZHafcHZK3HauYn1ZGVC5Afob/FVrXFp4Ss3Mnka73y1C+cS94YGq+1
X-Gm-Gg: AZFdTZes+VetrRxEB43xzP4w35x8QV4nuE7WZaFysol7px1MRic6LxLcA4f1D1WiTNz
	CcdqJIRD1ROV7u2hKwav9pNFTVYTyUNeKPkamOnP0W63nMaxaNPqRvpQGUZRQh62X1JECRM9lHL
	z4eFG7cA8ss7VaysDH/AHswcxJkStPR2ZdTM3488pBG8KfnMGCkym3wctcCLmFEBxQF5CIGVcZY
	bfRKDJtUZbRFkzBrFqvLZeVzVqiulffp5uBGeu0lV7zPI+cO8e4H8tjzPS/LEkAW14sz2tkU09h
	rOBSXGUIny1ePQlWTjC3NYNX5YSj+hNvKZrZNdNJZRxqbdDgPmAqIwftV9GB8MYtyx86aNTIuaW
	+NO5Y1R8tExMaVC5bIEmXyGOComDk2baXuKOgj9aBSQwnqoAJd9LRn2l6Ypl0d+OlHiN/7Jh9/P
	0ZWmRKK9uQ0mQopMp8ObhE8/LeC6AeBUn/I8gMPFSgtfmkatfemwR8RIOhP6B3+HN+gqjlrh7A8
	ZrgSz2XPFWpGKro0ZJNqQyOnrHnpCzolEtbfu4yyjE2ZepxlQEhD9fj8SyIiHWlfrNiLpV0bzwi
	TWFCWYMh90hxV5VHTvtYzCsyTP1y4uRcKB/hK1uhlf13lwwvLvS1b5sCs2o0INecN7u+ZDtBjCr
	5gpOzYLW+mSFIex3Fv4uR+3B/liZjJRTBsHBnbugdNd/sm3XmU4Q2CfPjO/2hZ6h+1pWnyHj8pI
	cOdqoMRhBo
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc34d1a350mr29344095e9.8.1797072104256;
        Sat, 12 Dec 2026 02:41:44 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm104968655e9.7.2026.12.12.02.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:43 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 1/4] hfsplus: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:34 +0300
Message-ID: <20261212104137.78568-2-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212104137.78568-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
 <20261212104137.78568-1-ozgunkultekin@gmail.com>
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

hfs_bnode_read_key() reads the key length of leaf records (and of all
records of variable-key and attributes trees) from disk and only checks
it against sizeof(hfsplus_btree_key), 518 bytes. The destination is
always one of the two key buffers hfs_find_init() allocates, each
tree->max_key_len + 2 bytes long: max_key_len in the b-tree header
record does not count the __be16 key_len field, as hfs_btree_open()
checks (HFSPLUS_EXT_KEYLEN - sizeof(u16) and so on). For the extents
tree max_key_len is fixed at 10, so the whole allocation is 24 bytes and
a crafted leaf key writes up to 516 bytes from the image into
kmalloc-32. The error path clears 518 bytes of the same buffer.

hfs_brec_insert() reaches this with a key that was never validated:
when the tree root is 0 it reads the key of record 0 of the leaf it
inserts into, and after a split it reads the first key of the new node.
A read-write mount that extends the catalog, or an append to a file
whose extents spill into the extents tree, is enough.

Do not let hfs_bnode_read_key() assume the size of the buffer. Store
the capacity of each key buffer in struct hfs_find_data as key_capacity
in hfs_find_init(), allocate the two buffers from it, and pass it to
every hfs_bnode_read_key() call. Keys longer than the buffer are
rejected as before, and the error path clears only the buffer.

The allocation size does not change: max_key_len * 2 + 4 is now
key_capacity * 2, where key_capacity is max_key_len plus the size of the
key_len field. key_capacity goes after bnode, where it pairs with
record, so struct hfs_find_data stays 56 bytes on 64-bit.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: bb5e07cb9277 ("hfs/hfsplus: fix slab-out-of-bounds in hfs_bnode_read_key")
Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_F85118A9AFDF9B230D4E8FA672510A3E2F08@qq.com/
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfsplus/bfind.c      | 11 +++++++++--
 fs/hfsplus/bnode.c      |  7 ++++---
 fs/hfsplus/brec.c       | 12 ++++++++----
 fs/hfsplus/hfsplus_fs.h | 11 +++++++----
 4 files changed, 28 insertions(+), 13 deletions(-)

diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
index ca9813f58a..657f22df1a 100644
--- a/fs/hfsplus/bfind.c
+++ b/fs/hfsplus/bfind.c
@@ -14,16 +14,23 @@
 
 int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
 {
+	const size_t key_len_size = sizeof_field(hfsplus_btree_key, key_len);
 	void *ptr;
 
 	fd->tree = tree;
 	fd->bnode = NULL;
 	hfs_find_result_init(fd);
-	ptr = kzalloc(tree->max_key_len * 2 + 4, GFP_KERNEL);
+	/*
+	 * max_key_len does not count the key_len field at the start of
+	 * every key, so each key buffer needs max_key_len + key_len_size
+	 * bytes. search_key and key share one allocation of two buffers.
+	 */
+	fd->key_capacity = tree->max_key_len + key_len_size;
+	ptr = kzalloc(fd->key_capacity * 2, GFP_KERNEL);
 	if (!ptr)
 		return -ENOMEM;
 	fd->search_key = ptr;
-	fd->key = ptr + tree->max_key_len + 2;
+	fd->key = ptr + fd->key_capacity;
 	hfs_dbg("cnid %d, caller %ps\n",
 		tree->cnid, __builtin_return_address(0));
 	mutex_lock_nested(&tree->tree_lock,
diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index 3a1a1fa6f2..144348bdbf 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,7 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			u32 key_capacity)
 {
 	struct hfs_btree *tree;
 	u32 key_len;
@@ -84,8 +85,8 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
 	else
 		key_len = tree->max_key_len + 2;
 
-	if (key_len > sizeof(hfsplus_btree_key) || key_len < 1) {
-		memset(key, 0, sizeof(hfsplus_btree_key));
+	if (key_len > key_capacity || key_len < 1) {
+		memset(key, 0, key_capacity);
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
 		return;
 	}
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index f416e562d4..c9fb6873ac 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -148,7 +148,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size);
+		hfs_bnode_read_key(node, fd->search_key, data_off + size,
+				   fd->key_capacity);
 		hfs_brec_update_parent(fd);
 	}
 
@@ -166,7 +167,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -464,7 +466,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
@@ -476,7 +479,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key, 14);
+			hfs_bnode_read_key(node, fd->search_key, 14,
+					   fd->key_capacity);
 		}
 		new_node = NULL;
 	}
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index dd8f717943..3d33f2df0b 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -286,13 +286,15 @@ static inline void hfsplus_mark_inode_dirty(struct inode *inode,
 }
 
 struct hfs_find_data {
-	/* filled by caller */
+	/* set by hfs_find_init() */
 	hfsplus_btree_key *search_key;
 	hfsplus_btree_key *key;
-	/* filled by find */
 	struct hfs_btree *tree;
+	/* filled by find */
 	struct hfs_bnode *bnode;
-	/* filled by findrec */
+	/* set by hfs_find_init(): size of each of search_key and key */
+	u32 key_capacity;
+	/* filled by findrec, reset by hfs_find_result_init() */
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
@@ -403,7 +405,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off);
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
-- 
2.39.5

