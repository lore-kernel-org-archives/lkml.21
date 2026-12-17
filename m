Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498299;
	b=g9VsfWA2Hn0cAfIaRn6hxoQXVVGQKQYiKx9fm3Mm0SETDmBMQBbEGF05+vAzQJnfGOIM
	 oCUlCMtQ4Xu4J5IoxwIUNOZNGZ6gRDOce1YqRCB6jebuZoAni4KZdgK/0HH+Io+N1XIC1
	 hpqqLsYfRAVRABdWs+v0edwO8OI4GVs83Fboc/7qm/jGy8OEvAX0tkINQk9a1L+2mcexC
	 1TmCyR3XWQjwSbMMS03feRAJAxJ2CIDHGfP2hvEoWdhkQPYmJdbL2aA8z+VnuVPSb8aOP
	 9DYr2FjmQMktIybMon00iY7iXBeIh7ycPAeh9B0+LXrvahBLUOANeZBMB9g7JNUEL6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498299;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=00Vs2BTwX0xVgtOAm389XvAxYdu8G6ZWf22aAinDi3U=;
	b=xN1txQtM090ILZNOxqhlBFE91rWFHLDNGHQewV8NcD1DAdjQCQyr/pxZDUH3E9ocKsAk
	 mUF2iVS7drvMWTXdESc1GxpG4v/GYx4+fisdF82Xzx1QfsqZRh1jVHXwGSIqb2tjgCPLL
	 grlPMW9tDCP3LFGdOt63du9W/33JPx5wk8Uky6jnPsNjIU3b0cy976c6BMJ4ovI+iL4tL
	 rRvwxQyepAWOuSdgIsAIrFXZ4YnGSmP3bKqXXXpVyDFBitywS3k4/NUFcr7r09QPOnLEN
	 JUUQFTcpwgIJyNaJB8mFBX70OYS82n7REdJj+Ohtb7PaH1EXtB62QI/TRfrGWy7sTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zp/jD10N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C18606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zp/jD10N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2745D1F01567;
	Thu, 17 Dec 2026 09:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498298;
	bh=00Vs2BTwX0xVgtOAm389XvAxYdu8G6ZWf22aAinDi3U=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Zp/jD10NDWLYEfJU4DpfkLkRHCKPPYnyE7ZMPJcc631fYUu7dWriECKtTkGq8B6UH
	 GCn974LqL09aD73ej6aYZ1aECgaKF4dJZIzIXzZL9rNTgZqHF25E8XqLAR6UfRdNX7
	 GYv5AJJA8Q1ycCphvsaQdfY6OEnz9HX+6Jk4szwf0PCGawZRD23dS7JxTiOpqY/fSR
	 yYmCHr2OYj1QfwpNumfbJ9U4022qSW4sBr65Xm7gs0wegkZ7jhLYbeur0CEuOMx4vf
	 /M3b1IvMO1a1H6HV3J3VZCdixY2vgnpdjriMibeXytjf1CXfhEHXJj44KLyTI+fyLc
	 1D2/cOYwqFq9g==
Message-ID: <e4e01cad-2e42-4ef6-be49-1d1e13c66290@kernel.org>
Date: Thu, 17 Dec 2026 17:04:56 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org
Subject: Re: [f2fs-dev] [PATCH 2/2 v2] f2fs: flush dirty nodes on FG_GC
 -ENODATA when free sections are low
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
 <20261215041936.1504826-2-jaegeuk@kernel.org> <ayMM6U7FasDOUp09@google.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <ayMM6U7FasDOUp09@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 06:12, Jaegeuk Kim via Linux-f2fs-devel wrote:
> On small F2FS volumes under heavy small-file creation (such as xfstests
> generic/204 on 16KB-page / 4KB-block configs with compression or
> encryption where small files are not inline), f2fs_write_checkpoint()
> can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
> or sync:
> 
> 1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
>    inodes and ~8,144 delayed-allocated data blocks.
> 2. An initial checkpoint (via background balance or kill_f2fs_super())
>    flushes all ~8,146 inodes into checkpointed CURSEG_WARM_NODE
>    segments while leaving the data blocks dirty. At this point
>    dirty_segments(sbi) == 0 and prefree_segments(sbi) == 0.
> 3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
>    sync) allocates physical data segments, shrinking free_sections(sbi)
>    while updating i_addr[] and re-dirtying all ~8,144 inodes in the
>    node cache.
> 4. Once free_sections(sbi) drops below reserved_sections(sbi) +
>    __get_secs_required(sbi), f2fs_balance_fs() invokes f2fs_gc() in
>    FG_GC mode. However, prefree_segments(sbi) is 0 (so the entry
>    checkpoint is skipped) and dirty_segments(sbi) is 0 (the old
>    checkpointed node segments still appear 100% valid until the
>    re-dirtied nodes are flushed), so __get_victim() returns -ENODATA
>    and f2fs_gc() exits without reclaiming anything.
> 5. Data writeback continues consuming free sections until
>    f2fs_sync_fs() calls f2fs_write_checkpoint(), which tries to flush
>    all ~8,144 dirty nodes (needing ~16 sections) with fewer free
>    sections remaining. The old checkpointed node segments become
>    prefree during the checkpoint and cannot be reused until the
>    checkpoint finishes, exhausting all free sections and triggering
>    f2fs_bug_on(sbi, !pinning) in get_new_segment().
> 
> Commit 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
> gated the FG_GC entry checkpoint on prefree_segments(sbi), assuming
> dirty segments would otherwise be available for GC. When all obsolete
> blocks are still masked by dirty checkpointable metadata caches, both
> prefree_segments(sbi) and dirty_segments(sbi) can be zero.
> 
> Add has_not_enough_free_secs_for_cp() (excluding F2FS_DIRTY_DATA so LFS
> mode with large dirty data does not trigger unnecessary checkpoints,
> and requiring cp_secs > 0 so dirty blocks that fit in open current
> segments do not trigger checkpoints when free_sections <
> reserved_sections). When FG_GC gets -ENODATA from __get_victim() after
> unpinning any pinned sections, with segno == NULL_SEGNO, checkpoint
> enabled, and has_not_enough_free_secs_for_cp(sbi) true, write a
> checkpoint once per GC progress cycle (tracked via a local checkpointed
> flag) to flush dirty metadata caches under normal checkpoint locking
> and reclaim or dirty obsolete segments. If free sections are still
> insufficient (or GC still needs to make progress for err_gc_skipped /
> nr_free_secs), loop back to go_gc_more so newly dirtied segments can be
> collected immediately.
> 
> Root-cause analysis, patch drafting, and testing were assisted by an AI
> coding assistant (Jetski). Verified with W=1 compilation and an arm64
> 16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
> (115 MiB image, 15,361 34-byte files) across 10 mount configurations
> (compression, LZ4, encryption, LFS, active_logs=2/4, gc_merge, default)
> plus sync-without-umount and scattered-overwrite stress runs (16/16
> passing with clean fsck.f2fs). The full xfstests suite on GCE was not
> run directly.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
