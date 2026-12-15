Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319572;
	b=iZTghMWihSanhLneV5vjQqyn2yAcRg8O1nLQF9OVScfq9GrWwb0bIYIX3R/22VDQHLgc
	 tOqzw9N+LwZpIuHkdNhHmUxxyPNcLhcpw3Y8/85DXJj8rG/tbNzp8s4r2j7Q8AlKN7M1C
	 pK2rQKuXynaXIOvtUlHA+rako9eMUMchfG0t3+xzpkQfH3OfYWKOTeJunagjenSQzNcjS
	 X2QBVPIPxP6GgYdsMFjCsv3NccLqb4x2qUa+F1BqTO1VrJPdIpvFLNTlx32Q2U1lP7b4s
	 ied5YCK8mzxNaarggaC5HzopfAd+AJ3pl6oDlE0qRNmRNI/rUWpNYNapO605KZS5LiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
	b=ZR5W2PDCU3+UbI88ITdHjcIhTVWmOgkImWz2Q3FR+kgMTz4DX2J8Y7zZUsppzB3q1Mif
	 BaT9VFcks+36DWzHPk4jYMzldO0/D5nILtb7Cf/wMm2wXjJ4dXCxFBysxC9Pd5cw+ldL9
	 0A+LQcny+a+PHhJMroSxQ8+4XNtx5ttM7/+WN893DjwjZ4dWn1uNEuFXs7hJZTNm2kc/X
	 ZNyya1wn22V92/i7vNIQo45iX73T8vsPUmeapv+J1EQ4Q465qkj3UB+1Hn+qD++IbAXO3
	 8r77d1uQ04CN7IeyfemcgfEBuJ3yOWbMFVV5ko5Qj8HjjL/Vdo+HnkIu+ckIyMtoBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIYedcBa;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34DA606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34DA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIYedcBa
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so204386a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319571; x=1797924371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=sIYedcBa64AYzGJbjs6C3qkbB+HG8F9S77g6/Bj7sEAEdbo9xH57rDY3obRYqA6RJO
         1wJLjqZDJGHV+uDRQg6LMZ2dOxOcBeB68tOhtIY1x8R+/HwuN5758kq2/zardCU6EARA
         LhH5FK7Nv091o2ghTtdvQVT73yBza8UTfMEq39DaATxPBoRKMYr+4oaFRxyjsyEF+TrZ
         H9sZZy9a5k+lh3i5FjmtDfUrb0Q8Z1bONGrqxOv37mtZZJaFIJdJQpj5zMV3TmW356P/
         pVc4rc/x3HMQXMS3xOHCvgYBPHPLSGolSO8jDkrWn62gpbtAVQWwpM5LrFN/TNYP9uet
         TO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319571; x=1797924371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=0j9y2mrSGm4cPqOgzQ4/CjGoBmq+YHjRHMQ2Nq+PwUHRM+AO5AB8yB2IoG1Ak9g9/9
         ezxNZmmA+J0M9Up7V9Ebe1B1XYzHS83tDn4U0NryNpGTBITMntZUBEcH3qmkP/WcRNk8
         o35GUayeB7A3xZCl0wGT2zG86xVvFL566aoKvEVkKFjoOS2GhRIerThkW5Qx1m7AwWxY
         95u5B0rrl+KN2JcwOG0Ll7NEbvl5OpS9KOCmtEQP1E4jVIn7HaBxZao6hbfKggt3e6uZ
         zk75V8tzhoI+EN5Ws0t09VjbrN7CK/ru2e7bntQGMO0MACFJdQUHYME1Mdy7XrFnE2nS
         BSiQ==
X-Forwarded-Encrypted: i=1; AL+hErE+fAMMCoAD4jq4C9wRkA8xJgMBN14up+23Iaf99WQesbKkHUz4wqQ18Hnp9XKWJJ7pOaV135pcY25R9ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uE54xLjYL9vewD6Zngvmof2SdxMCdvZNesFSCK1S8KMROEn96DU
	U5o17yASRDVrDGiB3B3ZKFMXcZ/gRjlRzkikrCGogXrt8PLNbJzw2xcu
X-Gm-Gg: AZFdTZeryv9bISuxjQUu3svrnbUYcmNWDpgYyKMxjZnTR5UVX37kHefIGPGV8EieMDz
	s7gaKfiiSG8YN0vhy93P8/NhG+nvpK5WWGCfBcxtYnlCmL2sze3nocLTTojMwmKAtgRHrCpYFbF
	CNR885T/r9rWtSaqU9KLYN12KN9ee4YdmJK5iHF3XchZzdyGTZYTfr3xKUG3FncTjOTJckxEDtT
	J3QvsOvcaTAcoH7chIXmCu6UV3w3WaRC/pcDTxlkfI3vynzy+vHDnUlctYDYqpYiDx22bXvKbKh
	KkV81KVLJFJu7igqUo4PtiOHdONEfuTnZ44q1yhJgkOHoIkx2SkHu/MNcaAWUob160E3k0JTcXG
	BjP1efgYOcMqOZuxtUg0ZCI9GxUQ76xWMNgfi+ikl4Y7UKaOk5aJtMNtcAoUezjfmMp3h6bnduO
	zo71rfovti/DL8NaPJIyOHCc9K9Ht2yKN4baTr30boA8aPj4Q/wuB2tfhfXOQMo6qbdCO1HErmA
	Q54ron/abfZ+NbLwRzpmn3t9yFC8uBR13BjfNHHHsiWLetbwWCi7hmRU6yqvzysfhBX/pNetbW/
	g9lhxIPl9OYqbyrEnb8ifBHtBBB0xyjUAQccBO+DudOwaMvfWn/cXxidX1P8DaLAOaA=
X-Received: by 2002:a17:903:2a85:b0:2e9:460e:ca57 with SMTP id d9443c01a7336-2f4a929a2e4mr70921635ad.15.1797319570804;
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 15 Dec 2026 15:26:03 +0800
Message-ID: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault through a shared mapping can move the initialized size of
a file over clusters that were never zeroed, so they read back old disk
contents.  Patch 1 fixes that: the fault zeroes the gap first, as a
write does.

Patch 2 covers what patch 1 leaves open because a fault does not hold
i_rwsem: an O_DIRECT read that races with the zeroing, and a failed
write-back of the zeroes.  It writes the zeroes back in the fault, which
costs time for stores that skip ahead in a file.

Patch 1 does not depend on patch 2.

Changes since v8, which was one patch:
- Split into the zeroing and the write-back.
- Do not move the initialized size into a cluster that is not
  allocated yet; the fault allocates and zeroes it after the runlist
  shows it (Sashiko).
- Compare the fault with the end of the file using <, and take
  sb_start_pagefault() in mmap() and skip it on a read-only volume
  (Sashiko).

Patch 2 conflicts with patch 17 of Ernest's delayed allocation v10 in
the iomap_zero_range() call of __ntfs_extend_initialized_size(): keep
its length and pass &did_zero.

v8: https://lore.kernel.org/all/20261214080449.2666374-1-zhanxusheng1024@gmail.com/
v7: https://lore.kernel.org/all/20261212090157.2034968-1-zhanxusheng1024@gmail.com/
v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next b327e561ac1e with the free space filled
with a pattern first, 64K clusters, bytes of old disk contents read
back after a remount:

                                       base    1      1+2
  the example                          61440   0      0
  store at 300K, 4K file grown         61440   0      0
  resident file grown, store at 512K   61440   0      0
  store into a hole at 68K             0       0      0
  Baolin's failed direct reads,        2 of 4  2 of 4 0 of 4
  runs with old contents
  63 stores 1M apart into 64M          16 ms   321 ms 383 ms

With 4K clusters every case reads 0.  The truncate race leaves 65536,
200 gapped writes do no write I/O, and mmap, fsx, insert and collapse
range, aio, partial O_DIRECT and the short write cases match the base.
No lockdep or KASAN reports.


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  | 65 +++++++++++++++++++++++++++++++--
 fs/ntfs/inode.c | 97 +++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |  5 ++-
 3 files changed, 154 insertions(+), 13 deletions(-)


base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.43.0

