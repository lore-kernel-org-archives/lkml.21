Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941516;
	b=Zkw7xZgVSiCJXmGplpe7fh1+L6wyP5PfW93Yzw9jf6MNs6h5MfdZr5lotvuULkGO04Q9
	 xnWpP7uq/GPO5yRPwCJ9paazK+bsFAK77yUtel5DK9CdQjkfZX86OygNgHUA17hIZc2A9
	 hYEV6YYrKWmzRLLePhw7nJEqX/A6TUmVQV2+unEw9J01nO8MuhhIiexxF5n8JTMXG7gXZ
	 u5KpVa5KXjw1/mbqIsufAoUDW/7+O9eqkxqeJLXOL8QJU5wPqL9IZjZ0TzBlWDWqxyvG5
	 xOvzFZHBCG6A8bCOviuRV6a8Cp1boKphE7Bpli1zM4KUYEFqTwKAp3asmjnewoq8t/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
	b=gl6n++nVLVNcstx2+uA1n/FUpgPWWZzn4M+c19Yv9yzMbhgfY7q6Eb1AlRhOi/QNUZv8
	 azEX/RGuyPykSmfzZfxpjbn+ak/xHD0qMmrX06l/2PelaG3nT0qkeN/JsJMKw8/I4oy0E
	 XPq/7CTRBW9X8DhXW06jCQYTOQTRiy2GCRG13s/WUmW4uCZ7RhrT58dfw+7WMzEd94Xzj
	 DX97XIYIq1NherDAcWSs6yEPEtCkxfelB5CINd4tBtZlIkWm1XKfkmWH7t5pFXGHpEj3L
	 h4JdJGzxKzsKOokyRx3RxNZ7DUNzktJtCYl01ye1lc4HxmvexhR06Cf3+yU/2rN2xhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10085606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10085606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso504403b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941515; x=1798546315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=o5LakoMn+w8eCDcLE0Ldhv0WsMsK9rV7/8EYUwF7ZlT8LmToFz421f3XOzPsK/ZaCR
         UeFNSHSj7XIUKFfJXrIJH7lmOYbf7SLLoBbr9ZwR/Se4MPBmXBJjGu4lyQENBTcMnG8Y
         KFiwrjdyuoH+sHYHQr+Gru4a759Zkl3ElXPRRjY55Xj7nPlRiim+mrIzPSnZk/12+aDa
         c1bHw19VmbkFeB2iFFNwwnIGGjkOOOKThyNqlqjzDvlbEMhw0afDaqPlTsiP7NJl6LT8
         QqrF65NLxGi78oBv+6ZwvifyKqMkC/pQ7jFVQ/yeoiaEQKHt5MwC40co+xcFY70ImTW5
         xNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941515; x=1798546315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=Ito4l2uTVcgiRehPVmxBGtupYaitobWS71D+YLPsBEVKBFPhmX757Lo7EqabTFNjRW
         EzKOH5ycFJMk3expy0njKK9tqW4MbEE5X8PEfStT7FhiOnlXFL29b223+jVj3OFxg8ZG
         7BsdaSK5PIEep7NGVGm4esk2R9jlnoFrGi/bTrGgCkMbM+04isIweBUuLtV7bGN3ZEg7
         SFC7ZltNTIXR68T12yinPl2b8DILtPoPoRfs+n1HEuV2igSOIfCSD4T8OLmXBjmTL7zP
         Djq9Oh4aw/wygKG6hOHyWhDruuUvhbZLVeaKe8cGU7SCG2+gcYb5Hn4BvnmPPjOnxPDd
         5vOQ==
X-Forwarded-Encrypted: i=1; AL+hErEUC8eB5mll5przo6KfZW+XLznypQdlaoBe31C5d/FZugEwbCkGYN0UIpfmCsIoxfv74qnu79P4F7jZ/NM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRu6MtPmqPBi+17LqmERTTBcVsU/6OQ3zLWBbQ0ng6PJKaBgrI
	yLJDzQhp16olzhDRJdLuLQ7jkx0coVoy8cvSp/gAK8l0VdmXP4ZdPp4u
X-Gm-Gg: AZFdTZeWn8fktH9GpBjYaHWFi2jK9Jwv29dQICgLrvTRPmKWbryuyiKGZxTikFCOO5B
	DRa492Qa7RTrE1vG2USXo5V+u+mnCqlOlo54WG+KJTUnWskJGJH5oa/FlrnIinmdt5W/w+UERZ5
	vYcc7C0qHjH6CuNo9i/AA0POpEiX0TIN7jO4V3iTbk4rqyVpxj44Ss95J0dJXNqEILF8++ESbt0
	ezGvrVDanL9NK2Dr4fPkuhCM78UAFHetaFxfobWqQc1XXGIBHvkFuxDn2E4eQW4iQvAmPcifbUs
	9e07+jp7TGo0Xbmac49rsf2whWrWvCUbeiJ7rA6d52q02kANObKu6rUNvMqAz8m0BTs1Rvc7H/U
	N2o2zJhrT+A/s5PeMt88d19fRJUTRT2VvY3qobK0FcAEUCKgiaDYsfy4ZXnBTxvDDSkEMs70SaC
	1IbY0eF5sPXb8Xk4ooE9jzDRkrpYbW1JGjd9w4pW6EQPmPVvto7gGt9tE7BOdVk/6HZ8/pCsO7+
	N9mPKNyqLxrydEz1nk7rMR/sOjuuG9D94jeGvgOxtB6pavMkAdwGYmuCcd7WaiTdI6P3tUzuxCg
	+C6Wf014X9QqTDTArDQleqIaxUf8LY+ILTn1IkmO5Y4W56tyva6mA8zEJ7fkKgoXwbZmUzFBa1f
	MS/JaI9O1IYgbau1W83Wg
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr1662521b3a.19.1797941515170;
        Tue, 22 Dec 2026 04:11:55 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:54 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:44 +0800
Message-ID: <20261222121146.209419-1-wujianyue000@gmail.com>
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

This RFC series prevents hibernation from selecting non-persistent
block devices such as zram and brd as the hibernation image target. It
is based on akpm/mm-new (14b95caa9960).

Currently, find_first_swap() and __find_hibernation_swap_type() accept
any active swap area with a non-NULL sis->bdev. If a RAM-backed block
device such as zram is active before a persistent swap device (or is the
only active swap device), hibernation writes the snapshot image into
RAM. The write can fail under memory pressure, or finish and lose the
image after power off.

- Patch 1 adds BLK_FEAT_NON_PERSISTENT and bdev_non_persistent() in the
  block layer, inherits it across stacked devices, and sets it on zram,
  brd, and null_blk.
- Patch 2 skips bdev_non_persistent() swap areas in find_first_swap()
  and __find_hibernation_swap_type(). Active zram swap devices remain
  usable as normal swap while hibernation targets a persistent swap
  device.

Tested in QEMU with zram, brd, and virtio-blk (/dev/vda):
- zram only: automatic test_resume and SNAPSHOT_SET_SWAP_AREA both fail
  cleanly with -ENODEV.
- zram before /dev/vda: automatic test_resume skips zram0 (zram0 mm_stat
  unchanged) and writes/restores the image on /dev/vda.
- zram before /dev/vda: SNAPSHOT_SET_SWAP_AREA on /dev/vda succeeds.
- brd (/dev/ram0) only: automatic test_resume fails cleanly with
  -ENODEV.

Feedback is especially welcome on:
1. Whether BLK_FEAT_NON_PERSISTENT is the right block-layer abstraction
   for devices that lose data across power loss.
2. Whether explicit resume=/SNAPSHOT_SET_SWAP_AREA selection should also
   reject non-persistent devices, or only automatic find_first_swap()
   should skip them (e.g., for test_resume).

Jianyue Wu (2):
  block: add BLK_FEAT_NON_PERSISTENT feature flag
  mm/swap: skip non-persistent block devices for hibernation

 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 mm/swapfile.c                 |  6 ++++--
 5 files changed, 18 insertions(+), 5 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.43.0

