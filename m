Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860286;
	b=S/6mjXCsAo6SX2OugfndrwbAFnXgaJrkIAlngm6t6yLcJPreWE57VA8cszVMec3Pzyq5
	 LHUGpY7XL19OWcFJaUTAgkHZpQcfTd8DnQGHhdfHoTIQt9iGtDjUrXbzDJ4y8J+1BQnnF
	 sCjKywP6XCcfkulTw9FHWyIzQEwTPZcZBMtYG3MGJUowj7vN11+LyPrbuAvqICleHX5xf
	 gNgl2Blif67uxiZzVBgiWEiTd77VRMpVxbvbOzyLKr5bG+bAxtcB+KJCuN/MM9dMTrHmk
	 cbSplhWsGxZaeZ1VvJo+6bLYlnfAnJ4WZDg5WPE3YROypInEP7btG50CObC0BEQnEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860286;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=wys9Wx99ZC2EDRSVcGeNB0fz3DNJiTOwnUvw3iVwC5w=;
	b=p3YMNX6Xg/fKa+rViVUYFcqWOSqu11Icj912ge4FHa1Kws1RUw0uuwezuHpB2TCH+6Cc
	 PljPH0ucndCrtTOJX3v/R/gYOonDuXydrLmR2nUSgv+0jfHsY1Dj4v0RRNyFlY+ECI85j
	 S+wxDHF9av4RhKWzbApbTTUlzBPLfzZjwcxZqeteynXtazjqQJUTf43B3BGVeeGP2NR9F
	 VDQS9kv6RY4mgMZd1A1TNxv14eq8QQH9p2sRD0zxDYzP6syno+oOL9g9PTG2OGY+uWx28
	 nO2k0xLXqWspUdbAtILFRGqySFbEYKoOdUdMBu0o/xvbwd8R1QHsEjIXTIgZCcIAdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=O+GgaEfJ;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=ajCRYOAp;
	arc=none smtp.remote-ip=188.121.53.85
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EAC606A68E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EAC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=O+GgaEfJ;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=ajCRYOAp
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRGxFYOE; Wed, 09 Dec 2026 23:51:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860272;
	bh=wys9Wx99ZC2EDRSVcGeNB0fz3DNJiTOwnUvw3iVwC5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O+GgaEfJYV2lWBUMgXkZ9rozCmmOMSxWcFE0unQtJlcx1udCWUfmpdyLsLcD/CEd8
	 sLAUAdVRXRL6YJXRCma12hZzmHtbOYnjsC3c7QPNQJEbToFdX0ybwMcJIgk9+hjyfW
	 I6Fuib8nLNERXL6mE7e+dQrt7ZRjWvAbV0jC2ItnJcse5I753FaWp9CF//yH8ZnjL+
	 2hDQRwCglAAZmBTwbz7Hw/6g8RzpqzKcYS6RxsbhuTemupMPCsPtnT9Sgiu9DAbh/n
	 u14FFnf+paWtX3lc2k47lTpjAYO0o5LiQ1KaXP0hluTCZkJzSzuTWVLTmqzUnopDWc
	 wyXvdwKIiqk+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860272;
	bh=wys9Wx99ZC2EDRSVcGeNB0fz3DNJiTOwnUvw3iVwC5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajCRYOApdT9iscc18VhWXDT9Vtmmy86rAV+cT2QPRJFdTe0YWydnX5EP+Ne34cXOk
	 ksCPXxRnrqw9A9yUTSiQfDuDWW5TPJ3cccnocWp0PWC2xb/bSmOvXxre0A9Dyv7oW4
	 OTeCxYCvxhBLU/t2rdqb0opK3vXiDW2QKcs49tU46JuT+NwEWJVxO5QynHFZlsYy1h
	 EgnE8ePEtiAx2yeJJf8qc/AKL8kM7le1NcVepm7bjHhDKbmcVfQf8GyNJLu8NWSJ/a
	 GFprKbNxRwyW13PHMuWbSmJdEqvWGcQ1OcDBps1f8NmJyYkuUZafT1e/DjGXfgl6m0
	 8plJ7mDkt2t8A==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e96f
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=1h8doul4msz9IIiYaa0A:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 82c2fb436550d58187233ac9cb4803eb:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 04/23] Squashfs: convert SQUASHFS_FRAGMENT_* to inline functions
Date: Wed,  9 Dec 2026 23:50:30 +0000
Message-ID: <20261209235049.821595-5-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfP2P2Km1eCMKh/MrKwolqMPBrUiYigv4jQFqLF3ylgtr6f9zwCl6PRX1e2EsIKzUH1qbKzVyZPdQSBU8zrDafUqstAPxcIjJr8+L8VcRuHkCh2Lpq1ml
 J/YpkHehwCjArbbvOgmHEGmHpP1Sm3PsyUXnCuPy46+0okd9ZdTlH3cg57kS90+EwgbNzEQ4SEbmjWKd8QI0uqt683BtbRLoBySlPvyzPns25U0gqozL1WrZ
 lmfu6e3VtFbDTaS2yy3+7rJZ8d38cgCeZjE8kywRZ5jqDiabQmES4L4dVKWQlTrK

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
 fs/squashfs/fragment.c         |  7 ++++---
 fs/squashfs/squashfs_fs.h      | 17 -----------------
 fs/squashfs/squashfs_helpers.h | 27 +++++++++++++++++++++++++++
 3 files changed, 31 insertions(+), 20 deletions(-)

diff --git a/fs/squashfs/fragment.c b/fs/squashfs/fragment.c
index 49602b9a42e1..e945d045d55e 100644
--- a/fs/squashfs/fragment.c
+++ b/fs/squashfs/fragment.c
@@ -26,6 +26,7 @@
 
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 
 /*
@@ -42,8 +43,8 @@ int squashfs_frag_lookup(struct super_block *sb, unsigned int fragment,
 
 	if (fragment >= msblk->fragments)
 		return -EIO;
-	block = SQUASHFS_FRAGMENT_INDEX(fragment);
-	offset = SQUASHFS_FRAGMENT_INDEX_OFFSET(fragment);
+	block = squashfs_fragment_index(fragment);
+	offset = squashfs_fragment_index_offset(fragment);
 
 	start_block = le64_to_cpu(msblk->fragment_index[block]);
 
@@ -63,7 +64,7 @@ int squashfs_frag_lookup(struct super_block *sb, unsigned int fragment,
 __le64 *squashfs_read_fragment_index_table(struct super_block *sb,
 	u64 fragment_table_start, u64 next_table, unsigned int fragments)
 {
-	unsigned int length = SQUASHFS_FRAGMENT_INDEX_BYTES(fragments);
+	unsigned int length = squashfs_fragment_index_bytes(fragments);
 	__le64 *table;
 
 	/*
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index 6d993531a5df..3dbd174b5f21 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -107,23 +107,6 @@ static inline int squashfs_block_size(__le32 raw)
 	return (size >> 25) ? -EIO : size;
 }
 
-/* fragment and fragment table defines */
-#define SQUASHFS_FRAGMENT_BYTES(A)	\
-				((A) * sizeof(struct squashfs_fragment_entry))
-
-#define SQUASHFS_FRAGMENT_INDEX(A)	(SQUASHFS_FRAGMENT_BYTES(A) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_FRAGMENT_INDEX_OFFSET(A)	(SQUASHFS_FRAGMENT_BYTES(A) % \
-						SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_FRAGMENT_INDEXES(A)	((SQUASHFS_FRAGMENT_BYTES(A) + \
-					SQUASHFS_METADATA_SIZE - 1) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_FRAGMENT_INDEX_BYTES(A)	(SQUASHFS_FRAGMENT_INDEXES(A) *\
-						sizeof(u64))
-
 /* inode lookup table defines */
 #define SQUASHFS_LOOKUP_BYTES(A)	((A) * sizeof(u64))
 
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index afef13cd6dc0..b99ca67c729a 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -51,4 +51,31 @@ static inline s64 squashfs_mkinode(u32 start, u16 offset)
 {
 	return ((s64)start << 16) | offset;
 }
+
+/* fragment and fragment table defines */
+static inline s64 squashfs_fragment_bytes(u32 fragments)
+{
+	return fragments * sizeof(struct squashfs_fragment_entry);
+}
+
+static inline s32 squashfs_fragment_index(u32 fragments)
+{
+	return squashfs_fragment_bytes(fragments) / SQUASHFS_METADATA_SIZE;
+}
+
+static inline s16 squashfs_fragment_index_offset(u32 fragments)
+{
+	return squashfs_fragment_bytes(fragments) % SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_fragment_indexes(u32 fragments)
+{
+	return (squashfs_fragment_bytes(fragments) + (SQUASHFS_METADATA_SIZE - 1)) /
+		SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_fragment_index_bytes(u32 fragments)
+{
+	return squashfs_fragment_indexes(fragments) * sizeof(long long);
+}
 #endif
-- 
2.47.3

