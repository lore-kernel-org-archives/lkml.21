Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072114;
	b=Rt2eaSuCdbA8RXAFfBlfjNy6a3x4AeNfrNYw77B7E64+H9lufTIyIp86QcsbVTzqPLOs
	 hz3dPQR40pGjfnRN7V45dIozuuVl7uAtRRP4l+cnm5pptyhPnC00Z/Z2NXiW6hv13B33p
	 jbjooaEYKJ7LNFx4t3alfuEzjJ7+/jt8rvWFCK/neQoFpFuVt24azCt7UAU8mzPTXX3GG
	 17g0xIeaH5OJb9JJFkusZUXvgRYbMw3W6AEwLSPS9uQUB97A13vVWLSzeb8v+gNDi3YU9
	 3SYZTxQWyWSNPG0+IAEZI9814tPglPu8sXFq4SkQB/IcZRxRZrm7hhZTmpfC5k7MomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
	b=MFx7aEGoBnvj3OuA6a+UyTulaOs6fiKI/UK9jXxkw7ReN1eN4tikMg6Yr/wuhjR1zXjL
	 9K2gswvNsMiQCKr0Ri+QmegIgc/U1u1nEWeK9H3tl/gseVsDvUv0SptG5FRuhJLXEOhsn
	 dsBrZWVuPWZ+WacpygqBEzDMXtLLNHksUDvACoL6Hb8YRs47rUZgFaS5qYwyXAvId5+lh
	 qdQ4g/A4oXzxA02purw8Yl3PcdhGYGSS7yjxK3FvhkVFXxC8sk109xzYpjnH46aw9zvQD
	 0gPJezA97gi2wmhieKm9qANHrDLCTTkpgriN0RmBzGl8/QW6dL/Bs7EolbxHNfM4VUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joKjFRT2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57247606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57247606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joKjFRT2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso844219f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072113; x=1797676913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
        b=joKjFRT26AxNB3fYi2n+nJ+mKAYMQrjzvJFHKDm8Kk6ejH0vh48N1YgP+25Q2Zj1vr
         asv7QLZ7LeDpEAoB1gCDfH4IBtydqbGGuz0TwVnb9+Uyft8fN5bcawRggY/jkFScJ1tH
         hrQ+0v5VHK7rwI2bY3CaGxkEJSuXJqwyDf+38lolnDx3527bKCAJKYtnmccL5A2yhETe
         a1xf3Vy7g/GXOHHSvo1vfvKIlXkOCpMzgWQBkcfHpX7+s/XPQGc5d94DFO5efdPzxVyO
         SUE3fDD/NMjGuKHdFVvi7XmZ13r3OSBGAuTL/4PDYzZsEzBszKvKbf3UOYqWL3+DIZfx
         IAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072113; x=1797676913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
        b=fdiYKf33iKU+f8Qbs1La+clFmwU2uH2oHioCg/ytRBybX5kYE+eQ0e4ohuKooDDvSq
         M5A2hkplT7s4A+1cycxBPLohdpnkhcsLhV+vXFdOh/p5Y/dK/8QomBoGI/KafKC8jH4h
         e8DJ0Iuo1xcJGLQAQY01GaHLk4rEfhlIOdDAGm/Fu3KB7PE/X7SPGkDjAAHSIE0j1T5X
         tckvulNtyo/fdSbmRktXamP1MDTiOBAUmSEGjvQ61v+vvvJ8qbUV9Onvl40I0GQ8JLyf
         kWfjwXw12Xs4vz9GCPlOBAMbQSJ4YTyOv2OLVAJv7Uzx5Le0dBl/Qplkxr9n56yGXPo+
         ZFdg==
X-Forwarded-Encrypted: i=1; AL+hErEyeUgiNXY6d6/oLRvDEz22Xs9KDbrF92o/b/i5QStW4MGEjVoo4u6znxs84zcr6qmsWvChOZ8jgcxC968=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0j5mF0Bj2eBRRp+bK2tB7pMZUuVWCBFh9PXWXuM6qFLuZse4+
	JNh9wkprA7fe1rxOBltwBHP/lUHUYUmT4wIIoSh1e67LelwflJDiAu1A
X-Gm-Gg: AZFdTZfBjjHJArtm8C9nI3EgnY8CdK50WtQmrPHxkgTX5mQA6CUA2OZQg8v+6Vwu8yk
	Ek5tCoTef+GuuLc102vMytXz/pNeo8Z3poQQ6s0Pnn6BfAzJwQgv4Qafl2LQZUmIijlHqUwDgfP
	c5Dx0AJVteXUCaNCRiE7MaahbuYqTfRi51fUepqL8V+2TOa0TuBmYzFZJZulX1N4PPxOjKK8GMB
	WZdIvxT44tIK+MiG928D6ZdR4m+Swpgb0m9Vnmyig8N2JronWfmLsFLBgECYBuqEHv/JwtZrLcf
	PZc1xontttz+WN7Mpm1m8sp9HBZZKoz8kTuia31fSuul9ycGAxfMXGZ77Vi2M51E/lyZw7U8Ne7
	hLiu3S41Pkk893Zv8/jFKSavU14A+OMScfiOJ8NymwmOeFVNR0xOeyMkOOPeVClM7keuSNMI4qD
	FD4elN4yI20VTf7RCMgU6iYoT3FKdkSqh95Por05P8P6vGg61I1KL9EhR0cAXcpA09/p7I5REGq
	KPTSbIDm5Zmx3iHTta4R8TJSt6wQU/bCNPoajRMWZi9Fmpa5G24+b0CJwS47E4jqMNuXbPcYWvv
	tbejcmg528zCeCYPHYzvkfuQsW409Yk8u2Y6FY6+Kdebv9viPhySk/b1xnu9CnrgmpENmLTwKMB
	RQZ9LtwX0kHpQ3k/Nwxmx4JcZ/e2hxAWBO6h8htoBkSrLcuk/0STPZntAOfEptSxLUGxSdMP5Ei
	NuzGy/1mjE
X-Received: by 2002:a05:6000:200f:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4e4e472a3ddmr2437585f8f.11.1797072112711;
        Sat, 12 Dec 2026 02:41:52 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm11946575f8f.28.2026.12.12.02.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:52 -0800 (PST)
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
Subject: [PATCH v6 4/4] hfsplus: stop after rejecting an invalid B-tree key
Date: Sat, 12 Dec 2026 13:41:37 +0300
Message-ID: <20261212104137.78568-5-ozgunkultekin@gmail.com>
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

hfs_bnode_read_key() still zeroes the destination and returns void
after rejecting a bad length. Its callers then search with that invalid
key and can update a parent node with it.

Return -EINVAL instead, and leave the key buffer untouched. Remove the
ineffective key_len < 1 check: key_len includes the two-byte key_len
field, so it is at least 2. Short keys are valid in index nodes, so this
common helper cannot impose a catalog-key minimum. Propagate the error
through hfs_brec_insert(), hfs_brec_remove(), and
hfs_brec_update_parent(). Also propagate hfs_brec_insert() failure when
writing overflow extents.

Restore the original comments in struct hfs_find_data and do not add a
comment to key_capacity.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfsplus/bnode.c      | 10 ++++-----
 fs/hfsplus/brec.c       | 50 ++++++++++++++++++++++++++++++-----------
 fs/hfsplus/extents.c    |  6 +++--
 fs/hfsplus/hfsplus_fs.h | 11 +++++----
 4 files changed, 51 insertions(+), 26 deletions(-)

diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b..fd7f5da65a 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,8 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity)
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+		       u32 key_capacity)
 {
 	struct hfs_btree *tree;
 	u32 key_len;
@@ -85,13 +85,13 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
 	else
 		key_len = tree->max_key_len + 2;
 
-	if (key_len > key_capacity || key_len < 1) {
-		memset(key, 0, key_capacity);
+	if (key_len > key_capacity) {
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
-		return;
+		return -EINVAL;
 	}
 
 	hfs_bnode_read(node, key, off, key_len);
+	return 0;
 }
 
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len)
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852..634023eddb 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -74,7 +74,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 {
 	struct hfs_btree *tree;
 	struct hfs_bnode *node, *new_node;
-	int size, key_len, rec;
+	int size, key_len, rec, res;
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
@@ -148,9 +148,14 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
-				   fd->key_capacity);
-		hfs_brec_update_parent(fd);
+		res = hfs_bnode_read_key(node, fd->search_key, data_off + size,
+					 fd->key_capacity);
+		if (!res)
+			res = hfs_brec_update_parent(fd);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 	}
 
 	if (new_node) {
@@ -167,8 +172,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC_OFF,
+					 fd->key_capacity);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -248,7 +258,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 skip:
 	hfs_bnode_dump(node);
 	if (!fd->record)
-		hfs_brec_update_parent(fd);
+		return hfs_brec_update_parent(fd);
 	return 0;
 }
 
@@ -467,22 +477,36 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC_OFF,
+					 fd->key_capacity);
+		if (res) {
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
+		if (res) {
+			fd->bnode = node;
+			return res;
+		}
 
 		if (!rec) {
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
-					   fd->key_capacity);
+			res = hfs_bnode_read_key(node, fd->search_key,
+						 HFS_BNODE_FIRST_REC_OFF,
+						 fd->key_capacity);
+			if (res) {
+				fd->bnode = node;
+				return res;
+			}
 		}
 		new_node = NULL;
 	}
diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index f910699338..73c4107f82 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -105,8 +105,10 @@ static int __hfsplus_ext_write_extent(struct inode *inode,
 		res = hfs_bmap_reserve(fd->tree, fd->tree->depth + 1);
 		if (res)
 			return res;
-		hfs_brec_insert(fd, hip->cached_extents,
-				sizeof(hfsplus_extent_rec));
+		res = hfs_brec_insert(fd, hip->cached_extents,
+				      sizeof(hfsplus_extent_rec));
+		if (res)
+			return res;
 		hip->extent_state &= ~(HFSPLUS_EXT_DIRTY | HFSPLUS_EXT_NEW);
 	} else {
 		if (res)
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index 43062f056f..12e1481566 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -286,15 +286,14 @@ static inline void hfsplus_mark_inode_dirty(struct inode *inode,
 }
 
 struct hfs_find_data {
-	/* set by hfs_find_init() */
+	/* filled by caller */
 	hfsplus_btree_key *search_key;
 	hfsplus_btree_key *key;
-	struct hfs_btree *tree;
 	/* filled by find */
+	struct hfs_btree *tree;
 	struct hfs_bnode *bnode;
-	/* set by hfs_find_init(): size of each of search_key and key */
 	u32 key_capacity;
-	/* filled by findrec, reset by hfs_find_result_init() */
+	/* filled by findrec */
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
@@ -405,8 +404,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity);
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+		       u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
-- 
2.39.5

