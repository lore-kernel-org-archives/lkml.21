Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867233;
	b=Fs2KHgV5WQqXkGj+Bxw3hU1qfCGg1asljlwVHXj4GQaRR8OOv3WJCkRd0+BeOaysngjy
	 k8PsUJ086Hopeq2JtA+imjXCdhFlgBUZn0CfYOkYFUaR83vOzcGgFM6q+nX8GMg75WbdE
	 2vgf32Jtltafop87jpE+R6wexHj27C9PXe1zao5WMdqkblgFEYr4jYRFjavjDTlGQNX3k
	 8+oGH406XrPWIUG0whLvvNWTkvlnYx9bfxpcuda8bEEq8TzR2+kKi9Aft8Qe6yJZaiYfe
	 gei3PPSpil35Tg71+12+T5XkDtC1U6oqtR7J0skek8Tj85Kv26gjLYnvYxuN3oPTNpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867233;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=A6TxcsqS+B5xeYM+Vh/R0VcVmN7J6mTbiJo9nMsR2x8=;
	b=0JRLHKNGxdiAaL8ktkyhO4Xfm01fNrDus3xKZQWTjdq0NItEBuoSypDgiSDaq2snvLge
	 If+Y1kdwwkJ4eOmWS6l4BdMm9trp5Nv1voqIF5ERCUi/73pi+RoZrG2rG9hmWqM+NwoAe
	 NZLEDQThNMtf/Ey6xKuMOjNhhsKhNbzkuoDWVQ5GkQvfuTkHbi6GPu6LlM+IPW+42KetW
	 zo6+9GBx/m69UXtnHBDsjKCrYUbO4fVvT98U6PGHc+Ya6Y+Tco1Dz+E8C5GRVZdlV0bUH
	 071ZAmlZy0J+4iGivztx+mWOS5gI7rUabmyegXyGzD8mLqMM2PuRg1rseV7DEAnlhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mf+hARUd;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790E7606A687
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790E7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mf+hARUd
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ABEE8415BF;
	Mon, 21 Dec 2026 15:33:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id D5BDC17;
	Mon, 21 Dec 2026 15:33:46 +0000 (UTC)
Date: Mon, 21 Dec 2026 10:33:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>, Zhu Jun
 <zhujun2@cmss.chinamobile.com>
Subject: [GIT PULL] ring-buffer: Updates for v7.5
Message-ID: <20261221103345.1a56659f@gandalf.local.home>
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
X-Stat-Signature: x7aun1a534jwst99u8h6p8ypkmewzsa3
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: D5BDC17
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19KluEPz9Yr1l2QEhquFGWSfQ6sqis+UVk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=A6TxcsqS+B5xeYM+Vh/R0VcVmN7J6mTbiJo9nMsR2x8=; b=Mf+hARUd6qeKsz/LErajy454ms3FKjMDKtq+gJcYhmSetCBZ3jy6WT8iHhYlw4XM4R0GKh6woTCjtAJW2CvaCNIwqghanwmwlgsLGlPrOwndEivJ/op8BuzohRfM+ZwKlzAyyNpB/CsW020WN9feRwsFzmzOt5vC8y4ilxoBySw=
X-HE-Tag: 1797867226-679892
X-HE-Meta: U2FsdGVkX19sZiyE9J/bJgy5Pc3DNLEMGjFP7Rmhr1XlHJyc8JFOvQ/D8NNEHYfWp38tuk0Go+7MS+LY+DEgT+Z2xvmpIxubCIhkAG/6cVKQRGKDv6pQPI9B1sdWTpQCKrKpNf6JtdUiCxdCLrxR/D+8maDc584VIoeg8oF/+Spk4ulxGY1AMrk8chFUgeIsV2CbQQstJMPxHdA89BmdzqWAYiEcdGQ3ffPQjFltq7s/qI42te0aWGhvfc3skgvP/eFcqDOHr1Obixk2N/wc5FBMzT1Ud5L0tAjMFKwqlxJxvbofrHXPgK8ik6L5Ieow7kI8s2vbDpEqxhaJecFdHhzxaVI+Vxpd


Linus,

ring-buffer updates for v7.5:

- Use is_user_task() instead of checking current->mm

  Instead of using the obsolete method of finding out if a task is a kernel
  thread or user space task by using current->mm in the allocation of the
  ring buffer to decide if the memory should be associated to a task (for
  OOM purposes), use is_user_task() instead. It is more accurate in that
  decision.

- Use READ_ONCE() and WRITE_ONCE() for accessing lockless flags

  The wakeup flags to know to wake up tasks or not is done with lockless
  algorithms, but can be victim of write tearing. Use the WRITE_ONCE()
  and associated READ_ONCE() on these variables.

- Add data_race() to the iterator event copy

  The iterator that reads the ring buffer without consuming will copy the
  event to a buffer and then check if the writer corrupted it. If so, it
  returns the end of file. KCSAN detects this as a data race, so annotate it
  as an acceptable data race.

- Add trace_remote= command line

  Add a new kernel command line option that sets up the configuration of
  a trace remote ring buffer.

- Add dump_on_panic file to the tracefs remotes directory

  Add a file to the tracefs remotes directory that tells the kernel that
  it should dump the output of the trace remote on panic (just like the
  normal ftrace_dump_on_oops does for the main ring buffers).

- Add trace remote dmesg redirection

  Similarly to tp_printk, add an option to redirect the events to dmesg,
  which makes it easier for debugging.

- Add poll_ms

  Previously the trace remote poll period was hardcoded. This option
  makes it user configurable.

- Compressed event lengths in simple_ring_buffer

  Save ring buffer space by encoding the event length directly into the
  event header.

- Misc

  Release tracefs and eventfs resources on registration failure, use
  kstrtobool where necessary, use READ_ONCE() for tracefs fields and add
  documentation for the trace remote tracefs layout.

- Remove unused absolute timestamp mode

  When the histogram logic was first introduced, it required getting the
  timestamp from the event as it was written into the ring buffer. As
  timestamps are normally deltas, that wasn't suitable for the histogram
  logic. The ring buffer added a "timestamp mode" that would force a full
  timestamp for every event (instead of using deltas). This wasted a lot of
  memory on the ring buffer but allowed the histogram logic to use it.

  For testing purposes, a "timestamp_mode" file was added to tracefs to test
  the absolute time stamp logic in various ways.

  In 2021 a new ring buffer function was added: ring_buffer_event_time_stamp()
  which allowed the histograms to get the timestamp for an event without the
  need for absolute time stamp mode. Now, nothing in the kernel uses it, but
  the timestamp_mode file still exists to allow user space to do so.

  Using the absolute timestamp gives no advantage for tracing but it does
  cause the tracing to be slower and waste more of the ring buffer. As this
  also adds complexity to the code it is best to just get rid of it.

  This is a user space visible change. I know of no users that use the
  timestamp_mode file. But there may be one out there. If someone complains
  (other than those that just test interfaces) we will need to put it back.

  For now, remove all the logic for the absolute timestamp mode of the ring
  buffer.


Please pull the latest trace-ring-buffer-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-ring-buffer-v7.5

Tag SHA1: 06dec7816c9a617c761cb6ddeb6fe417e62e12f0
Head SHA1: 6a3fca9a87b3d4249d3be7f92fceeb65b6a45a49


Vincent Donnefort (22):
      ring-buffer: Use is_user_task() in __rb_allocate_pages()
      tracing/remotes: Gate tracefs files opening on trace remote registration
      tracing/remotes: Release tracefs,eventfs on registration failure
      tracing/remotes: Use kstrtobool for boolean tracefs files
      tracing/remotes: Initialise pos in trace_start()
      tracing/remotes: Annotate remote shared fields with READ_ONCE/WRITE_ONCE
      tracing/remotes: Use a single per-remote polling work
      tracing/simple_ring_buffer: Add support for compressed length
      tracing/remotes: Add dmesg tracefs file
      tracing/remotes: selftests: Add a test for the dmesg tracefs file
      tracing/remotes: selftests: Prefix hypervisor folder
      ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
      ring-buffer: Add kerneldoc for ring_buffer_poll_remote
      tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
      tracing/remotes: Add dump_on_panic tracefs file
      tracing/remotes: selftests: Add a test for the dump_on_panic tracefs file
      tracing/remotes: Add poll_ms tracefs file
      tracing/remotes: Add trace_remote cmdline options
      Documentation: tracing/remotes: Add detailed tracefs layout
      Documentation/kernel-parameters: Add trace_remote
      ring-buffer: Remove unused absolute timestamp mode
      tracing/histograms: Drop stale absolute timestamp note from docs

Zhu Jun (2):
      ring-buffer: Mark concurrent accesses to waiter flags
      ring-buffer: Annotate the speculative iterator event copy

----
 Documentation/admin-guide/kernel-parameters.txt    |  19 +
 Documentation/trace/ftrace.rst                     |  24 -
 Documentation/trace/histogram.rst                  |  11 +-
 Documentation/trace/remotes.rst                    |  66 +-
 include/linux/ring_buffer.h                        |   7 +-
 kernel/trace/ring_buffer.c                         | 149 ++--
 kernel/trace/simple_ring_buffer.c                  |  23 +-
 kernel/trace/trace.c                               |  43 --
 kernel/trace/trace_remote.c                        | 851 +++++++++++++++++----
 .../{hypervisor => 00hypervisor}/buffer_size.tc    |   0
 .../ftrace/test.d/remotes/00hypervisor/dmesg.tc    |  11 +
 .../test.d/remotes/00hypervisor/dump_on_panic.tc   |  11 +
 .../{hypervisor => 00hypervisor}/hotplug.tc        |   0
 .../remotes/{hypervisor => 00hypervisor}/reset.tc  |   0
 .../remotes/{hypervisor => 00hypervisor}/trace.tc  |   0
 .../{hypervisor => 00hypervisor}/trace_pipe.tc     |   0
 .../{hypervisor => 00hypervisor}/unloading.tc      |   0
 .../selftests/ftrace/test.d/remotes/dmesg.tc       |  91 +++
 .../ftrace/test.d/remotes/dump_on_panic.tc         |  50 ++
 .../selftests/ftrace/test.d/remotes/functions      |   2 +
 20 files changed, 1066 insertions(+), 292 deletions(-)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dump_on_panic.tc
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dump_on_panic.tc
---------------------------
