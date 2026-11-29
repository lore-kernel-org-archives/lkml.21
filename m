Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977346;
	b=MNelIdaIQ5W7fadnfd62D4xoppM4yjwignVf2wsgRGcV33nCFrXf0Wx1YFkbF8STz/Ky
	 CoEs7NLMOXoKV4UAn4rQxc6CVvw1eINgHbOkLrc9w25/Cr+WLVzkY7ieiUpuSQX4tkChq
	 vvqA2eHtvycr+sGuEQtKAHxJa8lO3sDlJlfMPZe5iTtirqee1fT16XGf7q/YIcmEjIPBg
	 38MlP3v6sNijvzPGv4M5ZAnVy7JRYFxdYELqoJgnztIRydwStp5GHrCq45kR8qhED7rTB
	 hz46dVlLzTXpstKqh68xopFkPZ5E0HUglopNM810UQsFgnh3IWeKK+YsJzDxXfqvChg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977346;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WdL0J+Ctoty+olyFevv3/aSFlnta5DaAkoupcjtvgmA=;
	b=yzKLwDTJSLRfPX3Y3nQjuU9P/kmI6mOUjMMSW7JUlYQPGoiZEnzW6ttCdUWVTNnCMYZ0
	 R4hMJqdZxLng0Fr8UGXVJpChOVBsjwFxSK5cAkxFCcgTAEETzdpDYzdZZAVO5sRvHuweL
	 2hqxRBP5g1exTcxtV2nH1cQFOSDYOeB9QJnyx1guqehPeg+Qx6lNyv0LF7pb8sjqVuEm1
	 h7hEwAkebZnSs8mP9A5l/Cp64gvNELav2B1lK/NpEa+uazstFWUtgK8LTBjw3V9CN4YBN
	 ttrdeBCU9bB5LOXQ1Q187df/KKCWGsPVOTGYpxLPfaUYJ6xqvvnniAyJrhVbMPtPfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Eeyt9YfF;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37ED606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37ED606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Eeyt9YfF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=llK4NWkxp4QpkmX6UxNmzC56pC1zEryRHJN1xeF2aZc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977342; v=1; x=1796582142;
 b=Eeyt9YfFdN0kb1rJx9IjO+r+8wSt7LUfxbMcu0ffop1Heq+T90eyuC1taIK/Gg/609r43s9M
 /d6VItUtQESlXASTBdVl+L9O7suJyxcvQS25T0EzD15z8yhjJlfHi7CPA+LFs6pLPWgc+s3LPNv
 NszhpO8BuZBHlCtpBZoG7yiQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62e7a7f4c71fdb8b;
	Sun, 29 Nov 2026 18:35:35 +0000
X-Mizu-Trace-ID: 62e7a7f4c71fdb8b
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/9] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
Date: Sun, 29 Nov 2026 10:35:15 -0800
Message-ID: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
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

cgroup.kill and cgroup.freeze take cgroup_mutex and hold it while they
walk every task of the subtree. cgroup.kill is how userspace OOM
killers, service managers and container runtimes stop a workload, often
when the system is already under pressure. Waiting for cgroup_mutex
makes the kill as slow as the slowest cgroup operation on the machine.

In the Meta fleet:

 - Over the last ten days we recorded several hung-task reports of
   tasks blocked for more than 120 seconds in cgroup_kill_write(),
   waiting for cgroup_mutex. The writers were systemd, two userspace OOM
   killers (oomd and systemd-oomd), buck2 (a build system) and our
   container agent.

 - In the reports that named the mutex owner, the owner was a
   mkdir or rmdir that was itself waiting for kernfs_rwsem to add or
   remove cgroup files. Two more were a mkdir reclaiming memory while it
   allocated memcg state.

 - Over four weeks, a D-state sampler saw cgroup.kill writers waiting
   for cgroup_mutex for up to 61 minutes.

There is work to shorten the kernfs_rwsem waits, but cgroup.kill doesn't
need cgroup_mutex in the first place. It needs every task that is in the
subtree when the kill starts to get SIGKILL, including tasks that fork
or move while the kill runs. This series keeps that guarantee without
cgroup_mutex, and moves cgroup.freeze off cgroup_mutex as well. After
it, these writes don't wait for other cgroup operations (a freeze write
only waits for other freeze writes), and other cgroup operations don't
wait for a kill or freeze walk.

Patches 1-4 fix bugs found while auditing these paths. They don't depend
on the rest and can be taken first. Patches 1-3 are tagged for stable;
patch 3 needs patch 2.

 1. A child forked while cgroup.kill walks its parent's cgroup can
    survive the kill.
 2. A cgroup with its own tasks and child cgroups reports frozen=1 while
    part of its subtree still runs, and can stay frozen=1 after a thaw.
 3. rmdir of a cgroup whose last task is still exiting breaks the
    ancestors' frozen counts, so they can stop reporting frozen=1.
 4. cgroup_leave_frozen() tests the freeze trap bit without siglock.

Patch 5 adds a selftest for bug 2, and patch 6 a selftest for
cgroup.kill in threaded cgroups, which must keep working. Patch 7 splits
the kernfs active reference handling out of cgroup_kn_lock_live().
Patch 8 moves cgroup.kill off cgroup_mutex and patch 9 does the same for
cgroup.freeze.

Without cgroup_mutex, cgroup.kill (patch 8) keeps its guarantees this
way:

 - Fork: a child forked while a walk runs is killed, as in patch 1, with
   counters so that several walks can overlap.
 - Migration: a task that leaves a cgroup in a subtree being killed is
   killed when the move commits, so moves out of the tree and inside it
   can't escape. A task that moves in from outside may or may not be
   killed; it arrived after the kill started.
 - CLONE_INTO_CGROUP: a child placed outside the subtree by a parent
   inside it is killed.
 - Threaded cgroups: a cgroup can't switch to threaded while it is being
   killed. Otherwise a thread from outside could join it, and killing
   that thread would kill its whole process.

Two behaviours change, and patch 8 documents both:

 - A process moved out of a tree while the tree is being killed now gets
   SIGKILL during the move. Before, the move waited until the kill was
   done.
 - Writing "threaded" to cgroup.type fails with EBUSY while the cgroup
   is being killed. Before, it waited until the kill was done. The
   cgroup has to be empty to switch, so this needs a kill and a switch
   that run at the same time.

cgroup.freeze (patch 9) gets a mutex of its own for writers. New cgroups
inherit the freeze state under css_set_lock, and each task is set to the
state of the cgroup it is in at that moment.

Testing, in an 8 CPU VM with lockdep:

 - reproducers for bugs 1-3: 2 and 3 need no kernel changes, 1 needs a
   sleep added by a debug patch. Bug 4 was found by reading the code.
   The selftest in patch 5 fails without patch 2;
 - race tests that widen each new window with sleeps from the same debug
   patch. Each passes, and fails with its protection turned off;
 - a random stress test (freeze, kill, migration, fork, clone3, mkdir
   and rmdir), followed by checks that the tree freezes and empties;
 - the test_freezer, test_kill and test_core selftests;
 - KCSAN in strict mode, with no reports in the changed code.

Shakeel Butt (9):
  cgroup: kill a child forked while cgroup.kill runs
  cgroup/freezer: check own tasks and descendants for the frozen state
  cgroup/freezer: don't update the frozen state of removed cgroups
  cgroup/freezer: test the freeze trap bit under siglock
  selftests/cgroup: test the frozen state of a cgroup with tasks and
    children
  selftests/cgroup: test cgroup.kill in a threaded cgroup
  cgroup: factor out cgroup_kn_break_active() and
    cgroup_kn_unbreak_active()
  cgroup: don't hold cgroup_mutex for cgroup.kill
  cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

 Documentation/admin-guide/cgroup-v2.rst       |   9 +-
 include/linux/cgroup-defs.h                   |  24 +-
 include/linux/cgroup.h                        |   4 +-
 include/linux/sched/task.h                    |   1 +
 kernel/cgroup/cgroup.c                        | 347 ++++++++++++++----
 kernel/cgroup/freezer.c                       | 208 +++++++----
 tools/testing/selftests/cgroup/test_freezer.c | 105 ++++++
 tools/testing/selftests/cgroup/test_kill.c    |  68 ++++
 8 files changed, 605 insertions(+), 161 deletions(-)


base-commit: 14dbe5fa6933de380a1e75dc5ad83c22eef70a0b
-- 
2.53.1-Meta

