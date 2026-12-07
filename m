Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680375;
	b=ggLZc6a9OG1cMxGl+IDynBy3aLJArO0Rgct/lYMtQCmE8hcbG23ezzc5sc1yYQ62tAkc
	 cIY9wslRGv7HWDbxEJLk3QV4ac7qugkkzRBwrkzwVTHRfy4/YprtZXK4qIQiItvdzdi+W
	 93p+LQ6z/fk5RniKtyHOAt+9N2iR0kZDB1r/VwnCbqHUhMRM3apikeZhg34MqKM0M5oEe
	 Jo25QuNu5OiGT5nNun7kaNA4BInOTS88kalN9OV7pGw2DgV0HRwh5Z4ENxPC8y1t7SjtH
	 eUIAC/pSchcOp4qHDxUhLm4ck0yGKOWvcL4W1q+CJYPl+6hLCbYvoAvjx5mqMR6WBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=tyq9QXW0zK4VFGqBBHmP4AWal+mqfT+J18uBnUA2wvc=;
	b=Q/AAux1SPNkGk2nk2xS+nsvprP3OqgM1QXpOzMB0/InuMkcmhCxmKHRk+IPtD6WhrSby
	 CBkOT2vFMrQB3p+QKKG5SDtGJuQlvwcjhVZNmb+qrJM2b/sozr6aTGtXxnEqks25dyWdZ
	 lR4e5RcjNuojobE4vRmhpvvt9UWOj6DeSaIx7Lhe0vQPaq0tlOxya/dgfeWzVLxYMYbgs
	 4hP1ha/z0dL4secOcE2LBzPAYm2jpwHk+Yu0rU9hmSJRNqL3y61tcPbzh5h16XCCYbDfe
	 wmIbJi0dKOqPA3+bE/v1lIv3xck09gOnj11plMSAhxqDJQR5fLbcBbiMYdsWURU+xyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MrXt2JKj;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81721606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81721606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MrXt2JKj
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JW6DH1296184
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:52:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=tyq9QXW0z
	K4VFGqBBHmP4AWal+mqfT+J18uBnUA2wvc=; b=MrXt2JKjAQEXt1sBeZ9E+2ZWw
	53zRpOO5G3xK1+EgxWDOOcAi1C/5DDP/oQCu44THzSTY62VnIO6mTIDnIcdILR1H
	j72Wi/pL7fZ+aL/PT2RVEufW9qqs/zOharhJWwTSKYSlsMN1KkfVN5MCxs94QzWZ
	UnHvXD68s2LSrYFgIpitr0ytwKCWPcImkuHmKiU50cP8jbr8rcDuCJZZu1NP9k5I
	b8spqGDxnHky4KqUcBkCLBnW974O7jkgMisvGAgAoe+fQh/YXMkH93UlOQMrX/ee
	xuGOm6Je9G0pzRedbUkRh8sJwvpCBQMdkxVUt3SReaHhQsx2g5Ksq6KvpVzug==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2uw49h-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:52:54 -0800 (PST)
Received: from twshared25717.02.snb2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:51 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 4B96D304BC5A0; Mon,  7 Dec 2026 13:52:31 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 0/4] timer driven interrupt polling
Date: Mon, 7 Dec 2026 13:52:16 -0800
Message-ID: <20261207215220.2842115-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b172ab6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=tpM8CJlwf7uhpglF1g9U:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=968KyxNXAAAA:8
 a=1XWaLZrsAAAA:8 a=rtts4AfNkSH0RHNqEmgA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX96QBs7hrnbqR
 7YsbkQJzeylIsHqOR3Ewx80uqGim/BtVj8CrJIAZIH7KnMhyrk4HhB3JwF0SSnBOpHTh941riMu
 TN2afh6eKDC747qRoaIkeY9+cX3gTj6chIriIuTJY+tuq13mkmrlAOsZmSJuOXmw1JMshUYT+cl
 uw77I6SNm6whKXZ8+fxrfqr/tNQY+eDS+pj/O/CPV5qNsD9NHWkJ/3hr0QMQH+9ZRmnMI3vO74V
 Doxm00caUy6Qpd/qrsOHzRSfx56Cn553v5y4VwwUbGuyFsv8wnAJrS0U4VcW1emaJiZWVImVuNW
 /zxedCJFMBLFpRODBt4/gH52PGNJz+e5KgSAR7fxjBjOo1VXvGH6RHKyLJ7Ne6DXH77vR8Bqvvm
 YIXEUbv75F6+aHLtraSVTEI4S3FJiGpl60BpQG/5glvZ3IYMHNj/q+p6Vi6dFKPy2ZAjoayfkaC
 DCp205V9x8zIQUA4nxg==
X-Proofpoint-ORIG-GUID: SRpI1jhTNcr4CGleWkEZMiq1AGWtUOfF
X-Proofpoint-GUID: SRpI1jhTNcr4CGleWkEZMiq1AGWtUOfF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX2nWWlXJHT9Zq
 0ds858zq3D0Y334eAn6/GFzmWOdN5LORa1aRxAYmqwJjECgYMJChLF9b7gbVQwN+jxZEnetC89g
 5KBLqUuZxVyfVAY94vDG5jD9oQ7sGzI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

High rate devices can spend more CPU time taking interrupts than
handling the completions those interrupts report. Networking has NAPI
for this, but other devices are left to open code their own interrupt
mitigation or go without. irq_poll already covers part of it: it moves
completion processing out of hard irq context, but the device keeps
interrupting while that happens.

Patch 2 adds irq_poll_timer to lib/irq_poll. A driver's interrupt
handler masks its vector without flusing the write, and an hrtimer
schedules irq_poll to run the driver's poll function every period. Once
the poll function reports the device drained, the vector is unmasked
again. The driver chooses the period each time it starts polling, so it
can switch between interrupts and polling at runtime based on whatever
it measures. The handoff is adapted from Fengnan's nvme proposal and
moved out of the driver so other drivers can use it.

The masking relies on the noflush series, now in tip irq/msi:

  https://lore.kernel.org/all/20261202211611.1523977-1-kbusch@meta.com/

The series is based on Linus' tree with those three commits applied.

Patches 3-4 make nvme-pci the first user, continuing Fengnan's adaptive
polling series. A queue's poll period comes from its interrupt mode time
per completion and its outstanding commands, so a poll waits for about
two thirds of what is in flight. The period is set at the handoff and
held for that polling session. A queue gets a polling trial only when
the period is long enough to be worth a timer, keeps polling only while
it beats interrupt mode, and backs off exponentially after failed
trials. The clock is read only at sample boundaries. It is off by
default and enabled per controller through sysfs.

Results, t/io_uring 4k randread, one CPU and one queue, off -> on:

  qd1                62.5K -> 63.0K
  qd8               261.7K -> 257.5K
  qd16              348.9K -> 348.0K
  qd32              419.1K -> 418.6K
  qd64              509.5K -> 510.5K
  qd128 32/32       510.9K -> 607.8K   (+19.0%)
  qd128 8/8         483.1K -> 526.5K   (+9.0%)
  qd128 128/128     480.0K -> 520.9K   (+8.5%)
  qd256 32/32       510.9K -> 605.6K   (+18.5%)

(batch sizes are t/io_uring submit/complete; default 32/32)

Lower depths stay within about 2%; they pay only for occasional failed
trials.

Thomas asked on the RFC whether Luigi's GSIM could cover this. I think
they're complementary: GSIM delays interrupt delivery in genirq to keep
the platform wide interrupt rate and hardirq time under targets the
admin sets, while this switches one CPU bound queue to polling when that
queue measures a gain, with nothing to tune. I haven't measured the two
together.

Known limits: this was tuned on one device. The 10us minimum period
means faster devices need more outstanding commands before polling
starts; qd64 above is CPU bound yet doesn't poll. The decision is
throughput based, so a device bound queue won't poll even where it would
save CPU. Repeated failed trials back off to one trial per ~33M
completions, which is minutes at low rates until the queue goes idle,
and idle is measured in jiffies, so it depends on HZ. Results from other
hardware, especially low latency drives and guests, are welcome.

Previous RFC (DIM based):
  https://lore.kernel.org/all/20261013223543.395054-1-kbusch@meta.com/
Fengnan's series:
  https://lore.kernel.org/linux-nvme/8d42a690-79f7-4431-bffb-73decfc97dad=
@bytedance.com/
GSIM:
  https://lore.kernel.org/all/20260819124341.4185621-1-lrizzo@google.com/

Fengnan Chang (1):
  nvme-pci: return completion count from nvme_poll_cq

Keith Busch (3):
  lib/irq_poll: make IRQ_POLL a hidden symbol
  lib/irq_poll: add timer driven interrupt polling
  nvme-pci: add adaptive interrupt polling

 Documentation/ABI/stable/sysfs-nvme |  12 ++
 drivers/nvme/host/Kconfig           |   1 +
 drivers/nvme/host/pci.c             | 302 +++++++++++++++++++++++++++-
 include/linux/irq_poll.h            |  25 +++
 lib/Kconfig                         |   4 +-
 lib/irq_poll.c                      | 114 +++++++++++
 6 files changed, 445 insertions(+), 13 deletions(-)


base-commit: 3f963696da4447986959d4a25c2ed69433ca3665
prerequisite-patch-id: 83d75d9bab2394f2e9163133ea1546f72e4bc0d9
prerequisite-patch-id: 7b1f19758c1c2ab255a2e3411ddc156b37ccaba0
prerequisite-patch-id: 3ba8d37165eb720aa2f63d12564370b0fe4207a5
--=20
2.52.1


