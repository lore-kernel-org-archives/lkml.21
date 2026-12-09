Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860282;
	b=VY2jsG26G81MwYriJ7OklCewfCO61A5m7ZXGEoClZpwa7NuhzpZqT3SIIE4JFLNMf4uL
	 59Ge0+175w3anG1I+lfsObMt4sgwdXiKvupmcEZo8i7VIHL8CZZx4wrLWPlrhOPqjzz0h
	 j+HXJJ17DdLqJtgr1lRzkCSyVKMj4ff/7ZoVSa1PBzQxusLgyShbnL+mEo25nAdp3ue/F
	 J9JTTEU0y4Myv7DH2Bjje075XIjEiNa8Ea1mgbjVrmQ+VKhf7o5Ypf7Zg69SWgaV24gxG
	 ElmCHiv8Fgr2g6VG5e2cNdMdmdkWxR2lTeKLR/+epfllAT16aSO8GUp3mgOTIDUYzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860282;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=/qvKq75/yWQQamYF+NVbhppYg1cfj81JmeV/5SQ9bSg=;
	b=lagURwwnPh+7jFWFMZZXO3i7HRgujqnSd2iIXxJwnJInsg+bg3NNaN5bGcpqxtCoIVxj
	 kXfIVTBKpAOjlKHxGvrqqDmOYt3Mb/Z7mvpCwOLbu9pxLBfgs/grFtv0y8SdHnBrAhyAd
	 jufbnh3HaEX37Mc+oTRoBXl+t7rznYjU2PsP85jeALfleZLuCaCIey3Lz2/5TctTgt2oU
	 78RkkhWFcFBH1woUHPyzhUyNyND78YQ13DiypPubyvQKy7i2yoKxA5jmOMWjWC9CdmPCm
	 qry70td5EZAsYN311M4Ocz0Jxt4/H1MivvZrWBemePXNNaEQzwXU8USvadNlqbnyUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=nwpJuI6R;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=Oc1YMqHM;
	arc=none smtp.remote-ip=188.121.53.80
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08A1606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=nwpJuI6R;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=Oc1YMqHM
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRCxFYNy; Wed, 09 Dec 2026 23:51:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860268;
	bh=/qvKq75/yWQQamYF+NVbhppYg1cfj81JmeV/5SQ9bSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nwpJuI6RSKoSW8v2436XbcGARoJinwVTjbg+W7xoUwIC8ElbX2h5SQJUhDhqlBrmA
	 xUrjorwMichib8nM2J6KVrt41U+jf20XtuyTOEbGIkLl3RQCv7QxtGiUFCA0JjdB7g
	 OMUedJN3JX79ITuoH7KeYvlGNVGlR1gx/PzHoStmaXWa53iVm9xv9Qdh6/8+CxC57a
	 pIAFe2OLQw7ieq52USfQ2eTd7X/SIcQ8YBMnnLGgzmgmEz62uI1o80POMu7moc8Hei
	 9Mq/czYU5AnWBmkliC+N3rmZ8B8wheWvkrSFbEcUdptERRw0pWzs2/AqA6mCwpHmcG
	 3tlQTIk9n8WrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860268;
	bh=/qvKq75/yWQQamYF+NVbhppYg1cfj81JmeV/5SQ9bSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oc1YMqHMMCqMrHNEKcolE36+HYNaQhmBznR+YlcyLJ+5XurJ+6uI6quJFytfHm+HB
	 MtIXR0UBjPwUBLtr72UxdV/wxbH2uwF2uvXzD2Y4VNsMluSBDUx0TQBU1Hsg/9ohOG
	 CK7YPyvN+4NEZNs/XezIgw5t8bGGElsc7OlXZKVkpDnAA1QN8r87CG9H0yJ+Wpp4xQ
	 OJeQZXSdzE1IlRUOA1wMPcr00MDenrPEjkaCfOq4r6iK/PzlEpkeXJtSP2JBzFkdvv
	 EGiRCCfL8Mn0QilCC3T5PZ0ArKbOi3FROZndggvBWBOKzI/iRrLggZu0mBhLdqdsS5
	 3h/22QyOjS6pg==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e96b
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=sSupuuxbErciYv1SbbcA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: b5fbfb85c8033712f336947b935d989b:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 02/23] Squashfs: convert SQUASHFS_COMPRESSED_* to inline functions
Date: Wed,  9 Dec 2026 23:50:28 +0000
Message-ID: <20261209235049.821595-3-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfFnOLh1g18FOfGVXisrLe2VJE99N7t7bEAZO0CAEdEhP+zBRstw0an7gmYhPA7XpRdkaj3le3RoMRfRdp80a6SY8fUZshYOuA3yELC9o45k1xg2v9NL/
 WEY1+Fhc+vXTy9/pu6KtSq4P3UML15EEAkWz3QMDijTMb1gTxE6gFKEvGBmGZARPGBfGIltQ5dtQdg3WLJgJ2+tuXQl2PHjNGbtuufE52lpZsjSAsOyQdoMU
 +Pr8EzxVos3e9r3Zt+vaqg6zeNmjM9Q/7z9VSSJgCcLkQoSrKerTeYHGn7r1eKfM

Convert old fashioned #define macros into inline functions.  This has
the following improvements:

1. Inline functions are typed, which makes the width and signedness of
   input and outputs explicit, which reduces errors.

2. The inline functions enable more sanity checking to be added in
   later commits.

3. Inline functions are easier to read than #define macros, which
   improves code comprehension.

The conversion of the SQUASHFS_COMPRESSED_SIZE macro also removes some
obsolete code which was used only by Squashfs v1.x filesystems.

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
v5:
  Update commit message to mention removal of obsolete code.
---
 fs/squashfs/block.c            | 11 ++++++-----
 fs/squashfs/cache.c            |  1 +
 fs/squashfs/file.c             |  3 ++-
 fs/squashfs/squashfs_fs.h      | 17 -----------------
 fs/squashfs/squashfs_helpers.h | 35 ++++++++++++++++++++++++++++++++++
 5 files changed, 44 insertions(+), 23 deletions(-)
 create mode 100644 fs/squashfs/squashfs_helpers.h

diff --git a/fs/squashfs/block.c b/fs/squashfs/block.c
index 2d5850168026..20c3030b4f96 100644
--- a/fs/squashfs/block.c
+++ b/fs/squashfs/block.c
@@ -23,6 +23,7 @@
 
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 #include "decompressor.h"
 #include "page_actor.h"
@@ -292,7 +293,7 @@ int squashfs_read_data(struct super_block *sb, u64 index, int length,
 {
 	struct squashfs_sb_info *msblk = sb->s_fs_info;
 	struct bio *bio = NULL;
-	int compressed;
+	bool compressed;
 	int res;
 	int offset;
 
@@ -300,8 +301,8 @@ int squashfs_read_data(struct super_block *sb, u64 index, int length,
 		/*
 		 * Datablock.
 		 */
-		compressed = SQUASHFS_COMPRESSED_BLOCK(length);
-		length = SQUASHFS_COMPRESSED_SIZE_BLOCK(length);
+		compressed = squashfs_compressed_block(length);
+		length = squashfs_compressed_size_block(length);
 		TRACE("Block @ 0x%llx, %scompressed size %d, src size %d\n",
 			index, compressed ? "" : "un", length, output->length);
 	} else {
@@ -341,8 +342,8 @@ int squashfs_read_data(struct super_block *sb, u64 index, int length,
 		bio_uninit(bio);
 		kfree(bio);
 
-		compressed = SQUASHFS_COMPRESSED(length);
-		length = SQUASHFS_COMPRESSED_SIZE(length);
+		compressed = squashfs_compressed(length);
+		length = squashfs_compressed_size(length);
 		index += 2;
 
 		TRACE("Block @ 0x%llx, %scompressed size %d\n", index - 2,
diff --git a/fs/squashfs/cache.c b/fs/squashfs/cache.c
index c1a83bb0e519..7cb16414cd23 100644
--- a/fs/squashfs/cache.c
+++ b/fs/squashfs/cache.c
@@ -42,6 +42,7 @@
 
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 #include "page_actor.h"
 
diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index b68e6c2a0611..d98630cfe303 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -39,6 +39,7 @@
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
 #include "squashfs_fs_i.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 #include "page_actor.h"
 
@@ -188,7 +189,7 @@ static long long read_indexes(struct super_block *sb, int n,
 				err = size;
 				goto failure;
 			}
-			block += SQUASHFS_COMPRESSED_SIZE_BLOCK(size);
+			block += squashfs_compressed_size_block(size);
 		}
 		n -= blocks;
 	}
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index a955d9369749..b406e52a83c2 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -101,22 +101,6 @@
 #define SQUASHFS_XATTR_VALUE_OOL        256
 #define SQUASHFS_XATTR_PREFIX_MASK      0xff
 
-/* Flag whether block is compressed or uncompressed, bit is set if block is
- * uncompressed */
-#define SQUASHFS_COMPRESSED_BIT		(1 << 15)
-
-#define SQUASHFS_COMPRESSED_SIZE(B)	(((B) & ~SQUASHFS_COMPRESSED_BIT) ? \
-		(B) & ~SQUASHFS_COMPRESSED_BIT :  SQUASHFS_COMPRESSED_BIT)
-
-#define SQUASHFS_COMPRESSED(B)		(!((B) & SQUASHFS_COMPRESSED_BIT))
-
-#define SQUASHFS_COMPRESSED_BIT_BLOCK	(1 << 24)
-
-#define SQUASHFS_COMPRESSED_SIZE_BLOCK(B)	((B) & \
-						~SQUASHFS_COMPRESSED_BIT_BLOCK)
-
-#define SQUASHFS_COMPRESSED_BLOCK(B)	(!((B) & SQUASHFS_COMPRESSED_BIT_BLOCK))
-
 static inline int squashfs_block_size(__le32 raw)
 {
 	u32 size = le32_to_cpu(raw);
@@ -449,5 +433,4 @@ struct squashfs_xattr_id_table {
 	__le32			xattr_ids;
 	__le32			unused;
 };
-
 #endif
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
new file mode 100644
index 000000000000..94edc7f46ae4
--- /dev/null
+++ b/fs/squashfs/squashfs_helpers.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef SQUASHFS_HELPERS_H
+#define SQUASHFS_HELPERS_H
+/*
+ * Copyright (c) 2026
+ * Phillip Lougher <phillip@squashfs.org.uk>
+ */
+
+/* Flag whether block is compressed or uncompressed, bit is set if block is
+ * uncompressed
+ */
+#define SQUASHFS_COMPRESSED_BIT		(1 << 15)
+
+static inline s16 squashfs_compressed_size(s16 size)
+{
+	return size & ~SQUASHFS_COMPRESSED_BIT;
+}
+
+static inline bool squashfs_compressed(s16 size)
+{
+	return (size & SQUASHFS_COMPRESSED_BIT) == 0;
+}
+
+#define SQUASHFS_COMPRESSED_BIT_BLOCK		(1 << 24)
+
+static inline s32 squashfs_compressed_size_block(s32 size)
+{
+	return size & ~SQUASHFS_COMPRESSED_BIT_BLOCK;
+}
+
+static inline bool squashfs_compressed_block(s32 size)
+{
+	return (size & SQUASHFS_COMPRESSED_BIT_BLOCK) == 0;
+}
+#endif
-- 
2.47.3

