Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571900;
	b=e6L4mqyboeFzp5vX0g1pHC+BKEM1HjgZmy2w831Ooxx4rMreWSQ7pbzFVIezYfbksGrp
	 /8GcqzXzeKPKNdV6YCyzEw4THomgrzNeI+cLbZW9MktsoC3hVDrfoUj3tUDiUDLYfr3Gw
	 9o1ALFcLSoZzVpKqfTQ7v2lAfDK2JPSs+s1qTljgJMcUC9j/5lacm9v4ZXFmAC5bnxKJQ
	 TEzktFIpUa4lVmfn7rMvaJ4EyAwRtEuD8dcyZuzQhPWqkWTgacGswaB394clfrbyvGP68
	 /zO/kw8iIyqvTMq+56yYWOEwCFf8OwbScRXwu+dUIe7KIvYdvDDfuHsmMzKcI5dg/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
	b=sn+d8w95GWjq7VAhl2u76fvgiL1xZHTN1gCOKgq6B6GGGg/3gPgnzLzohQvXf672gwf9
	 4RAE4v1SCel9C+NbgUmRurepiLtlfmBFaoS7amHShm6xHGnXSMn+Uo0WGhRuv2PSN8ErW
	 jSqhaTyykpsAN4gdcTSNwpScn2oeGYvu+cTtUlKj8AN+YONurIp301+LevMgq/DLt0Aea
	 X7tOJyRS9pTrIhvMQ0I2M3gyVSOSTiGQbAKLG6YymTxm/oXKWi3psPikPnfCsAcTsprjk
	 kDJCVxfYElv9deBFeTYwsMMZt05Y19B8eY/psEd8zBlBRQl2FTsvHH7Syt2AjFSA8uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=j3b2aGhJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47425606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=j3b2aGhJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5626647eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796571899; x=1797176699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
        b=j3b2aGhJ1V7cR0szKTx/V4nqgQ3GLr8UYFL9dIvOXk1+0szTWrovMy+Z5OnWf0gcU5
         +tzezsIY+6/q2rCZZ7QDMpw+sk+gn/BryvAdvtI8KE75uLSHPpODN1RUvHQzUGuufp6c
         U6dUXd5Jp90btpaRvh1OzZznhG48PPGT2giGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571899; x=1797176699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
        b=EhJow0UcfUOf5fPpF8Oaf3+19lxWoDCnwyWcgQ8nWJ6T56dDnWTUBwk5FM0yvI3q7S
         0jtgyRWL831KfXNQF/XCtzj2Cf2gWokivB772c3kOwvBwwDW0rRW7SvBdeprXCWXYJkv
         HIcQWx1xozLP6mxTXimo4KWVO9Q9Fkab8goBCLV0LzGk9Qf0X/eVGokNEyk5lqgs4lbt
         N5M9VyZreJZU80dCAj4OqjE56BJLN59volipanmCDWMdjkesD+kyfYc4LZe/46Q0fTTM
         Jvbdxgfd7oSB4Ixe19JBkx8tscxXiWYUaVBd7SOuAI4DhVPk8HWVOMgmu5AslyjWPMjz
         BC5g==
X-Forwarded-Encrypted: i=1; AL+hErEz59qP3T+ZWbrcCnUPoptxMDwC+js8CQXTQXAajpDA9WS3Q1GUP1d0uiZWkZzmEgTF6skCt9CxbCziNQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLKuy/zx2ma9MPxk7Ywrx+UziFy0TIe8bw3SFiAmDtcylfpoNr
	RKMOabLLBUhg1B7kZ6P59JhTgnATJuD3Dyy1scXX8WddwklH/NUgL2PCjyZceTdtnmU=
X-Gm-Gg: AZFdTZfmb6tiWymUnyas4JNlo+fMDvp/hPw34cFrq2aaGNHqNv1Uvzt0i2oEwrviLxn
	/BkDum+DhYpnTwkCmO7vZ/sRkCN/XDBVKJFHqm+iwAgvtibUQk9F8rL1DzwKqybkiGE/HhJWtvE
	P/Fwur1tLbfofyVqv77uW8jhLpDQ/3Sn1uhJ3mMDgeHJeAzntNcKEUoKa5BIW2ufxZ98okfxO2l
	MZwJJLnJ5i+oUJAgmmFVMOu0FdwBPW90YS1ICHx9oFqvGIeIoAjCXo33YTAWILI60L4HKNF6Pqx
	vMYQhbi/rJF5avxfGjTgN/y2jm0rg4R3IW2M25p23LvdaN1axvsWKBBRv46i1e8fCORXicBADNa
	D7DOgWLAnGRLo70GsqUJhMGxW0PFP6zgfYNcvIfePOVzCGVBK1edOCmZole18l9AX9MZ9hANvOn
	IggQfe4sVtoNdU9bjOteY0Xw0hyUu1y4xMnGHA6se7DSlHnGVdBOQeQnO6PRn88eW+dBXY6SM1b
	8zyjf2SoMUPjx8cBXoKsbCvffRQWyfbq15L48Gklgh4vkWfnHbbIuwselveBdnPHDFoYR1lJ8fQ
	gHys52Sn/3UEKlfOvFUJ43TUFtnxZMOYMKhau1yCuGr+J2UNZ2G77M/mSrntRZgCyVC32ExaIWj
	olsVsk2LwGYdQ7B1QwY3eINCr2q8r0r0tXwCqtkiqZ9B01vXr1TK78LbBKtTtlGNN
X-Received: by 2002:a05:7301:6197:10b0:389:9e26:4c7e with SMTP id 5a478bee46e88-3899e265424mr72870eec.11.1796571899314;
        Sun, 06 Dec 2026 07:44:59 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm35352210eec.19.2026.12.06.07.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:44:58 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the length of a log item's first region in recovery
Date: Sun,  6 Dec 2026 21:14:54 +0530
Message-Id: <20261206154454.1541994-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-item-short-region.20261206@iiitd.ac.in>
References: <xfs-log-item-short-region.20261206@iiitd.ac.in>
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

xlog_recover_add_to_trans() reads the size field of the first region
of each log item to size the item's region array, and ITEM_TYPE()
reads the type field from the same region when the transaction
commits.  Both fields are in the first 32 bits of every log item
format, and the comment above the function relies on a region having
both or neither, but nothing checks it: the region is copied into an
allocation of its own length, and a crafted log can make it 1 to 3
bytes long, leaving the size field partly or wholly past the end.
Mounting such an image:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_add_to_trans+0xd6/0x570
  Read of size 2 at addr ffff88801efef042 by task poc/9450
   xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2225)
   xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2313)
   xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2465)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 0 bytes to the right of
   allocated 2-byte region (kmalloc-8, xlog_recover_add_to_trans())

The kernel writes every region in whole 32-bit words and does not
split one before its first word, so only a corrupt log has such a
region.  Reject a first region shorter than the type and size fields
before reading them, as commit 2094dab19d45 ("xfs: fail recovery on a
committed log item with no regions") did for an item with no region.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-item-short-region.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log whose newest large record is rewritten to hold one
ATTRI transaction, the item's first region cut short, the record CRC
recomputed:

  before   a first region of 1, 2 or 3 bytes: KASAN at :2225 in 7 of
           7 runs (the fuzzer's three programs included)
  after    no report in two boots that each ran all six programs; the
           mount fails with EUCLEAN and the message added.  A 4-byte
           region passes the check and the ATTRI handler rejects the
           item for its length, as before
  control  the region at its logged 40 bytes: both kernels replay the
           item and mount

This is the patch that our report on buffer log item regions,
<xfs-log-buf-regions.20261206@iiitd.ac.in>, offered for this read.

 fs/xfs/xfs_log_recover.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 457617979668..535cc4033749 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -2222,6 +2222,22 @@ xlog_recover_add_to_trans(
 	}
 
 	if (item->ri_total == 0) {		/* first region to be added */
+		/*
+		 * The type and size of every log item format are its first 32
+		 * bits (see above), and both are read from this region: the
+		 * size just below, the type by ITEM_TYPE() when the transaction
+		 * commits.  A region too short to hold them is corrupt.
+		 */
+		if (XFS_IS_CORRUPT(log->l_mp,
+				   len < offsetofend(struct xfs_inode_log_format,
+						     ilf_size))) {
+			xfs_warn(log->l_mp,
+				 "%s: log item format too short (%d bytes)",
+				 __func__, len);
+			kvfree(ptr);
+			return -EFSCORRUPTED;
+		}
+
 		if (in_f->ilf_size == 0 ||
 		    in_f->ilf_size > XLOG_MAX_REGIONS_IN_ITEM) {
 			xfs_warn(log->l_mp,
-- 
2.34.1

