Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896227;
	b=C8o1hKktzsuq8vdKY4YfkwPt2151RBjJAr6fiBylChZ9VOX8LAyL4irMWmYCXqR6C+/m
	 +Qkkj/j5NXV8GtbBKVk8BLKxgH30Y17U5yJ4QHoT1VE42aa3n7lBwkODWEvobUH27s5P5
	 ydRlJrhwpBF1+vrUlz4/orG2W72TkV/YwklhubXn51rASBh9RNK5HrAD98ahgZKyUKAMG
	 NXqhAjNbCtgX5SgvE50gM6MvyFrEW3H0Nce8FWqPSzj05mu2zGXIXkPo14HszdgQyCamL
	 2NUB293ankqNfWU8qsnsvWA55xxxgtdwsE9IIEiC9p3ww0Ratxrj1kGezMyBQ35ll1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vgyaCevHdV4OAGfhaoJ3Ph7aoyrqc7khcPxRvzlYPBQ=;
	b=CuLKN8pfGAB+3MzQMxdk8ChmWM8umOw4hHIxQwf+u+Pn1D5xPQRvtdEetMx23WJmkTiv
	 8Wf4KfbFfErYRcI/Z0TcVzLGYN4l2pjXdhVx2A18Uxz4cV3VctMZz9tgqJWRFVkmjTpwN
	 BwJvH5lOXlBLfeWd066i/bBy/Mmze/vy3NwinWH7AivvBMhUnDMfb7PnShWL1EXsexX6d
	 XW0g/GdVN67menYOAXaiMSaxA7rIkLzzLfbEt3SWVirjiCuMQo7uuqqhmFOERFMRODl4b
	 kyRfXXpELXGch+wbJ8gaYr66U2z67xlwEu8M6ZLoNLPma0PEcn2ydl4d6XNbfxBci6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syLwnMBw;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6C6606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6C6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syLwnMBw
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2805078a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896226; x=1799501026; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vgyaCevHdV4OAGfhaoJ3Ph7aoyrqc7khcPxRvzlYPBQ=;
        b=syLwnMBwcTx2GfO+enj5jBaXNA7OD7EMMnkunUT1Fh6Kh/Wov/V0xMqW9tS2rpvu5c
         K3D04GU4NMVWEkxVF3yrPCZHv3QTtRWQCcHYp5pCCO/1UvN/Aja8bc+YSp4Q2jg/1z87
         cKwBq5DGkyLTCSua2gp1csBKd79OU/Mn/d7gPTY0uZvphTVRcYGahCm3w6/AQyMSy15j
         o24t5FEu7FJB0zrmZQ3/5DiwuMpRk+HteXWthfKuSENHVYB0HPw3BGjpV4FkAf8ZtOBh
         l8onqHAXDDciiencdrzXnm1EAphqmeQpAjbiRZlCkz1g5KUTItTANWXt2Hq3XPh+yV/Y
         QoqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896226; x=1799501026;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vgyaCevHdV4OAGfhaoJ3Ph7aoyrqc7khcPxRvzlYPBQ=;
        b=m1u/WDNEYIwTyXENX7UhyuOCv9A9Dhu3K/2KYvGg2TqB7SB9PAznyWZwAl+WhPRmEV
         wyfEEYU7clSJGKXYZbJVT4dJ5/+jW2Q5gzTt+HnT6TXSJKxn3HKYpgcVaPyNXaSwmOgE
         ul2y7D+NF7IPwvgRtmSyS1TTOHBMRUc6DDp6c+ea8D8ovieRvaY1L0V9Yb0RZzSDt5Aa
         EAO5xTCfuqectvEM2jVg28yeEemh8FQFvgGGmyr4ZvE8APRxGWVznqWSoc927lXB7i3V
         wI2mOpjrXqNQKOkiRqYt+Yo3zWHgoA1FiBY2UmaHsp3Ln40oUe8TeTu2PHQ26dsL+NOB
         DZvQ==
X-Forwarded-Encrypted: i=1; AL+hErEB8HsqkztSndMUEipn3ANRN8ZB5fUnZHC25GjLRgt6G4kUzMwVJb+CAq3wSZJ9EzTFXPY6r/+K+pTqpGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqCTLK0gE0YPPIHsEonw5my7UeyrPJazJbFjI/nVNsZWUtaFBR
	X2Zs7191Ki3DPpVjMcp8X7pXPHf1hOdXMSTtZQ51QchVkUZHJVEJERY+
X-Gm-Gg: AZFdTZfuh3WAXlYzkgL4bh7EBHOj0423qL1zZNFhcE7M2SqTjn5c9ojW89hYbP9/1s6
	xkPx3aoZGF3VrhoLgCDB2AQWjyhKXc86N1Y4v1tdLbUV1OeOGnlgj6o66K+EoVygAg+LB47LmUx
	CH91Tcmu6dzc7tyRWGuVTeP0kG/RG2a0KkCE1lQ5ShodQYSzeUBYrKFtfP1IrJ2L68+gT3uOMG6
	CSjk2D6JCu7UPF497jxYa2Y0K+Cj4FWmi+e2IR5V0hy+82Yy2p/pmA7LC/0+xkfSjdbrv5G9mJE
	1vo14HmfHIZgNQrioNyvsoOOsTm1EveAvj0TggKZZmH6WQl8rnX2T+hM0v/qTVlWYTALDY9EAg+
	cOiULExB5DOas9T7Wgmdx1zDl/TxmDCcea2aHsflf4G7QCHqpnNwqdijAU4hobCJsLmSe+XtpPg
	lzQoSvkb2dFmORTnYvlIeNSYy1GK3Aqss3erKyuZ+1txjSY0ocRMmqkO12hIrFc4A2fmorKLK1j
	P7dahdaocab7TUdfCOWBVGwVG2/eVOoQxVJIw/iQRbtFNZ55qcPQgT3aE/fC+/5szU8IQuB8Hiz
	ZAGs5E3Trl/d4ORiCgq65AaIRTXf2oc/ppFLBfGvswXm5lM=
X-Received: by 2002:a17:90b:3849:b0:3bb:9967:dda3 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr31559249a91.47.1798896226063;
        Sat, 02 Jan 2027 05:23:46 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:23:45 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 0/5] drm/sched: Clean up lockless reads of entity->rq
Date: Sat, 02 Jan 2027 22:22:58 +0900
Message-Id: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADT6OGsC/z2O227DIAxAfyXieVTYEC7RNO0/pj44QBrWJm0hq
 SZV/feRdtrjsezjc2cl5hQL65o7y/GWSjrPFeCtYX6k+RB5CpUZCjQCBPKQJ178GAPPV95K1wa
 wgOA1qyeXHIf089R97V9c1v47+mVzbBs9lcj7TLMft9Fyy8vxzMul+L/7HK9rrVheEnahxY+1o
 WvIemcA2mHQA/XWaR2UAqkVSaA+oBXGEiFsnimWQs/2rnmv6RoQLRiFUu6cwFZw4K/XuzWX9ZT
 mz3SgU6KdP08f/50VprR0TR8BDGkTNOjoJBqnnRKOXDugIOnRWt2qQbH94/ELkpghF1IBAAA=
X-Change-ID: 20270102-drm-sched-rq-5395d18121c6
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

The FIXME in gpu_scheduler.h and "Add locking for runqueues" in todo.rst
ask to check whether entity->rq can be read without the lock, or whether
locking has to be added.

This depends on whether rq can change during the read. rq can only change
when a new job is armed while the entity's queue is empty and the finished
fence of the last popped job is signaled.

Based on this, all reads in drm-sched were checked and cleaned up as
follows. No new locking was added.

Patch 1: Read job->sched where an armed job is handled

  It is the same value as entity->rq->sched, but it does not change after
  the job is armed, so there is no need to consider whether the lock is
  needed.

Patch 2: Read rq before clearing the dependency in the wakeup callback

  While the dependency is set, the job does not leave the queue, so rq
  does not change either. Therefore no lock is needed.

Patch 3: Remove leftover wake_up_all() from drm_sched_fini()

  This is a cleanup for patch 4.

Patch 4: Fix a bug where flush misses its wakeup

  If the entity moves to a different scheduler while flush is waiting,
  flush is not woken up. Fix this by moving the wait queue from the
  scheduler to the entity. flush no longer reads entity->rq.

Patch 5: Document the rules for reading entity->rq

  Document the rules in a comment and remove the FIXME. The places where
  amdgpu reads entity->rq directly are not covered by this series and are
  left as a TODO.

This series is based on Tvrtko's series [1], since it modifies functions
added there.

Testing:

- All drm-sched KUnit tests pass with lockdep enabled.
- The problem in patch 2 did not reproduce without a delay, so it was
  confirmed by adding a 200ms delay. With the fix, it no longer occurs
  even with the same delay.
- The bug in patch 4 was confirmed with a separate KUnit test written to
  reproduce it, and is gone with the fix. The test is not included in this
  series to keep the review effort low.
- amdgpu is only compile-tested.

[1] https://lore.kernel.org/dri-devel/20261228174233.90250-1-tvrtko.ursulin@igalia.com/

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Gyeyoung Baek (5):
      drm/sched: Read the scheduler of an armed job from job->sched
      drm/sched: Read rq before clearing the dependency in the wakeup callback
      drm/sched: Remove leftover wake_up_all() from drm_sched_fini()
      drm/sched: Fix missed flush wakeup when the entity changes scheduler
      drm/sched: Document the rules for reading entity->rq

 Documentation/gpu/todo.rst                 | 15 ++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    |  2 ++
 drivers/gpu/drm/scheduler/sched_entity.c   | 27 +++++++++++++++++-------
 drivers/gpu/drm/scheduler/sched_internal.h |  4 ++++
 drivers/gpu/drm/scheduler/sched_main.c     |  5 -----
 drivers/gpu/drm/scheduler/sched_rq.c       |  3 ++-
 include/drm/gpu_scheduler.h                | 34 +++++++++++++++++++++---------
 7 files changed, 57 insertions(+), 33 deletions(-)
---
base-commit: be117a67d616e9327969409a95f20a3c288654f4
change-id: 20270102-drm-sched-rq-5395d18121c6
prerequisite-patch-id: a8c97115ff6fab8966d441364a31abd28078aa21
prerequisite-message-id: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
prerequisite-patch-id: 2cbd5e862afc143f556ddaa51f7af6debf05fbd4
prerequisite-patch-id: a3d3ebab341e1c4265beb89a4a8e1a38e6c31d31
prerequisite-patch-id: 1edbb7a8e1d305c3e64ba426e2f019f15e68cc30
prerequisite-patch-id: 7a9fd67211b92784d810167be3a3d31dfe3de205
prerequisite-patch-id: 5cc4191b26a29736c050de58968458868dbfabe1
prerequisite-patch-id: f8fa3ef35321eac375cfc89f18a794ef119dc720
prerequisite-patch-id: 7c8180e3ffdceb3c9cdacf00e5cdd9c3fde45a3e
prerequisite-patch-id: f4dc3c9bfaf618e6d78643fe007a1fc2b3c70a7f
prerequisite-patch-id: 9cd398f6a590fe89da20e07f8fb4191ab06b1203
prerequisite-patch-id: f53e891d58131350e1cbd05ccec9a6310bcdb5c9

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

