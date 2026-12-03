Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324422;
	b=2u60P0gKcVqKSAfvLs3cummOWvgBGbuMNuE+4xe8AJpqAYNZX+27SDx4mMXcsVjYkUKh
	 KUMArwYGJEz/9mpRLrWNrz5YcNOuSGaT+ZijsRw8CuK3X9adwXh+H8n+kOOgEUaOe5VNr
	 HhrjSjyIPAVe/G65E4LkPpFOezGGld6wfMmIxXkOsJRpqF9x3fEsga0ojDaznhhBl9tRw
	 jiBuA2lHuD0lFJfd7r6pN48YZan/IwguQS8veQhYb52v3FwQueAhD+kOaODDL5NZqa4Ou
	 K26GQsEQEwiZAJF8EQa7w4Il4/juic4z3dlbAn6LXwVURzgqxZ7/8Npds2/g0tqxTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
	b=IcgbG1DZ25d/NspB05mdwDHgoGn3083EgkRB/DrJEuY7IiDH1HW9A17fttkkR933TkHp
	 GsBmVCJcEgw48Iq1E5qOngn/9uwaZMlrQjx9Pbv4NcQAotlCc5LBSA3eC4wxipjxSvQ47
	 ml9+2jHr6FJ+jOXkTLhbs/fXzCrqK00MY0r0yk4mJrqKhO8n7SVPeANIDVDH+G8ewxCS5
	 JYnbM+cR5CTAEZmGtE+l2JFnJgf8j/45u5cL1IwMqmiTxmDJ/3rKYlajjxjEIzw/F76tJ
	 eb5pK/KbI5QE9ipvHKqNidJ/ci0CeoQJlodyxIOs/r57S3iXb+PlAithsk8iHP3qPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BDlgqKk+;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B9A606A683
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B9A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BDlgqKk+
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso483655e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324416; x=1796929216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
        b=BDlgqKk+57rryNY/5WSnzk3eaDUVKewiA5TVmkEVQr2XgSIDc5KQhpRagkfr3Ll9js
         tkALu/udu3ffbSbmHzhWFDWBgqJDtczrFT1Gf4zMl6cZN4gLfXxzTQgPbN8UMNKHMDZQ
         kGFCc3UWU8ckF1/SAAm5o85LLrRwdtI9bFTAFto+uyT/frBeUYkImz/uUOUwepV0+7pK
         W5eEv+ypGba4R8/2kYHhZe5nGOAp0dfMXdMi6Q7YSsLY41iPn6MgVfMdn4WCSjBxBVji
         XC2ax1Q2TpJvXVe2jNdmrY2Hy+HHdv6qHuLr8D7lLRySl021v+ZJbCt1yj6vyQY7l3Al
         fhig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324416; x=1796929216;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
        b=WPX2SNFPLNGlGMhP49mikAruWDvuXpW6bATYRv8dTXLBtiZvz9AE2l5k+bRMxJWhvL
         eUS5cCQM0fdXi7uZskjCOJThEMzD2wOy3CKgQUcjip6APb9xAzEOwVbVMN6PiM5lBDbK
         0q2TOJNKMvbb4UPUS1nE8EEgOVoy4KnHVGotDUYU3dJTQAmRHqR4SvR4q3UOdNbShLef
         daw/les9rrWHoTNxY5wnkWfacsxjoeXw8ar8iMGyemGvGCLk1QGQ+o10ZOmVNeSaAf6h
         m0vg7V1GaIZcQw0hCaVX8KEdC2YMeeXUSLE80JIW8u1wP2HolTpDReafMd+C1sTVbOjF
         Zuhg==
X-Forwarded-Encrypted: i=1; AL+hErEQuzpewBs530XGhp4iS4zXlo6Dak4H8iCbz2MKAF7hzFICjiezG1qo71Te+uiSoo/1ITjipIZOlQaC7gc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M+sel2TVMjYJo3RuiRfogv4BDDOPH6Z1pfT94J3Q4nZlVfwri
	jEY3Cywa/9AUxkzxgpCaFNCDQSZoN2LYbQBKgn+OZkA/zSYV5BI8AUhaX5L3mrHp1/3WHGFIsPi
	atG72pN91j+Fp/Wdug2pNXQ==
X-Received: from wmbje17.prod.google.com ([2002:a05:600c:1f91:b0:4a5:9877:cd58])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a309:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bbdd65a68cmr69049765e9.4.1796324414517;
 Thu, 03 Dec 2026 11:00:14 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:48 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-1-vdonnefort@google.com>
Subject: [PATCH v10 00/19] tracing/remotes: Add printk, dump_on_panic and boot parameters
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

This series extends the recently introduced trace remotes
infrastructure, bringing useful features for developers:

  * dump_on_panic: Dump the trace remote buffer on system panic.
  * dmesg: Redirect remote events to dmesg.
  * trace_remote=: Configure a trace_remote from the commandline.
  * poll_ms: Modify the polling period.

It also brings a couple of optimisations:

  * In-header compressed length support for small events.
  * Single work thread for remote polling.

And some misc improvements:

  * Use kstrtobool where possible
  * Free resources on remote registration failure

Changelog:

v10:

  * Drop the already applied fixes for ring-buffer.
  * Add READ_ONCE()/WRITE_ONCE() for remote->trace_buffer. (Sashiko)
  * Replace smp_store_release() with WRITE_ONCE() when clearing
    remote->dmesg in trace_remote_iter_free().

v9 (https://lore.kernel.org/all/20261124152845.2233401-1-vdonnefort@google.com/):

  * Check IS_ERR_OR_NULL() for eventfs_create_events_dir() in trace_remote_init_eventfs(). (Sashiko)
  * Avoid reading back rb_event->type_len in simple_ring_buffer_reserve(). (Sashiko)
  * Pin write_event loop to a single CPU and handle CONFIG_PRINTK_CALLER in dmesg.tc. (Sashiko)
  * Replace __free(kfree) with explicit kfree() in trace_remote_apply_cmdline(). (Sashiko)
  * Rebase on 7.4-rc4

v8 (https://lore.kernel.org/all/20261106180657.2460376-1-vdonnefort@google.com/):

  * Use trylock in rb_reader_lock() when panic_on_this_cpu(). (Sashiko)
  * Drop ring_buffer_read_remote_meta_page() and use ring_buffer_capacity() in trace_remote_has_cpu().
  * Avoid mixing __free(kfree) with goto in trace_remote_iter(). (Sashiko)
  * Cancel and reschedule poll_work on poll_ms update. (Sashiko)
  * Validate buf_size and use WRITE_ONCE() for poll_ms in cmdline parsing. (Sashiko)
  * Rebase on 7.4-rc1

v7 (https://lore.kernel.org/all/20260924145754.1285146-1-vdonnefort@google.com/):

  * Check for printk timestamps in dmesg selftest. (Sashiko)
  * Touch NMI watchdog in the panic dump loop. (Sashiko)
  * Add READ_ONCE()/WRITE_ONCE() for panic_on. (Sashiko)
  * Defer dmesg and tracing enabling after all cmdline options are parsed. (Sashiko)
  * Guard sysrq panic trigger in dump_on_panic.tc with TRIGGER_PANIC env variable. (Sashiko)
  * Rebase on 7.3-rc4

v6 (https://lore.kernel.org/all/20260817135517.3919534-1-vdonnefort@google.com/):

  * Replace WARN_ON with pr_warn for buf_size in cmdline parsing. (Sashiko)
  * Add READ_ONCE()/WRITE_ONCE() for poll_ms (Sashiko)
  * Add support for HAVE_64BIT_ALIGNED_ACCESS arch is set in simple_ring_buffer. (Sashiko)
  * Add selftest tracefs file requirements, TMPDIR leak, and awk regex. (Sashiko)
  * Rebase on 7.2

v5 (https://lore.kernel.org/all/20260812161340.2417322-1-vdonnefort@google.com/):

  * Use seq_buf_str() for safe, properly terminated trace_seq extraction. (Steven)
  * Remove destructive dmesg -c from selftests and rely on timestamp matching instead. (Steven)
  * Allow several trace_remote=XXX cmdline options.
  * Rebase on 7.2-rc7

v4 (https://lore.kernel.org/all/20260804140333.797210-1-vdonnefort@google.com/):

  * Rebase on 7.2-rc6
  * Use trace_append_boot_param() to parse cmdline options.
  * Fix trace_remote_iterator cleanup order for non-consuming iterators
    (Sashiko).

v3 (https://lore.kernel.org/all/20260721103603.342266-1-vdonnefort@google.com/):

  * Make sure dmesg and panic handlers are using null-terminated
    trace_seq.
  * Make struct trace_remote more compact
  * Fix dump_on_panic test unloaded case (Sashiko)
  * Rebase on 7.2-rc4

v2 (https://lore.kernel.org/all/20260605163825.1762953-1-vdonnefort@google.com/):

Sashiko had a few spot-on comments on the v1 which forced me to heavily
re-arrange the series, so I thought it'd be alright to send a v2
already including those changes.

  * dump_on_oops -> dump_on_panic
  * printk -> dmesg
  * Allow to configure poll_ms
  * Make the ring_buffer_iter functions panic-friendly
  * Gate tracefs .open on remote registration (Sashiko)
  * Use irqsave for reader lock (Sashiko)
  * Fix iter locking for TRI_DMESG (Sashiko)
  * Yield in the dmesg work (Sashiko)

v1 (https://lore.kernel.org/all/20260602171146.2238998-1-vdonnefort@google.com/)

Vincent Donnefort (19):
  tracing/remotes: Gate tracefs files opening on trace remote
    registration
  tracing/remotes: Release tracefs,eventfs on registration failure
  tracing/remotes: Use kstrtobool for boolean tracefs files
  tracing/remotes: Initialise pos in trace_start()
  tracing/remotes: Annotate remote shared fields with
    READ_ONCE/WRITE_ONCE
  tracing/remotes: Use a single per-remote polling work
  tracing/simple_ring_buffer: Add support for compressed length
  tracing/remotes: Add dmesg tracefs file
  tracing/remotes: selftests: Add a test for the dmesg tracefs file
  tracing/remotes: selftests: Prefix hypervisor folder
  ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
  ring-buffer: Add kerneldoc for ring_buffer_poll_remote
  tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
  tracing/remotes: Add dump_on_panic tracefs file
  tracing/remotes: selftests: Add a test for the dump_on_panic tracefs
    file
  tracing/remotes: Add poll_ms tracefs file
  tracing/remotes: Add trace_remote cmdline options
  Documentation: tracing/remotes: Add detailed tracefs layout
  Documentation/kernel-parameters: Add trace_remote

 .../admin-guide/kernel-parameters.txt         |  19 +
 Documentation/trace/remotes.rst               |  66 +-
 include/linux/ring_buffer.h                   |   5 +
 kernel/trace/ring_buffer.c                    |  39 +-
 kernel/trace/simple_ring_buffer.c             |  23 +-
 kernel/trace/trace_remote.c                   | 853 +++++++++++++++---
 .../buffer_size.tc                            |   0
 .../test.d/remotes/00hypervisor/dmesg.tc      |  11 +
 .../remotes/00hypervisor/dump_on_panic.tc     |  11 +
 .../{hypervisor => 00hypervisor}/hotplug.tc   |   0
 .../{hypervisor => 00hypervisor}/reset.tc     |   0
 .../{hypervisor => 00hypervisor}/trace.tc     |   0
 .../trace_pipe.tc                             |   0
 .../{hypervisor => 00hypervisor}/unloading.tc |   0
 .../selftests/ftrace/test.d/remotes/dmesg.tc  |  91 ++
 .../ftrace/test.d/remotes/dump_on_panic.tc    |  50 +
 .../selftests/ftrace/test.d/remotes/functions |   2 +
 17 files changed, 1024 insertions(+), 146 deletions(-)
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


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.915.g69d5ec7298-goog

