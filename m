Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611089;
	b=1z6LuUGPyFRaPZd2PMPR8moiBtD8AzAkYC0DApYI1tYGzdLc7q3ToMhiZUBIwcJl0wPz
	 7CFuUreKUeavdxYjKnwa9NRdLL0MErQGgHVjF0nJTpkYz24V8j5M6m0+1keUfGDeqih1M
	 o3B4FBXRwdD80IUI/TNxKRtzNYTilwutiD7hXKH/q5zSTsrCOIxUnAnLLY/e9dknvkKI2
	 /7C1XJgMfl9j5jSdkAlBTkdMzjpttFwjZQl7yIm0fiHfYmbgL5bjqzjHrbrYsfbbcorSx
	 jXn77U3OsoYLh/qzxy4EUmxFNgwN8/mgWveEo8TUGN2CX3hTN7HsrwdoOmqLTnpiiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LpLNIOfwu1r/EyeUsOCCua5fCxevhgEoxUaZ7RsqjG8=;
	b=yx5h6FRHud7GYHboE+Wzs9V0IvAsj0To2F4I/wyzXy3zSbQZBktJ9W02jxp7uM0CU18S
	 3tIfSJr94IsGTBMamymZ6816b1PVSVchIOwfoF3+Ymjq1rNzEQDpyKQeW3XN2yj22HgUq
	 RSH6kSbF1e3GgBsE0XmDQA15ha6c7z4mrHsTYEhb+BqK6RHUoWTYT/GD1aLRHqFNAiTnm
	 lrySsgDiySBmusRPUnk0fJ6ZGH76GK/Q8W4EwZetY/paR4T3YPGIXKhsZMZ/8P1+0X1uE
	 +dtwCnw9Wa+ZTdjJXDDM5ElI3RrllFJhHLjT0Fg7TVVC5yBkGYpbEVT2NQP4TDP95KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CZnG/Wn9";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1349C606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1349C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZnG/Wn9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14634f546so264149a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611088; x=1797215888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpLNIOfwu1r/EyeUsOCCua5fCxevhgEoxUaZ7RsqjG8=;
        b=CZnG/Wn9ySH2KllOMBQClyDA+cWuy65PCCZkfZu+VpGww2CJqjHYUPVvllcI5E0nvv
         9KP4Z2pO/83ef0tkptRlwdbqj4SLDzZTKXtrMLwJR6RwzhnVyWBcpUsN4lQl06e8dXlT
         AGhaboRy20D8K/DiFx0ajrmHS4WW5Q9TCVRo0xvJe0D84FJG2ADoivbtvpruUjthqAsS
         LSQ3kiughHKjKt7RUvthhfmupz5LQW3MS6WYoApD5aAKgLT6pheNLyk12VPjjMwuReSe
         PT3TobbQiK0ouUvGJIo4CjIVAq8H5Ts6NmV0YjgIGxYEI+Al1zwanyJTmAhfXDszOP5E
         M6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611088; x=1797215888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpLNIOfwu1r/EyeUsOCCua5fCxevhgEoxUaZ7RsqjG8=;
        b=D3TbWMTcDPYsbUecOmCqgN84x3xR5TJMcpNXhUtAOut/brCmV68qrFUFoF73xbAAF7
         kZmaahdctbfd3I9QUbro2Y2Ih+DCuVastj/tVAmRTbUdC9FqzFfLE+ET+z6RIjTBbn/9
         5fb+N5ORCpE6SdY+kz1QPONBGCjuK6Fm4ipxSHzlkujhejtr7ZdBwcP6VoCJ7zjy5fgX
         pU9wH+F3GRfl0lE1bibvVerY5aM+Xk3mQdhqbF71yBZhmXsvlbtYTp55prXaf3c1AbCY
         cemZjuIZLCBg55FUaPUtDJ3MGs2RibWmo9A3EGYq2ZRt/S8Dl7s2Hr1oiBcm/VgcdYHv
         C4JA==
X-Forwarded-Encrypted: i=1; AL+hErE9RPId4gW5ojCZqPBR6ZecOUynqZpimyOpjsgLfrhYtQ/K4p2vuJzQK9+eaqkqaHCjpOXPSCCXdFAbRsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGBL0lOpwVRb+MWROmQ6YOG4O2HSFH9MSWqdr+SQq+ZLDDOJ/
	W+on69sSjyPyv82VoOA4sc828e5LbzsWSrzBITwZnmyEelAKG51M6DqW
X-Gm-Gg: AZFdTZdkmmud6smItbbJGOmNXkRnKepCtL1ar1FlGC44BEMSFYQEZoFoO+xrgcQoK6T
	L5bsh7EBzG88LnyC8SHeNTCiCupDEP5ko3XoH29dqGzRmBpmBUWWnhTec0XQAlugvkFsMURL1vb
	zH5VMBWk1Amu5w8tvAzyYqPPrmm+D7Jn4djGH9Ybl56xoQNl5ztn9EA0kqyI/cShIhyIvlduNkL
	29NsfXRoeYgdu2b7z+epi84ogOGUB+pjB5/QEO2zx0XkLkM+Sl4gnjebKGXDZ9hOusAHf9ElB4l
	zHz3p3gZ74D1ID2hrbZSaRFkOE6zGqX7Ol1W2LMP5FNgn6ikMouKR1OIMg6iVeiOdXMQaU+Q14E
	So5FWyhgw1pgdi2JvM5XU/AyelELBEZ3daUWt2aoHEMPZNPwK4IPFsIWtuaKcKjv3JFFR/fPQPY
	AtQwhesbRWsocS8QQwwjtRu36bZmqyV/fPAwKzmP2sedpbvQXZrOxZBSiPR9ZRzIjPqaXZG5IXA
	nENx6mZvS6r8kck4Aixq+brMwCltBNn1bD1FJqJIh+Dwca5Rh+C2QuoxcS4V0ELhRot8A0UjS7u
	vbFdkYLLEL6xwoC2uy/JchqsPSPGAdRfTw==
X-Received: by 2002:a17:90b:134f:b0:3b4:2eb:d9cf with SMTP id 98e67ed59e1d1-3b5e063da1emr7652326a91.19.1796611088144;
        Sun, 06 Dec 2026 18:38:08 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:07 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 0/4] mtdchar: per-device bounce buffer policy
Date: Mon,  7 Dec 2026 10:37:57 +0800
Message-Id: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series implements a per-device bounce buffer allocation policy:
low-level drivers decide whether they may receive non-linear-map
buffers, and a helper applies the allocation policy accordingly.
The design follows the discussion with Miquel [1][2], and the
previous revision of this series is at [3].

Patch 1 introduces mtd->allows_vmalloc_bufs (defaults to false,
partitions inherit it from their master) and mtd_alloc_buf()/
mtd_free_buf().  By default buffers come from mtd_kmalloc_up_to(),
which shrinks the size under fragmentation.  Drivers that can
handle non-linear-map buffers may set the flag to get
kvmalloc()'s vmalloc fallback instead, so a large read()/write()
no longer degrades into many small mtd_read()/mtd_write() calls.

Patch 2 fixes a pre-existing bug found while re-reviewing v3:
the bounce buffer size is taken from the unclamped count, so a
read() near the end of a device allocates far more than the
actual transfer.

Patch 3 converts mtdchar_read()/mtdchar_write() to the helper.

Patch 4 is the first user: rpc-if copies data with the CPU
(memcpy_fromio), so vmalloc'd buffers are safe to hand over;
am654-hbmc, whose DMA fast path a vmalloc'd buffer would
bypass, keeps the default behaviour.  This conversion is
compile-tested only.

Changes in v5 (from the sashiko-bot review of v4):
- Add __GFP_NOWARN to the kvmalloc() call so an expected
  -ENOMEM does not splatter the log.
- Route !CONFIG_MMU systems through mtd_kmalloc_up_to():
  without an MMU the vmalloc fallback is just another
  contiguous allocation, so the opt-in would only lose the
  shrinking backoff there.
- Drop the KMALLOC_MAX_SIZE clamp: it silently shrank large
  requests, contradicting the no-degradation contract, and
  scaled up to 512 MiB on 64 KiB page systems.  Requests are
  already bounded by what the device has left, and kvmalloc()
  refuses crazy sizes on its own.
- Correct the Fixes tag of the clamp patch (the bug dates
  back to 3e45cf5e85a4, not to 2.6.12) and drop the inaccurate
  vmalloc space mention from its commit message.
- Fix the kernel-doc "Return:" section marker.

Changes in v4:
- Add __GFP_NORETRY to the kvmalloc() call to avoid the OOM
  killer.
- Fix the unclamped bounce buffer size as a separate patch.
- Restrict the hyperbus opt-in to rpc-if only, instead of opting
  in both controllers from the core.
- Drop the onenand samsung opt-in (its DMA path only serves
  aligned, single-page accesses, so a vmalloc'd buffer would
  hurt performance for unaligned transfers).
- Re-run the platform tests on v4: the opt-in still delivers
  the full-size transfer in one piece under heavy
  fragmentation, matching the v3 numbers.

[1] https://lore.kernel.org/linux-mtd/875wxtf8uy.fsf@bootlin.com/
[2] https://lore.kernel.org/linux-mtd/87ecbyk5wo.fsf@bootlin.com/
[3] https://lore.kernel.org/linux-mtd/20261204091640.444442-1-leeonion.muyu@gmail.com/

Ping Li (4):
  mtd: core: add per-device bounce buffer allocation helper
  mtd: mtdchar: clamp bounce buffer size to the remaining transfer
  mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
  mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers

 drivers/mtd/hyperbus/hyperbus-core.c |  1 +
 drivers/mtd/hyperbus/rpc-if.c        |  1 +
 drivers/mtd/mtdchar.c                | 30 +++++++++---------
 drivers/mtd/mtdcore.c               | 47 ++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c               |  1 +
 include/linux/mtd/hyperbus.h         |  2 ++
 include/linux/mtd/mtd.h              |  9 ++++++
 7 files changed, 77 insertions(+), 14 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1
