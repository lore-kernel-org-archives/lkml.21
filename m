Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860288;
	b=WWKndwazqnxjWwoBAu9AmAuOqe0OO0RubgZRnB0bbxGqJxe5mZdsHUn/k8j7WeOkZQTV
	 2dasXrDpoqOdZRFA86jWxp6P4co6kRBc8aOE1hF/iPE4koY+gXPksZKt0rR1CKOzN8qm8
	 nX58Fv2TGH59GZ+Aj3DTX0NyjM2Vm5jwbXcPqMYLttt2Go/TYqMjq44F/3XE/3arpcmXY
	 iErRfTW5SegXaU3GB+TH3umSzxgc0oF/Z1k6F7u/ZGinpNbWtiEhye6ZX66bGcMp9DPRb
	 oxhvc6YkafkFZR8vZD83R/946ovIvDb7ThAgOn5rUHWzf8R/y1Y4Ui2NZaP6N4H7PWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860288;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Oshb1N+7d3ShFEV384GRopcqnhrg8u+YSeIPC40XOVU=;
	b=mK8Ecu5ILBAczotwZgoVCyAZumwHdeEx9JDv+2kmaPgRTFqzDGnUW7dGpW0hUZdSsbur
	 w+z7E5lEV/QEH6YrOZfJt7O/n+AkXc7Cj+uhNFrnH0dSMmViUzaiMBytHl2isWjj+orn1
	 2gC0yGZl5Idkd9vvc8wYsEAPgeHw0Xo3Qur3eiviGHuOGc59K2TAUrUuH6DBKsXj/wNhW
	 tiOXXi4iwyLEWAh3c+JyYP6W3fw+RpeekfEYD6cQPM+X6rffwCQlDwTd0xNnlo7bVknjo
	 Ss9pML48ZYC7UbnftLx64vW1b4qP16SfgwLd0s+PMqg6SV6z+7zwz7Lx+eeQncugYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=vaQWRngC;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=VBR+FLIS;
	arc=none smtp.remote-ip=188.121.53.85
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB45606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB45606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=vaQWRngC;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=VBR+FLIS
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRIxFYOM; Wed, 09 Dec 2026 23:51:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860274;
	bh=Oshb1N+7d3ShFEV384GRopcqnhrg8u+YSeIPC40XOVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vaQWRngC1JqS77D06XbF985zQugEla2Z1nsbn/ZgYGN7uyhg6Ejo1S+D9BrgiZlCb
	 vSH7HfWWM+fte3Dk1uNnSHd3nJ0JYplRSa6k9GTjnwVu+7jM9gYV5Vv8lD/InkITyb
	 bXHogdxPgZTqH7O+nFeIMQ+nvp1K6lW7qaTpjjZhajhxbGhQMlKdDBqQd30kYrDk2f
	 eVPescLcUN5mDgV42n4t8WranHN5q1RLzyBvUMndkStV74JFmBShm8hQW2DUGK628Q
	 IkF7u99FREStrQZVy/oSfiuoZ0opGXdaqASKUIgKcpdGfBsgmRtogMXU28J7QcI8EJ
	 PXg0ynuvXkA9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860274;
	bh=Oshb1N+7d3ShFEV384GRopcqnhrg8u+YSeIPC40XOVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VBR+FLISsi/ntrssTw6V2V9PrZ6qtObDu16Era403esALDfmwjmNzrUwOMFRMcckA
	 dBKQxN529/CCFrgz9hUGfQsmrl+kZqBV2grbeI+zWX9kvX4Aif7sth1yxR+t8v0ArP
	 pL0NhPqBz5ePWlXoXwFFF96+9xqn+2hn1q/qYNIlDOtuKnJnFxVZsCStPMifPi2w0o
	 d2pz6s4SO1EV2lGld43We3/5DtJGjX5sHA9VwPobAuo1YXpMA6g8qxALOEklx9Hoyd
	 onVgDMG1+Mg+m9jbyR/UjWQ/MeWhz69Y3DUxzJv+Lw4cMMxneuUlOJBPRAKNvXXGMw
	 kCaETT6gwT5LA==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e972
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=_bInhHkTttLfAsG6xnIA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: c08b43efbacc7ee55dacfdb7405a432d:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 05/23] Squashfs: convert SQUASHFS_LOOKUP_* to inline functions
Date: Wed,  9 Dec 2026 23:50:31 +0000
Message-ID: <20261209235049.821595-6-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfEa8UYG2g82hVxIYEzl/BJx+UFzuVh+iM8PLpSjCAGkNkQc6M6bYQGqCSVTRnlA80Jz4JhSrgmBUxWNETwU5wyTiPAHRd3byKf6uzriU5/m0pUlJjwXI
 k2+jKNvDRS6cM8Dll+P/JQ6tqP8V8p+XaHQNlszcxtwiy5vMeqqv39mAEICdI035S0lD1HUggyhtt8+ulFoxOx5vu5TdoNbEDDWevpkg7EJRkOWbv/eBGdvI
 Qpj+zqJpDuCj3LYPQrb5nwevGKROMR/GuJo1rnfA/alHXshjAvqId/EruOE5Zyew

Convert old fashioned #define macros into inline functions.  This has
the following improvements:

1. Inline functions are typed, which makes the width and signedness of
   input and outputs explicit, which reduces errors.

2. The inline functions enable more sanity checking to be added in
   later commits.

3. Inline functions are easier to read than #define macros, which
   improves code comprehension.

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
 fs/squashfs/export.c           |  9 +++++----
 fs/squashfs/squashfs_fs.h      | 16 ----------------
 fs/squashfs/squashfs_helpers.h | 27 +++++++++++++++++++++++++++
 3 files changed, 32 insertions(+), 20 deletions(-)

diff --git a/fs/squashfs/export.c b/fs/squashfs/export.c
index 62972f0ff868..ad7cc882d789 100644
--- a/fs/squashfs/export.c
+++ b/fs/squashfs/export.c
@@ -31,6 +31,7 @@
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
 #include "squashfs_fs_i.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 
 /*
@@ -39,8 +40,8 @@
 static long long squashfs_inode_lookup(struct super_block *sb, int ino_num)
 {
 	struct squashfs_sb_info *msblk = sb->s_fs_info;
-	int blk = SQUASHFS_LOOKUP_BLOCK(ino_num - 1);
-	int offset = SQUASHFS_LOOKUP_BLOCK_OFFSET(ino_num - 1);
+	int blk = squashfs_lookup_block(ino_num - 1);
+	int offset = squashfs_lookup_block_offset(ino_num - 1);
 	u64 start;
 	__le64 ino;
 	int err;
@@ -115,8 +116,8 @@ static struct dentry *squashfs_get_parent(struct dentry *child)
 __le64 *squashfs_read_inode_lookup_table(struct super_block *sb,
 		u64 lookup_table_start, u64 next_table, unsigned int inodes)
 {
-	unsigned int length = SQUASHFS_LOOKUP_BLOCK_BYTES(inodes);
-	unsigned int indexes = SQUASHFS_LOOKUP_BLOCKS(inodes);
+	unsigned int length = squashfs_lookup_block_bytes(inodes);
+	unsigned int indexes = squashfs_lookup_blocks(inodes);
 	int n;
 	__le64 *table;
 	u64 start, end;
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index 3dbd174b5f21..89b998f57a2b 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -107,22 +107,6 @@ static inline int squashfs_block_size(__le32 raw)
 	return (size >> 25) ? -EIO : size;
 }
 
-/* inode lookup table defines */
-#define SQUASHFS_LOOKUP_BYTES(A)	((A) * sizeof(u64))
-
-#define SQUASHFS_LOOKUP_BLOCK(A)	(SQUASHFS_LOOKUP_BYTES(A) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCK_OFFSET(A)	(SQUASHFS_LOOKUP_BYTES(A) % \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCKS(A)	((SQUASHFS_LOOKUP_BYTES(A) + \
-					SQUASHFS_METADATA_SIZE - 1) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCK_BYTES(A)	(SQUASHFS_LOOKUP_BLOCKS(A) *\
-					sizeof(u64))
-
 /* uid/gid lookup table defines */
 #define SQUASHFS_ID_BYTES(A)		((A) * sizeof(unsigned int))
 
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index b99ca67c729a..aafc75a3a435 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -78,4 +78,31 @@ static inline s32 squashfs_fragment_index_bytes(u32 fragments)
 {
 	return squashfs_fragment_indexes(fragments) * sizeof(long long);
 }
+
+/* inode lookup table defines */
+static inline s64 squashfs_lookup_bytes(u32 inodes)
+{
+	return (s64) inodes * sizeof(s64);
+}
+
+static inline s32 squashfs_lookup_block(u32 inodes)
+{
+	return squashfs_lookup_bytes(inodes) / SQUASHFS_METADATA_SIZE;
+}
+
+static inline s16 squashfs_lookup_block_offset(u32 inodes)
+{
+	return squashfs_lookup_bytes(inodes) % SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_lookup_blocks(u32 inodes)
+{
+	return (squashfs_lookup_bytes(inodes) + (SQUASHFS_METADATA_SIZE - 1)) /
+		SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_lookup_block_bytes(u32 inodes)
+{
+	return squashfs_lookup_blocks(inodes) * sizeof(long long);
+}
 #endif
-- 
2.47.3

