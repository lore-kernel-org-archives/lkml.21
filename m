Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061055;
	b=ImkXqUjEtuFqCqUK7bl/fwxJ9Vxvrxk7OYMwElRp8kLFJJPXboQgUixYR59ksypLkEwF
	 hMwzE4dbkrb58e99643GUhAiLn182EEUDlYzpfZ5f4vTn9Alk2UYDDTzkj1xrYAaIuJJo
	 zx7HwN+N6Z1Ii3r4OGv11UWxTG/Xo/7nXEqvjpW0Xxk1Xubd/XYF19kJ+Dy3PfSU5z7zb
	 jvJ6REAdYGv/js6sevz1/qTCHMxlHlHFClWVrHrqxOrj+452J2WZ0Z6Fxbz8Lt0ubyT0m
	 nqzAEziQ/axu1GQwtHg/7/0wySA/arXQxvkkJ4M82M6gZ7yKeTaK8i9Q7QlDwdTWQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061055;
	h=DMARC-Filter:DKIM-Signature:To:X-Lms-Return-Path:Content-Type:
	 Content-Transfer-Encoding:Subject:Date:X-Mailer:Mime-Version:
	 X-Original-From:Cc:From:Message-Id;
	bh=uskJfatdVQ6T7UVjkZ+VQn4icPOpB5OMUcmr4tDtGAo=;
	b=rSTn+eeE57I00LaaPTf0kKnkVd04Y0ONZ7K9A6m9k0dud5p0rmGpDWRtHbqDFk+mN7Wc
	 QWFj1F4pOq8zigt6IXKrHXCNuTq7VhnaKHldiI1AXW0pFudE4ARlAWlbbbodgGtMOeNZv
	 Xp59SqBNwOtMTuHhr2dCXhCqowAiNZ/iEqXyA0Q1dQfhyKWU+ChcW82gq2yRJzHS7C28n
	 zI2vSyINyhlj+84MrX5kJbPNEklEtvhXxruSB5ljDfQLMyqj7OB0LD9LQh10i/jIMbqVr
	 7zj2YqpEfviXj4gIkY3p2J+4lHvSP2zMU3BN+rn24TE5XozJWEElLbIjxHJruvh4P6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=chMQGQOy;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03AD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=chMQGQOy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797061048; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=uskJfatdVQ6T7UVjkZ+VQn4icPOpB5OMUcmr4tDtGAo=;
 b=chMQGQOydy/b0N9iKLIXYQxsHKipA+eTc/SMkX8W0YZZTiJClSdqsgzmJf5nzhyY74MK/3
 FkXMpbjJ/hsUiYdsvvYIawfheql6CLs4w3ZacMsOSeQ9LQpWYpMzqLZxHnigiaJKlMzSy1
 9HMHE6ZU8uQ1I0LSx/D2748h3+Pb9pZOHU1kNf5RQkvDvXiLqjHsc1TucE3IoW7dnjQi8l
 5p/p6ruucluyRZO8O1of+tHxfiVFVC7I3+n2lgK6FoSY3yKzA+jKxzyJmq7aDZ7+LPmF2j
 x3JrqA2ORbHRZNvMUoJJMWLWRC8zqy11KW/Uw1PJWGa23yRq5jbzLbFMbiv/3A==
To: "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao Yu" <chao@kernel.org>
X-Lms-Return-Path: <lba+26b1cf9b7+e5f41f+vger.kernel.org+luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: [PATCH] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
Date: Sat, 12 Dec 2026 15:37:01 +0800
X-Mailer: git-send-email 2.20.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>, <stable@kernel.org>
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>
Message-Id: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>

f2fs_decompress_cluster() can be invoked directly from bio completion
(softirq/IRQ context) when in_task is false.  If a compressed cluster is
corrupted and the clen sanity check fails, the error is reported with
fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
scheduling-while-atomic bug:

 BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
 in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
 preempt_count: 101, expected: 0
 Call Trace:
  <IRQ>
  __might_resched
  mempool_alloc_noprof
  fserror_report
  f2fs_decompress_cluster
  f2fs_handle_step_decompress
  f2fs_read_end_io
  ...
  handle_softirqs

Use GFP_NOWAIT when !in_task, so that the error report never sleeps in
atomic context.  In process context, keep GFP_NOFS as before.

Fixes: ccc6436abb84 ("f2fs: support to report fserror")
Cc: stable@kernel.org
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index 747141c79900..4bb60b4c8cd4 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -761,7 +761,8 @@ void f2fs_decompress_cluster(struct decompress_io_ctx *dic, bool in_task)
 
 		/* Avoid f2fs_commit_super in irq context */
 		f2fs_handle_error(sbi, ERROR_FAIL_DECOMPRESSION);
-		fserror_report_file_metadata(dic->inode, ret, GFP_NOFS);
+		fserror_report_file_metadata(dic->inode, ret,
+					     in_task ? GFP_NOFS : GFP_NOWAIT);
 		goto out_release;
 	}
 
-- 
2.20.1
