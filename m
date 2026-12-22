Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949674;
	b=WmO0FbpE2Bpiu5z8dKCU3zLuy9rDp8rhBxNaQnSomXPhHbbEVdQ+Olq4r/mMpL3HWBdP
	 IMI/v1KU3yyHJNU2Urd721Xo+oxegK46trg3tqkpoXvqXmcII9taJZmOtpoYYegS/L/UJ
	 Jlq8ZdiSZX2NJIrNcAYWjSAddQARuAXr4jO3yWiC6JM8sVOEwUHhry9fq7+QGCYnFU37X
	 d2Vzqu08yxeuxoU1ndNtovQFmPcXOzNWxDiTMnupaYmuOHXndo5McwVYJ6znuAFMvS6+m
	 AU5FSWs2qdl0YBGPY5eKgrs8Wag9MKCZqDEY2sCTegUFVhqTD8DCBkLPq8LbqooI+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=;
	b=3MOHmu8SDbU19+1JE8kkthzjrxp4tUdjFzqgoHO51IPktYo1DqBEkkfSAmuFn6/AF6Dk
	 VBJ0uBRYXUyYhkVeUgA5cC8msDvfG6g3FMhIhy3m+9lGPyZax+KBF8JUpHTfviWUXr3Pk
	 K5TIlxzIPLTV3EaayuRLHLmzWFrvvTzkRTKPWxUalYJ8ehdMLA7h4YKMnpZBqn3u1pkc/
	 /hwo7Pf5hidSZFA6iqMk4+AWFXVh2n4lSOy9c4RqBnuaNPDUuPWNtpf/7POhPyFcnvL79
	 8xaUrLcehb1tfshEtsqZNYFFH/4Fz6gdXQtTzasNFsZHRXjsR0GopNuqatcW3nMSbEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1ZLQKss;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB71606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1ZLQKss
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c59a227f946so74712266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797949673; x=1798554473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=;
        b=S1ZLQKss3CZ2rT25tV6mrRbHKyAH98dn92tFKA9K/E4mXetngUlyjr409+6JxKF6/H
         ABQiU4NSCN+ojMhHc+dOaF1GPOONWYBay5u/LofztO1ErQcuHfPSlnkzkTCXkJsBoLsy
         ZCBA1MDPWNBVSby3axf5AvAQ8SGnEEsaUdUHzvitpTHzHVE799PmRQGj5xVSBW+9h8ms
         5/N1ehMF2jTAuygx0JO7XW8YXf6DMWm5x5r0/jdbE5CbQggvE5YV1udRxpuhFwFeMO5V
         1U3F7vOp0eVrouZsMkCR1tNYi6nk/LnO786i9az8GxNkvqAgg8wti3mbsyB2sSC4s/aJ
         iJhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949673; x=1798554473;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=;
        b=DgAzcHk+vWWNrYUvmgfN8MJLxmlm5uMapfw2PgfdMZRzttU4ZKErVcHRLxzdoewkOb
         W5c8jfdicHw76t9l+bAfHLz7TTRvGDIvaGfB1XNLJloxBvT5PNko8ePk7GV7Va0bm2Tq
         B2luqlibQKTtXZ5EKDG+K7F4N2xRAzCm03F6Xp3I5NG1TIYGEuiyRd9vED4KW+2t39X5
         7NIkoCreNUX5mmig6k2/aGJZgzgj84aw4xulsVDYGt0tl9yX2E0qX/1l4s/SPIpgK5Lc
         V/PvECe/PYCHzyzutGIerlqxdDUPLTkStjYkT1jT0bWUnohhQaC2W20AdAbIOA6x+rnW
         wPsA==
X-Forwarded-Encrypted: i=1; AL+hErHVBofAWM/PXZkSYgzoGOkaXjncZuyO0BQBXdOYpFJgtvtMZLoJcfAi7hUx7tGSQmW4e/NVvcWtT/T20N4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXj3i8hgx/8NPkPfZJbpSHBpGrO7Lf5v3JhtPNzMJLW6TI/+Yz
	2XArI6n2cLisL/fPUR6SwkZCYIdLI6anGwv1wqZGZ24glZOzSQE60rFzBA2dGyOl3+AAOZenOPL
	vse7qiMR0q0iEhStb4oieL/a2mUqGTg==
X-Received: from ejbbk14.prod.google.com ([2002:a17:906:b0ce:b0:c56:a888:fc3])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6620:b0:c59:a485:b511 with SMTP id a640c23a62f3a-c59ea957610mr156699666b.49.1797949672402;
 Tue, 22 Dec 2026 06:27:52 -0800 (PST)
Date: Tue, 22 Dec 2026 14:27:24 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222142725.1771321-1-jprusakowski@google.com>
Subject: [PATCH] f2fs: atomic: reject O_DIRECT before buffered fallback
From: Jan Prusakowski <jprusakowski@google.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: jaegeuk@kernel.org, chao@kernel.org, daehojeong@google.com, 
	kaleshsingh@google.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit b2c160f4f3cf ("f2fs: atomic: fix to forbid dio in atomic_file")
intended to reject direct I/O on atomic files with -EOPNOTSUPP, because
atomic writes rely on buffered writes redirected to the COW inode.

However, f2fs_file_read_iter() only checks f2fs_is_atomic_file() inside
f2fs_dio_read_iter(), and f2fs_file_write_iter() only checks it when
f2fs_should_use_dio() returns true. When an IOCB_DIRECT request is
aligned to the device logical block size but not to the filesystem
block size (for example, 4 KiB-aligned O_DIRECT on a 16 KiB block-size
filesystem) or when f2fs_force_buffered_io() applies,
f2fs_should_use_dio() returns false and the I/O silently falls back to
buffered I/O instead of returning -EOPNOTSUPP.

Reject (iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode)
before f2fs_should_use_dio() in both f2fs_file_read_iter() and
f2fs_file_write_iter(), preserving zero-length I/O behavior (returning
0) and keeping the i_gc_rwsem[READ]-protected check in
f2fs_dio_read_iter() for concurrent F2FS_IOC_START_ATOMIC_WRITE races.

Fixes: b2c160f4f3cf ("f2fs: atomic: fix to forbid dio in atomic_file")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..517739fabf68 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5722,6 +5722,10 @@ static ssize_t f2fs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (!f2fs_is_compress_backend_ready(inode))
 		return -EOPNOTSUPP;
 
+	/* dio is not compatible w/ atomic file */
+	if ((iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode))
+		return iov_iter_count(to) ? -EOPNOTSUPP : 0;
+
 	if (trace_f2fs_dataread_start_enabled())
 		f2fs_trace_rw_file_path(iocb->ki_filp, iocb->ki_pos,
 					iov_iter_count(to), READ);
@@ -6155,15 +6159,15 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	bufio_start_pos = iocb->ki_pos;
 
-	/* Determine whether we will do a direct write or a buffered write. */
-	dio = f2fs_should_use_dio(inode, iocb, from);
-
 	/* dio is not compatible w/ atomic write */
-	if (dio && f2fs_is_atomic_file(inode)) {
+	if ((iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode)) {
 		ret = -EOPNOTSUPP;
 		goto out_unlock;
 	}
 
+	/* Determine whether we will do a direct write or a buffered write. */
+	dio = f2fs_should_use_dio(inode, iocb, from);
+
 	/* Possibly preallocate the blocks for the write. */
 	target_size = iocb->ki_pos + iov_iter_count(from);
 	preallocated = f2fs_preallocate_blocks(iocb, from, dio);
-- 
2.98.0.rc2.307.g244b56dba8-goog

