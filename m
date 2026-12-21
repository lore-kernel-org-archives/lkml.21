Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881668;
	b=zfbGAV2QBDGwSLYOBf4AhmMpOHUbz2PfrViRM7FZuWKig0fjw9x6KjZk0qciYeB0psmQ
	 L147Zs3FKhAUC8cz0e/VKYGRiHkdX2wk5B+Ty5gbQXFGvkSGo4OKpxb6VFNmKZ1wklhXh
	 LBeDuwqVG/L0hFXBFO3aDaPZDYcXMd6ZkFzNxc7DVErrHsczqZQ8ybHmojEKmI0TQG4Ao
	 UK+HUXCSuIxEYg2LmTbqcHZ3O4froXX8YMjK7CLOFZsxUii8jXVgY21hkOcL3+nb2zxRq
	 as6+y8eqbYeJiSa2QdZm53/2VA6HiQiZnvZmybadB3Wd+7ekk7T/+mb3HeJn9bLzPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881668;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=WM6KUCq9i6J6/rSVFxy/3UI5pfw4pWQdxT6F3kIfn8U=;
	b=XfyuLB9sI8W368vJXS9yMqMguZMBdV7THABZnMVoM/6i5EvBX6OE1FREVd8n6z7VwsNT
	 uL4brSHBWodfxVChW5Lt6x17j8oa2M+b/PCiMxNuHRBVSv9nDc8eQ8uxZQJkKkbihTQHI
	 Q0Yh21xaQ/2UOYr/bgPahsgQk52aaIohAt+jpZtnCXIM6Ha4Dr9h/ybWvNEfxv/JXJM+3
	 GMDIUw1B8wjtnHZXF5iR1xqU8IH+/FcL6E1bLm7Ym3JzRABWMZVdS4xrOVDiITQFYeyop
	 cMHA1N8p/kBDWcW9ZulV5/vcYFFo/n3hLYieZhDJfYG/VscaZ+FMH9TK8IasyK0hFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vFX4Rer2;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC17606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=vFX4Rer2
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5AAF081698;
	Mon, 21 Dec 2026 19:34:24 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id AE80B2000E;
	Mon, 21 Dec 2026 19:34:20 +0000 (UTC)
Date: Mon, 21 Dec 2026 14:34:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Arnd Bergmann <arnd@arndb.de>, Cao Ruichuang <create0818@163.com>, David
 Carlier <devnexen@gmail.com>, Dominik Maier <dmnk@google.com>, Florian
 Fainelli <f.fainelli@gmail.com>, Jaewon Jung <jaewon8868@gmail.com>,
 Johannes Berg <johannes.berg@intel.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Kyuwon Cho <kyuwon.cho@skku.edu>, Leizhen Zhang
 <lzsx618@gmail.com>, Liu Zhenlong <dragonliu2018@gmail.com>, Mingbing Zhai
 <zhaimingbing@cmss.chinamobile.com>, Song Liu <song@kernel.org>, Zhouyi
 Zhou <zhouzhouyi@gmail.com>, Tom Zanussi <zanussi@kernel.org>
Subject: [GIT PULL] tracing: Updates for v7.5
Message-ID: <20261221143419.63a7143d@gandalf.local.home>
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
X-Rspamd-Queue-Id: AE80B2000E
X-Stat-Signature: hdej9uwtj91h116ru4cg98k6gmkrqzts
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/TtMSW6inkvGEpzGKG3nObGbxTH7wKy98=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WM6KUCq9i6J6/rSVFxy/3UI5pfw4pWQdxT6F3kIfn8U=; b=vFX4Rer2SIApF0lUHvh5RDT9o45zdi0DWxpeNjYuirJZZmpuSuhpwsbsG/0vDpikjEOrjPcU3fLEzyih8KN1up+Eg4vT1A0NsqcwLuxoq3yjTft/lhHimTHKbxSmjOFbPU0yB7spJysGbSDVPh4obLQjxc9KsPpqsgTAd7kf3BE=
X-HE-Tag: 1797881660-753017
X-HE-Meta: U2FsdGVkX191knI9BOQ2pGhFaOvOZmausr3xMgT3blJPCvxLGY6YXCbJmkBuL+GwGtZ6jTq8RlGDSzv1CPR9LLwDM7IyCh9vJaIW1R+l7MzOC8ZMtKgd/meDEsCViB/3GfysuBtAWNQLzQt7uhIQGql99Au+GY467QCCAqPYhnvppYuyE4iGkr4hnl8zyjyn/Oq+44muD9JtrE33sgFQjvG5bCSmUoq9JBoOHhj4kAlAuiJ7hRAPe51kUT79dfRIEsQnu2uMw1/J9Bm1XWkuNUaNr0T4pwewnodM3xy9IwuBepPzjCVoPGvhdQrEmtuwAjpTFzw97cmmDQzTE7/AhgcNH/qEjARQ



Linus,

tracing updates for v7.5:

- Disable named histogram triggers

  [ This is the last commit because it makes a user space change that may
    need to be reverted (but I hope it doesn't) ]

  Named histogram triggers were added in 2016 to allow a user to associate
  events with common fields (like netif_receive_skb and netif_rx), and
  have a histogram that covers both events. Today, nobody I know uses this
  feature as synthetic events and eBPF can easily do this and has much
  better documentation and tooling around it. Unfortunately, the named
  triggers have its hooks all over the histogram and trigger code where it
  complicates the design. Worse yet, since these are seldom used (if used
  at all) they contain lots of subtle bugs and race conditions. There's
  been a large increase of fixes to the named triggers from the AI bots
  and it is adding a lot of work for something that is not used.

  Before ripping out the code to named triggers, disable it. If it is
  used, the system call setting it will return -EOPNOTSUPP. I'll give it a
  couple of releases, and if nobody with a real use case complains (I'll
  ignore those that simply test interfaces with fuzzers and such), I'll
  then rip it out in v7.7.

- Do not clean up mmiotrace header iterator (hiter) in read method

  When mmiotrace was first created (2008) there was no "pipe_close()"
  method. Instead, it did some checks and cleaned up allocated memory in
  its read function when it detected end of file. There's been a
  pipe_close() method added a while ago (2009), and it even does the clean
  up for mmiotrace, but the read method was never updated to not do the
  clean up there too. Remove the clean up from the read method.

- Remove trace_printk.h from kernel.h

  There's been a lot of complaints about trace_printk.h slowing down the
  build because it is referenced by kernel.h. Organize the header around
  and add it where needed. Also add other headers in code that was pulled
  in by trace_printk.h that hid the dependency for those headers.

- Override the same named trace_instance= by latter one

  If trace_instance is specified in the kernel command line twice, have
  the second one override the first. This allows an added bootconfig
  trace_instance option to override one added to the kernel command line.

- Have tracepoint-update.c build code check for out of bounds

  The macro for_each_shdr_str() tests the length of the str field before
  checking if str is greater than end. Update the macro to check the range
  before taking the length.

- Allow tracepoint-update.c script to handle more than one files

  Reset the section variables when processing the tracepoint file.
  Currently this has no effect because the build only handles one file at
  a time. Since the code allows multiple files, make sure it works for
  that too.

- Add better parsing errors for trace filters

  When bad input goes into the filter file the error_log file is updated
  with a specific message and a pointer to where the error occurred in the
  input. Several error paths do not update the error logic and returns
  just a generic error message without updating the pointer.

- Fix quoted operand when parsing the function filter

  Perf can add filters to its function event and the parsing of the ip
  field can take a quoted string. If there's no ending quote, the logic
  skips the check. This still errors out but with an incorrect error
  message.

- Fix other parsing issues in the filter predicate parser

- Export live module tracepoint strings in the printk_formats file

  The printk_formats file is a tracing files that associates string
  addresses to their strings. This allows tools with admin privileges to
  be able to read some strings where their addresses are saved in the
  trace event data. (Note this file is not part of the eventfs read only
  file system as it exposes KASLR data.) Currently module strings are not
  added to this file leaving references to them without ASCII output for
  the tooling.

  Allow modules to have their static strings added to the file. These
  strings are also removed from the file when the module is unloaded.

- Rename __dynamic_array() to __dynamic_field() for ftrace events

  Ftrace events are events not created by the tracepoint infrastructure.
  They are hard coded and created with similar macros that TRACE_EVENT()
  uses. The __dynamic_array() macro currently creates a ftrace field that
  is of a dynamic size which lives at the end of the event and the size of
  the field is the remaining event size. Change this to __dynamic_field()
  as this type of field does not exist with trace events and this will
  allow the ftrace event to have a __dynamic_array() that acts exactly the
  same as the __dynamic_array() macro for trace events that creates a
  dynamic sized field with meta data denoting the size and location of the
  field in the event body.

- Ignore getting user space stack traces from kernel threads

- Add new __print_sym() to eventually replace __print_symbolic()

  The __print_symbolic() macro in trace events associates a binary number
  in the event with a string. This is the way to map enums saved in hte
  binary event buffer to the human readable names in the event formats to
  allow user space tooling to translate the numbers to their meanings.

  The way the __print_symbolic() macro works causes enum names to be
  exported directly to user space which isn't helpful because it shows the
  enum name (not value) mapping to the string. The TRACE_DEFINE_ENUM()
  macro is used to register an enum to the tracing subsystem to have it
  convert those enum names to their values on boot up.

  A couple of issues with this is, 1) it has to be done at boot up and
  takes up lots of CPU cycles to complete it, and 2) it doesn't handle
  dynamically added enums which some subsystems need.

  The new __print_sym() handles both. It adds a list that is used for
  outputting the format so that the format shown always has the value and
  not the name of the enum. It also allows hooks to allow for dynamic
  lists of values that need to be processed.

- Update the networking tracepoints to the new __print_sym() logic

- Add __always_inline to a few tracing helper functions

  There's on effort on the way to detach "notrace" from "inline" where
  functions that should not be traced by function tracing should either be
  annotated with "notrace" or "__always_inline". Update the few tracing
  helpers with "__always_inline" that are used by the function tracing
  infrastructure.

- Batch evaluation maps by trace system

  On boot up the trace_event_update_all() processes the enum mappings in
  the printk format strings. Instead of parsing the string of each event
  by each mapping, have it parse the string and when it finds a candidate
  that could be an enum, search all the enums for that trace system.

  This takes off about a second in processing the strings.

- Other clean ups and small fixes


Please pull the latest trace-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-v7.5

Tag SHA1: be5d5a80da9d98539eeb9e65bf574e8ddac0a098
Head SHA1: 8adacc632295826572c52e8780d967ad38d6d93f


Arnd Bergmann (1):
      kasan: Include linux/instruction_pointer.h for _RET_IP_

Cao Ruichuang (1):
      tracing: Export live module tracepoint strings in printk_formats

David Carlier (1):
      tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()

Dominik Maier (1):
      tracing: Bound synthetic event dynamic string and stack stores to reserved size

Florian Fainelli (1):
      tracing: Batch evaluation maps by trace system

Jaewon Jung (1):
      tracing: Use test_bit() in event_enable_count_probe()

Johannes Berg (3):
      tracing: Add __print_sym() to replace __print_symbolic()
      net: dropreason: use new __print_sym() in tracing
      net: drop_monitor: use drop_reason_lookup()

Karl Mehltretter (1):
      tracing: Don't use TRACE_BRANCH_BIT as a mask

Kyuwon Cho (1):
      tracing: Avoid overflow when parsing histogram map size

Leizhen Zhang (2):
      tracing/scripts: Check the section end before reading a string in tracing-update
      tracing/scripts: Do not reuse section pointers from a previous file in tracing-update

Liu Zhenlong (1):
      tracing/filter: Avoid redundant strlen() in pointer string filters

Masami Hiramatsu (1):
      selftests/ftrace: Support multiple error positions in ftrace_errlog_check()

Masami Hiramatsu (Google) (14):
      tracing: Override the same name trace_instance= by latter one
      selftests/ftrace: Add test case for overriding trace_instance parameter
      tracing/filters: Report parse error on all -EINVAL paths in filter parsing
      tracing/filters: Fix quoted operand parsing in function event filter
      tracing/filters: Reject empty unquoted operand in function event filter
      tracing/filters: Reject unsupported field sizes in parse_pred()
      tracing/filters: Check for trailing characters after newline in filter string
      tracing/filters: Reject stray quotes and parentheses in unquoted function event operand
      tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
      tracing: Publish trace_buffered_event with release barrier
      tracing: Roll back soft-mode refs on register failure
      tracing/trigger: Roll back trigger-mode refs on register failure
      tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enable() failure
      tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()

Mingbing Zhai (1):
      tracing: Drop duplicated NO_CMDLINE_MAP check in saved_cmdlines_next()

Song Liu (1):
      tracing: Make the tracing_gen_ctx helpers __always_inline

Steven Rostedt (8):
      tracing: Do not clean up hiter in mmiotrace read function
      lockdep: Add #include <linux/instruction_pointer.h> to lockdep.h
      tracing: Move non-trace_printk prototypes into trace_controls.h
      tracing: Remove trace_printk.h from kernel.h
      tracing: Rename __dynamic_array() to __dynamic_field() for ftrace events
      tracing: Do not bother getting user space stacktraces for kernel threads
      tracing: Fix comment and code about the filter prog_entry protection
      tracing: Disable named histogram triggers

Zhouyi Zhou (1):
      tracing: Prevent Tasks RCU stalls during trace event updates

----
 Documentation/admin-guide/kernel-parameters.txt    |   7 +
 Documentation/trace/boottime-trace.rst             |   3 -
 Documentation/trace/debugging.rst                  |  15 ++
 Documentation/trace/histogram.rst                  | 273 +--------------------
 arch/powerpc/kvm/book3s_xics.c                     |   1 +
 arch/powerpc/xmon/xmon.c                           |   1 +
 arch/s390/kernel/ipl.c                             |   1 +
 arch/s390/kernel/machine_kexec.c                   |   1 +
 drivers/gpu/drm/i915/gt/intel_gtt.h                |   1 +
 drivers/gpu/drm/i915/i915_gem.h                    |   2 +
 drivers/hwtracing/stm/dummy_stm.c                  |   1 +
 drivers/infiniband/hw/hfi1/trace_dbg.h             |   1 +
 drivers/tty/sysrq.c                                |   1 +
 drivers/usb/early/xhci-dbc.c                       |   1 +
 fs/ext4/inline.c                                   |   1 +
 include/asm-generic/vmlinux.lds.h                  |   4 +
 include/linux/ftrace.h                             |   2 +
 include/linux/kasan.h                              |   1 +
 include/linux/kernel.h                             |   1 -
 include/linux/lockdep.h                            |   1 +
 include/linux/module.h                             |   4 +
 include/linux/sunrpc/debug.h                       |   1 +
 include/linux/trace_controls.h                     |  54 ++++
 include/linux/trace_events.h                       |  13 +-
 include/linux/trace_printk.h                       |  56 +----
 include/linux/tracepoint.h                         |  29 ++-
 include/net/dropreason.h                           |   8 +-
 include/trace/events/skb.h                         |  13 +-
 include/trace/stages/init.h                        |  55 +++++
 include/trace/stages/stage2_data_offsets.h         |   6 +
 include/trace/stages/stage3_trace_output.h         |   9 +
 include/trace/stages/stage7_class_define.h         |   3 +
 include/trace/trace_events.h                       |   2 +
 kernel/debug/debug_core.c                          |   1 +
 kernel/module/main.c                               |   7 +
 kernel/panic.c                                     |   1 +
 kernel/rcu/rcu.h                                   |   1 +
 kernel/rcu/rcutorture.c                            |   1 +
 kernel/trace/ring_buffer_benchmark.c               |   1 +
 kernel/trace/trace.c                               | 180 ++++++++++----
 kernel/trace/trace.h                               |   5 +-
 kernel/trace/trace_benchmark.c                     |   1 +
 kernel/trace/trace_boot.c                          |   5 -
 kernel/trace/trace_branch.c                        |   6 +-
 kernel/trace/trace_entries.h                       |  12 +-
 kernel/trace/trace_eprobe.c                        |  33 ++-
 kernel/trace/trace_events.c                        | 223 ++++++++++++-----
 kernel/trace/trace_events_filter.c                 | 122 +++++++--
 kernel/trace/trace_events_hist.c                   |  44 ++--
 kernel/trace/trace_events_synth.c                  | 145 +++++++----
 kernel/trace/trace_events_trigger.c                |   4 +
 kernel/trace/trace_export.c                        |  12 +-
 kernel/trace/trace_kdb.c                           |   2 +-
 kernel/trace/trace_mmiotrace.c                     |  14 +-
 kernel/trace/trace_output.c                        |  45 ++++
 kernel/trace/trace_printk.c                        | 111 ++++++++-
 kernel/trace/trace_sched_switch.c                  |   2 +-
 kernel/trace/trace_synth.h                         |   1 +
 lib/sys_info.c                                     |   1 +
 net/core/drop_monitor.c                            |  20 +-
 net/core/skbuff.c                                  |  47 +++-
 samples/fprobe/fprobe_example.c                    |   1 +
 samples/ftrace/ftrace-direct-too.c                 |   1 -
 samples/trace_events/trace-events-sample.c         |  33 +++
 samples/trace_events/trace-events-sample.h         |  64 ++++-
 samples/trace_printk/trace-printk.c                |   1 +
 scripts/tracepoint-update.c                        |   6 +-
 tools/bootconfig/scripts/bconf2ftrace.sh           |   3 -
 .../cmdline-07-trace-instance-override.bconf       |   4 +
 .../cmdline-07-trace-instance-override.cmdline     |   1 +
 .../selftests/ftrace/boottime/run_boottime_test.sh |   2 +
 .../tests/cmdline-07-trace-instance-override.sh    | 148 +++++++++++
 .../ftrace/test.d/event/tracepoint_string.tc       |  47 ++++
 tools/testing/selftests/ftrace/test.d/functions    |  22 +-
 .../ftrace/test.d/trigger/trigger-multihist.tc     |  17 --
 .../selftests/net/openvswitch/openvswitch.sh       |  17 +-
 76 files changed, 1341 insertions(+), 645 deletions(-)
 create mode 100644 include/linux/trace_controls.h
 create mode 100644 tools/testing/selftests/ftrace/boottime/bootconfigs/cmdline-07-trace-instance-override.bconf
 create mode 100644 tools/testing/selftests/ftrace/boottime/cmdlines/cmdline-07-trace-instance-override.cmdline
 create mode 100755 tools/testing/selftests/ftrace/boottime/tests/cmdline-07-trace-instance-override.sh
 create mode 100644 tools/testing/selftests/ftrace/test.d/event/tracepoint_string.tc
---------------------------
