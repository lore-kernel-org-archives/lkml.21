Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712882;
	b=aIoOBWBnaegBfJVQKBDe0/kYxukniG5y06UAXIDrpozbxqn48pCJkZ80zarjxS05kEoR
	 asfQooaP1aWEorVk+tCp4UU+gaAjuWKxJfN/Ia91yW22TDzmXMGZDZhMA4XD0PpuThxG8
	 7kP185vENI0ueF0uYe6kCPlAlhHXeE6ucC9sgzuWHPVj4u9aUbw6fGs8lhVKjSggEbxFS
	 X0VAdw9vBg/YlD1Q/yB6xer9wlofRp8pkSJ3lPi6MeiOZKgb+FrjxLrJ9gPRAPx3fJ9iO
	 adDo2XvdjJDurTsbJ9WimUmvEVZKay5xa+wrhPIySIPkpvJJiV/gatFtCyJ0MpLXjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
	b=GUQeZwFIFBGxH1QlqhdSrHJ+1G0H2oDWaWqi14abc1N+en3QcT4EBLooOY6E/yPz2a6t
	 plxtife3HVVjt219QbjiWWde2hBq9VgVDl2GcTYLFw18huIFX2hW4QkHfnR6/vzXm4O+S
	 UuIi6hVdP0mXxirahGy7/S80t2D7bKzYEkohAMU+0V2jl5lcLAMtHeO/HunY+Fnyg1g+/
	 OJWeT5Lmird5bQDskPrD1dlVwEulTbVKRmDjhty2cOyDOCRiRxQNV6MKbAzVN99BSOOwf
	 puUAClSoNAKYWNgsMi79/ppTATmrs9Cd5aR2D+2Zwit3HUwjGXI3JGP+4lNuMnF2RNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CfCp525e;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9862A606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9862A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CfCp525e
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f8418cf993so23675105ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712881; x=1799317681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
        b=CfCp525eTJe55ZyYt2NZhtHqrml/tx+eAc0EpA09lBke7Y+Xsfjiy0neVVcUMfmKqD
         S8ncb6USPMHvJMwJFPxUntL8V/vuaPuLMSF5U/rjgJ8n9Zt+oxxGq+27wF/Omp9x9JOz
         xbEV3Yl239Wb5OmK5JPbfcIOIcb01PbR1btGX5dYgetDe1rtlgvF6puhphGeytr8ASWz
         mog1taa28Sn57oiObNjsU6qM6Fd7rwZ3V0QdHKHcAV6gX4qnRD/JgeLxif50ZiTXpgtm
         gHHqsiOVEuZb1XVy8t1oVNyAWsPbms5eJBoqDsJNiqGtwlNctrHeMq6FLVeodZQKs4n7
         ZoNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712881; x=1799317681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
        b=H7VYjkO4U465P75HI3plawr635cYomLnIRLMM1sV1eeC1s6OhHKww1fJ2qcaCOfwKK
         TN2rFuLPMlOZhp+sprC9BntHzX5aBHf81MHxGX3WN9ABnLxSLNEjUOIU6UU+/0t8CDpR
         UJSq92K+DTWoERwxHMXpwkCQqFbyPS1nObZB+pIOVkd2SIrRS5GJHYRw7elt9cHDecZh
         mUdB0L+Qw7haNXyNZFguWhfMF7er+3WvCJzExCQ9HDxfyUiC9tYWuUp+Cy6atUjdCdVN
         qtLESaflqt4TQ+MBhD3w65pc7ZKJiMoeS6iGsejQKDqZ+hRDczlkGs5VL4Z80pv6UBI0
         ZjUg==
X-Forwarded-Encrypted: i=1; AL+hErHP8Ff/62oJhD4CPEPR8Ispeej0fO4akEBXcJ/x8JQ2Eqss3rQrxjCJ/IPE2qIdHQcmDGrGigAATT84e/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSsd4WSmN/A33Ra/nEPWeej0By5GJ2jVZUjRJCTbK309k5mVsm
	jdEKSz4rZYsGr9Zm5E2UkSpRsB/tU37J0vavOyPwvcUNBZZn1E8m/YSpN7kMW3lqDSg=
X-Gm-Gg: AZFdTZfDZbdloFiiTJlhG5jLYXjdXhamNeyzF1B9xMkf75JrdLuASgEWQsZUXojAqqt
	1TpJEYMc2FHt9VsdFTyAyvg2oc1OeAz+hjUB9AKkaQYNI9OCRasG+52ndK5nlRtfJ6vv71fh86n
	AVBkkVFXh0AIbEafzr1SKqrqqQm4RK2Hs54zDyUYiYtA6+6qPF18LyQl/OPiie3tdcMn0NQ+KK2
	VXQcKLf3dBEDg3vBkhWni8iC+8j1z9jCZKoY8j/YRCyeZDU6eO/Pt0N7lemS18eHklbPE87QzG9
	XyX/W4Pt3Ou9SPFLWCZaGX5MH5cc63MboFdn6ZJEAQWFvn1lvd3I4xT2luvC9txpZQf78e/H5I7
	ol6NhXjDh5+5gCrs7OGlTWb7C2+pT9X1VpCD0gctWxS4YpUZAeU865DhBDOyxHMmZD/F28tFCZZ
	UC0/6Rgg3A/huvuA2yRFXsoGdE32NTgv3IUPXKc053zqDDgUlzdXdQbb1ziBvTcQWutw246EtAz
	pjOGD/ko6Mgpm4Ig2xUfwuq6hvAWqxLoeC/CHqDznAI6xRpBhrSMmpSxausKf0HgoO3Cg2oHvjZ
	Kqe7MgUjvwB5Pfor9+KULZ7JYmKZZDqgp6loCU+kzjUhEh04K1pTugM=
X-Received: by 2002:a17:902:c952:b0:2f7:70e4:88f5 with SMTP id d9443c01a7336-2f7722f82f5mr236977085ad.16.1798712880815;
        Thu, 31 Dec 2026 02:28:00 -0800 (PST)
Received: from localhost ([116.132.239.79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm248160485ad.60.2026.12.31.02.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:00 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ext4: fix silent zero pages near ENOSPC under delalloc + dioread_nolock
Date: Thu, 31 Dec 2026 18:27:54 +0800
Message-Id: <20261231102756.2988662-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

This series fixes the silent data corruption (zero pages read back after
drop_caches with no write()/syncfs() or dmesg error) reported by Vlad
Petric under delalloc + dioread_nolock near ENOSPC [1].

Two independent issues combine to cause this:

1. End-IO unwritten extent conversion (ext4_convert_unwritten_extents_endio())
   falls back to zeroing surrounding blocks on split failure, silently
   overwriting live data written by adjacent io_ends or parallel DIO
   and marking the whole extent written.
2. Uncommitted freed blocks (s_mb_free_pending) are added to
   s_freeclusters_counter before transaction commit, allowing regular
   data and non-reserved allocations to drain the physical buddy bitmaps
   below s_resv_clusters and causing transient -ENOSPC in end-IO
   metadata splits.

Please see the individual commit messages for details and design
tradeoffs.

Tested with the reported ext4-full-repro.py script (300 MB ext4, default
options, 25 rounds) on v7.4-rc7:
- Unpatched: fails on rep 0 with silent zero blocks and no dmesg errors.
- Patched (1 + 2): 25/25 rounds pass ("ok 25") with no dmesg errors.

[1] https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/

Julian Sun (2):
  ext4: do not zeroout unwritten extents during end-IO conversion
  ext4: preserve physical s_resv_clusters while frees are pending

 fs/ext4/extents.c  | 28 +++++++++++++++++++---------
 fs/ext4/indirect.c |  3 ++-
 fs/ext4/mballoc.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+), 10 deletions(-)

-- 
2.39.5

