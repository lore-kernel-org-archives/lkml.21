Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739374;
	b=octTblR9WxVmKSDthCnHXJMe+pOBgg2xub0WQ5RzwAGz6zAJGpX0L4PigID+TSNq6B6p
	 s7p2f7pyMN45nMcRH47uY8FBESxNe+L85zqsbf3YFQBNYoOzgxVETC5aWmmgi9M7oe73b
	 YTWqckrvahFTboNaycnjkVzcougOZi0RxTJVBmCnXy6dFKVVhfkQzcwO3jVvFRGNAICFN
	 DGuQzLwZOG6r2W6vGddYIPugdT7RkEZVNmYBGS6Abx5KKRM5YkRwgIf3EHISf2MgYxRAr
	 NDmG/HepLU3FP3V/zcJqroJ/WrkZuOJ2t1QjV5Al70o0wf3GTXYkKPezhnjYfO8GM+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
	b=bxMPlhg8fmmzuD1KcOXpy0/XUQC8Cnl9Wj/skXnsFzI6e+8tVSJXNug1YcA+2DEhe/FY
	 kx9zqPAe4gfyeJoDGjvXVFtHZqD6KXm6KjkrFm1DpLVCz3MtYTUN11J/Cx7l6f+37957e
	 4eMSg2DKvMhB9VP6KEzL2+i6k1jvDsU4yFWBMSWm3yaLVjGRPGICQEU5hCNzLi868Vwkk
	 uRk6ckOneu6dOvWHz8BmsnlhjjPsczQI6bAmfE1eb2iH/sP6NMMoxWKJujndPuwNoVi+L
	 qIony5GmqtmXHE/yh14QLqZ9xOIrF2JemikYhbYTEdvQDCWdq7hDkSRr85TqfVhwxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lbak/9Zl";
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D356606A6A3
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D356606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lbak/9Zl
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so5081396e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739372; x=1797344172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
        b=Lbak/9Zlnv3uvywUhvJ0VovAay6IwWHgjDqfn2FVLnqH41JdiCJ9QuQ4++syThWWHp
         rAz9sURfWrxgi7Jz2YYDuYdMOPLJq8QH+xuEiMdCWl2cfB+Tt+3aPmDPfRzUfUB1NWDi
         Cm78GczNIghVH5yLNuV+p0a6Flpen1RbfcwA71oUdAT4QHVwuPu4XMF29GC7aCl28Z/A
         rkfFbEzCaxs7Wdj+lSY2AH3RArYI0vhf3MLLlgThlxM6Hww1OCuhZHuJ9Au6iCHY2R6j
         OJyjaPhXjL87hYt+FSjKIbkWJdakE5fbsvqrakCzqB6mM4PA2t6ZUPP/0VXbc5Lh/Ytu
         uiSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739372; x=1797344172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
        b=YhV9D0iP+9CA1AGQYPUHBLYtEkhhH9mU3reIMf7KnyP6N3XiLSRRAykGNzXccCmeza
         C9d1zv9vX+dr/Nxz231y0HQxja1EjTiyrvNO8lwfjclO3SEUD5Z2nB0hJO4kdHhL+Tth
         Ee+Wy4vpdclmndYRFS20vcg4R5t6MO3X8w1pfXyuOppGNon9APffge9CCbY2Y+F6s++A
         9qD4f2hAuWojah5akmD1BzTF11VNBLHocKzaEutgBatUYgdBMJsKFimafxD2If9zATeh
         H/k3YpmzzIVe7qZyoFCc6edITcPsIfylE0jUNxUBzYlh0eS0lGqwKa1IMETACj2Kzvy2
         ZbaA==
X-Forwarded-Encrypted: i=1; AL+hErG9gkxZwzp6d2PhEi43DlQ5bmbBw4hIgEuGc9bMzelcto0UbEYUiUdX4xi8JVIRp7fu6sEuNdQ5G8OHCvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBRwa4EhS1Bg2f35/Jes8yymTub72SCJsNUej0h2Oqhn/gM3ba
	FNKjDCM8m4OGPvHyQ1MaPrddJXClG/J0V8SEG6s9a8tsLpvqndoYzLVd
X-Gm-Gg: AZFdTZfNLvunY0jQGLowwWpSoq1AZsogagelD4hCsrnNIDe/nXJOK1+cYOMhBhJJXLO
	CJvV7q44ea1O2RSFgMb7ng8ylcSO/zgual8a45X7frljahPoN+BbIG5yuoWpFt17LwfTqiEGPqE
	0n4u4+ra3csKwpz3W3lfA5PZ6IEotol5rQeR7h43hyRKprt4GUSYa6pk7i66wTO7ici3xksF7R0
	dEXs7jyYA4wIUFu2BZECo0IuC577aTQumfaTFGjf7DoBiEnPIbN+8x5BQCKZDMGzfVVLJsvNgN+
	0Z8Ug7o/ecI7H4z5beZYtD0q2Ikvbpm9PEuRD4FqnfJ9BXYX1kyy+n+7MFDpO6amwby8bCHsIDM
	zCqj+vrpP6uf5Ce8VzPoFK2XCpv8krjv71OgaLlSZorW37QC9dUkn4jTtDlg2uvXx4M7JAgAuGo
	Focu0qBqKzY39mVCmz/UIyhksoIztt/FSC1+j3zumGqfH9cI5eqyOfWFJWZvKm1DcwRYEjvpPoT
	MEAvoXcK5guwMfzXQNv+m88V+mrRB9S2apfFmXgUowZCqwER3gQKmamm6oQGyySeE+5IoTHLU5P
	JUoWHO9+rlmNyryE8K/EEomSQL9iuVI/nGfzoY4=
X-Received: by 2002:ac2:4c51:0:b0:5c3:a01a:edd with SMTP id 2adb3069b0e04-5c3a01a10d9mr1499667e87.47.1796739372147;
        Tue, 08 Dec 2026 06:16:12 -0800 (PST)
Received: from Ubuntu-resolute-latest-amd64-base.zst ([2a01:4f9:2a:8b1::2])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3913ab16asm2606850e87.28.2026.12.08.06.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:16:11 -0800 (PST)
From: Sil What <silwhat96@gmail.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	rcu@vger.kernel.org,
	paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	josh@joshtriplett.org,
	boqun@kernel.org,
	urezki@gmail.com,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org
Subject: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks QS, stalling RCU Tasks grace periods
Date: Tue,  8 Dec 2026 15:15:59 +0100
Message-ID: <20261208141559.4153-1-silwhat96@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

A busy SQPOLL thread pinned to an otherwise idle CPU never voluntarily
context-switches, so it is permanently an RCU Tasks holdout. RCU Tasks
grace periods never complete while it runs, which blocks anything that
waits on them system-wide (BPF trampoline attach via
register_ftrace_direct(), ftrace dynamic ops, livepatch). Stopping the
io_uring process lets the grace period complete within seconds.

We hit this in production: an io_uring-based database (Monad's TrieDB)
uses SQPOLL under constant load, and our eBPF-based security agent hangs.

Reproduced on:
  - 7.4.0-rc6 (kernel.ubuntu.com mainline build), preempt=full(lazy)
  - Ubuntu 7.0.0-43-generic, preempt=full(lazy)
  - Ubuntu 6.8.0-151-generic, preempt=voluntary
  AMD Ryzen 9 7950X3D, 32 CPUs, HZ=1000, two hosts. No isolcpus,
  nohz_full or rcu_nocbs on the command line. SQPOLL pinned to CPU 31,
  fio on CPU 0. fio 3.36/3.41, bpftrace 0.20.2/0.25.0.

Reproducer (identical run without --sqthread_poll shows no stall on
all three kernels):

  fio --name=sqp --ioengine=io_uring --filename=/dev/shm/test.dat --size=256M \
      --rw=randread --bs=4k --iodepth=32 --registerfiles=1 \
      --sqthread_poll=1 --sqthread_poll_cpu=31 --cpus_allowed=0 \
      --time_based --runtime=600 &
  bpftrace -e 'fentry:vmlinux:vfs_read { @c = count(); } interval:s:3 { exit(); }'

The SQPOLL thread runs at 100% on CPU 31 and its voluntary_ctxt_switches
stayed at 0 over a 30 s sample on all three kernels. It is involuntarily
preempted (nonvoluntary_ctxt_switches 16 -> 38 over the same 30 s on
7.4-rc6), but that does not end the grace period.

On 6.8, bpftrace blocks in D state for as long as fio runs (~70 s here)
and completes 4 s after fio is stopped:

  [<0>] __wait_rcu_gp+0x17e/0x190
  [<0>] synchronize_rcu_tasks_generic+0x64/0xe0
  [<0>] synchronize_rcu_tasks+0x15/0x20
  [<0>] register_ftrace_direct+0x36c/0x410
  [<0>] bpf_trampoline_update+0x43a/0x620
  [<0>] __bpf_trampoline_link_prog+0x10d/0x330
  [<0>] bpf_trampoline_link_prog+0x33/0x60
  [<0>] bpf_tracing_prog_attach+0x3c5/0x5f0
  [<0>] bpf_raw_tp_link_attach+0x206/0x2d0
  [<0>] __sys_bpf+0x8a6/0xa10

On 7.0 and 7.4-rc6 bpftrace itself exits, but the grace period it
starts never completes. On 7.4-rc6:

  rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
  rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 40207 jiffies old.
  INFO: rcu_tasks detected stalls on tasks:
  000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
  task:iou-sqp-2487    state:R  running task     stack:0     pid:2488  tgid:2487  ppid:2452   task_flags:0x404050 flags:0x00080000
  Call Trace:
   <TASK>
   ? clockevents_program_event+0xfb/0x1d0
   ? tick_program_event+0x3e/0xa0
   ? __hrtimer_rearm_deferred+0x97/0x180
   ? irqentry_exit+0xc4/0x830
   ? sysvec_apic_timer_interrupt+0x54/0xd0
   ? asm_sysvec_apic_timer_interrupt+0x1b/0x20
   ? tctx_task_work_run+0x118/0x270
   ? io_sq_tw+0x3b/0x80
   ? io_sq_thread+0x2d5/0x800
   ? __pfx_autoremove_wake_function+0x10/0x10
   ? __pfx_io_sq_thread+0x10/0x10
   ? ret_from_fork+0x197/0x2a0
   ? ret_from_fork_asm+0x1a/0x30
   </TASK>

(srso_alias_return_thunk frames trimmed.) The 6.8 and 7.0 splats show
the same holdout with nvcsw: 0/0.

The thread keeps taking timer interrupts and being preempted, yet nvcsw
stays 0/0 under both voluntary and lazy preemption, so only a voluntary
switch or an explicit QS report would end the grace period. As far as
I can tell, the io_sq_thread() loop relies on cond_resched(), which
doesn't schedule when nothing else is runnable on the SQPOLL CPU. This
looks like the same bug class fixed for threaded NAPI busypoll in commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll"), which
reports the QS explicitly from the poll loop. Something similar in
io_sq_thread() seems like the natural fix, but I haven't tested a patch.

Full results for all three kernels (environment, kernel config,
preemption mode, context-switch samples, stall splats, fio output and a
clean no-SQPOLL control run) and the reproducer script are available on
request.

Thanks,
Sil What
