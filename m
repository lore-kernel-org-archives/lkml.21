Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679417;
	b=Mlge+jDGQgNL31jKywbMpcbYr7MqKPsLX1iebI3Geq3uv208MK1yoEMt1OFm7hUoltkg
	 Trk3hICOR2/KvAFwFzr6WyKoc+58bVoUfH3MUNnSeKN0lkOOY6KUOYkOJEK3+lvnMlSv3
	 B4WPEOLCTXYnGsFKGbIlWDODa8agfKOxUmyGxOaKgX1VtFqRvoOHkD4CYWPgqL2Vkl2aS
	 KeTJQxUPXRxe05w0i9/nVW8hRlZ6xOK5Fy4j6un56u4QoQyabfOQfGDSHnQZbE1u0ILy+
	 6ELLfPDYN9b+YVr2Xt5B9tkqfHjM1EGsD+zmQH4brMbDE4INcI6DNnlMXVpDr6x8FCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
	b=xB1jfBPIbT01dmVYwEj3LZj0HiCnPvFIxG0ZdJxFxwNdsZKklHVTRhYz9QHMtqiWtxkI
	 pyta6ESf3NUYGvYqrybpqjnViz25+wAwsNwUkxCL2u0I7Z2PTP6j8KuHR9ATtjKCqyNiT
	 M9CHxVwHqPvEnjauBPgSuMdFy7aV22tc18TXzO53k8TL0uFZWilmcSRNAx1XsM+RsPauO
	 pVZ4qenMp1PI8x6blNoMIe5GcjlbfBD8FnzCVLlvI2yYYTFeaZx17IPuzm+9B8zG3tRmc
	 Rs5dxXNuGKCz3SbjlfDjaUfjJj0NyNadMGh+IDSAXMDCK3GirOdL7GcZiXVBeYgIqYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTVLbbwn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51F9606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTVLbbwn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so1927975e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679415; x=1797284215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
        b=OTVLbbwnztCLoXIWa9fzQcWjjRtaJ6TB+HNJvf49xmkWAZxV8WbxTfAX4WJUAe1QQV
         24wI/fQ/poakuZOFUsKal8y6z5MUNkshu9P0sDiDLeajMl5vc2y4TQp+TmrBGdM5zkp3
         gLjZgGmJyRbRu9U7ll4PxbE0sd+WsTWROyAsga7gXnZPQvb9gALBXdXJMwt2KNXX2sio
         SJXJwHucFvU0lCoWr8xV1bVVV68nqzQBLckaSE2m4LQ2B0XEq1toeO2oEAo5J3NI4Xkd
         TxJedFmuIPtsc6vtpTvvScOeF7JH49lA1LeNaCl6etb53gE0dR9QXqwI95TWxeakNo8s
         UYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679415; x=1797284215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v/7wAEIt5sQCanKIwPlBh9Ni+LCwyHZDKVB2RCzvvk=;
        b=YUCx1eHaDxY+Lfm6u7xAkf1YinDSToMoB+xuF/wsD6e2E34eYCeP+MTP2xCAlBguV5
         7Y/UY5yGYY4+zJX76lvO6nOvxZJFKukAKgMVeIMDyHL/qsoyDZRGaXYiOcm2UaWRM0Z3
         DRaULDCpTAjtKdroD3HsAuTcWBS22DqQd8iaHDCQjTqdFShdaLqSieb5VQfRlkO08The
         qhxHfhto23mQBhv11dk5nrvEuHP+d2RstngRG7UKRuB9vRVsMjf4tWgXMvpgO5w4pAUY
         dex2bBvjqz2B15bs+Nnu/6TbqkJDpVxraYUrUYb1nmECgrsBAPVj8VznX9/oO9/pu0KL
         nQHg==
X-Forwarded-Encrypted: i=1; AL+hErG3op6xZVKLpO4txOdcJKZi1uhclwDmEwpAuZ55qPDt4GCzvGFkwX3Y9ErHi0N4H/7nI+xvmYNBXW90oY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lv67wNx0yA9hsb0rdqMdx9WBNA7Ab//xLopEBCsM1f6fR27LR
	/3+tS57htXzHDAAryZCptK7ImOpMMHuJoptrmHx2NvBmPDDSOcFrzf91
X-Gm-Gg: AZFdTZe6ynHEy7Xc/OLvRCuA9LxOCjFkayGXRSjp0l+72GW1pNuLhoDhHAhIbCaQT8s
	NY/ShjGXqHupIdNPr1BtYIE+r4IJXPp6caox8OfbXo4v02QhxeSjW1Y7e1d5dJeLaoyeoWPMvpb
	5fFj00jrAVYj/hRGvH9GOHuRuv+sfNCR4Z4buFGA6Nm/RrG65bQNrqqjr+a6/W/f7AePNpfBapR
	irLMZEKgt5pjKQyP1wvgTAgvRIkmyh4i8lIBOkLiHuZ5+203uVCPzLkxuXxA1HMu7oMl0iOq6G4
	BD+XPkTNGlzORhnSFs9KPlTTmdzKee6uzsNyzauhB2f8hh03ym1Je5q4OU9uZcLlhu4ZVY0Ne7W
	HF9tDiry5ozJQAFkVzbABwRp9jp+rR4nOUIXUvCdCFTLErahYVOB8apZlHtZkD/NzzJTcYwVp7H
	O0eod6GE2//TjRVxguowURaL9ozP14Oqzfx1XRpWg2+VgtLzM9DL0pEXNdDSTwC/ts7VQlsYubV
	bdxikALGL3yb6Y4wGt+7TD/7mbsFvEuheB9qZ1CZTc0KCFAmuum5Vmps+v/N9iPqeA5tWppZVte
	gM0ttsSOSDIbbE1bHAmnhBQ+/gO7tYa5GzbUMiEdvzO+DMkSBo67Zaf6uyhH+/99/ghY8ItqC3O
	6smjDTLAcrrPzZqe8Vsfr1KAKGs+R6gUDMz0C04g4Ux0rK2Bl95DoVlt3QxkJ
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr194305395e9.1.1796679414391;
        Mon, 07 Dec 2026 13:36:54 -0800 (PST)
Received: from L-022584.energy.envision.com (dynamic-077-012-155-244.77.12.pool.telefonica.de. [77.12.155.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm17951305e9.0.2026.12.07.13.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:36:53 -0800 (PST)
From: Xin Xie <xiexinet@gmail.com>
To: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	shuah@kernel.org,
	kees@kernel.org,
	petr.wozniak@gmail.com,
	qingfang.deng@linux.dev,
	fmaurer@redhat.com,
	luka.gejak@linux.dev,
	bigeasy@linutronix.de,
	xiaoliang.yang_1@nxp.com,
	skhawaja@google.com,
	liuhangbin@gmail.com,
	stable@vger.kernel.org,
	sdf.kernel@gmail.com,
	xiexinet@gmail.com,
	lukma@denx.de,
	fmancera@suse.de,
	danishanwar@ti.com
Subject: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
Date: Mon,  7 Dec 2026 22:36:48 +0100
Message-ID: <20261207213652.1989-1-xiexinet@gmail.com>
X-Mailer: git-send-email 2.47.3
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

HSR and PRP tag, number and de-duplicate each frame on the wire. GRO
and GSO can hand them one skb holding several frames, which the lower
device then drops or which goes out with a single tag or RCT and
sequence number.

Patch 1 segments GSO skbs before per-frame processing, outside
seqnr_lock. They come from GRO on a port, or from a container attached
to a PRP RedBox interlink through veth:

  container/netns                  host PRP RedBox
  prp0-peer ---- veth ---- prp0-int (interlink RX)
                                  |
                           split GSO into frames
                                  |
                           sequence number + RCT
                              /          \
                           LAN A        LAN B

Some old Linux PRP senders put one RCT on a whole GSO skb; patch 1
drops such aggregates when it can detect them. With GRO_HW off on
virtio-net, the host may segment them first and the RCT arrives as
payload; upgrade the sender or disable GSO and TSO on its master.

Patch 2 adds the recursion check Paolo suggested [1]. Master TX,
interlink input and the supervision senders hand frames to the ports
with seqnr_lock held, so a port that leads back into an HSR/PRP device
in the same call chain takes a seqnr_lock under it. syzbot's bridge
topology gives a lockdep report; a tc redirect from a port to its own
master deadlocks. The locked section is now marked, and a frame that
reaches it again is dropped and counted. Unlike the sketch, the mark
is kept in struct netdev_xmit (per task on PREEMPT_RT), set with BH
off, and the report is a rate-limited message.

The mark is shared by all HSR/PRP devices: inside a locked section, any
frame that reaches an HSR/PRP master transmit or interlink input in
the same call chain is dropped, also an unrelated one dequeued from a
master's qdisc. Passing them needs seqnr_lock released before the port
transmit, which is left to net-next [2].

Patch 3 adds selftests.

Tested on a lockdep kernel: the new and existing hsr selftests pass,
and the syzbot reproducer no longer reports recursive locking.
PREEMPT_RT is compile-tested only; GSO skbs with unreadable fragments
are untested. No new W=1 warnings.

No stable backport is requested.

Based on net 6902a2bb708c; also applies to net-next. Patches 1 and 2
conflict with Sebastian's pending net-next series [3]; their notes give
the resolution.

Changes since v10:
- Dropped the GRO patch (v10 patch 1), as Paolo asked [4], with its
  tests.
- The port type refusal (v10 patch 2) is replaced by the recursion
  check [1], which also fixes the redirect deadlock from the AI review
  of v10 [5]. Unlike announced in that thread, the refusal is gone:
  the check covers the syzbot report alone.
- Patch 1 (was 3): GSO skbs with unreadable fragments (for example
  device memory) are left whole, as before this series; dropping them
  broke their local delivery. Reviewed-by dropped with the code change.
- Patch 3 (was 4): GRO policy and port refusal cases removed, cases
  for GRO on the interlink port and the redirect added. Single-producer
  cases now send from one CPU (raised in [5]). Reviewed-by dropped.

[1] https://lore.kernel.org/netdev/923664db-2b04-4440-8b07-2965c1e97aa0@redhat.com/
[2] https://lore.kernel.org/netdev/20260805-hsr_deadlock-v1-1-d8a6f06fc5a8@kylinos.cn/
[3] https://lore.kernel.org/netdev/20261203-hsr_ptp-v14-0-1511ffd4c362@linutronix.de/
[4] https://lore.kernel.org/netdev/6aae7800-5306-4839-a4c8-56265a0fae45@redhat.com/
[5] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117141922.20-1-xiexinet@gmail.com

v10: https://lore.kernel.org/netdev/20261117141922.20-1-xiexinet@gmail.com/
v9: https://lore.kernel.org/netdev/20261112153333.20-1-xiexinet@gmail.com/
v8: https://lore.kernel.org/netdev/20261107220544.20-1-xiexinet@gmail.com/
v7: https://lore.kernel.org/netdev/20261009201324.17-1-xiexinet@gmail.com/
v6: https://lore.kernel.org/netdev/20260809121455.1745-1-xiexinet@gmail.com/
v5: https://lore.kernel.org/netdev/20260807140751.1351-1-xiexinet@gmail.com/
v4: https://lore.kernel.org/netdev/20260803222211.877-1-xiexinet@gmail.com/
v3: https://lore.kernel.org/netdev/20260731090224.18-1-xiexinet@gmail.com/
v2: https://lore.kernel.org/netdev/20260724161253.79-1-xiexinet@gmail.com/
v1: https://lore.kernel.org/netdev/20260722171836.196-1-xiexinet@gmail.com/

Xin Xie (3):
  net: hsr: segment GSO before per-frame forwarding
  net: hsr: detect transmit recursion
  selftests: net: hsr: verify segmentation and ordered forwarding

 include/linux/netdevice_xmit.h                |    3 +
 net/hsr/hsr_device.c                          |   24 +-
 net/hsr/hsr_forward.c                         |  215 +++
 net/hsr/hsr_forward.h                         |    4 +
 net/hsr/hsr_slave.c                           |   12 +-
 tools/testing/selftests/net/hsr/Makefile      |    7 +-
 tools/testing/selftests/net/hsr/config        |    6 +
 .../selftests/net/hsr/hsr_gro_superpacket.py  | 1199 +++++++++++++++++
 .../selftests/net/hsr/hsr_gro_superpacket.sh  |    9 +
 .../net/hsr/hsr_ordered_forwarding.sh         |    9 +
 10 files changed, 1469 insertions(+), 19 deletions(-)
 create mode 100755 tools/testing/selftests/net/hsr/hsr_gro_superpacket.py
 create mode 100755 tools/testing/selftests/net/hsr/hsr_gro_superpacket.sh
 create mode 100755 tools/testing/selftests/net/hsr/hsr_ordered_forwarding.sh


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

