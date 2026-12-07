Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651842;
	b=tUkRbnaH/Uy5fnpPwUTCYlRH66vHNOY8hXCpwTLAxKjFceoQcY0jjgu1JUkLubMeS5Zl
	 UoZfdrrxdXbTgesFtRG1VdMCII7vgLpB7QHhzuyF1M+urStNhCfrOKWcFcbPYuW8gsw/c
	 4uzoJ6crkPzwsI/Do+jKRFllQwyR4V1I8KNlxL6xUiNAVBJ066VD009dJVD8gx21GNoiI
	 OZkN+PpgkiK10CCmZZ4ANoXHoPmAbAjesDqmdZ6mZQlsc0Q64UYpyQIe5T3lyvmE5MR9U
	 KznVqCqiKM7tQ9M9XQEK3y6xDPhtv1jrEPSvmD9//IY45kdhbjZS7I4N2UhXmwJ3XOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dzh0dZ6NnB9hTqIOjbG2qwarHcXc0AYppg9l7vOycfQ=;
	b=ijuA4dZk5k8uhxfgPOxRHVeWRdWDknasl86nuFpRfs4/vVbopqp2zhSa2cWEIIqNHVnF
	 bIjjalIFneOnyuXwvzd/guQJtKved9LxLYhUVkGk8MTf+ih/mPllmFUdtTC0LCmOqDE0d
	 p+XJ9l8/4Xl/y3wQ1OQ3YOUCVfKTSdvFrqStTjGQc9/lHskLrp2Vek+E/467DuUZZjOYn
	 ebYWMCQBw3dsvRiGhXTRMcCnWxeEBGk8L7l1UuqVGrUhH1BzN05fO9gCGhvF+WUAAt7P3
	 HFH+bwioYgNbV5D3rO5/LCBsH1BRK4g+8paurg/aAmRwTarIeBLVEABKh7gLiaqh8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="aNl9hVR/";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A291F606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A291F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=aNl9hVR/
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2073575a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796651841; x=1797256641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dzh0dZ6NnB9hTqIOjbG2qwarHcXc0AYppg9l7vOycfQ=;
        b=aNl9hVR/2/ckcctKVWLzFfcABTKMgmYR4qwMC0UsZjpdEtDB1DkgRiQdH93a2hkQBt
         TBC0a3XhnIF6hqM/BFpURjv1X9SJjNyjC+jTHOPiwP2YZkzHkrqr6Jwmp9Rd7eGyotfl
         a783w/1ivqj1QwQKcJRQ+xk5cAt5h3MS3r1wk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651841; x=1797256641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzh0dZ6NnB9hTqIOjbG2qwarHcXc0AYppg9l7vOycfQ=;
        b=SUXOyXcc6DdJzncifELrNk+qpQPHTJ9W0nSVlMmMYU6IM/LPe2gjdewxpsyjAK7LfO
         vIzUOwjZ9XtXoj+AURnVVQrVjmGlA73qHcPWwX37cmQI9rwf5G1hcbGRnJQVFsHqhzNU
         ar81Cu6lHJoqU0SZpFV6pUa2T/3uWxyCBvrjNqoYNe4RQhd3vvS35dYCE/C5V0q1ucGH
         8t0mzVZEKGldt4S3r+8yk8JWJlDnnNH2sTD2qus/0075QjTqGXb+pforFQGMYPEtVRFF
         tWVfSZpKWkOsWYxuYDXWYLbIqNfKyvSzuis6WD4zB0+mq+A5dr76HlM5BizvX67Jx+/M
         O35A==
X-Forwarded-Encrypted: i=1; AL+hErElEqnkLRxhiG1CyQml436/LI9wQJBBzY+QnjzoNqGKIkMg0A046BrteWPN0X9p0gcrvcbnwKDo1isTmk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoYmOGH06pHxqDxNM4+uQ2TVxteiAHN989kMdh4Bp2ScZS5siP
	+x7WRsXB0F5oXiyddm94cpOKcLPvpW2kPqcUAAbvc5jYpRcwXBo/XJK64x3AZ8OJ/rE=
X-Gm-Gg: AZFdTZdIoOlBmboQ+lHXLMrIY/7kksEqvOTEKa7DRdjDIqy/xbF0kDhGMS3l73mwjBw
	Say2L2GanZTwtdAco7YBYLJ8UVDAZ1hlQIbEwmn2hz20vXrsdwB4McR4p0ljP4LQoEYqfLq93es
	GPZlUKvFpfAvPFksBC3E8Z+pTeEqfHiiu8jHHkhychvu1KKtzhlBmk6grq6j9JccxXEHHiqNHLI
	o9oY48jjAkmGPdM4Z+fdTJnqJPrTX8LhpB16t2msVKKG3Utt4ngGMl0qqg58JEYDbOVZioW5ljf
	YQ/fOaJ995rmKH539bn7IZSJizJFNR/z4w/M9hveSPQJGgebyb8YS+ZglDEOqrkooQDNdM0aGZw
	vL5HZ93QNCtv1O5Td+fjlczBhVAjv4X5efqN7U4kawNXULQDUr9uONVrfq6Z1r4qHbJSQd21fck
	dSNL6N/rJn0tOCoQk6NipJFvL1igtUX6aoq7h7NFRD+AFYKa0V5Z9vr22XZOtQ+LinQK1phBh8L
	QQkOciepPJeEHjDbCSTzieZ5iWu1pnEubwL6mShwWC/jrKXuiZlNQzvQUWXcWemlDxrSWGLGYqW
	ocWtCD3SU2G6FHQn73jt9CpIPd+s5ngAs5JYyKQ46/4TnvNzbQOy5wAt0rVd99yEPMQxzSZx+hn
	1Ozeq/hUlzkJjJMNuuCFEqllgoofL83kTDMeKIc26IBjcM+661Wb6BUH7sofMhmDe
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr9300735a91.4.1796651840680;
        Mon, 07 Dec 2026 05:57:20 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm22746504a91.5.2026.12.07.05.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:57:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v3] ext4: check a cached xattr block before comparing it for sharing
Date: Mon,  7 Dec 2026 19:27:14 +0530
Message-Id: <20261207135714.2574316-1-piyus@iiitd.ac.in>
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

ext4_xattr_block_cache_find() reads each block the mbcache offers with
ext4_sb_bread() and hands it to ext4_xattr_cmp(), which memcmp()s the
values at the candidate's own e_value_offs.  The mbcache entry outlives
the buffer: once the clean buffer has been reclaimed, the block is read
from disk again and nothing checks that copy.  If the block has changed
on disk meanwhile - on a crafted image where a file's extent points at
it, by a write to that file - e_value_offs can be anything up to 65535:

  BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
  Read of size 8 at addr ffff888027cfa3c0 by task poc/9468
   memcmp (lib/string.c:665)
   ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
   ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
   ext4_xattr_block_set (fs/ext4/xattr.c:2074)
   ext4_xattr_set_handle (fs/ext4/xattr.c:2518)

Check the candidate with ext4_xattr_check_block() first.  If that
fails, clear MBE_REUSABLE_B so that later lookups skip the block, and go
on to the next candidate, as ext4_xattr_inode_cache_find() does with a
bad EA inode.  Failing the setxattr() instead is not safe: the caller
may already have changed its own block in place, and its error path
would leave that change in the transaction and drop the reference on an
EA inode the block now holds.  Only when the error has stopped the
filesystem is it returned.  Mark the blocks that ext4_xattr_block_set()
writes itself as verified, as ext4_ext_grow_indepth() does, so that a
block still in memory only gets the header test.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v3: skip a candidate that fails the check rather than fail the
setxattr(), which could keep an in-place change of the caller's own
block while dropping an EA inode's reference (Sashiko's review of v2).
v2: https://lore.kernel.org/r/20261207112652.2350490-1-piyus@iiitd.ac.in/
Tested on d70570cf8003: an in-place setxattr() meeting the bad block
fails with EUCLEAN on v2 yet keeps the change, and e2fsck finds an EA
inode with ref count 1 for 2 users; on v3 it succeeds with neither.
v2's tests in 2 boots: no KASAN.  Reproducers available on request.

 fs/ext4/xattr.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..7a9b9309f0af 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2218,6 +2218,7 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			memcpy(new_bh->b_data, s->base, new_bh->b_size);
 			ext4_xattr_block_csum_set(inode, new_bh);
 			set_buffer_uptodate(new_bh);
+			set_buffer_verified(new_bh);
 			unlock_buffer(new_bh);
 			ext4_xattr_block_cache_insert(ea_block_cache, new_bh);
 			error = ext4_handle_dirty_metadata(handle, inode,
@@ -3188,6 +3189,7 @@ ext4_xattr_block_cache_find(struct inode *inode,
 	ce = mb_cache_entry_find_first(ea_block_cache, hash);
 	while (ce) {
 		struct buffer_head *bh;
+		int error;
 
 		bh = ext4_sb_bread(inode->i_sb, ce->e_value, REQ_PRIO);
 		if (IS_ERR(bh)) {
@@ -3196,7 +3198,31 @@ ext4_xattr_block_cache_find(struct inode *inode,
 						 (unsigned long)ce->e_value);
 			mb_cache_entry_put(ea_block_cache, ce);
 			return bh;
-		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
+		}
+		/*
+		 * The mbcache entry outlives the buffer: if the buffer was
+		 * dropped since the block was checked, this is a fresh read
+		 * that nothing has checked, and ext4_xattr_cmp() trusts the
+		 * value offsets.
+		 */
+		error = ext4_xattr_check_block(inode, bh);
+		if (error) {
+			/* Do not offer this block for sharing again. */
+			clear_bit(MBE_REUSABLE_B, &ce->e_flags);
+			brelse(bh);
+			/*
+			 * The corruption has been reported.  Unless that stopped
+			 * the filesystem, look on rather than fail: the caller
+			 * may already have changed its own block in place.
+			 */
+			if (ext4_emergency_state(inode->i_sb)) {
+				mb_cache_entry_put(ea_block_cache, ce);
+				return ERR_PTR(error);
+			}
+			ce = mb_cache_entry_find_next(ea_block_cache, ce);
+			continue;
+		}
+		if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
 			*pce = ce;
 			return bh;
 		}
-- 
2.34.1

