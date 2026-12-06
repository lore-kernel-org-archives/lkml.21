Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546955;
	b=K6Rk/XSxLgAYGCXTFbpJxZZO2hdOKV+5juA9nvngGKFNZr95CAVwoUy1/XMHrExG+nKF
	 3Hzjp92OXYMnWy2QPlhvflQFfHeN82pRQNQjlv11J0q2TuX4D4raHQ8VfkkKtp/yMb0SX
	 4YnD0S/InAoXqZ7CuAeQXHbnM1ragzLvtanlqyR4M2BVCnmHT3kWB870/bEyrja6eBu5r
	 QXS2vAQb2RMl+S9tJ69BHso8k6LMUc9OuQypoY8DPwgrSkZUYBQqfUCjCSukTAK4eJZ7W
	 De2e7u0AslDPXIB68WLB4JMxDseYc8kGleyTqGvDoys4xpAO8vHhYRXXhrlWmtyoSlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
	b=B3oFbAez49rwNjOoPyk5sIvIx952MClCxlySn2NBGeYDwiDA8bV+AZjDJYSl+zm67FV4
	 BJJCtfEVsyB4PbWzfbnjRFsyIh56kX3ieBC/9+no5oDo33hhfqmCXdzwDJc09YDe2aFm7
	 a1q98K/4NYW3DZSiQEkQObT0GZJ4lEqP2o4MA1dUqZAlY+w/W6KlZjDc9Y4eyKbYBQR7q
	 1oL2Mh6aUdaeuwT48XpcNg3QMwVHsXaeGeMFTwUerrU7zn5+rmQXztUkbN66U3JkVt7jI
	 iAGPr3VIRncxcfNa3RyRCXr5usAW9MaTRjJruyzSyKvLeWgoxZQYT0fYH+cWPyKUDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k7giDqj0;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D2F606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k7giDqj0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso2873359eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546954; x=1797151754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=k7giDqj0Ev9N/3RHtcxsK43toyQIH56MuMh3FiYI43rQRi90iSEtaUnECUxnJVp8Pw
         95ZbTKg6uPDf25aW86z/3WcXOs/3jmgNKyu/3uJXms65cH/ke1h+rqky3ZEMIuV5/qI1
         KAPVFFSHZy9bsALUkdi54VmMhGjQpunfw7pN4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546954; x=1797151754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLiqwqTRg3fpkVEt5dX5eHw0va9yWEJGPggGYhCQsHQ=;
        b=xROYD3i4z5lFPAK4cB+x+BoLEdPuqOTY1k11zCPdX+96xhRdHSWMXrr4w4YIOAD2UC
         37cdPUdYlsjvTxMd2LWvUx15iKLkUORXRa7uyzLBXGYih2huYzAwlMURbyFvr9WqCCpN
         Q4C2SKl5777ENlaN1ue3+ueoEqVbqL2MOcCFW78ZmDQwVGZKcrBB/tpUXWr31tIH98f2
         sy7oH4r8NnjxIZBC1gfk1XRnddk0tkreRz9K5nLRf6CWrnF4eXtqw9YzsCxRZIepL58Z
         L/k5s3qD10U+f+LA/0xL2QFIu+MGZngkMl0GNHNYzG5HZBBf9fIVzT0o1q2TfXX+LzAs
         BpKw==
X-Forwarded-Encrypted: i=1; AL+hErFXVxajNtduAie8G+hIZMslO6FDK70PPJ9o7jO2tn+HZaFSNYLjKgGzBHmmkjI/x49vUGVf/dRUZvRsTlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe/WhQkUBsGoF8AQ7aCrHbvnss55WPtRC7hGmlMl3dBWOYhWxu
	bPiHUm7PJdJRvdlPTEznZki98rn2EdfaAgKR1H25rP2K+GY7YL9A5XyFS9lLe8I/Cg==
X-Gm-Gg: AZFdTZen26ICXr/aZvPO+kIE0ov4wVBZZfRp371Ea62rS1+PEo+XBN3czddX5ooiPaX
	PX1k+Xt4agcl3wcO10lQDzvot596gMZSEwxjAXoj9kD4cbU1dMzfqvBiDLqiGuEuvcwo2vuRfbV
	ukBScGcmAXPc7u7Z4NFG2eDH/qHwunqjJ6Agr2OI7GWUWdrxj0cbLMVaLxGd7mi5aZZH7SvP54t
	r/yq1P2HI7+/ShOsa05PsUv3faYg9mRiVneORjECRSAUVIuEAhm1f1I4A807q8SrUO8Plw9LW5q
	mEBxtY0lGIwzlHZEdM8MPIGip5i3ECcBBgxsSspqwvlMwgDYq/s4DmgAHDAC5WfxR+1Nh53jVVZ
	aeV6c9827uD4PuoX+XvlL3DehEsKzknQFJeNhk0usVplP24mzaPMLwH2tcSz7hGO5w4RhPWi4EM
	BAMSBipVUItl/3toqZRQgJiQCT/K9laBli5enEbJ6yADlVYxsseF8ND+pVKJAYCNAEvHL8/M4VU
	RqrBlbBBLiTqFaHmywRNKpLNBJ0qXuCpbXOk590kJMZDjS9d1nNE6elLpWsxAniBPOgvTGTU1aJ
	xBKEp0gy6I3wIQps5GDp4ZPNJ4RSv0ljimz3ZjMrTmdryVCgCZJU2qjwnU/qR/xKYc5TM5JfvEr
	Oqy7xrke52adgtt2m8e0=
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr10594289eec.6.1796546953549;
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:13 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Sun,  6 Dec 2026 17:48:49 +0900
Message-ID: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v1 -> v2:
- added a dynamic exponential backoff to deferred compaction
- updated kernel doc and documentation
- re-shuffled pool members to avoid cache line sharing (Sashiko)

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 ++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 167 +++++++++++++-------
 6 files changed, 173 insertions(+), 54 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

