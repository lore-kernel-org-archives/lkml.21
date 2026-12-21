Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878691;
	b=Fl8PVkT2UqdfgnJ0yiX5rpaSoHseAVuWz3cXHkOHTpQkhl5PwN0pcXcLWwF3ZRNcubAC
	 wGHN/yFNAhP4njpWBIs1l8lqbwf9dMywBSEw258eYFYaOR0mU25DhH9fsq9se95UfTjvl
	 3h2NRZfmWOge+YsGqovwCH8OyWfPc+Sk4BJ1eFYppb5fY0MjI/jZcpbptsSlu0zrKhN/R
	 M2Ego+dxS6e3X5/XxXcn/EesP0rU2rYGLzM0gpXRYALgJl2bRC3HenS88kz2PCFhc7rde
	 FtH6vVlyI4yHwWGrJPz+zh4jon7g/kD34gQvXJWo6sqqXPerbVV8HlHAyq8JRlPw9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Tic/f1xUer3fhd78RsDfMGc7xh+jNKIzXGFV7luM2l4=;
	b=Cr5AIFPlnNx6htN49ItL6mjV0zUSZhh7XWCN3qcDA4OZ4Abb2Am64x8O9gDLqUnmOOOQ
	 45j96BQ7v0bZ+Q+dCC5IuyEwo2/6AKT/Y/X5yvs20hDJoOBL29JH7MjZyvpwDAZ69Dq0Y
	 cXpOiEj85X9gMsFk2jeJLXRqDtsVTOl+oEpQ0gLs+aGKeu7TuQDneCCRjywCzjF3+BpBC
	 FWltYQ7f6DZ4sGYBvxZHR/RWVc491kNmLVLErdWqDY2Janw3Fpvuhdd9DhCuKkDZJi4Uo
	 vzrS1DwFIJ67zKb8ebfEyhKz80O6UQbJd5Nkx3MLzFhSB8WBe4st/ITADwwsJdlLTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZTabNK5V;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F86C6073B59
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F86C6073B59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZTabNK5V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878687; x=1829414687;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Tic/f1xUer3fhd78RsDfMGc7xh+jNKIzXGFV7luM2l4=;
  b=ZTabNK5Vgn964hO/gws3142l0kRPMs37vFOfO/CnHIj0oODBMHHhi2KY
   44raVzQBpNf/rSCn+qKQElt51rN94zVvg2xcgPbpRwyObCVPWpE1VtXph
   875PBmwRaesmZBezk6x78CXWvmgWzuMvaUaZv05MLQkG0I4mm+NkzKs11
   DX6Jf9BPq6ECVQ0A97/D2DGE+lXTXlARxxXQCzOVufR2PqnnEeATMbuzL
   hzblayJsqeAclpgbPmxEWn9VptbZDoAMd6nFu2sMQw8wF2DNMoayzVP0R
   1G9TJnUkKSmU5KslIxN52N5D0qK7AL2I3VNAb0OM0UCgrAoNJYgWMMQvQ
   w==;
X-CSE-ConnectionGUID: F+wA8l4GSoep4dZOafpWbA==
X-CSE-MsgGUID: HJ52VWavTm+EJZYNV7eqrg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37613135"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:44:45 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:9181]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 5e94bf28-8bfc-4e1f-a7dd-b7d91e6d0d61; Mon, 21 Dec 2026 18:44:44 +0000 (UTC)
X-Farcaster-Flow-ID: 5e94bf28-8bfc-4e1f-a7dd-b7d91e6d0d61
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:44:44 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:44:39 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, Thomas Gleixner
	<tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
	<mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Michael Ellerman
	<mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy
 (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
	<ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Phil Auld <pauld@redhat.com>, Oleg Nesterov <oleg@redhat.com>, "Frederic
 Weisbecker" <frederic@kernel.org>, Gabriele Monaco <gmonaco@redhat.com>,
	Waiman Long <longman@redhat.com>, Will Deacon <will@kernel.org>, Aaron Tomlin
	<atomlin@atomlin.com>, Tejun Heo <tj@kernel.org>, Michael Neuling
	<mikey@neuling.org>, Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Mahesh Salgaonkar
	<mahesh@linux.ibm.com>, David Woodhouse <dwmw@amazon.co.uk>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>
Subject: [PATCH 0/3] maxcpus=: Count the boot CPU once
Date: Mon, 21 Dec 2026 18:33:51 +0000
Message-ID: <20261221183356.3433664-1-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

I have been experimenting with keeping the logical CPU numbering stable
across a kexec on arm64, whichever core the kexec is started from.
While doing that I found that we miscount the boot CPU against
maxcpus=, so the wrong number of CPUs comes up. Mainline kernels on
powerpc and x86 hit this today, for example after a kexec.

We count the boot CPU only when the bringup walk over the present CPUs
reaches it. On powerpc a kexec can start the next kernel on a CPU
outside the first N, and maxcpus=N then brings up N + 1 CPUs. On x86
the next kernel boots on a secondary SMT thread when
/sys/kernel/reboot/cpu points at one, and the SMT-aware parallel
bringup then brings up too many or too few CPUs.

Patch 1 is for housekeeping_setup(), which assumes that the lowest
present housekeeping CPU below maxcpus= comes up. That is already
wrong on x86 with SMT, where the primary threads come up first. With
patch 3 it is also wrong when the boot CPU is outside the first N.
Patch 1 relies on the boot CPU alone when maxcpus= leaves CPUs down.

Patch 3 is the fix. It counts the boot CPU once, before the walk, and
makes the walk skip CPUs that are already online. On its own it can
leave no housekeeping CPU online, and the tick code warns. (My pseries
guest usually oopses as well for "maxcpus=2 nohz_full=0,3", under
start_dl_timer(), with or without the series. I have not analysed it.)

Unfortunately, while validating patch 3, I found another bug on
powerpc, hence patch 2. On POWER8, subcore_init() assumes that
maxcpus=N started CPUs 0 to N - 1, so the unsplit of the cores can wait
for CPUs that were never started. In QEMU, mainline hangs there only
when the boot CPU is thread 0 of a core outside the first N. Patch 3
keeps CPU N - 1 down, which exposes the bug for any boot CPU outside
the first N. Patch 2 waits only for started CPUs, and skips the unsplit
for a core that was started only in part.

I am not familiar with the powerpc architecture, so please excuse me
if I am doing something very wrong there.

Patch 1 applies on top of Waiman Long's "sched/isolation: Forbid the
boot CPU from being domain isolated" [1] from cgroup/for-7.5. Patch 3
also makes Will Deacon's "cpu/hotplug: Avoid trying to bring up CPUs
that are already online" [2] unnecessary: it skips the online boot
CPU as well, but counts it once before the walk instead of in it.

As it needs an unusual setup on x86 (SMT, maxcpus= and a kernel that
boots on a secondary SMT thread), and on powerpc no one has complained
yet, I do not believe these fixes need to go to stable.

[1] https://lore.kernel.org/all/20261124042802.532633-3-longman@redhat.com/
[2] https://lore.kernel.org/all/20261009100738.31288-3-will@kernel.org/

Kind Regards,
Evangelos

Evangelos Petrongonas (3):
  sched/isolation: Stop guessing which CPUs maxcpus= brings up
  powerpc/powernv: Stop deriving the started CPUs from maxcpus=
  cpu/hotplug: Count the boot CPU once against maxcpus=

 arch/powerpc/platforms/powernv/subcore.c | 18 +++++++++++-------
 kernel/cpu.c                             | 12 ++++++++----
 kernel/sched/isolation.c                 | 19 ++++++++++++++-----
 3 files changed, 33 insertions(+), 16 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: ce59af872b1e9dfce75a29254b77da75d937d966
-- 
2.50.1

