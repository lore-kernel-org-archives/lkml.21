Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831151;
	b=Gjoi2wvWIKOvPDSQEFjdvBVz4OULJq9qEYM0IWImg+Cy5YLaZFel+oIFUGtKs75tK+ZK
	 3UtywKv7eff1UcJEJPuOrPZzkv5Ksu08QXU+ogdQ1+cPjYxRX3H4rwB2Vdp8Yo4EuJN+5
	 IA/f4ZZE4Q1g7/BIvCc3YyZn+mLBt3awo1ztRjULfghchcqfaDGEEQS6Q/ePbf/4lRA0+
	 vdQR49MfyjVmmdcLFwMZCs59W1yB7Z2WiVcozOJ7BkuCzatJBKoAQUIB5PJRHh9f1o+D/
	 kAQTbxnrkMNtrHTcyt15bRJ4RV9K1VALzJxm0NPjLQMlS0uNnUbC9p2jrfwAW75I4CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CyiWnPQcip+PUE6ffaa2qgWbleG1iRt4AkoLqtrzEIk=;
	b=xHbWPbCehPn+pkDb7EXXAexLEw95hyV+7/4shR89vSjYTBnzXEIlwgAENmhhvyE/DDpf
	 boumptq9l404aYz47b52stc0EEEY5N0gIiNcEPSCtkzwUWA4mRp3MiB2cDA9gzcpBP0Pj
	 8qGLJ8bRrWJ6wcObIuXaukSCR6XAuvLxc0bQA6na2XRHtXm42zW5/STGrjm7rLv7ydC1Y
	 DJa2naGSx4rznKhATPBZf7p5eUCAJCvKJAScuCzJ3zsdE0kXWh80im492C9hiigr2lbEd
	 OgeYlz6R84cgemVrvnB5lRdGWBk7nTGAw0z3UQ8xKA5ZrymabtmHKIEm8jBNDyycs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="d59Ld/tU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F2D606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d59Ld/tU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464021F000DA;
	Mon, 21 Dec 2026 05:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797831150;
	bh=CyiWnPQcip+PUE6ffaa2qgWbleG1iRt4AkoLqtrzEIk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d59Ld/tUrNgcc/3KP0XFi6p/MqYk1+3MQpmFQObx2HQnl7LXeKG9xx7RogBgSkDTE
	 4OPllbEzalq5H8NrOAhdXgoVHvN29lULIonVCqMqPndxYKwA+FwTlyiR1nZ7/xAU+W
	 EAO2QkS1x13iz4fSSNy8nWsPc81viVTOg+vCmxgU=
Date: Sun, 20 Dec 2026 21:32:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Matthew
 Wilcox <willy@infradead.org>, Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple
 <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park
 <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Matthew Brost
 <matthew.brost@intel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: migrate: avoid blocking in
 buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
Message-Id: <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
In-Reply-To: <20261220133856.3478257-1-sunjunchao@bytedance.com>
References: <20261220133856.3478257-1-sunjunchao@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 21:38:56 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:

> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
> MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
> on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
> stalling on read I/O.
> 
> However, dirty buffers undergoing writeback or journal commit still
> have BH_Uptodate set, and buffer_head has no separate writeback flag
> (BH_Lock itself is held across write I/O).  As a result,
> MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
> indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
> slow storage.
> 
> In production, we have observed over 100 hosts where kcompactd
> (proactive compaction and kcompactd_do_work) triggered hung task
> warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
> (median >600s, with stalls exceeding 24 hours), overwhelmingly
> co-occurring with slow writeback or jbd2 commit stalls.

24 hours in a call to lock_buffer()?  Observed behavior in production? 
Yikes, migration is an innocent victim here.

There are a spectacular number of possible fixes for jbd2 stalls in
flight (below).  Do your servers have the appropriate ones in place? 
If so, do you have any theories about why this is happening?

No opinions on your migration workaround but please let's get a handle
on the cause of these stalls before deciding whether we should
implement mitigations.


I/O priority of journal and metadata writes, and blk-throttle:

  6a3afb6ac6df ("jbd2: increase the journal IO's priority"), v6.7.
  ac1e21bd8c88 ("jbd2: increase IO priority for writing revoke
      records"), v6.13.
  0f3b05c1215 ("jbd2: increase IO priority of checkpoint"), v6.18.
      Yours.  Checkpoint is the write which holds the buffer lock
      kcompactd waits on.
  46e75c56dfe ("ext4: increase IO priority of fastcommit"), v6.18.
      Yours.
  86e07d4b9b0 ("ext4: temporarily elevate commit thread priority"),
      v6.16.
  29390bb5661d ("blk-throttle: support prioritized processing of
      metadata"), v6.12.
  a9fc8868b35 ("blk-throttle: don't take carryover for prioritized
      processing of metadata"), v6.15.
  6235ea3f8b8 ("blk-throttle: schedule parent dispatch in
      tg_flush_bios()"), v7.2.
  919b5139bd1 ("block: flush all throttled bios when deleting the
      cgroup"), v6.13.

Lock inversions against the block device folio lock:

  981fcc5674e6 ("jbd2: fix deadlock in jbd2_journal_cancel_revoke()"),
      v7.1; also 6.12.86, 6.18.27 and 7.0.4.  Needed by every kernel
      which has f76d4c28a46a ("fs/jbd2: use sleeping version of
      __find_get_block()"), that is v6.15 and later and 6.12.31 and
      later.
  bb94c7a5d31b ("ext4: avoid buffer/folio lock inversion in
      __ext4_get_inode_loc()"), after v7.3.
  2e6506e1c4e ("mm/migrate: fix deadlock in migrate_pages_batch() on
      large folios"), v6.11.  Large folios only.

Other jbd2 hangs and loops, less likely to be the cause:

  9d98cf46322 ("jbd2: prevent softlockup in jbd2_log_do_checkpoint()"),
      v6.17.
  27ba5b67312 ("jbd2: avoid infinite transaction commit loop"),
      v6.11.


