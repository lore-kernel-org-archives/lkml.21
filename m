Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572729;
	b=TH+83m3LWu7iyfbc8/BVuO/iOgEWx2NyGW/Ggw+pBezIJB8DhlmwnQw3f/dhcg/MYskK
	 hDm9QVcLXajpHZkTPNMm7VSTwnySQ8Qu5RpLAq60tLvtGo9y6ToRpOSrkd3DUVpx51eFP
	 ZJjwWR3Rer26hSWwmQQq2SShMi8QVAWCvkujwPSqGkhYU2VzP9mJgiZcZgZ7tv/AQwxhX
	 R5bE8xu2/cRvChql+T8eGs7e5KV0rrAOWXFL3hWSBlYTB19dS3QPfw5aDawVtzUG8StJh
	 60F0N1Xf4fvzGV4+XsMnV7tsJjrqIuxVFrOwvPRfOwEZlmSubkYA9U35Ij7SwgmQNmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
	b=EaC/3Eg4euaWwolFk5bRNkyr0+rvzgGPUXZLor9GtGH/67fpaNmHEzAB1CPQ+bUOlXGy
	 1st4+uw6QsfVmrTK5Nz2D3gEPjwN4oO36M/J/JxJVyEu/quMSyN3y6UytOJIQN8M4/bH+
	 ulQB9C1D8Oz6YXLjwTwREk6mW23+VC/rMv7CM0FGu3VMoYxjnsYvYE9AxU4N8SFQXWtod
	 3jBh3GcHQn/MFj/hZ47Vn1bUu6MjT/JQvt67Ry+RSc5t2C2rSsAXSuVHHycs05C67mcFJ
	 M4u2EuvSq3129q3b4RZr9Ao/mmmZVod8EYWlKf0esjSWyONa21YoBIe/TyiWuvyxGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9ApQ+65;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C75606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9ApQ+65
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so615311a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572728; x=1798177528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
        b=s9ApQ+65cgqHpjCxYMC6LDncH05AtNwqRN6mY20uWXxPp1eRK2Ix+TKj/Ixl5iBYk3
         R0hCzAHJ8BUYJpJvtE9tfggulGski+ylHyMqImCPYVL7LbXPGXSsyaO80R14RxunWo0O
         LFQqRjKrSqFnXfNsPtqsq3pouJMxzkpcgJiMOC1HxVbgV7lJoRN7HO9RdCjsBnUAslLr
         doXAmH/9TPTFpVFnYxpmkjVWn5ZPLzVz5rFy+vxiV2ZUMRKyXdewcqpxekpYoMfWWPb4
         ykYm+2ZyAwLx1fP8yHedhFr3HVys/f6xib7gBRu7ALmRrrV9lQRgCByVGCca10ozhapc
         xQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572728; x=1798177528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
        b=VbbKAU1AyvHtvlTNIv9ZrM82ZDLwYQCrD4P2Mc0mqb/ToKfYusEz01KWj7dZpsLe2P
         AZRnxwNOuOCagfgExqVKJdAE5mByXqluKubH4iEKfaL6Pc0Q3cuw5Ep+7T5lzOTvFxbp
         6jp8dJjOO+p7Iy9rLCGOviF8oWw02vRhjPBBbys80i5UILuU/PiXmhtXnpD2zokXntQ6
         cI1/TMp9o5LGp1q9bjzSTzoScBAxJqMOay75ThIa8Iu7beXGKIAAgoSvvMwlltpKU7m5
         7n4fr93q3AdeRdC2O5d7IPv8YF4l/au5nE75mJkhiGPcu73pOg0Ca32eZGJtnfc03hEk
         3gEg==
X-Gm-Message-State: AB4q+uGMwFc1FBARDoytpJ302tp5UKxwDQVZHqje2jkll19JAIpqV5n4
	zj0plBxqkW0+l8zMJjw3A1dBVpnfIHqQnEUqeDSuNUWdN0MibhUdvl5/f9WSWW90fU4=
X-Gm-Gg: AZFdTZeWFtpDPMlMo7jSoVy+KhLp9JRTG5ZAYNfIi92m03Ngutelwv/v1tw3Wr4WZSp
	IHKtiGWsZbFtMtBTFrS47Si7nkHl/sfUMEfzsQQzXQaQ647h9cX9WvyG29zeOBm53lLkbNy8J1K
	JE6YADfDgGIBSLQuTgOmdli0zIZVl3ecf7J80T469XBLNutiD7FaWK1jp8nA9+IkrbIv64Nh3Uu
	5WGHyq3Ly9GUyj+T2evRBtYwBRNBVZA3Wm48hn5CMLMArxv4mCu7I0x8yxH/UPrPWtKBDGVaWrQ
	FgW9xM3s8/oVJpW0rzo/VcBmiiG7ciOT4OF7gOhRX3AhGWLuC7WKdVBAJ5GVksqYofQvs78TfAN
	a/Ojmygj2J1ua5FLiJjDisOWveX6ExY8pkLHNnLzOpA4vPt6MQhNWQSTU9VnCW0mX/+1WC1cymT
	OeT1y+aQVck/mBEix0e21UaNBRDcNjDrlkIORIHuntGUyqplOIEGdxwMnL6ez6Y1I+sMNg2zNo7
	SAceJGP2FkoZxiKNkCkYfL/TD8j8GWuk1b6jYhw2s3xoIf95YIE8IWgj9vWKxv93QcadxYlwoN+
	wvUzpy7CSos69epc6+pjzKoTa2ygu0EIRcclgpi0HdtnK/N0PZZjidsnQAKuXN0=
X-Received: by 2002:a05:6a21:e083:b0:423:7f9a:cfd6 with SMTP id adf61e73a8af0-429e8c9ca78mr4496848637.17.1797572727837;
        Thu, 17 Dec 2026 21:45:27 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:27 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v3 0/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 13:45:18 +0800
Message-ID: <20261218054520.84792-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes infinite -EBUSY retries in gfs2_create_inode() on
inode hash collisions:

- Patch 1 checks the inode hash table with find_inode_nowait() inside
  gfs2_alloc_blocks() before modifying a resource group bitmap, catching
  corrupt bitmaps that mark a live dinode block as GFS2_BLKST_FREE
  without touching the bitmap, and defers gfs2_cancel_delete_work(io_gl)
  and io_gl->gl_no_formal_ino assignment until after
  insert_inode_locked4() succeeds.
- Patch 2 checks no_formal_ino inside gfs2_inode_lookup()'s DT_UNKNOWN
  instantiation path before unlock_new_inode(), so a stale lookup (such
  as NFS file handle lookup) discards mismatched I_NEW inodes via
  iget_failed() instead of leaving stale inodes on the LRU.

Changes in v3:
- Split into a 2-patch series.
- Patch 1: Detect live cached dinodes in gfs2_alloc_blocks() via
  find_inode_nowait() before gfs2_alloc_extent() modifies the bitmap,
  failing via rgrp_error (-EIO) instead of checking after allocation.
- Patch 1: Drop ilookup5(), the 5-second timeout, -EBUSY create
  failures, and deferred ip->i_gl assignment in gfs2_create_inode().
- Patch 1: Defer gfs2_cancel_delete_work(io_gl) until after
  insert_inode_locked4() succeeds and add cond_resched() on retry.
- Patch 2: Discard mismatched I_NEW inodes in gfs2_inode_lookup() before
  unlock_new_inode().
- v2: https://lore.kernel.org/lkml/20261217181651.3636178-1-r772577952@gmail.com/

Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Use a boolean retry flag and sample the deadline before each attempt.
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

Jiaming Zhang (2):
  gfs2: avoid infinite retry on inode hash collision in
    gfs2_create_inode
  gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup

 fs/gfs2/inode.c | 16 +++++++++++++---
 fs/gfs2/rgrp.c  | 35 ++++++++++++++++++++++++++++++++++-
 2 files changed, 47 insertions(+), 4 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

