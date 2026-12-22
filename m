Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907867;
	b=P3fJa1WlqM8BCyXGTt/V0esg7+sRlJ3gRu7sWR+GGh8LbwNK5XEDe7jKsSaTMghfk211
	 6IKcD4zPV6wbTLXVZfJzEPtYr3K9znigBJLVt/LwO1TwMr91CqeAKnVNMi/MdjEgfqnTk
	 lFuvYV49feX46RMLq7p/4qUh1lXg8fY3BIXq147FxuMi0h3mLr62RkQCScs/2a6xlqzuf
	 LsgphgOiD67CR5T5RxR0RxWNLjgKF8h/E0VE0SKYQWDEmI9B/6sa6141uxeuu5KKPWzIO
	 jvaKnx4621A80F9TDn7ibYzXelOQPOc6E+hzSKHx1dRA5QnR5q+0fR8sXdjqgLBzk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
	b=TXOowLyXseuv2qlZDg2l+vFgmFJToObIyRcNdLMysuzkrakTkZmUPu+h48RynVKYyC38
	 C0ls2kxEy6dolHwHbdvYN3uCus3KmMKm3E1WT6jd/gSwzvvh/1RGwfVI0vZmT0Pp9JvSe
	 WdZQQ+5dnnBIqDoptn5p/EnOJ6/TIwpzmL1LdQNQRQH+PXvR4Bt+qvdPKX0J+GFD4jvTF
	 qyaczc11x8jgq0SKfkMNMN83EBY2udgNH1bRjZt3Db8ThMpL1aYXcVoLfnKys+EjG6qn7
	 xkolnnKY1REOR6feCTAdbJAihdgTmDSNcvvv++Gt8LfkrmQaiga5StMXWizq164BJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOQVK6PY;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B04606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B04606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOQVK6PY
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so144053b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907866; x=1798512666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
        b=vOQVK6PYUJlRuiz4E2w09E5WPQSitx1UBTh3X1cBo/jWhiCtYZ/snqh/Tfmt2Jg2HK
         5pGBA7UDTnCvLBd3qlj0wYbzHzPSF54jFe8ZiFDAk9o+Yu9lZSMHYxTqIbDPeck6d5JU
         lK1Clb2HFU2NcxotaFz8pdFnotpbbyYmY/28C3ytCcdR5iIoTvCyGFQMvYZCMmB9UwZA
         MgbbRW3/bD165o6wQ87HYIrBs3R+NKtwRUE8gLvkJkRLezsYS1fO7KicQ3z2INjN3sl7
         zNBLNmApj5P1mJM/5dMnwT2YUi4AykObMufe7M26Vo3hxjI38XVmOpnpWDAA4D/VpmRp
         9vDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907866; x=1798512666;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApLuKsbplrjDnp0X5vxpmAPohRpQ5Iw1vsV9ImfQ6ls=;
        b=XjCR+ITCur3+EFpyzcCwVe4yEJ5SwYLpoIomPL8SPVo8UNZYIdGR415vHQwSSO7jWH
         8B8Mk6/N5htKT9KBMzuB8xqmL0fPCazk1nkr1ESBB0Y+RknuLsvMSSBiRIc53m5J1jKx
         uIY7iu9DQljFCe4NQgSQQsqDMIj+puxGu4D0ZEgthLv3EUbMNfiM8ppx/gdV+c36WwQt
         viEjXucUdkGppM3QuvS32Fsn3E6Bvu4/+9jw6T+mdEEjHsCA1N7N16MP2g0KdQqRNOjQ
         UfXRsUJ7Vm3XnYMNOkqSnstDRTm6upfYti6GFFNZ2j3l+a7bFBrCBHcT/0KdWe7gK5Wd
         PuAw==
X-Gm-Message-State: AB4q+uGHEI73QO/oYhDEipFyIm6/JcwYgocv8GSlAco6PmFdGyZqtxwf
	0U2IlCpFotEP0Mdz8l/NjnYdkp0foibhDSrpC8qUTzVPDeEL1n4D/SgW
X-Gm-Gg: AZFdTZew3mOD/ixNV+wge5YJyabS3q1eyoGMtMMibGfIBaV7Qo/TcxDpREyelhXm9cZ
	Dm6K8SgKFrJd9sY2kk0gJeOf951vx41bjCQ3h9RT91idERWSY2n5Nx3H1BRxh7rWYoCsgO7gN07
	ogDmg3dsOVgL/71+qELt7M9XOLcLk80CWgTLTpkOhTypqS5EW7QzH3TkyMBR1pKguOM43F+07bT
	XeC7OmAwQrX09WX60JTNfHcNk//qtxAR8VMVUY5kAIyN6xB99iLEKxARZAUd5Yfb7FCTd86vAn+
	DoozVD7uQfAI3qZVH/9aq+/w5zMLhfGdMPqw0RQ1l/5qvfXuS4QfUN73eeyolo1spzcvK7nOMy/
	OaTl0uF5WmZq9EA5eWVsJAh2/S4nlZObYc1jcdX21SqMBvSxiXfcqonoWhhneN7/JobvuUD0Qp9
	slOAFb8yHPWO12ve1DEE3d3LhDi8D85EbNZ09mLg0sGrYSNkd9C94v11Iat9tED0BRZMSs9m3U0
	6wL6QffnsdqHLYeZrX8t9GjQ1ReokITLoxZ1MhsiwwmJYsRVi+G2b84aEHAi5EfOK8jwFyN+Cmh
	i6RRbqMdWcHzSQqHKzGJa9gSGYxCCANWTuWc5S/Ik/la3WtsM62n/UQALY3EHUiISyQMQbDz5b9
	k7nlz9/M=
X-Received: by 2002:a05:6a00:2e13:b0:8f2:40d8:aff8 with SMTP id d2e1a72fcca58-8f274dafdf9mr563136b3a.12.1797907865967;
        Mon, 21 Dec 2026 18:51:05 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:05 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 00/15] mm/swap: introduce a priority queue for swap device allocation
Date: Tue, 22 Dec 2026 10:50:40 +0800
Message-ID: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi all,

Happy holidays! I don't want to interrupt anyone's break, so please
feel free to set this aside until you're back. It looks like a few
people could use these patches now, so I spent part of my own break
preparing, testing and posting this revision.

This is v6 of Kairui Song's swap priority queue series.

Special thanks to Chris Li for helping bring the series down from
19 patches in v5 [1] to 15. After reviewing v5 [2], Chris replaced
the per-priority rings with a flat array and a one-word availability
mask. This lets patch 11 handle traversal and rotation directly,
eliminating the need for four separate follow-ups (v5 16-19).

Today the swap allocator can reuse a cached per-CPU cluster before
checking device priorities. When selecting a device, CPUs rotate a
shared priority list under swap_avail_lock.

This series selects the device first, then looks for slots on it.
Each CPU tracks its own position and page budget within each group
of equal-priority devices. This takes the shared list rotation out
of the allocation path. Swap priorities, memcg accounting and limits
are unchanged. There is no new userspace interface.

The array holds devices in priority order. Under the swapon_rwsem
read lock, the allocator takes a local copy of the availability mask.
The first set bit identifies the highest priority with a candidate.
Each attempt clears one bit in the local copy. For a large folio,
retries stay at that priority so the caller can split the folio
before trying a lower priority.

This series applies on top of mm-new at 14b95caa9960 with the
off-list fix [3] applied first. I sent that fix separately because
the existing plist allocator also needs it.

Changes since v5
----------------

- Kept the swap header and hibernation cleanups (01-02). Split the
  enable and disable helper extraction from the change that narrows
  the scope of si->lock (03-04). Kept the common swapoff cleanup path.

- Simplified the iterator and distinguished all descriptors from
  writable devices (05). Clarified when readers take swapon_rwsem
  (06) and how swapon publishes swap_file, restores the reference
  and enables writes under one write lock (07).

- Preserved the original order when a device fills up (08). Mark it
  unavailable before checking whether to schedule reclaim. Retained
  per-device cluster selection (09) and the restriction on direct
  reclaim when allocating cluster metadata (10).

- In the flat queue (11), dev_group[] maps an index in devs[] to its
  priority group and group_start[] gives the group boundaries. The
  availability mask replaces the tagged pointers.
  Rotation uses fixed per-CPU storage and skips groups with only one
  remaining candidate. A rebuild assigns starting offsets in the order
  CPUs appear in for_each_possible_cpu().

- Dropped v5 patch 14 to keep swap_active_head for queue rebuilds
  and swap throttling.
  A failed swapoff rebuilds the indices before restoring SWP_WRITEOK.
  Throttling uses a read trylock. Removed the available list and
  plist_requeue(), but kept swap_avail_lock to serialize updates to
  device state and the corresponding queue bit. Renamed the off-list
  bit to SWAP_USAGE_UNAVAIL_BIT to cover full and disabled devices
  (11-13).

- Split the single-cluster discard helper from the policy change
  (14-15) as Chris suggested [4]. After an order-0 allocation fails,
  the allocator scans the array for pending discards, takes a device
  reference and drops the read lock before I/O. It retries allocation
  after each cluster returned, with a limit of one such cluster per
  swap type for that folio.

Testing:

I ran Kairui's benchmarks [5] on one x86-64 host, one 64-vCPU KVM
guest at a time. The table compares the 7.4-rc6 base (14b95caa9960)
with the same kernel plus the off-list fix [3] and all 15 patches
in v6.

For kbuild, I built the same source (4dbe24720eb3) with
x86_64_defconfig, make -j96 and eight 8-GiB ZRAM devices. Each build
used a fresh output directory. The BRD test used twelve 8-GiB RAM
disks, a 24-GiB memcg limit and one invocation per kernel.

  usemem --init-time -O -y -x -n 32 1536M

Times are in seconds (means for kbuild).

  Workload        Runs/kernel   SYS: Before -> After      Wall: Before -> After
  kbuild, 2 GiB        12       8131.20 -> 8000.58        242.19 -> 240.39
  kbuild, 3 GiB        12       3972.04 -> 3946.02        167.22 -> 166.93
  12-BRD                1         67.53 ->   59.39          4.54 ->   4.41

With the full series, kbuild used 1.61% and 0.65% less system CPU
time at 2 GiB and 3 GiB, respectively. Elapsed time fell by 0.75%
and 0.17%. BRD throughput (48 GiB mapped divided by elapsed time)
rose from 10815 to 11139 MiB/s (+2.99%).

Effect of the swap queue (patch 11)
-----------------------------------

I also tested two intermediate kernels against the same base.
Both include the off-list fix [3] and patches 01-10. Patch 09 moves
the per-CPU cluster cache back to each device, so the allocator
must select a device before it can reuse a cached cluster. The
second kernel adds only patch 11, which replaces shared plist
rotation with per-CPU rotation.

  kbuild, 2 GiB (mean system CPU time, 12 builds)
    Before:          8131.20 s  (global per-CPU cluster cache)
    After patch 10:  8713.76 s  (shared plist)
    After patch 11:  8083.86 s  (swap queue)

  kbuild, 3 GiB (mean system CPU time, 12 builds)
    Before:          3972.04 s
    After patch 10:  4362.86 s
    After patch 11:  3969.00 s

  12-BRD (one run per kernel)
    Before:         10815.42 MiB/s
    After patch 10: 11452.47 MiB/s
    After patch 11: 12206.19 MiB/s

I used one boot per kernel for each benchmark. BRD throughput was
6.58% higher after patch 11 than after patch 10.

With per-device cluster caches, patch 11 reduced kbuild system CPU
time by 7.23% at 2 GiB and 9.03% at 3 GiB compared with patches
01-10. This brought system CPU time back to within 1% of the original
baseline at both limits, while still letting the allocator select
a device before looking up a cluster.

Thanks to Kairui Song and Kunwu Chan for their feedback, and to
Youngjun Park and Baoquan He for their work on per-device cluster caches.

Best regards,
Lian Wang

[1] https://lore.kernel.org/all/cover.1795439990.git.lianux.mm@gmail.com/
[2] https://lore.kernel.org/all/CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com/
[3] https://lore.kernel.org/all/20261220142710.2727-1-lianux.mm@gmail.com/
[4] https://lore.kernel.org/all/CACePvbWxj51BCy2-JVDQwqsZtBxNzUVkRHOu1NdzR+VXntWUUw@mail.gmail.com/
[5] https://lore.kernel.org/all/20260714-swap-pcp-priq-v1-0-de9b164ed419@tencent.com/

---

Kairui Song (11):
  mm/swap: remove unused parameter for reading swap header
  mm/swap: clean up hibernation error handling
  mm/swap: extract swap_device_enable() and swap_device_disable()
  mm/swap: clean up and document swap device availability flag locking
  mm/swap: introduce swap device iteration helper
  mm/swap: change the swapon lock into a percpu rwsem
  mm/swap: serialize swap publication before removing swapon mutex
  mm/swap: consolidate swap inuse accounting helpers
  mm/swap: remove available list
  lib/plist.c: remove requeue function
  mm/swap: extract the discard of one pending cluster

Lian Wang (3):
  mm/swap: avoid direct reclaim when populating swap cluster metadata
  mm/swap: add flat priority-ordered swap device queue
  mm/swap: bound synchronous discard to one cluster per swap type

Youngjun Park (1):
  mm/swap: change back to use each swap device's percpu cluster

 include/linux/plist.h |    2 -
 include/linux/swap.h  |   40 +-
 lib/plist.c           |   71 ---
 mm/swap.h             |   12 +-
 mm/swapfile.c         | 1077 +++++++++++++++++---------------
 5 files changed, 606 insertions(+), 596 deletions(-)

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
prerequisite-patch-id: 0203d8528449a6cd565eb0ddf0cccd6106ea9aab
