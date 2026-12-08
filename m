Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715884;
	b=sMiurXeJ4BRyPABAr5497YaoolWDwhEgVFTthVYAOV/2NrQiTO9yA6pZapGZnRezIUle
	 qSAtGE2Xxj4Hx20CKZGYl8/lkj4h8ITJdqaESZF6Mj6qqdphTxKdAGEDQpqJ1xw7P/RLX
	 xkob6ui4sTIianeXViTi35PwZYaIkRQxJYTrpGmhXnczRR1c8jkBN4c+3IExLuHzkEXuP
	 Z8bWI42mLgmsd07wySM0wkX13Z9fHv4QWdFy2jpBPcgC3UGF4wi5PGSQrk7Om9bJSkrG/
	 iFdpQOZVxC5Zzi2JR3nIiFRXawgRXHv1bR7mK3Ddui+kP/iP0/DhqDlpUIiAeYTCSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715884;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:X-Original-From:
	 Content-Type:In-Reply-To:References:Date:From:Message-Id:User-Agent:
	 X-Lms-Return-Path:Cc:Subject:Content-Transfer-Encoding:To;
	bh=JhB6osc4UcDPVkx0/V2dxwyy8Zzdau9PrB+63Ew1upY=;
	b=4YyGd+6yN2HTLG7zLHFcH7MWbuKjI56rUos1egw5cYue/rHP7jGLSz1paM04X6R/YFPp
	 NcFeTg3G7MijweA//+IU+Pd8/Hjcne4dCGvf2L4pPuIhleWkEHUgnSGOWqFNzJuT2+Gj0
	 bB9eyJkk8CBWTx7khuZkSOx+Vn6OLtaOVZzdwFsRsRmHTFw4/CYTeunfpcpSxy2WC6lFO
	 L3DSXVaRr4o5p5LFLGJUca/7HL6hwqs/2rUQjzg5pO4sCbDKqTbqiWDqFlX+2E718XO82
	 Ej1T2VbRoGznSuhmeKu57TPgBcHsmUsOEHLcO1yXOseg1Zw22dMruNycdZkSclkLf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ANfhPh4D;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1044606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1044606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ANfhPh4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796715871; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=JhB6osc4UcDPVkx0/V2dxwyy8Zzdau9PrB+63Ew1upY=;
 b=ANfhPh4DckxBpZG9459Y9pVrGtiI4Uy4eTG8BUj/f8ptAA43q4rCVrxe592ds99Pmj4J1I
 AZRyIsNOtlokfHqTbqFhPxPza7wgnwhYNq3R+K6BiuGiy5Y2hD1y+xjrYDD6wXdYsuDOR/
 LjFicUsxJc9u9VQxIeNtOtE6kSYPV2VWiRKJY8NHKG52DDFfiLO6xB+RcvqoPW+kG3Fq2I
 VtzxQS4CHil5WlUXneLZXCFz4LmwIwztEm5xIRY/x6w8ZUirnN5YUsPXqA3ZQPtjiiN6Po
 CjLhWZ/7NTz1PvrlLAhOQlxASX5XuInegHMSN0nEfekCaDweolO//HUSzR6fUQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Fengnan <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
Date: Tue, 8 Dec 2026 15:44:15 +0800
From: "Fengnan" <changfengnan@bytedance.com>
Message-Id: <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b17b55b+df3dff+vger.kernel.org+changfengnan@bytedance.com>
Cc: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>, 
	"Keith Busch" <kbusch@kernel.org>
Subject: Re: [PATCH 0/4] timer driven interrupt polling
Content-Transfer-Encoding: quoted-printable
To: "Keith Busch" <kbusch@meta.com>, <linux-nvme@lists.infradead.org>

Hi Keith,

=E5=9C=A8 08/12/26 05:52, Keith Busch =E5=86=99=E9=81=93:
> From: Keith Busch <kbusch@kernel.org>
>=20
> High rate devices can spend more CPU time taking interrupts than
> handling the completions those interrupts report. Networking has NAPI
> for this, but other devices are left to open code their own interrupt
> mitigation or go without. irq_poll already covers part of it: it moves
> completion processing out of hard irq context, but the device keeps
> interrupting while that happens.
>=20
> Patch 2 adds irq_poll_timer to lib/irq_poll. A driver's interrupt
> handler masks its vector without flusing the write, and an hrtimer
> schedules irq_poll to run the driver's poll function every period. Once
> the poll function reports the device drained, the vector is unmasked
> again. The driver chooses the period each time it starts polling, so it
> can switch between interrupts and polling at runtime based on whatever
> it measures. The handoff is adapted from Fengnan's nvme proposal and
> moved out of the driver so other drivers can use it.
>=20
> The masking relies on the noflush series, now in tip irq/msi:
>=20
>   https://lore.kernel.org/all/20261202211611.1523977-1-kbusch@meta.com/
>=20
> The series is based on Linus' tree with those three commits applied.
>=20
> Patches 3-4 make nvme-pci the first user, continuing Fengnan's adaptive
> polling series. A queue's poll period comes from its interrupt mode time
> per completion and its outstanding commands, so a poll waits for about
> two thirds of what is in flight. The period is set at the handoff and
> held for that polling session. A queue gets a polling trial only when
> the period is long enough to be worth a timer, keeps polling only while
> it beats interrupt mode, and backs off exponentially after failed
> trials. The clock is read only at sample boundaries. It is off by
> default and enabled per controller through sysfs.
>=20
> Results, t/io_uring 4k randread, one CPU and one queue, off -> on:
>=20
>   qd1                62.5K -> 63.0K
>   qd8               261.7K -> 257.5K
>   qd16              348.9K -> 348.0K
>   qd32              419.1K -> 418.6K
>   qd64              509.5K -> 510.5K
>   qd128 32/32       510.9K -> 607.8K   (+19.0%)
>   qd128 8/8         483.1K -> 526.5K   (+9.0%)
>   qd128 128/128     480.0K -> 520.9K   (+8.5%)
>   qd256 32/32       510.9K -> 605.6K   (+18.5%)
>=20
> (batch sizes are t/io_uring submit/complete; default 32/32)
>=20
> Lower depths stay within about 2%; they pay only for occasional failed
> trials.
>=20
> Thomas asked on the RFC whether Luigi's GSIM could cover this. I think
> they're complementary: GSIM delays interrupt delivery in genirq to keep
> the platform wide interrupt rate and hardirq time under targets the
> admin sets, while this switches one CPU bound queue to polling when that
> queue measures a gain, with nothing to tune. I haven't measured the two
> together.
>=20
> Known limits: this was tuned on one device. The 10us minimum period
> means faster devices need more outstanding commands before polling
> starts; qd64 above is CPU bound yet doesn't poll. The decision is
> throughput based, so a device bound queue won't poll even where it would
> save CPU. Repeated failed trials back off to one trial per ~33M
> completions, which is minutes at low rates until the queue goes idle,
> and idle is measured in jiffies, so it depends on HZ. Results from other
> hardware, especially low latency drives and guests, are welcome.


Thanks for pushing this forward and factoring the timer-driven polling
mechanism out into lib/irq_poll. Splitting the generic handoff mechanism
from the driver-side policy looks like a much cleaner direction for
upstream.

I tested this series as-is on a 192-thread Intel SPR host (HZ=3D1000,
12 NVMe drives) using ABBA io_uring fio runs (0 fio errors, 0 kernel
warnings, including 30x live sysfs toggle stress). Here are a few
representative results (OFF -> ON):

single 4k randread qd1/8/16/32/64:  -0.05% .. +0.02%, p99 flat
single 4k randwrite qd64 (99.9% CPU): +0.39% (515k -> 517k),
                                           IRQ_POLL softirq=3D0
single 4k randread qd256 (99.9% CPU): +3.38% (578k -> 598k),
                                            CPU 99.9% -> 68.5%,
                                            IRQ/IO 0.892 -> 0.057
12-drive 4k randread qd128 nj=3D8:      +15.75% (17.55M -> 20.31M),
                                            p99 -10.29%,
                                            IRQ/IO 0.743 -> 0.563
rate-limited 4k randwrite 100k/120k/150k (steady):
                                            p99 -0.73% .. +5.30% (8.1..8.9u=
s)
rate-limited 4k randwrite 120k (poisson):
                                            p99 +134.23% (14.2 -> 33.3us)
burst 4k randread (8192 IOs / 10ms thinktime):
                                            softirq=3D0, p99.99 +102%

One pleasant surprise is steady rate-limited writes (100k-150k): gating
on outstanding commands kept them almost completely out of polling and
avoided the p99 bump we used to see with a fixed 10us period.

On the other hand, compared to the earlier non-DIM policy I sent, the
high-throughput gains are noticeably smaller here (on the same host,
fixed 10us got +43% on single-drive 4k randwrite qd64 and +61%..+79% on
12-drive 4k randread qd128 nj=3D8 with IRQ/IO down to ~0.18).

I'd like to refine the policy on top of this series and run a full
head-to-head comparison against your current version. Before doing
that, could you share your thinking behind two of the policy changes
in patch 4?

    1. Dynamic period (66% * outstanding * irq_ns, 10us..1ms) and the
       post-drain period check in nvme_adaptive_poll():
       Was the main goal to save CPU at higher QDs and filter out low-QD /
       rate-limited workloads? On single-drive qd256 we saw CPU drop from
       99.9% to 68.5%, which is great for CPU efficiency, but the long
       ~280us period left most of the throughput gain on the table (+3.4%).
       And on qd64 writes / 12-drive qd128, re-checking period after
       draining the CQ seems to either prevent entry or kick queues back to
       IRQs early (as Sashiko also noted).

    2. Re-introducing periodic revalidation every 64 poll windows
       (NVME_ADAPTIVE_REVALIDATE):
       We had dropped periodic re-sampling earlier because on multi-drive
       workloads, a single queue returning to IRQ mode while other queues
       keep polling tends to measure an uncontended (faster) IRQ baseline
       and then fail its next trial. Was there a specific workload shift
       case where you found periodic revalidation necessary?


Thanks,
Fengnan

>=20
> Previous RFC (DIM based):
>   https://lore.kernel.org/all/20261013223543.395054-1-kbusch@meta.com/
> Fengnan's series:
>   https://lore.kernel.org/linux-nvme/8d42a690-79f7-4431-bffb-73decfc97dad=
@bytedance.com/
> GSIM:
>   https://lore.kernel.org/all/20260819124341.4185621-1-lrizzo@google.com/
>=20
> Fengnan Chang (1):
>   nvme-pci: return completion count from nvme_poll_cq
>=20
> Keith Busch (3):
>   lib/irq_poll: make IRQ_POLL a hidden symbol
>   lib/irq_poll: add timer driven interrupt polling
>   nvme-pci: add adaptive interrupt polling
>=20
>  Documentation/ABI/stable/sysfs-nvme |  12 ++
>  drivers/nvme/host/Kconfig           |   1 +
>  drivers/nvme/host/pci.c             | 302 +++++++++++++++++++++++++++-
>  include/linux/irq_poll.h            |  25 +++
>  lib/Kconfig                         |   4 +-
>  lib/irq_poll.c                      | 114 +++++++++++
>  6 files changed, 445 insertions(+), 13 deletions(-)
>=20
>=20
> base-commit: 3f963696da4447986959d4a25c2ed69433ca3665
> prerequisite-patch-id: 83d75d9bab2394f2e9163133ea1546f72e4bc0d9
> prerequisite-patch-id: 7b1f19758c1c2ab255a2e3411ddc156b37ccaba0
> prerequisite-patch-id: 3ba8d37165eb720aa2f63d12564370b0fe4207a5
