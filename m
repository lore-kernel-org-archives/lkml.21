Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860290;
	b=T0jUWBQZP6xzW1t21BdNhC8qjtum1jZUVojdhHPgKBWV5K9hio+r6HFZw2dju97PPQjR
	 yIrmZ7avCQ4/xWFiLh7O1LHHiUWPuLOyTZPC9FvhkCWTCkin41KQr2BnaMD6Mb71C+lwg
	 T21rcNm1xdCTXNVpzxLzbEa+4caMMNktW555fh9IsOUFiNPMAyu+j3eMsb7Pm45pJMhnr
	 H/uEin2YY6oNwaKM+GJRaGVg1MzAF/PJJl+LFim95f1YXEBJitgkG3L8XDsxz2zlEUt+W
	 n1XWbU3V5Y4rZ0GzA7rrPP+6LI5ijvGhOfACU17AQ5tj5+XtOdSlehSKbLL+nK/7GCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860290;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=RTWmlxaQ2Ha8YBAMirwSslA1bBfEFfgbfyLjXOotjxc=;
	b=RDNtzPjCi527CSG4/6lXie/H0WqIDE+5zVeJ8p4LWBrrDGMYzyZOEdFOghvxTYea8EXq
	 cNTBlfcaf21NO46vRSURg8h5Yk5xwo+pyiGnwRfu8vAYLCqeHa/RfRwiFOTnSD6VIs+7J
	 zCkv3Tgd5Awd9p88+oDzHmwYjcmGW2GXLuOHEGiIkGOJ+8NQPelOtuX9BtVQr11tg6uby
	 frjEGwPXRtbsPPtg77rcL0qAbjYGRwM69jSEVi/bzUJvo/RiiUwSRNF4RJf5TJS6mWfeD
	 733l9azE7xmaK/c614RfajBJ7VVVV7hhmJSXsasrIT1z5u+0oYkdEf/WUeyomoJoGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=EmT4TFi4;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=UT8rqi6J;
	arc=none smtp.remote-ip=188.121.53.88
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA38606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA38606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=EmT4TFi4;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=UT8rqi6J
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRKxFYOU; Wed, 09 Dec 2026 23:51:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860276;
	bh=RTWmlxaQ2Ha8YBAMirwSslA1bBfEFfgbfyLjXOotjxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmT4TFi4TW9iwfdnI1KaaVUPadsP1bwVCD7EXsRmcTFTcsn3dRRg9AB4Rc0quJNqV
	 Y/BJ1sgJllpV0avMcLZKWfCjk+KGVILYYzrGd7Yc81rDmbmU8F6V4s+CgCSkxvreTo
	 k+NKq7RmC2VCrhrzd0AZtr4uCuxf8rnwK5xsg/HuoYXCX5CkzBjI/fWXRG6ZvZ+OWJ
	 acjNN/XRGVxI6aL4k2MfOSavh4GwUsgIQsmlDW+qq16lcVtIHts0cTINRcyCSEH+i5
	 ftklzo5xeuoCxz6tL/EmVmGam7fb+lpLsvccxytP0CyuztF6npj8kGuBQfZ1jh6wMm
	 Y0UKM7QL2XCVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860276;
	bh=RTWmlxaQ2Ha8YBAMirwSslA1bBfEFfgbfyLjXOotjxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UT8rqi6J1YiHZlnIOAe+kXxvpC83Q1kPlU2nKqnrPhE5TEuy4WEF8Q6HPsHC2EJg8
	 gvneYFxehO8OzIPNCZdlEj/X9VC9SGJ3gv7QZihJHdi4krY7c2gESDSWKb/MS0HITb
	 9uV1x3uJgriHRjT4UB+6PCLHiMeuiPViRxMG2BA9TqNqGIqZn1qsIbIPogSSMZp6Cp
	 Kdjb476AAp4kE8toW/stN3pS3rIHGdJCgLhF8Zi+yhobP8RWFI+lHbc3dAx5U3RRw8
	 VI2f0mdkX9sJ4jP+4pyhlAIFFbBk5WysvY0NAr64B8Tk4qDv38eciPBNoPp/I0mvpd
	 YI8MGZwo+YYNA==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e973
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=_bInhHkTttLfAsG6xnIA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 92c18fbd5a78b46c849ed6c393c66167:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 06/23] Squashfs: convert SQUASHFS_ID_* to inline functions
Date: Wed,  9 Dec 2026 23:50:32 +0000
Message-ID: <20261209235049.821595-7-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfPaJ3KmN6icOaeBTaM713AHJ42wB5niviOggIwms1KcoTRLlOEXK5Pssi2LxrfW7oEpbXrBdc5is1HOwOFcRpSKvXeSMBVbtTM3+vk14nFVvKNY5IQ2y
 8OHhpcNdQQH9IR1VqC3TN8AQ/N9KI47egzzsqeo3DNfoUJ8IpaRMu6LJw7HxHFStb+3ubp89ho1STYjULYKiEccFi/Q24Fl2MJtZQgqDgBvmu29uCyFPWjHi
 ITLvb783Nd1JHK9Y+3HnSebtDb2FglH7/C16U32QJ4xgReeYHH04N9op4qXGIEto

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
 fs/squashfs/id.c               |  9 +++++----
 fs/squashfs/squashfs_fs.h      | 15 ---------------
 fs/squashfs/squashfs_helpers.h | 27 +++++++++++++++++++++++++++
 3 files changed, 32 insertions(+), 19 deletions(-)

diff --git a/fs/squashfs/id.c b/fs/squashfs/id.c
index ea5387679723..5630f5ec159a 100644
--- a/fs/squashfs/id.c
+++ b/fs/squashfs/id.c
@@ -24,6 +24,7 @@
 
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 
 /*
@@ -33,8 +34,8 @@ int squashfs_get_id(struct super_block *sb, unsigned int index,
 					unsigned int *id)
 {
 	struct squashfs_sb_info *msblk = sb->s_fs_info;
-	int block = SQUASHFS_ID_BLOCK(index);
-	int offset = SQUASHFS_ID_BLOCK_OFFSET(index);
+	int block = squashfs_id_block(index);
+	int offset = squashfs_id_block_offset(index);
 	u64 start_block;
 	__le32 disk_id;
 	int err;
@@ -60,8 +61,8 @@ int squashfs_get_id(struct super_block *sb, unsigned int index,
 __le64 *squashfs_read_id_index_table(struct super_block *sb,
 		u64 id_table_start, u64 next_table, unsigned short no_ids)
 {
-	unsigned int length = SQUASHFS_ID_BLOCK_BYTES(no_ids);
-	unsigned int indexes = SQUASHFS_ID_BLOCKS(no_ids);
+	unsigned int length = squashfs_id_block_bytes(no_ids);
+	unsigned int indexes = squashfs_id_blocks(no_ids);
 	int n;
 	__le64 *table;
 	u64 start, end;
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index 89b998f57a2b..25dd89a2c6ad 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -107,21 +107,6 @@ static inline int squashfs_block_size(__le32 raw)
 	return (size >> 25) ? -EIO : size;
 }
 
-/* uid/gid lookup table defines */
-#define SQUASHFS_ID_BYTES(A)		((A) * sizeof(unsigned int))
-
-#define SQUASHFS_ID_BLOCK(A)		(SQUASHFS_ID_BYTES(A) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_ID_BLOCK_OFFSET(A)	(SQUASHFS_ID_BYTES(A) % \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_ID_BLOCKS(A)		((SQUASHFS_ID_BYTES(A) + \
-					SQUASHFS_METADATA_SIZE - 1) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_ID_BLOCK_BYTES(A)	(SQUASHFS_ID_BLOCKS(A) *\
-					sizeof(u64))
 /* xattr id lookup table defines */
 #define SQUASHFS_XATTR_BYTES(A)		(((u64) (A)) * sizeof(struct squashfs_xattr_id))
 
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index aafc75a3a435..b9c517a50642 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -105,4 +105,31 @@ static inline s32 squashfs_lookup_block_bytes(u32 inodes)
 {
 	return squashfs_lookup_blocks(inodes) * sizeof(long long);
 }
+
+/* uid lookup table defines */
+static inline s32 squashfs_id_bytes(u16 ids)
+{
+	return (s32) ids * sizeof(unsigned int);
+}
+
+static inline s32 squashfs_id_block(u16 ids)
+{
+	return squashfs_id_bytes(ids) / SQUASHFS_METADATA_SIZE;
+}
+
+static inline s16 squashfs_id_block_offset(u16 ids)
+{
+	return squashfs_id_bytes(ids) % SQUASHFS_METADATA_SIZE;
+}
+
+static inline s8 squashfs_id_blocks(u16 ids)
+{
+	return (squashfs_id_bytes(ids) + (SQUASHFS_METADATA_SIZE - 1)) /
+		SQUASHFS_METADATA_SIZE;
+}
+
+static inline s16 squashfs_id_block_bytes(u16 ids)
+{
+	return squashfs_id_blocks(ids) * sizeof(long long);
+}
 #endif
-- 
2.47.3

