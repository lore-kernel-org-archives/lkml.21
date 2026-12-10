Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=eoUTT5GV1/krhZhPcPx4TRG7zGXK2IZO7qaNnfbfy+sJaGoNQL/L71oym1+YcHPWdX2p
	 AgVT4dKMCnJ0GsWWdgGTGEtI6DLBe2qTOFvtS/He+uTRqyUqzNsTIkb2cdOsWavIjPRe+
	 6TzUCcGVefrz+MM7P33kolYdvwQDavsqf/DoO5FWcLL1n1LXZW++Z5UPh3tYkd1rkXjxe
	 gHcCSCesLXVddocYY9akL05bnalchHV3umQRGvlKAXa1FBJsi5pkdwb52JQb3L0ix3M1P
	 PqpJdwsVK0Xx6VDOko7zBRlWgZuZsbj38EK57YnO/HdGUEg7f5fnECkRrgAsk1jlCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=wMm9AMqtJe9+JkuFz4tPvuCJ2E3mNCFfp5L78YmwF+o=;
	b=KXrWLZZBnIpwrlTHCG5oZwMi8Z3t1E+RJwo51nTBH0T9ZWA/z9ZcLKeqXNkjYYtwjwGn
	 81u3jve4nR4Flvxvwd0wjzjaPSi8C/HSV4/nh3Zsh8TY9eQTemxRiiAQiTn3SrIDl54bf
	 agvxTPzeGNAODMyCFmRWmo/83jrw5cB/99eZZgl73ZMp0k4UokAkGSAk+3H8Q1qYhjOFi
	 GR+ZWmELhPZk5A76Bi/0O8+RGMLS3tNNl6ZOFQqpDAnYfu2x2vm/TV8Bt7gx8FqmpUDp7
	 k3oRflm1QivvmDJ6LqSoL9oC4MKn596Jo+DshhnhYbU+U3YaXrEj9pV5OzDwUh6+FXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM8Qixf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8613606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM8Qixf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9A21F0092B;
	Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929741;
	bh=wMm9AMqtJe9+JkuFz4tPvuCJ2E3mNCFfp5L78YmwF+o=;
	h=Date:From:To:Cc:Subject;
	b=bM8Qixf9E6vi8JWBmQ8u99gY1SMKhuyPpVuZolojzUfSSjY2LHMqj9vgioTMWeqd9
	 XZ+FWfskWSUuyo07cyf54k3FW2rkZOkB3SuefjcUI/f/T0pBWLu887fSUili/ejAgv
	 ffME3ejGkKCJFBcdcdwjS2PbF5Y9tBfpXo/M1XZFNdnJXVaxS7DdFbbmA4tLVi8USm
	 MBIJEyxUNj/DnZA7gBt6rVIng4oXBFr+37OMyyu1By9/dXrrR16SzdUB778Xu5gwlc
	 QVa49PC5fa02NaHYdCJ4Ar0JcC9+eLxVGapMvL3yDCDN7UPOEziOMngrpV3yg0hVaN
	 PsCwTH0iMEizg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVk-00000004BAi-2txz;
	Thu, 10 Dec 2026 14:09:00 -0500
Message-ID: <20261210190811.689824017@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:11 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrea Parri <parri.andrea@gmail.com>,
 Antoine Tenart <atenart@kernel.org>,
 Bin Luo <luob87709@gmail.com>,
 David Carlier <devnexen@gmail.com>,
 Zhenwen Liang <zhenwenliang@google.com>
Subject: [for-linus][PATCH 0/6] tracing: Fixes for v7.4
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


tracing fixes for v7.4:

- Do not cache event across splice system calls

  When reading the trace_pipe file via splice(), the last event is saved in
  the iterator descriptor. This is fine for the non destructive reads of the
  trace file, but for trace_pipe, the data is consumed and the event is
  immediately stale. Reading this can cause a use after free issue.

- Defer static call tracing updates for faultable tracepoints

  The faultable tracepoints are protected by rcu_tasks_trace but updates
  from the static call to switch from directly calling the tracepoint
  single function callback to the iterator is done with RCU and SRCU. This
  leaves a race window where the wrong single function callback can be
  accessing the data from another single function callback when switching
  what gets called by the tracepoint leaving corrupted data.

  When switching to a single callback for faultable tracepoints, delay the
  updates until after the rcu_tasks_trace has finished and have a way to
  detect under the tracepoints_mutex that the tracepoint callback is still
  valid.

- Add proper memory barriers for var_set variable in histogram mappings

  The updates to the histogram mappings have a var_set variable that gets
  updated locklessly with its associated vars[] variable. But the update
  isn't memory ordered with protection. Use smp_store_release() and
  smp_load_acquire() to make sure the updates are properly ordered.

- Sync and disable fsnotify when removing a trace instance

  If a process has set a inotify on the tracing_max_latency or snapshot
  files and the instance they belong in is removed, there's a small race
  window where the trace_array descriptor can be freed before the inotify
  triggers its work queue.

  Synchronize and cancel any work being done from the fsnotify code before
  removing the instance.

- Fix a race between a kprobe execution and its associated file bin removed

  There's a race between the kprobe's event file being removed and the
  execution of the kprobe's callback that may reference it. The probe itself
  is freed via RCU, but the file it references is not. As the caller of the
  code that frees the kprobe frees the link right after it returns a
  reference is needed to be on the tracefs file to keep it from being
  removed immediately.

  When the kprobe is attached to a tracefs file, increment its via
  event_file_get(), and then replace the kvfree_rcu_mightsleep() on the
  kprobe with a call_rcu() that calls a function that then does a
  event_file_put() before the freeing of the kprobe. This delays the freeing
  of the file that might be referenced until after all the handlers of that
  kprobe have completed.

- Guard kprobe and fprobe dispatches with tracepoint_srcu

  Currently kprobe and fprobe uses normal RCU to protect itself. But they
  are tied with the tracepoint logic and should use the tracepoint_srcu for
  its protection as well so that kprobes synchronize properly with
  tracepoints.

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/fixes

Head SHA1: 7ca3bd50b02eea46fbddd25d15a26af039bd1240


Andrea Parri (1):
      tracepoint: Defer static call switching for faultable tracepoints

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Bin Luo (1):
      tracing: Sync and disable fsnotify_work before removing trace instance

David Carlier (1):
      tracing: Do not cache the event across trace_pipe splice calls

Masami Hiramatsu (Google) (1):
      tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu

Zhenwen Liang (1):
      tracing: Order var_set against the variable value in tracing_map

----
 kernel/trace/trace.c          | 18 +++++++---
 kernel/trace/trace.h          |  2 ++
 kernel/trace/trace_eprobe.c   |  5 ++-
 kernel/trace/trace_fprobe.c   | 24 ++++++++++----
 kernel/trace/trace_kprobe.c   | 21 +++++++++---
 kernel/trace/trace_probe.c    | 11 ++++++-
 kernel/trace/trace_probe.h    | 12 +++++++
 kernel/trace/trace_snapshot.c | 13 +++++++-
 kernel/trace/tracing_map.c    |  8 +++--
 kernel/tracepoint.c           | 77 +++++++++++++++++++++++++++++++++++++++++--
 10 files changed, 167 insertions(+), 24 deletions(-)
