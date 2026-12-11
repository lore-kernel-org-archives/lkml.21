Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994511;
	b=VVWfCkfYMo8tCSnNu0KMHfb/Nhvu9VFHATF5p+nB3EBXnTv/RNREjM0abPlrowNvjBvD
	 ir9RUlayTGmj/ub1l87olV3FZjR4YZbNbHp6j8LLf/ZQiAsoIpdMrbzpzsAmxp8enomNt
	 JfBJssX2wjknO4QtQHJunVLzNsN8ECcH+OulGWVhlqCGbVQB+jWfrBGZzwRGW6MO7RtKo
	 rEupuArleSyKW4SQTUHGE/2ubNRXUWR9q5qjNKhYJDIlFLd62DY8Ig+xzFpsXkf2G3nNa
	 7UKXUs7NwDgSARQD6zwjXoGz+9Cr9+iZS7z3YPOsdpIaHItto88Qd6vYFBfi3C2frvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994511;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=LcZqF6FxVC4XW/a7LE5o5sT14Q3yDyBh2JjEWKubDPc=;
	b=bwGvnWQxfOfWK6ONTf6Ej46mUTcessdVFhDJGwZ6lGh6Xbg+mUpmmZkR/rdJS3HD2R6u
	 d9p2CLqTZq2ZlN2GkJ1zeVyBQjr64+ila27xg4ghY1LKhxIMJFO1YRt911puIMygzCK+C
	 uvsmZVjFAsjjLJINxZMXLwCm4LRtR0xGqyl0gm1o0zAZBw34pG44ZCpVzQLR8nt1jnphl
	 dRK1kJYbjjjEujEleRTf0Ev+cReZJ2xxUDXKaGiDzTpyxUM+LnVSmMUOc8CqJnByoliv8
	 TNFUQiEt1w9zNUPHrcZzi2B8aWXyIljzKbooC2/OGXCKJKTz9VKbRooBYfmLTnBNaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ETF5gHv+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D38606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D38606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ETF5gHv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796994510;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LcZqF6FxVC4XW/a7LE5o5sT14Q3yDyBh2JjEWKubDPc=;
	b=ETF5gHv+WdbWeju+IhtuXmFjHCH9HOsCJPHsaX38BuZZuFU8RuwNSSfh4PbOGpYilPgRl1
	jJwRCg/ttGbZqIfzbhNTcBU/qMAlKBmR9jfGVclIB8MlHwAI3zv+eAUUc+xp0w3paJI9LE
	ujlsMV2qncv2RTNoagxhxCi5N75Fufo=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-88-UXcrZwLrNLWGYQLW_9h7iw-1; Fri,
 11 Dec 2026 13:08:23 +0000
X-MC-Unique: UXcrZwLrNLWGYQLW_9h7iw-1
X-Mimecast-MFC-AGG-ID: UXcrZwLrNLWGYQLW_9h7iw_1796994502
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AEC101800365;
	Fri, 11 Dec 2026 13:08:21 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C0CBF30000E7;
	Fri, 11 Dec 2026 13:08:19 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>,
	Daniel Wagner <wagi@monom.org>,
	Tomas Glozar <tglozar@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [GIT PULL] RTLA changes for 7.5
Date: Fri, 11 Dec 2026 13:58:13 +0100
Message-ID: <20261211125813.1140637-1-tglozar@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Steven,

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git tags/rtla-v7.5

for you to fetch changes up to a3b0ecd75b4be7f21b68b1f87a8a856a361b701c:

  rtla/tests: Test reset of osnoise stop tracing options (2026-12-10 16:27:43 +0100)

----------------------------------------------------------------
RTLA patches for 7.5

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

Signed-off-by: Tomas Glozar <tglozar@redhat.com>

----------------------------------------------------------------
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

The tag has been merge-tested against next-20261210 and tested with rtla
unit and runtime tests.

