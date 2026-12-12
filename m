Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072109;
	b=HDyuOESMwqY/6coQudsT7M8sGsWYZtc9dAmouqPBRLhWjGlcQAnnwRzCZwFrdCALFLnr
	 n2J4lhNMsrrhwLLnr+UZbNbZ4gK6FErxRepv/1rMH64MV8vhlnAf6ro4A8BEFsFNuU5PX
	 mA0DGFs9a1ebDVGVIXJqrjxAWxlfkbqjsVStMOKkLw4GGSTyLUOKJz8yfbn+aVWYlEMOY
	 kD334CUxTiz/MV2QG+vv9uaKCwDmtvschfskY064gZg/dnT9DQ/8/fSkAHkYtFhjxfnuY
	 EwXfucylm4grwUtgdWlpJw94bsb8duBCOTtgmOkNQaBDwZbhWpActwoDW1hlWXkpUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZlxjG0/fO0CKLMUPFggZLVCWcp4V7Vx7gSU6dov+fHQ=;
	b=1jxBHIsWvfsF2HNCFn6VQLdmsnrdo+2t9uCpfo1b4NiTqdThGaghTVgBhsNeDeYJchEx
	 cZ29RDNeG5xsgGnFw/wjO7fPzc5Xg3zvS4BW0L6jSq2zIvdb0a/4h2qGxPVBDG00UvDbE
	 m90S8QODjA/YXQj6iK7ILR69hpURkKedjvX+bRZss5bN6rMkvzqKXJ+p0iW9h/kIY11Yu
	 iEgCS461fo5NUn3aBhsuV6zhbVGHGXYEcwuYje8AXfs3TleIy0MdDgdUBodnVYwLxMiGx
	 gZnqw+pEIRZTqL7K05zyIQII5PHHkE1t8w8mqTwapW0eAwo0dA+zsagQqVxIbS3brjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVQdGAOl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95255606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95255606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVQdGAOl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so13960315e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072107; x=1797676907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZlxjG0/fO0CKLMUPFggZLVCWcp4V7Vx7gSU6dov+fHQ=;
        b=GVQdGAOlPKIMb+7IQEe6u8AqIWsiVkrlRgNssQMQLuxzaFkI/mW4XTvgGmqN0SNZbG
         hth1NOduRMsOyXItqcw1TVkObVDVQ9qIjPjQoCL61rsWvF97LgKmiMgVZaML9Sy78DDe
         bjokzlBgz56oPNOrb19TXhNRDjy1HJnjXi2qj+cvloviVP43bWjBFxD90bzCQvIP/rDr
         08NuykSAqqUISQ83wcPZEMIYqT4+66WxiXmyeUfz1UUKh/YDnQFZPfaRbcpxM3qHpOfq
         ulruJuMjk4WMLHnrB+sCTQfmdOtbQS686jjPPgrOoDfARPwewlH0cfolT4w6GXRV94q8
         EIOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072107; x=1797676907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZlxjG0/fO0CKLMUPFggZLVCWcp4V7Vx7gSU6dov+fHQ=;
        b=YvFva83LpeNGrjbDjDfrVwR5Lmz4FTRYAEPBRjiiMsjlnNW8otbJR+auawgRptvS6w
         zs1ojSzGst/+wcKo8VBxPXVH0GLmwLC4gPkXhzIPYyPf6wvYT5Si8GShyWmF0ehNmhWj
         oXPk3CDbEpU3M5gB2Cdc2zk/TZt6Lt/93641fs366aAia1DclorsDUVDoe2wmmUqpjVS
         29o68FcbiSjLcINjxWnFuoa1/4EekUlA3I1v5QsBlCJ+ji6XifLVfnzrMV3nFw7ZeReF
         BRK7/gjX6gHMX1DI0+ve9CBY7wrP8kD9ZDexnPchB72vycrQEL8v5/elUTx6US5vbVaK
         s2Mg==
X-Forwarded-Encrypted: i=1; AL+hErHXz6E/8EPbRZGqHBEkPq4XrZT6ryf64RozzkOdeX+zbCRuwaaFGZpPnMuHI034/XZC79eTStDzWHZaJos=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fBzetvf1VuyO3LM5fuEU+e8Fx3mcnzfRi6PoRejgJWDIUtZSv
	DozXFlWC7LL2JvYJarSougDyD4SEqFyIU8cJr98z/OxEtLE00Nvw2JyP
X-Gm-Gg: AZFdTZd84YoOzrNZqlsFOd8YilDLE8pT4zF+HZkjRy2pz0HNo0l396KCKcjdLNCMx6m
	681Ov5QrqmGDQ0KLlFDnLfYRvEOQ6gm3ooMc6GLeqEd4YxaY3ABN7SQ4LKpuGROt+bhOzyWSN2Y
	7MKA7yqWq10r4zvmKgsbI8b+Jm5LIo+oByP2569udUSWzzUd3YCKIjFV6IbhZ8Zvq0VkDpKliRT
	8W6kWIgwA/ERbb+GRP5JJjtKmhnJGtEJdqp+ztorKzNDpPDir373zizvQ/iX9p8LZ+cApsPtmsg
	UEI5CYkIjrKvkHJNFC3AC10oXMlfjjCxRtxeaWCyXwMdHgfxWjKd+2ZTlKKHyAievyHeCNkxKK/
	exd3W3LGbRf4OGWDpmn+gUjzTUseLe4409zLaDhKSrZ4LJvopzh7Hi7VoyJPD1KhbsJrwLH/jjY
	mNgVK+M0qQSryX5uyLoXNx0obkNOdPBjSBVNS0nR3nX16uuQvSZQX8E5fyR7PxdGO5hFkgFxGVM
	p01u5RNrtlD3br8Timj/UTHYJkveaZU35YBrqs5TEEPbHbyTU5NT6fO8mB99D8MimOkMZbGYmen
	o+iU1xLlK10T6aGtHwhN3u1NWnjgN56qVv2n2F/n9m/uJ9wkto0WBp5eFFZ8x5QlXdNO/w5L3t/
	DKZa/tuL22nx/h5F4gxZ7W3fRCVzWgl7s04l015+Mu8CkhDcUwaEPjkA2PI4yHIw=
X-Received: by 2002:a05:600c:1c08:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bc36878657mr16237255e9.6.1797072106914;
        Sat, 12 Dec 2026 02:41:46 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm92408785e9.1.2026.12.12.02.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:46 -0800 (PST)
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
Subject: [PATCH v6 2/4] hfs: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:35 +0300
Message-ID: <20261212104137.78568-3-ozgunkultekin@gmail.com>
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
records of variable-key trees) from disk and only checks it against
sizeof(hfs_btree_key). The destination is always one of the two key
buffers hfs_find_init() allocates, each tree->max_key_len + 2 bytes
long: max_key_len in the b-tree header record does not count the key
length field, as hfs_btree_open() checks (HFS_MAX_EXT_KEYLEN is
sizeof(struct hfs_ext_key) - sizeof(u8)). For the extents tree
max_key_len is 7, so the whole allocation is 18 bytes and a crafted leaf
key writes up to 256 bytes from the image past it. The error path
clears sizeof(hfs_btree_key) bytes of the same buffer.

hfs_brec_insert() and hfs_brec_update_parent() reach this with keys
that were never validated, the same way as in hfsplus.

Store the capacity of each key buffer in struct hfs_find_data as
key_capacity in hfs_find_init(), allocate the two buffers from it, and
pass it to every hfs_bnode_read_key() call. Keys longer than the buffer
are rejected as before, and the error path clears only the buffer.

The allocation size does not change: max_key_len * 2 + 4 is now
key_capacity * 2, where key_capacity is max_key_len plus sizeof(u16),
room for the 16-bit key length of HFS_TREE_BIGKEYS trees. key_capacity
goes after bnode, where it pairs with record, so struct hfs_find_data
stays 56 bytes on 64-bit.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: bb5e07cb9277 ("hfs/hfsplus: fix slab-out-of-bounds in hfs_bnode_read_key")
Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_F85118A9AFDF9B230D4E8FA672510A3E2F08@qq.com/
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfs/bfind.c | 15 +++++++++++++--
 fs/hfs/bnode.c |  7 ++++---
 fs/hfs/brec.c  | 12 ++++++++----
 fs/hfs/btree.h |  4 +++-
 4 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index d56e47bdc5..98e2774fd6 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -14,6 +14,11 @@
 
 int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
 {
+	/*
+	 * The key length field is a u8, or a u16 in HFS_TREE_BIGKEYS trees
+	 * (see hfs_brec_keylen()); leave room for the larger one.
+	 */
+	const size_t key_len_size = sizeof(u16);
 	void *ptr;
 
 	if (!tree || !fd)
@@ -21,11 +26,17 @@ int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
 
 	fd->tree = tree;
 	fd->bnode = NULL;
-	ptr = kzalloc(tree->max_key_len * 2 + 4, GFP_KERNEL);
+	/*
+	 * max_key_len does not count the key length field at the start of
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
 	switch (tree->cnid) {
diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
index ec1b0189a4..f2781afea7 100644
--- a/fs/hfs/bnode.c
+++ b/fs/hfs/bnode.c
@@ -71,7 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			u32 key_capacity)
 {
 	struct hfs_btree *tree;
 	u32 key_len;
@@ -83,8 +84,8 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
 	else
 		key_len = tree->max_key_len + 1;
 
-	if (key_len > sizeof(hfs_btree_key) || key_len < 1) {
-		memset(key, 0, sizeof(hfs_btree_key));
+	if (key_len > key_capacity || key_len < 1) {
+		memset(key, 0, key_capacity);
 		pr_err("hfs: Invalid key length: %u\n", key_len);
 		return;
 	}
diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 1ca1ee9f73..15520b2b15 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -138,7 +138,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size);
+		hfs_bnode_read_key(node, fd->search_key, data_off + size,
+				   fd->key_capacity);
 		hfs_brec_update_parent(fd);
 	}
 
@@ -156,7 +157,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd);
 
 		hfs_bnode_put(new_node);
@@ -458,7 +460,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd);
@@ -470,7 +473,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key, 14);
+			hfs_bnode_read_key(node, fd->search_key, 14,
+					   fd->key_capacity);
 		}
 		new_node = NULL;
 	}
diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
index 1f703f2c53..b42c47b212 100644
--- a/fs/hfs/btree.h
+++ b/fs/hfs/btree.h
@@ -79,6 +79,7 @@ struct hfs_find_data {
 	btree_key *search_key;
 	struct hfs_btree *tree;
 	struct hfs_bnode *bnode;
+	u32 key_capacity;
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
@@ -117,7 +118,8 @@ extern void hfs_bmap_free(struct hfs_bnode *node);
 extern void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 extern u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 extern u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-extern void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off);
+extern void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			       u32 key_capacity);
 extern void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 extern void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 extern void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off, u8 data);
-- 
2.39.5

