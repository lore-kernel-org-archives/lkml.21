Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652797;
	b=pW7UytcxmgkZ1QhieG0uJ20OG+yMu3e/GECksa/TRu8A3Yb1n/BhcGJXcvKte8pb4PhQ
	 1yD3cYvVStuQHANeCiK5fSV94YKli5Gt+13rLcfINLjCzKyWxzQHAnPemAu+oLBHOBxBz
	 +2pNfyat3h32QO1/JWXXPfS4y09IiuF5ibHEIqlMsgWJ58t9uWe7g++QRie53nJLD0KQP
	 frmQU3pYyA0QlUQWzGjWKv/oahVcI6mzrC/rUzw4PJg26y6sKWKFsInz53Lju1eCLMNcw
	 Zy5tqOMobHyXn0u/wegu8cbRba52CeOr5KOEz/2TUd3aTPuDyRTb2sXPvRzrBfaGThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=;
	b=FfUIBBaNQM4lsTfjm0sM+NxKgZ9a+qj8CSSI/e/k6yJEQuAjdoP3i3eLwNJNj9uYo5lr
	 66KYHZo0JMIoNsA/Fy/nKURLwDu4EIlBPHUKEsWufRagwI6xJasIYCUcJpr/BosnewKrb
	 gALQ3eEyOYSB7Gi7W1w315RK54QEYNwZA4QHHETL0ymkYcBCNw/hUWDpJi1oxC2omj3ZX
	 stSVBrs3qlTLJaYs+Tn08g3aApK+mRuSQahDkwPDHgRkCMpaqWeX3R+UYz9zhV0TjbpuU
	 9EvZnVaUTjEG9qwRXZlhQr0Q8k90cTv5qN/d05A5bwNPUF6m8rC1O8m+MB9NU4YHsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0LHRUC5;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0LHRUC5
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso25268335e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652796; x=1797257596; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=;
        b=M0LHRUC5qSczLnfrfrC4QGiMFzJ8NDeJKKQZrFvxOKNHgDXibT2hWFpz9ev7WTbG4q
         s5/STQlEkOQcGTOSWd7M3ATupsNs/3WD+q2/agK25Cb9xLtgVDGImjHgTHv9uxlNWc5/
         W10jmjmQ5fyHyxRkNUxxxhgBRo9yAxF6rlu+xyjP8TEudAjcWYChzsY7CJV35osyukwr
         ILoiRdqN5gIs5QvgVc9DmnC++IIVMUKdWD3Ow/3Ihm6WeKlgUyu98blem0Hce1aLfs5Q
         Wf4LbMhZ7JWF/ENenCeECiM1pDuHFFlV2iFfnhLDQsP58ihfH+6a+7QqOIGFQDISVYNI
         HG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652796; x=1797257596;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=;
        b=Rbob58J6KDvOG8KGsNqFQhXxGgBK/NeKFCkp6o1NIcF0g/g5IMSrLKURtzNGbKoZfY
         RBPLPgyIwdMcpOIlmzWFbm7IJ5ahkkyaid1ZhVzspc7omI/nEjTD1z1uPYJJ/GRx5oII
         uOrgv76NK2jNqFaHiVeIEVXlvgLbA5q9IvmgQDTUyYMpcWcmmdAK+n18aV5IzAA8R2Ff
         RE+doZFoeovaoCOShyuewgViU/0bs6akOmhNNd2Zx+0XL1ZcpEt3DO1iCivRMlnEnXFK
         jih6YwowVSZHoyfDyj7Y2hI6d/iWIZ+Z/WYxWev0ESadB+2X4KM8rgvzr07RUMaW676p
         2tnA==
X-Forwarded-Encrypted: i=1; AL+hErEpTe9hTheAJMJv9OBNFCWiMu9lR0dR+wEp1Re2oVjb2HBMfByXSbblLWHp9yia0VlwY3jGuVzwfggjnrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HJn+su7i+ug54/evBH0x8r86gVk1I/BLPl5AUhC5nK9/K+0jn
	uCXGJd27W4yIAQiflbYAQVXQFO+6xV/OAXWL6I++XZk29icM29RXoyzxDxnCKWsgSQUz4xrnXHO
	M/YF4APcxudkIiWOC0q+gnCBslm0ryg==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr209799055e9.24.1796652795345;
 Mon, 07 Dec 2026 06:13:15 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:53 +0000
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
Message-ID: <20261207141258.4085122-1-jprusakowski@google.com>
Subject: [PATCH 0/5] f2fs: fix error handling in direct-write fallback and
 compression paths
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series collects five standalone bug fixes found while working on
xfstests generic/250 and generic/252 (stale data exposure on failed
writes under dm-error). They are split out from the v1 submission [1]
so they can be reviewed and merged independently of the deferred
block-address update work.

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/

Two follow-up series will build on top of this:
- Series 2 (5 patches): in-flight block tracking and deferred block
  address updates for direct writes (fixes generic/250 and generic/252
  in default, encrypt, and LFS modes).
- Series 3 (5 patches): deferred block address updates for buffered
  out-of-place and compressed cluster writes (fixes generic/250 and
  generic/252 in compress mode).

Summary of fixes:
1: Use GFP_NOWAIT instead of GFP_NOFS when reporting fserror metadata
   errors from f2fs_decompress_cluster() outside task context.
2: Return -EIO instead of retrying until checkpoint shutdown on read
   errors in prepare_compress_overwrite(), and unlock folios before
   dropping references.
3: Keep the old block address in the dnode when an out-of-place write
   fails to allocate a block.
4: Propagate errors from the buffered fallback of O_DIRECT writes
   (matching direct_write_fallback()), flush whole compressed clusters,
   and return -EAGAIN rather than falling back on IOCB_NOWAIT.
5: Defer decrementing i_compr_blocks until an out-of-place raw write
   overwriting a compressed cluster is actually submitted.

Testing:
- Applies and builds cleanly, no regressions with xfstests (default, compress,
  and encrypt configurations with lockdep and kmemleak).

Based on linux-f2fs/dev (029b14ff22f2).

Jan Prusakowski (5):
  f2fs: compress: avoid sleeping in atomic context in
    f2fs_decompress_cluster()
  f2fs: compress: abort on read error in prepare_compress_overwrite()
  f2fs: keep old block address when out-of-place write fails to allocate
  f2fs: propagate errors from buffered fallback of O_DIRECT writes
  f2fs: compress: don't update i_compr_blocks if the write wasn't
    submitted

 fs/f2fs/compress.c | 27 +++++++++-------
 fs/f2fs/data.c     | 11 +++----
 fs/f2fs/file.c     | 77 ++++++++++++++++++++++++++++++++++++----------
 fs/f2fs/segment.c  |  7 ++++-
 4 files changed, 88 insertions(+), 34 deletions(-)


base-commit: 029b14ff22f28fddba992d58a216d30bda45586a
-- 
2.56.1.915.g69d5ec7298-goog

