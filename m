Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654212;
	b=x0CVPXPECkfMSG7d2HH6k5cn1ZRraEcJjDSEp8lwSxmN0RHcJ7SAur/fCDve7B5r7EI+
	 4OucTaPf1Pp6rjBwSFMTVUB6MOFV7XmMphFp3g44VxnaIvfBt4wHlBvT4y6jGmvZa7O5h
	 grqnR7FGvj3zc1FmYPvNQRAOdMWD8tGgZulZyMBPC3nYNEgrcpOX9KyCw9V2z1tsusalq
	 5Jboh8Fc8PfUT9NZOMDNra4KJezSdDvaymNH4f4eXVXAP+sIUtOZeA9MwwWOhkX+dwVfP
	 rIcMXHSG4oHxY38rWSY9V1dgdfVQ6BaDav7N2zEddxv9bEIgMGsDTch1wpAtvlWBesw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=;
	b=4s9J0sn4qZ+snQB1UGwF5gVcAbPl/22o+vGtHM55IvSE+qGmWE6k9LZIq0ExmXS21bqC
	 W1hSRVa0s6B4Ya7/XfOR3uoQRz3Kk+REBCOH2UCr2sjizXp3bRUklvl1H2CqcJBxP1wI7
	 RdSIJYW0xDqFPK+pthjCqwUL4/zCcBe1BqmtgJg2TskP/exFvOcZGXnD2uZKTUFBXGeaD
	 aAH+JaOfEl7GL0pxOR+KxODMxMUq2B9Sy43b2JOFS9HgeniTLkGHYlmZIlM6SXjEqkACj
	 iQxuQaw47c4lXVIbIu5eFKukrDR9hTQo1MWP9vQ9fKwhvYgcB8uL0Zvkbt+KFLuByXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SoMWqPAi;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90996606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90996606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SoMWqPAi
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6ba91bdc4abso2759136a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654211; x=1797259011; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=;
        b=SoMWqPAiSyWYgSSckbuOyc94ZoA0rZswY9/YEZEFLZjBq/PG0XRG88dH0TwCyUxgKx
         rPNIN5OmYXBnS9Zr7XUraz4q2lOgrpRLWjeFZWnPxtjo78HIZs/Gg5ECDEBp4782gY0T
         5XLH53eVmOPpLthVkIHnarZeKN9nxU122GZVQXoqwqVQhen4ZtQiN0G2j+BhksxFkjqs
         aFXTUiAZktEqWVxclvdPyeOrTQlD4sBk1rkuxpNImovU5v366xKh2kbAAjGfvTvktkXE
         3fZrtAXQZg6616V3q+Ut/QypOt7uurK/N+3G9nJNw5IjiKP8cdJKE3P2YHgpe/KlsVxF
         EW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654211; x=1797259011;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=;
        b=IVjZCE1k9R1Ld8BglW6gkA4nBCMM1NyYKE8smLSFLaT6BbNlZyuPcc0z5bwl1R/iTa
         FceUJj6xLLkD+PXbCTyTWbCXVj1+XiNkK7RRCYMzjnHnYxWqyLIT0X2Ksn02u7Xjnwz3
         Lr783ny/X01kNZ/8VI7h4WBd+Guj0iH8DyGfACcuKK24KEkFGpfvFjiTCCQ127tTSQyp
         LHl9C9xSJZxfPG0y3xB/vzJpqTbPrARUeMsrUtdTZ4ULnbpsqYb1tsUF7RPmSsauSJMY
         opIxVy+EBoDdTmuwMsM8WLMDzkSdtBve7ndhY7ZX12+D9TOfPdm8P/EcO86zFeXjTOXj
         QjEQ==
X-Forwarded-Encrypted: i=1; AL+hErGcHA+2OXGiKjnJ+/uSG31273VP7CnDlRJcznd+7GQvlI9e6Faa8p4U63omJaFL5s0HzZAhKJNGGqdTJ7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPdQ+s2A/4ifkNAZY3rQbsuglW+NvjqcQzmfoaS+2gVAknZbh2
	2ggwqVFQ5DYPmIDT4nuTT4Vf3BEQIr4QtIHEHhQ7R/OtnwfANqKd/o2Zo10G8JSkbLvfPDfzVK0
	GtLXIXY6cgDtDOBKNPLVmveN6Cf9TDg==
X-Received: from edev12-n1.prod.google.com ([2002:a05:6402:a2cc:10b0:6bb:3e87:10ac])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6bcc2142432mr5284840a12.30.1796654210721;
 Mon, 07 Dec 2026 06:36:50 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:53 +0000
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
Message-ID: <20261207143458.4107398-1-jprusakowski@google.com>
Subject: [PATCH 0/5] f2fs: defer block address updates of buffered and
 compressed writes until I/O completion
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is the third and final series addressing stale data exposure on
failed writes and crashes, replacing the rollback-based buffered and
compressed write patches from v1 [1] (following review feedback [2])
and building on the in-flight block tracking and f2fs_lock_commit()
infrastructure added for direct writes in Series 2.

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
[2] https://lore.kernel.org/lkml/awBwVtp4y_bYK7fn@infradead.org/

Out-of-place buffered writes (LFS/SSR) and compressed cluster writes
still update the dnode and invalidate the old blocks at submission time.
If a write fails or the system crashes after a checkpoint before the
data reaches disk, the file points to unwritten blocks (or, for
compressed files, a partially overwritten cluster that can no longer be
decompressed).

Summary of patches:
1: Prepare GC (move_data_block(), ra_data_block()) to wait for folio
   writeback before taking the node lock / reading the block address,
   and treat reserved blocks under writeback as data in SEEK_DATA.
2: Extend do_write_block() with fio->defer and add
   f2fs_outplace_write_inflight() to write to in-flight blocks (keeping
   deferred and immediate writes in separate bios and recording the
   first block on struct f2fs_bio).
3: Add a dedicated bio set (f2fs_inflight_bioset) and commit workqueue
   (sbi->commit_wq, flushed on umount) to commit or abort in-flight
   blocks in f2fs_finish_inflight_bio() before ending folio writeback.
4: Enable deferred block address updates for plain buffered out-of-place
   writes (excluding checkpoint-waited data such as quota/GC, atomic
   writes, swap-file migration, and temporarily compressed files).
5: Enable deferred, atomic whole-cluster commit for compressed files
   (lifting the temporary exclusion from patch 4) so failed cluster
   writes leave the previous cluster intact.

What this fixes:
- Crash-time stale data exposure for buffered out-of-place writes
  (including large folios).
- xfstests generic/250 and generic/252 in compress mode (via the
  buffered fallback of O_DIRECT writes).
- Intermittent generic/455 md5sum mismatch in compress mode.

Dependencies:
- Requires Series 1 [3] (standalone fixes; compressed generic/250 and
  generic/252 rely on its error propagation and read-error abort fixes)
  and Series 2 [4] (in-flight block infrastructure and
  f2fs_lock_commit()).

[3] https://lore.kernel.org/linux-f2fs-devel/20261207141258.4085122-1-jprusakowski@google.com/
[4] https://lore.kernel.org/linux-f2fs-devel/20261207142723.4099745-1-jprusakowski@google.com/

Testing:
- Tested the full 15-patch stack (Series 1-3) after rebasing onto
  029b14ff22f2 with no regressions in xfstests (default, compress,
  and encrypt configurations with lockdep and kmemleak).

Jan Prusakowski (5):
  f2fs: prepare GC and SEEK_DATA for writeback that updates the node
    block
  f2fs: let do_write_block() write to an in-flight block
  f2fs: commit the in-flight blocks of a bio when it has completed
  f2fs: update block addresses of buffered writes at I/O completion
  f2fs: compress: update block addresses of a cluster at I/O completion

 fs/f2fs/compress.c | 198 +++++++++++++++++++++++++++++++++++++--
 fs/f2fs/data.c     | 226 +++++++++++++++++++++++++++++++++++++++++++--
 fs/f2fs/f2fs.h     |  18 ++++
 fs/f2fs/file.c     |   9 ++
 fs/f2fs/gc.c       |  29 +++---
 fs/f2fs/segment.c  |  52 ++++++++++-
 fs/f2fs/segment.h  |   4 +-
 fs/f2fs/super.c    |   6 ++
 8 files changed, 507 insertions(+), 35 deletions(-)


base-commit: 72a848fb1e4c8935357a858f945160212af5e069
-- 
2.56.1.915.g69d5ec7298-goog

