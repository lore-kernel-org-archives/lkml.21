Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653872;
	b=puOLj1a9YbeB6KWR8s9NEoKSsgQfOvZzwnmNsT3kDln3bx6JI8P1AszGlRTlrZi83mcW
	 9QAKgKnzXIpemJx4Lw7Q98jj8U2pcidmbrMs0gda7b6xPkdVnCIckvtvV41SMTHSUju6X
	 GnoBQeptSZcZAPSIUukQG/YYGRA5eBwiCmGrBiwHp9FSXcCL491fWyB4p7FdGcPSaARgx
	 8NUO45Z6UT3k6srvBJo8wHiGQBvyIzIY2iBYyr3Q9+Fqf6+X2XWWTBIBx/R0IiWD/ElmP
	 BgqllsWcGzwZy9f/4oaau7mPmzBGnxbKB1a9KqVMLuut6/fEsXiZ/8Nj2xA0b1xFndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
	b=DDy9455m+koqdK72dNqzVTpYE1k1eYxcXbK2zqfrbwXgYNmvCr501z0XkyOPKRRpxDBy
	 orSxqcIzyFRcYUvQ0+IaQC8Ltnx441W7IUPOKFwpO9OgS0HErs2MjCvs2znZnvVSJvdpE
	 3Tdes3uOxxayKxsFYfl8lrCBX8+2V8yKtt3Lz67yCo6+QXkn6holFbRiT0P9yxvzAttql
	 9PWo+FDM59AhF442DQzWI3wAgtdIbJOywLa/JqS2B9LAnkW5+Yp8jQAqvGDTCuds0gurN
	 N9d+BLRMxFCOJpiYtqcm8DMHgJWsJ6BXyrTLBM0+UeR1eNx1mQuTUZoajq7W5bvXzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=IGBWKiBJ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DE0606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DE0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=IGBWKiBJ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so3455156c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796653871; x=1797258671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
        b=IGBWKiBJyq0qoi3U8rFQ0965yGIBMC1LJnkcQiqAiPzz/BBEV/B9WJhoyZoag+kcOk
         Twt+9iD27mIRG+Yw2423R6TDWwEzIK7soDZRnCWIkXlzdTiZphE6YM8oPS7XtbRrsNZ1
         NQpGIW/1tKboLytQ/wjlvEda+jRpmUo3FReVU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653871; x=1797258671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
        b=sdRNrYrvYMdAvhwkeFRYRkgN3TtqkDX1wKDpl0mqbJVoDHZz1vVnTq4NdZUXkozBa3
         OGn4oV5Zk+nFkHF39nHxoZzwSs9PijpkbEWItzRMQ1H7yTQj0hyYlzGnvRallfsx/U6H
         peEVDkBR112ycH5vHSc1hNzzHKDTpW4FJvb3YMls/sjDu8UEUF2XutY5WFhQo/4qLQ5Z
         5OYz4FB/PiSkCFalMQFKs8iV20dTyDhyY5NIqaeIx5PwPCTORL6NK4IPA5O2DCw6x9qv
         plHlbv5KUQGi82sBtylwxsk9eu9GsIzIToaWBHXNVMjaTTjyx3IbB67cNEQ86bCLRLbY
         LcDw==
X-Gm-Message-State: AB4q+uFRwQVBbH5lxgYaies1OQEqwSVUKneMaaCk5JwYIcjYwSUqmm24
	0MCRuOQGmL+vTkKlbsORh0b4Ihv1gbLFSdRJDmg4lBOwnigE5L1+zyXl7kLKpnjf1U0=
X-Gm-Gg: AZFdTZeD9RH13NJjfmlXUkgw1oyCdGziDpLLnDgHNb9muImS3eQkzG2rSdZJh9bdpvj
	ikyxr7n7mTbmQrsPktJgYMRVyjIlIy9vIGPzK6y1exy5xkUzHs3IeDHD9tVo0b6rS19WQezPxBC
	C9XhaDmZvny0DOGGXPSCQn5YpHs913U0aEB84WXmwbP2MNPKt/32tB2Iy88Dkn6jRVF6FrGRCft
	XN3iT33wvX+pPhmalKlu3JZmhmcInvnWAFfvFriZ7KsdqYo6KZ1fWBJjRApqifhLSnTxBN0Fju5
	KGflwDYhbSmAQW0LfmDnApRshvOGZ2fbYy2iR5n5WdUO2Z4qxFbb5gcpPEosA3sBmwA9P3iNioc
	GHfoa9PPkG4+PxST5nfBeY3EDKsn6DiosA3cV8xqrGMatRlJbCLSYo+gw11Lls8jfmZcuDYyC0i
	CXY7anWG6LITo+kO9h85WqNQ006IMe0Jx6ZUcIsXrIPq7oecqk/yNoTDYSdTtL0T3HLlEClnMIx
	Bg8hL+O95ntdCzOuZQiWJ68x1CzlaJQY5uO1uu8c3iphRTRUYHYK9TGN1Pjpy6bgd7jqiqVkiIY
	3W/5v5H9reLJqd4efET0Q9xU60SNbLSjl7WYv6tXAIgEzsI7af3vXSlc1kq8uC3knCcC+wvMctp
	VwIxQbkSMrK7YkrAEO7TNZ/eGCNCF9ZISzCLLXTbx1zSUGt8GNcdVvCbR10DyL00W
X-Received: by 2002:a05:693c:65d1:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38751fe5019mr10035160eec.3.1796653870458;
        Mon, 07 Dec 2026 06:31:10 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm66161746eec.10.2026.12.07.06.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:31:10 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: free the stream name only in ntfs_free_inode()
Date: Mon,  7 Dec 2026 20:01:05 +0530
Message-Id: <20261207143105.2695891-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ntfs_test_inode() compares the stream name of a lookup with
ni->file.ads.name of each hashed inode with the same number.
find_inode() calls it before it checks I_FREEING, and evict() unhashes
the inode only after ->evict_inode(), where ni_clear() frees ads.name
and sets it to NULL, leaving ads.len set.  A lookup of a stream that
runs while another stream of the same file, with a name of the same
length, is evicted therefore reads the freed name or passes NULL to
memcmp().  Unlinking a stream evicts it.  Two threads, one creating
and unlinking streams of a file and one opening missing streams of it,
got this within seconds, and then a NULL pointer dereference oops:

  BUG: KASAN: slab-use-after-free in memcmp+0x7b/0xb0
  Read of size 8 at addr ffff88804c96d0c0 by task p/9511
   memcmp (lib/string.c:665)
   ntfs_test_inode (fs/ntfs3/inode.c:674)
   find_inode (fs/inode.c:1060)
   iget5_locked (fs/inode.c:1399)
   ntfs_iget5_flags (fs/ntfs3/inode.c:710)
  Freed by task 9513:
   ni_clear (fs/ntfs3/frecord.c:135)
   evict (fs/inode.c:829)
   iput (fs/inode.c:2051)
   filename_unlinkat (fs/namei.c:5741)

Free ads.name in ntfs_free_inode() instead, which runs after the inode
has left the hash and an RCU grace period has passed.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 and fs/inode.c identical
to mainline c3500c5ef648; the patch also applies to next-20261204).
The two-thread test above: the reports and the oops in its first run in
2 of 2 boots before, nothing in 5 runs (100000 unlinks) after.  A
drop_caches variant: 5 of 20 runs before, 0 of 20 after, same output.
Reproducer available on request.

 fs/ntfs3/frecord.c | 3 +--
 fs/ntfs3/super.c   | 6 ++++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..c0150f808e24 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -132,8 +132,7 @@ void ni_clear(struct ntfs_inode *ni)
 			ni->file.offs_folio = NULL;
 		}
 #endif
-		kfree(ni->file.ads.name);
-		ni->file.ads.name = NULL;
+		/* ads.name is freed in ntfs_free_inode(). */
 	}
 
 	if (ni->base && ni->base != ni) {
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 29aabdc8a801..2a2ea8c02b68 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -692,6 +692,12 @@ static void ntfs_free_inode(struct inode *inode)
 {
 	struct ntfs_inode *ni = ntfs_i(inode);
 
+	/*
+	 * Not in ni_clear(): ntfs_test_inode() compares ads.name for as
+	 * long as the inode is hashed, i.e. until after ->evict_inode().
+	 */
+	if (!(ni->ni_flags & NI_FLAG_DIR))
+		kfree(ni->file.ads.name);
 	mutex_destroy(&ni->ni_lock);
 	kmem_cache_free(ntfs_inode_cachep, ni);
 }
-- 
2.34.1

