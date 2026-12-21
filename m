Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864618;
	b=S6oqE2Va2xBNQl6VJTDL+QSShF8/8RmykWU3VtKbFKrkE0XPGYTttBTdgs2f/LJ+jeur
	 pey8ThphAeCkErMysUiL63sCP6Q6VBrYCOIhm2zp5VUZ0FleSm0KEuvSp0tcNKWcKEZuE
	 Yj3b3aNvgBrS8l5hUIjRN1UE6bZTrtAxBZnhIasYUGp/onOtW0qG7SRjttM/gDNN6b2bd
	 qMRBpSOs3INkh7FXbfmvsRm28u0C1IA7cNrE/OTTcnpPMWJDhKUbuMi2kJvixaQW4YsHs
	 itpV17mUlPAj4IKwHcXlEET2aFopaoIiagnbQjkU6KEL3TqRC5Q/vgCoVCxsMDrbivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864618;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=4pVS02R9jrxL/uDq38EL0pSrVdW7nnG4v9P4zyCwGVk=;
	b=Mx8nXLqz5C2N7Fb/rJHmwSlsc+bgJekC/cK/YTODKaNzFREJICJTAcoFwHTK2TgnhkZ7
	 KcE33VJeD/WzQTGiWzkG2VHsyomw+DlEAsIFyXlZ0BWWVcQ2EcuRdM0Kp5UUbYJiP2+Rt
	 YUSwuXoKQuUEMGZk23bVm7ZsabZxB+4vFDj+AHHvkAT+ZM0ZYN+ObBPm3AeGgoAECJAea
	 WVz3tYoksKDRnEcsRL91gKo8fUt7aYXsNuMJ2obHnJ0EIr/rHqe/0vlYIEwIKQC7xA3Ic
	 Gip+IT7cxOQ2etztnR0mVx/145Dt9TW1eiNTQWUJM7HhVzQxIzc+xOQtsMHlbBzHZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mq280QwD;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2D1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mq280QwD
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DC1EAA14D5;
	Mon, 21 Dec 2026 14:50:09 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id A9DF41E;
	Mon, 21 Dec 2026 14:50:07 +0000 (UTC)
Date: Mon, 21 Dec 2026 09:50:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Gabriele Monaco
 <gmonaco@redhat.com>, Nam Cao <namcao@linutronix.de>, Thomas
 =?UTF-8?B?V2Vpw59zY2h1aA==?= <thomas.weissschuh@linutronix.de>, Avi Weiss
 <thnkslprpt@gmail.com>, Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Heath
 Sanchez <heath@mathgraph.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [GIT PULL] rv: Updates for v7.5
Message-ID: <20261221095006.08214d72@gandalf.local.home>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: A9DF41E
X-Stat-Signature: oku5d1bjyb9igpufq54tgqnbz8m7ex6g
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18nJGIxBQ7zY2pAShuzlCaDUb/3ZkIrxY0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=4pVS02R9jrxL/uDq38EL0pSrVdW7nnG4v9P4zyCwGVk=; b=Mq280QwDvQUtIbvJHFNIW5nZBW25nUA/fx6Mhbr9vJTGNkwF7RbxHhYE0yk2bnSdqzHs3DYCrE4E33Gn1P2XGt/xe5Se7ZBU7UwLnmRePDUL+63sakqd5qVOCdhaffLicamjzZrK1JSfIKMFmgTnayEqlhsrYK2FfgckFHm3ak0=
X-HE-Tag: 1797864607-43629
X-HE-Meta: U2FsdGVkX1+AFeg123CLiTFiAYT0Ur4ofzK2j0bjtRfYNMSUNTwK5wW4I6+V6iBqmSSadD/rW3jO5Gl36Me8KGXla3kabiljmyGghPQP0AhVdQYQ8AQjRhUVNm6ceDCjUkiTkz20hMsJFPwxkO6F/MypwGcCU1o4Te4ibZguNcoiRjlhMmno+JzKOcollVvoZ8oBu9zBYMNUqs8Udihsx+6HUTWlhaKXUAXjSU3bk2fLWkVNP73gNG7Pg3dJiUH86gGiprYKFFWn+apsblkwWwZ9wTfNod4voKykZfliJEOP5ai4fEgydwmmRoOL2dQmLEdaHsQ33FH6HWE9o6qNJogdvTGL1zx9


Linus,

runtime verifier updates for v7.5:

- Add per-edge dwell-time statistics

  Gather per-cpu monitor statistics of how long instances spent in each
  state and group them by event (i.e. each edge in the state machine).
  When enabled, this functionality is available in all active per-cpu
  DA/HA monitors via a special stats file. Since this is cpu-local, it
  requires no locking or IPIs, it requires however a native 64-bit
  cmpxchg.
  Fix some headers inclusion issues to prepare for these changes.

- Various fixes for monitor logic, build and nested monitors

  Treat IRQ state in opid as a boolean to avoid failures where a true
  value is different from 1.
  Fix NULL pointer dereference if the kernel is built with an empty
  container monitor last in the list.
  Fix build in some configuration (UP with X86_LOCAL_APIC and only
  wakeup as enabled LTL monitor).

- Improve model and arguments validation in rvgen

  Reject automata that are not deterministic, that is where the same
  event can lead to different next states from the same current state.
  Also reject invalid monitor type in the command line. Add selftests
  for both cases.

- Reporting improvement in rv tool selftests

  The rv tool selftests may require the process pid and emit an error if
  that cannot be found. In case the process exits prematurely it may
  finish before saving the pid, so the missing pid is reported instead
  of the error that terminated the process.
  Report the appropriate error if the exit code doesn't match.


Please pull the latest trace-rv-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-rv-v7.5

Tag SHA1: 7b46b288419239771acd40207d86359719a7833d
Head SHA1: 11d406533d439a176c38ac64714b06e3d8c8939f


Avi Weiss (1):
      rv: Fix empty tail container detection

Chaosheng Qu (2):
      verification/rvgen: Validate the monitor type
      verification/rvgen: Cover an invalid monitor type

Gabriele Monaco (2):
      rv: Fix BTF confusion in rv.h
      tools/rv: Skip empty pid error in selftest if command failed

Heath Sanchez (1):
      verification/rvgen: Reject ambiguous state/event transitions

Karl Mehltretter (3):
      rv: Normalize opid IRQ state to a boolean
      rv: Select RV_LTL_MONITOR for all LTL monitors
      rv: Fix UP build with CONFIG_X86_LOCAL_APIC in sts and nrp

Tobias Schaffner (4):
      rv: Guard rv.h against double inclusion
      rv: Add per-edge dwell-time statistics
      rv: Collect per-edge dwell time for per-cpu DA/HA monitors
      selftests/verification: Test per-edge dwell-time statistics

----
 Documentation/trace/rv/runtime-verification.rst    |  30 +++
 include/linux/rv.h                                 |   9 +-
 include/rv/da_monitor.h                            |  40 +++-
 include/rv/edge_stat.h                             | 214 +++++++++++++++++++++
 include/rv/ha_monitor.h                            |   2 +-
 kernel/trace/rv/Kconfig                            |  13 ++
 kernel/trace/rv/monitors/nrp/nrp.c                 |  30 +--
 kernel/trace/rv/monitors/opid/opid.c               |   2 +-
 kernel/trace/rv/monitors/opid/opid_kunit.c         |   6 +
 kernel/trace/rv/monitors/sts/sts.c                 |  30 +--
 kernel/trace/rv/monitors/sts/sts_kunit.c           |   1 +
 kernel/trace/rv/rv.c                               |   3 +-
 kernel/trace/rv/rv.h                               |  11 +-
 tools/testing/selftests/verification/config        |   3 +
 .../selftests/verification/test.d/rv_edge_stats.tc |  37 ++++
 tools/verification/rvgen/__main__.py               |   1 +
 tools/verification/rvgen/rvgen/automata.py         |   7 +
 tools/verification/rvgen/tests/rvgen_monitor.t     |   8 +
 .../rvgen/tests/specs/test_nondeterministic_da.dot |  16 ++
 tools/verification/tests/engine.sh                 |   5 +-
 20 files changed, 424 insertions(+), 44 deletions(-)
 create mode 100644 include/rv/edge_stat.h
 create mode 100644 tools/testing/selftests/verification/test.d/rv_edge_stats.tc
 create mode 100644 tools/verification/rvgen/tests/specs/test_nondeterministic_da.dot
---------------------------
