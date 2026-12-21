Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864271;
	b=miUHSmGkfoVicMTCbjVrJwh6Dm4wASAnbhzV2ShQdBIuzxzNfTj+r6TvJflePVOSelxX
	 nZ6GTvbznmOR13xWT6cXvASbn0avNbx43uCXHFKNoggqdn5WC7Mr3Yp5BsFjtL+hgkaiZ
	 4okYTEM/qheV/DLx4J78RpoRHFnL9CRYt01V1EKBy+BGcmPvHhAr1E0Ppuf/yJAy4gRwB
	 rcdtwPS96aBflQGJ7KETDSa6fKrSs1xdX5tHwXXj4i97BvZ/jbvyerNh02gtY+hx3ZHOv
	 q/CEpcJEygmJB4PMHhrTYzEeOBpsIhVtWIiw5lY7lHJzWAnr1CPycplRXk4FVJhaQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864271;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Af/5RAJ7m7dNqMSMlDkWaYKVML+JHD1+0aB4WWNxTkg=;
	b=m66v98XW8asqbKUVR6Bc1f6M0I+1lQHP6FN+7VMe09MhhVcLgs95TBcs6cIRKu16woX+
	 ik6FEpRrVoIyOKL7H7gdiXVeo2jlaXBBQhrSs2pO3pTyrckGd0ymgpgpBFBq2rd67gMO4
	 Z/hltPyf4Q1xoNJoO4/Ve5bsnMZN7hpIZ5RcX2OqNopIAR7HgQ1KWDjLOSMuILZU2wkG0
	 +1LTCsLXHJ+ynUp4l2C3/zUC9TdfInvzTDRuonIhjEHp6tzuNB1XE9BttnzEL57pu+/ne
	 5zfZyfB9KYym50ozZgPcj8xqqsqJNK79HdVhi7Ke6R3fpjoZcA+6MELXpk8UEOQ3NVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rua+Cdrm;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7467606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7467606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rua+Cdrm
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5C1C6121531;
	Mon, 21 Dec 2026 14:44:23 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id 3616420025;
	Mon, 21 Dec 2026 14:44:21 +0000 (UTC)
Date: Mon, 21 Dec 2026 09:44:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Tomas Glozar <tglozar@redhat.com>,
 John Kacur <jkacur@redhat.com>, Chaosheng Qu
 <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>
Subject: [GIT PULL] tracing tools RTLA: Updates for 7.5
Message-ID: <20261221094419.10b28231@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3616420025
X-Rspamd-Server: rspamout08
X-Stat-Signature: b7yhwjk4q67j3egijycsxbwsmyku4xjr
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+xd/p7kwWcoR88VAMNlgSXaAHqNCNcv2M=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Af/5RAJ7m7dNqMSMlDkWaYKVML+JHD1+0aB4WWNxTkg=; b=Rua+Cdrm/hrStl8EbajnFNfm1b2FlX+ojf49s1lqis/qt8JinSqL7El0ODNMhnPsPedHrtalkl2JN7J72h7IQXYe/LVuRxUUnA362ZzUB5A28GujFhs+/mjXJfcOIzCBp9l5Vb2qOoFMOuEV4bJmBAJqOQW+IEigySh8PKmyZIg=
X-HE-Tag: 1797864261-79902
X-HE-Meta: U2FsdGVkX1+mGqN1rmX6FEThA+zVS8GK3YlWVOdQYj//SrD81jyjo6/c/XGbHGE2v5dnp65hKojkXcjNiF+z6FDjl7pLNwT2m8OR3EhalWOBQHUQvlaFdWBobrdcAJKpW8lCBquScrifFJCF4DdjXFKTLR9Y9YDcpCSdEV2y052RzXjQRbHQ4FtSr349d5jU8En6ImN3Tqeql3c1JCS2mk+fsZxY/dkLHVajiN129RvMXyCyOHExacYX1+fgV/jbHuU/64Q5TJb8fsB/RXgnZEOnaGRCB/BgTO+6+XIMS0PnL5OXVs78rUXdqeJC569qC+2aKYNwTlbf4OcD95sMYmXekzCgHw7j


Linus,

RTLA updates for 7.5:

- Fix tests reading rtla PID incorrectly on some systems

  Several rtla runtime tests get the rtla process PID in a way that only
  works if the system shell is bash.

  Pass the parent PID of the system shell used for the test script invocation
  explicitly to get rid of false negatives when the former is not bash.

- Lock the memory of rtla timerlat user mode threads

  When running rtla timerlat in user mode, the memory of the workload
  thread may get swapped out.

  Fault in and lock all memory before the thread switches to a real-time
  priority, so that page faults don't show up as latency.

- Clean up tracer state after SIGTERM

  rtla only exits gracefully SIGINT and SIGALRM. When receiving SIGTERM,
  the tracefs instances stay in place and osnoise options are not reset.

  Attach the common signal handler to SIGTERM, too. As rtla runtime tests
  use timeout which uses SIGTERM, this also makes sure tracefs is cleaned
  up when the last test times out.

- Run actions for rtla timerlat top --aa-only in BPF mode

  When using rtla timerlat top with --aa-only option in BPF mode, actions
  were skipped by mistake.

  Restore the expected behavior shared by tracefs mode.

- Always reset stop tracing before starting instances

  rtla may stop tracing prematurely because of a pre-set osnoise option.

  Reset the option to zero early so that the race does not occur.


Please pull the latest trace-tools-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-tools-v7.5

Tag SHA1: 985485b59fe787c429c30f1b98d39b77b5508390
Head SHA1: a3b0ecd75b4be7f21b68b1f87a8a856a361b701c


Chaosheng Qu (1):
      rtla: Handle SIGTERM during a run

Daniel Wagner (1):
      rtla/timerlat: Lock the memory of the user-space threads

Tomas Glozar (6):
      rtla/tests: Get rtla PID correctly when system shell is not bash
      rtla/timerlat_top: Trigger actions with --aa-only in BPF mode
      rtla/tests: Test --aa-only with actions
      rtla: Always reset stop tracing before starting instances
      rtla/tests: Pass non-match argument in check_with_osnoise_options()
      rtla/tests: Test reset of osnoise stop tracing options

----
 tools/tracing/rtla/src/common.c                    | 18 +++++++++++---
 tools/tracing/rtla/src/common.h                    |  2 +-
 tools/tracing/rtla/src/osnoise.c                   |  2 +-
 tools/tracing/rtla/src/timerlat.c                  |  2 +-
 tools/tracing/rtla/src/timerlat_top.c              | 24 ++++++++++---------
 tools/tracing/rtla/src/timerlat_u.c                |  8 +++++++
 tools/tracing/rtla/tests/engine.sh                 |  7 +++---
 tools/tracing/rtla/tests/osnoise.t                 | 22 ++++++++++-------
 .../rtla/tests/scripts/check-cgroup-match.sh       |  6 +++--
 tools/tracing/rtla/tests/scripts/check-cpus.sh     |  4 +++-
 .../rtla/tests/scripts/check-housekeeping-cpus.sh  |  5 ++--
 tools/tracing/rtla/tests/scripts/check-priority.sh | 10 +++++---
 .../tests/scripts/check-user-kernel-threads.sh     |  5 +++-
 .../rtla/tests/scripts/lib/get_workload_pids.sh    | 12 ++++++----
 tools/tracing/rtla/tests/timerlat.t                | 28 +++++++++++++---------
 15 files changed, 102 insertions(+), 53 deletions(-)
---------------------------
