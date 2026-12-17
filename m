Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550862;
	b=vISZsceiA0Bu67M5ND6uQ1Y0eGyhKtTULfco0dP/O9o0R06+M+HN4FzCau3cZ3x+St4W
	 5Bq3uc/guu5UUEPuPGLYgO16d7MMUX7osV08+UBtNE9YPrtRaeWvD0Un4qN0VWNIrvtmp
	 DxzaL3r9BwM4ZJAk80pMFFJ5Wu+1OpV9PLzR6Wp4XH/502tRxo852XBnctcYKwa24McxD
	 wFANime5Td6IKqYV1EOTJdEQXNGQE/47Cu8Cc6pVMn7301oH3Lqn+6hbLasYPt6MpUbem
	 yzDxWbvD0QFX7uNu4Pno5FE0bNBw1jplM1vFmFDmfa+2AyoOX+qyXVFt7Iz/5S95hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
	b=Sv+P63zXXLweAVaNFiNM5+6/Np+GQ2zfX76sG9FB0+7sw5Cicz+5TU5nVeipcCfbR2qe
	 hPMZyEdJIpPA5FkNBf0J+CsZCA3rkbfIhfkHRDDAoy5MUjFM8kZz914Z5jigYcNQBcCLi
	 A91nadD0uPBW7eOFD7QEKnl6W6GOWCQIOMfjns05vgqV9RoEVurmHNzbauhoGATdhwXm6
	 5ulO9yzJo7A/jgqz4IGFbB4H6EUY69rwHDj3h7PNAywCF8tjHrbZDL7KBeVLxslMXKTxn
	 0Sw84cApTYgyRa8IF7pgSTr9/Ur+kuPNDMEfoFMB63CgeKrVupWYp/Dc1amyzGRqPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r07MUDfQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FE6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r07MUDfQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2230374eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550861; x=1798155661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=r07MUDfQWfFmoCoVnZ4I496Lf0OEj58/TpFIi1CSj3YwqHxx3Bt3SuyUGw2muONpMD
         bQb2zWJdJjgMzsc+003qlzft0cCpPlVqRH1NlC/9DjEk8AH69aOLWJO9TtflPAa8/hMP
         dP8jhL7s1xngpNLUDF3XpPG/47IsKnlkYUK/35LXhK2vkP23Kr382TjYCgxZBJbzgCc9
         glGB4Dc3OFzYH2ZLYOebr24dSW/kXbFGVn/k2pRe0eGyh1T7TJn1foNrKTtVrQfhmwQf
         KQsxu8aO9vnxucs+YVuO+bYsOzzzjt7qDVm5qb+uFCBTpfcEXhN9oleuHtMoeg1gAJ4K
         VhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550861; x=1798155661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=CbwU3oTDe6c0m0g7a0YxLhSHFBVBcxsjWG4Z4pQWpjA0gjCu6Oh553jB1GQIGWuPFN
         vQCE5a3yfc9nwyt03v5ZKL8hEDepV6oxh5GWnxGYLcwGPZFJNjrCCmgGoQ/bJga8wf8h
         B42QboK28yGz1WuIu5AYHvUddjNHnLO0C9qfrTc3WDR8NHSl/iLcerq2T0DqkmVNaiMj
         mii2+7NIlasA+TaoJnZXxFH+SkFyS3ymOBqw+nmRJn22ktY0nLlThqKAMBiVFbjg8OHU
         LZdz0+3PP1I+CyCrnDsyz36Ghubh1ts5/mI3pwO+12IGvLDfDVwsSyjSgJjestCtUN6G
         VNng==
X-Forwarded-Encrypted: i=1; AL+hErGJ29QWneyVBuwx8SK/YWoiTyNGNszzKwTwTthu0fTxVRm4OehhzwWWn/FY7v1bXYfpv9zir0+gnyzBMOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHESKtf0bIos15SgBkDW0mSsvKobVLRjgysjfVM0rzi7JeIoFMB
	esWzUPwzq3mOivwu2VMCrZqTyEmhHdvxQDKN94Nim13ogpHqUsSgXkVD
X-Gm-Gg: AZFdTZcShpwHtzkNgKF7eoJ6eCyxZT2RbZQjsRlKBKFvgFU+Hm3LNxRsWtMmSz26ghu
	TuEbbr+hcgLILziiD3LyM2bhpNvXZ3NZWmytOABJsJF69RhkPH1Q3KXU0tGWwXTnGBEg1HQZiTu
	tx9IzDljBPPwUXWNdYX8qwWt4eRaM5zHRKttRxh25XZb/p2CpEjRdLpudG65iKl/g2bvzKk+N91
	0snVRwgWRHfcyzE08qFpBmYxmRR8n6QPoNNIouaWo/8WOGhPYUq/AtQsNhISQJr6x0ITuV9vyKH
	6TFHykyrkpkN5+/nt1+NmJJvzt31rSfLYSxzaiTxPiYU0WkNbHYs8arx+yTcr0+gxcveSVJlJkw
	2/QNmPkHuzPxeezY2u+9bGFFHQYxDZ4uzII6gmgEAPiGNB9j4DZkHk6DOdz0PQHGjHI/SaTPGfm
	c86MQITQLPAiUNU9DE/l1T63U4m2UtNchfXCvk82656VjV4SQ4a82b+QJUkJZCse44euLf+6D1G
	6XJOrAuXLOsVmzHlf3CYs9ykFQcbMVkQGkjkAQV3sX12bGa4BEiFVFfwdtTSxtRCrtxt11al9kx
	kmCvqmBcuG+C5/rM60t+qcAy2/ExqW9cKbJ4SuFouiL2oWaCTIOoxYKMD5dCeyWu4zQj1Zom5Kq
	BHullolfm9bHU38a+IeurS/Y25og=
X-Received: by 2002:a05:7300:7309:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a72629f15mr3685797eec.12.1797550860567;
        Thu, 17 Dec 2026 15:41:00 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.40.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:40:59 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 0/2] fuse-uring: fix reply validation and REGISTER error handling
Date: Fri, 18 Dec 2026 07:40:47 +0800
Message-Id: <20261217234049.29580-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This 2-patch series fixes two independent bugs in FUSE-over-io-uring
(fs/fuse/dev_uring.c):

1. fuse_uring_commit_fetch() looks up the request by commit_id before
   fuse_uring_out_header_has_err() validates the userspace-supplied
   reply header. For a reply with oh->error == 0, masking
   FUSE_INT_REQ_BIT out of oh->unique lets an otherwise matching ID
   with bit 0 set reach WARN_ON_ONCE() and pass validation. For a
   nonzero reply ID, a valid negative oh->error bypasses the ID
   comparison and completes the request with oh->error. Reject
   FUSE_INT_REQ_BIT explicitly before checking oh->error, log once with
   pr_warn_once(), and complete the selected FUSE request with -EINVAL
   while COMMIT_AND_FETCH continues fetching the next request as usual.

2. On an error returned by fuse_uring_register(), fuse_uring_cmd()
   unconditionally clears fch->io_uring without locking or checking
   ring->ready. Once the ring is active, subsequent COMMIT_AND_FETCH
   commands fail with -EOPNOTSUPP (since commit 1f59015e9581 in v7.3)
   and VFS requests can stall until abort. Checking ring->ready without
   synchronization also races with a concurrent fuse_uring_do_register()
   activating the ring. Serialize startup fallback and ring activation
   under fch->lock so whichever transition wins prevents the other,
   preserving /dev/fuse fallback on pre-ready REGISTER failures.
   Accepted registrations remain cancelable and are drained on channel
   abort.

Tested on public mainline commit db76e4b3b62c (v7.4-rc7+) with
CONFIG_FUSE_IO_URING=y, CONFIG_KASAN=y, and CONFIG_UBSAN=y in 2-vCPU
QEMU/KVM (fuse.enable_uring=1, panic_on_warn=1 on the patched kernel):
- Patch 1: both malformed interrupt-bit replies (error=0 and
  error=-EAGAIN) completed the FUSE request with -EINVAL without a
  kernel WARN. A subsequent lookup on qid=0 completed normally.
- Patch 2 (live ring): a failed REGISTER on an active ring no longer
  prevented subsequent COMMIT_AND_FETCH commands and lookups from
  completing.
- Patch 2 (pre-ready fallback & teardown): in a fallback test closing
  the io_uring fd before classic /dev/fuse lookup, the lookup and clean
  unmount succeeded. In a separate partial-registration teardown test
  where an ordinary lookup remained outstanding before fallback and the
  daemon kept its io_uring fd open through clean unmount, classic
  /dev/fuse served the lookup, unmount completed without stalling, and
  the open io_uring fd drained one -ENOTCONN CQE for the idle qid=0
  registration.
- Patch 2 (concurrent startup): across 12 concurrent startup trials
  after the changes, 5 used io_uring and 7 fell back to /dev/fuse with
  0 stalls or inconsistent outcomes (compared with 8 failures before).
- Control: a normal lookup/open/read/release file I/O workload and
  clean unmount passed with no KASAN, UBSAN, or kernel warnings.

The patches and tests were drafted with LLM assistance; I reviewed and
verified all changes.

Jingbo Fan (2):
  fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
  fuse-uring: keep active rings enabled after REGISTER errors

 fs/fuse/dev.c        |  3 +-
 fs/fuse/dev_uring.c  | 73 +++++++++++++++++++++++++++-----------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 46 insertions(+), 32 deletions(-)

-- 
2.53.0
