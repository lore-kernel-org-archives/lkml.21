Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653652;
	b=JAo5PqFuH3f96UrwoLi6zJAE+/zCXQEHggGUR6GZYE86JPrk829IvI7vWVet46W8fYpL
	 FZpOglPevueVG85ii12jhk9/0MC9LAwraSj8LUTA7QEUUColRbfNhJwNcnXwhcNzM3Wch
	 97+olPNyUsBntaG27OXhP6NoetUK7gNSlpsgFvFXc/PL108NGIwVZJmahCOgIEa31Obxh
	 sPaqCA2wC9vzUHp8eoSDWO1c0ioxwWBiwZRndyUDVwC3quaQzV/ChWCcOGmsegC+ymXq5
	 G2iZoBqyw+ketMpto4W/W4b8TVrrADEqSSVnuWYUGNuU60XCPB4YLvoPgA8kfK4IAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=;
	b=fq6oEBaSQtqcL18L+9fQkoqhaCmsBX904fnbjFIvx5c3NUwz1FFcpD32SxRSatDUYaCJ
	 Nm2/QlofzrTGZ3d5KUHQwJDHgvhs1Akdo8AY+yRSzNMXY9LPX+Nn802iIejqaOzx/lR4s
	 Zh1SAmX1riaIJA/ik70n2AJI0SiaOiua/a3+k0TB8A0Gq1BdksTAyE/fuDxA7sOdFxrm5
	 BvMhltVVs/sudSbR/Tua8Z6yUnJqhE2hm2fMT/BzE2Ft55SINBoCMkIM5oSDu+xrzdR7h
	 lge/h4qOH67zRhPd/9u4EPFWrHWQuqMrrrriihE5dfgajBjpeGtESCj6DL2qTrdP9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kbfBp8n3;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E5D606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kbfBp8n3
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b896e6ec64so2780285a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796653651; x=1797258451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=;
        b=kbfBp8n3OPXblLS4dRPQuOM8lP2yUWUF7tuwdGUQAVVhSxcQIHRF7CJZiRlEw6/92E
         HrFkYuEfxPLN8K3DvKo8p6VpTw523z7nUKjM9dAiK7UtV/A9qtpUWnCelDjV+5wwnfwE
         PBdpmLIHKOlx6AD8jwfXeliQyDuccaEjxBqUngV5qTFU0QZvNcZRRpoDh740OUKEYPj9
         yrq1Z0xRkIPtxnxveVl4dh/+eYxGiv5YFaNcef1CrShwQ6B7DAAs7hQLA6to1zKOoJW6
         m+jSuCC5yNSsDYTDgq4i54VrWZkt7WS+FzE7Al9GKC4iBZ8C2ydQPtXbcGE4AkQkOK4f
         CnFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653651; x=1797258451;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=;
        b=1lt/tReKqD3szCg527/nQreN7pZZIOip9dku5vz3ERmM+BV6MV9bB//8xVlskl3sqC
         qpWZ6jZsWl4yNU0TzSsUU9lE4w+TDXtYf9hLDo7urOCFWAbBHSBYGP7tSqoYgXJg1Ow8
         3G8TvD9t0WuCRhdIxyfB5Eq/raD1salgWM+pKeVc/P+bwVYmmH1O5uJl7LmtDdnG7Nbv
         pqFOWk9WCZYAkCJlSvSzGBUedRv2NguWMkoYC4GxrkJwIZKCfqnRZcpDtAJbas/BWKKD
         a+5kYHnp6/ZpY22DlPg/nI0AgJzFmSltL9Sd+T2kToOoDj+tU9cspS4exH0AOnYH+Mxv
         5LzA==
X-Forwarded-Encrypted: i=1; AL+hErHU8fYE+XGaoTMwVNphVCf1AEinEd50RJeLQV0XZwbzIq4En3NSOyZan1oGTDANv4KhkTrOXVHa56VCp1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxmUSJxzn2uBkiYqtsN8ubb55sYzCkvf81ebluBZEc0L67KTAt
	zC2vI1xzJN3OTbia0zf87vGuee3V7NIGBzpJHNn0SSbATY05x4TlU88HRVW79MSokvLbkH0AVjS
	k9OK6Jw3kSzQ+DC2f1rQrRYD8735eng==
X-Received: from edh19.prod.google.com ([2002:a05:6402:5053:b0:6b8:7992:6727])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1952:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6bcc104d201mr6273008a12.32.1796653650519;
 Mon, 07 Dec 2026 06:27:30 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-1-jprusakowski@google.com>
Subject: [PATCH 0/5] f2fs: defer block address updates of direct writes until
 I/O completion
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is the second of three series addressing xfstests generic/250 and
generic/252 and the crash-time stale data exposure issue on failed or
interrupted writes.

In response to feedback [2] on the earlier v1 rollback-based
submission [1], rolling back dnode and SIT updates on I/O failure does
not protect against a crash after a checkpoint has been written before
the data reaches disk. Instead, this series introduces in-memory
tracking of in-flight blocks and defers updating the dnode and SIT
until I/O completion for direct writes (mirroring how filesystems with
unwritten extents handle this, reusing NEW_ADDR on disk for
holes/appends).

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
[2] https://lore.kernel.org/lkml/awBwVtp4y_bYK7fn@infradead.org/

Summary of patches:
1: Add per-segment in-flight block tracking in the segment manager
   (xarray of bitmaps), f2fs_reserve_data_block(),
   f2fs_commit_inflight_block(), f2fs_abort_inflight_block(), and
   f2fs_lock_commit() / f2fs_unlock_commit().
2: Prevent dirty/prefree transitions, GC victim selection, and
   checkpoint free_segment_count accounting from freeing or reusing
   segments with in-flight blocks.
3: Add per-write reserved extent tracking (sbi->dio_writes) and
   f2fs_finish_dio_write(), called from f2fs_dio_write_end_io() and the
   early-exit path.
4: Change f2fs_preallocate_blocks() to only reserve blocks for direct
   writes (F2FS_GET_BLOCK_PRE_AIO) so physical allocation happens in
   f2fs_iomap_begin().
5: Switch direct writes to reserve in-flight blocks and map them as
   IOMAP_UNWRITTEN so completion runs in process context and commits
   written blocks (aborting unwritten ones). Drops m_last_pblk and the
   LFS read-side inode_dio_wait().

Notes on two design details shared with the planned third series:
- Patch 1's f2fs_reserve_data_block() accepts a struct f2fs_io_info *fio
  parameter mirroring f2fs_allocate_data_block(). In this series the
  direct-write caller passes NULL; the planned third series (buffered
  out-of-place and compressed cluster writes) passes a non-NULL fio.
- Patch 1 introduces f2fs_lock_commit() (taking node_change and
  node_write for read instead of f2fs_lock_op()), and its comment in
  fs/f2fs/checkpoint.c mentions folio writeback as an example. That
  locking model is shared with the planned third series, which will
  reuse the same in-flight block infrastructure to defer block address
  updates for buffered out-of-place writes and compressed clusters.

What this fixes:
- generic/250 and generic/252 in default, encrypt, and LFS modes.
- Crash-time stale data exposure for allocating direct writes (holes,
  appends, and LFS out-of-place writes).
- Buffered out-of-place writes and compressed files (generic/250 and
  generic/252 in compress mode) will be addressed by the planned third
  series.

Dependencies:
- Stacked on Series 1 [3] ("f2fs: fix error handling in direct-write
  fallback and compression paths"), whose patch 4 propagates partial
  direct-write fallback errors (e.g. generic/299). Patch-wise, this
  series also applies cleanly directly on linux-f2fs/dev (029b14ff22f2).

[3] https://lore.kernel.org/linux-f2fs-devel/20261207141258.4085122-1-jprusakowski@google.com/

Testing:
- Tested the full 15-patch stack (Series 1-3) after rebasing onto
  029b14ff22f2 with no regressions found.

Jan Prusakowski (5):
  f2fs: add in-flight blocks to the segment manager
  f2fs: don't free or collect segments that have in-flight blocks
  f2fs: commit the blocks that a direct write reserved when it completes
  f2fs: only reserve blocks when preallocating for a direct write
  f2fs: update block addresses of direct writes at I/O completion

 fs/f2fs/checkpoint.c |  24 +++-
 fs/f2fs/data.c       | 294 +++++++++++++++++++++++++++++++++++++++----
 fs/f2fs/f2fs.h       |  43 ++++++-
 fs/f2fs/file.c       |  53 +++++---
 fs/f2fs/gc.c         |  22 +++-
 fs/f2fs/segment.c    | 236 +++++++++++++++++++++++++++++++++-
 fs/f2fs/segment.h    |  37 ++++++
 fs/f2fs/super.c      |   3 +
 8 files changed, 657 insertions(+), 55 deletions(-)


base-commit: 5b7b4ed5c4d96bfcf489bb5fda08a7109e46ab43
-- 
2.56.1.915.g69d5ec7298-goog

