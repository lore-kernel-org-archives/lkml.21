Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960938;
	b=e0BQmj0bYZ0YaTA5nmQ5EljeZPyE9iqCGViDocS+HipqQyWZHRUPnWKFNcE3w0pbxjdZ
	 ycx/gP3eXxrGOyI8aLDh5Yml11Z26/O8AmeH+4sRGrgXEnao2YSug+ozq4fythHmMeJql
	 MZOEoSeoAJHrcL8qp87vWDPOajp4xB1DpNyBr+TO/NAIi5ufiKx9AfGCayG+e7xPn3cmf
	 hpwxY9AfUX22tGKdpr+OdfNdmsSQQ+MgpDmQyJlUTrKxl2VFx18U49KD/+wD2CmTWROir
	 XUn0u6Oyg+HAB1i55CbrSHaT4zvCB+DkkII89I1x7HvzKrjQAx47s08VMTkcAYpLg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960938;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=6f+hBu5Y/C4QDUtXMkInQ3M1CmOtNBCA6CCxpae/xjk=;
	b=5eFjgMs6DsacCIb6RBEMfdRxUNwkRBKw02BOZsOTbUXxoAkd8RyF/P2RREopQGL74gop
	 xxF688yD55LzcJ1xNzppjt39ixQ6YxLTgUneqvmCgE7xI4ekSqNkwTY+Hq0bZ39nmC0n/
	 HNPa+vCDaXdyHVWHa79GzQ+UrTHrP32veRwlpjEbj1Acuqq4Ovaa3KTVh00aT1XyzQZWH
	 ojfkW0ns2balOeunZRyqb7OaTIrGiRdfCWB1K6PrxCHTY7k96F5smUI6epIf3i2LFWMql
	 LIGRrLr4Ykmk07wc3BkrwkxmGYmdEbwgREp5kZLcO9GKcsrpw4oQZ36cOgK4eC5TVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGITSu9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560F4606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGITSu9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD4D1F00897;
	Sun, 29 Nov 2026 14:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960937;
	bh=6f+hBu5Y/C4QDUtXMkInQ3M1CmOtNBCA6CCxpae/xjk=;
	h=Date:From:To:Cc:Subject;
	b=BGITSu9cwkqUhEESE8owdcfdYm/HyRqTtl39igjRktGbuW1bgQkWkaDGes7KGYDF2
	 EhYfjAjhZ0BVUxg8S688m5xGfH6xietBr9T3pIcCRMJnsKbCbqv9dHDeuaAXRQeUN1
	 vFv0fGoGJiY9Y860lSCRgJUuSGJX8z4L2QPh+QRx2JWYuPm16aLP/xsxJDWmLWoftN
	 Sb+w/e92b5i6eqFfdXgUx1mfHJ/nfbZ92tSgTNFBY73dEVxqM743J0TIzEX3synqUZ
	 USWSslv6A5eh1LpXjLHIeuSoeiH83XeLO0X1wV8yZu46ypAp0RjO7en1w4KqSbTQCZ
	 GF7lFTy6sdqIg==
Date: Sun, 29 Nov 2026 15:02:11 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>,
	Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: [GIT PULL] scheduler fixes
Message-ID: <awwwY8hActOg4A7U@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest sched/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-11-29

for you to fetch changes up to edf8ee40167473828c1ae20ab9c6442f2e66dded:

Scheduler fixes:

 - Clear stale rq->dl_server when core-sched replaces a pick
   (Fernand Sieber)

 - Don't charge core-sched forced idle to the DL servers
   (Fernand Sieber)

 - Add a core-sched forced-idle DL server self-test
   (Fernand Sieber)

 - Clear a stale rq->core_pick after dequeue (Ibrahim Elshahed)

 - Don't take the idle fast path while the core is forced idle
   (Ibrahim Elshahed)

 - Fix a TOCTOU bug in sched_non_preferred_cpu_push_stop()
   (Fushuai Wang)

 - Don't claim sched_domain_shared twice on the same domain
   (Breno Leitao)

 - Fix h_nr_runnable leak in dequeue_hierarchy() (Lad Prabhakar)

 - Rank DL server picks as deadline in the core-wide pick
   (Fernand Sieber)

 Thanks,

	Ingo

------------------>
Breno Leitao (1):
      sched/topology: Don't claim sched_domain_shared twice on the same domain

Fernand Sieber (4):
      sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick
      sched/deadline: Don't charge core-sched forced idle to the DL servers
      selftests/sched: Add a core-sched forced-idle DL server test
      sched/core: Rank DL server picks as deadline in the core-wide pick

Fushuai Wang (1):
      sched/core: Fix a TOCTOU bug in sched_non_preferred_cpu_push_stop()

Ibrahim Elshahed (2):
      sched/core: Clear a stale rq->core_pick after dequeue
      sched/core: Don't take the idle fast path while the core is forced idle

Lad Prabhakar (1):
      sched/fair: Fix h_nr_runnable leak in dequeue_hierarchy()


 kernel/sched/core.c                               |  94 +++--
 kernel/sched/fair.c                               |   2 +-
 kernel/sched/idle.c                               |   7 +
 kernel/sched/sched.h                              |  15 +
 kernel/sched/topology.c                           |   8 +-
 tools/testing/selftests/sched/.gitignore          |   1 +
 tools/testing/selftests/sched/Makefile            |   4 +-
 tools/testing/selftests/sched/config              |   4 +-
 tools/testing/selftests/sched/cs_dl_server_test.c | 402 ++++++++++++++++++++++
 9 files changed, 512 insertions(+), 25 deletions(-)
 create mode 100644 tools/testing/selftests/sched/cs_dl_server_test.c
