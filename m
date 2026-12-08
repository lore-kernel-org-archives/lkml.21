Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747519;
	b=Eu4I6tXx+tMuKsM0OgzipL2fgxyk8l/6AOEGUNoFrJTJWFltYCDMR6pGtcwd0iNBr+lq
	 dq1TWak8/S0aJRtpIixRiPovz41RjF759isk06zgNLyVQnvL1PuhNMw5l8mMzmuXT2+6I
	 G2fIYJk7QdO0yYMwzzkS39qPbXUUMj3VZsP52COMcJVHiy2SgUdM6Rh8gT1LZtt91bQT+
	 oVgjMf5dcvwEs5OjZ4umRMe3+4RBAecdTQn8y0qLVt23bfLMl1ajBdXQjoCX7ywre2d2N
	 pk7q+HM81Pn6opup/kJVaVekD/nwhHzX0x/v3edts1TdPB74UvaVFd7+YvZuyv9ofXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
	b=dIeJwDux5dMPXC30tiKzjjIPTgdtzufvOp0cAAvynjERufbMZIeKAv801iw0RLL4TgMR
	 KPXtQr6+7KZW+LA13YaErfN5DSOKzfHpkwEQDn+MHI6xi6n+ayKgaQtzfD4OdJGVrx52B
	 tcS/nuwLI4lahiZT+6zxRCtmy9gdbmnsKBJ26MBuW+olvczt1UX5XKZQvJz4XFyDj3BKr
	 jxdWoyzy3E1eSnsXrgOi3fngUznMAN7XO1kIU106YmqXR9mbPTEtAYWtbdTVYNkiEG6RN
	 PY8mEElVy7Ev7Bd4AlxTyKypuJKzwFG6gn/KwfPXKYEwJx+7/C2KRtKtpz4T4YTTFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="XGl2k/KZ";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7801606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7801606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XGl2k/KZ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so5667972c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796747518; x=1797352318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
        b=XGl2k/KZXh7XbfksmeSJNiMbwQk8fguqFtXrJ2ATC/fwPjz8d4ZgXICJCjEzvA2b4V
         il+4WwR9Q2vK4tXSjb453Nd550aF0M7LeRhEIo5OyiuwtmInn3pgVqjIBw061b1Np5hL
         /wOGp1Hm06ow2QlanY8coA9lzfJK2/i0w0dv1r0HfwBai7Ie4DhjRNi+kbH7Ze60WfFE
         HaS4xoxMU1/GO5YoLPZlO7rdHE40VTumKiRhZmHuanAh5J+c3+YOzRNV0qncvSHM/wjo
         FWjzkLyF7UyrPIm0QH8F9bIDlxbRpOUOPT5A/Wn/pCFJqBMaXROAyVojNHuXhG1Yr9Ow
         CZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747518; x=1797352318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
        b=vhTFQaSXJPq8DmhIJ7qT30H9f9ABlrRtNnlZxBQlmXvfQHXoc8kL/pq5eGZm4s2+cX
         8899ZV9faI1olGGKT6boqq7eS5NZAweWb60QojOeL3Lv1yKGzxdfcWO+DZnWchpKeSXC
         vOZWfIxOfldg4/0LA52a2uMsLdDc+WcjOA4cPmaZZt0noTnsqKsgE8z3sT89L7Ds3xkt
         dGBMHc0IqDs/cS6dQ0h2OAh8oM74SWRNW3G+fjlVyGvHfl++FsO+i4dvC20AzJVo2wFg
         ojsuWyU20JRK7rJr3g/ViYi4H93PSZ48/Yld6eocOiQF4a7RB4zRxsu5v8g+S256nMZk
         g76Q==
X-Forwarded-Encrypted: i=1; AL+hErFds4dG+Gbl4Rgchje19p2sv0DbgjEUCw9Ma6Gf7Dm8DGZTQgb5kYhywluX+TsDWtI06mhtGUwCtGbkSl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5P7wtTDc9ap2OIS0c7P4HwRKPso0r/Ihy9h5y2Ycrbmk3T6MZ
	Hk8nipmulHkBd7YzupYWDhNS2slo7lPED9P+C7susnDX2gPyxu9TPvij1xkMtenVPPQ=
X-Gm-Gg: AZFdTZf+4qxX1/+5BwvnKGqYmqG/PZGsVFT11kPWMTfVXB+RJ1J/OstWTYANh9UW661
	yZrBWEy2ZmhNiBHKbHQaRhWdFp6hezXqd6R1J4mQ7y+anMCc9mI+MSE87zQsIP6G+wFmfcC7Xg7
	PeZ2SWIDRaSQrubcH3v7WJ07lXKp4T3dpVUTz7RhksFtyynHuGbhpQ3kBfLo/oGdvUDs7MaFLTV
	aCSP/HysA0h2RiANqXZEsnmGAFfo+L2go5j5sLqclizaDWQjlLRvYJKZueKGNi2e3kyv4pB79LL
	fyL3O82d93hhEIOffjl1lN+BzJYdtS4m88t+ymWxLDWp50NGA/gQLjYftAPhQW9u2oJnveQYRK8
	iPpXowiqCIWkk9eKPm/c6nBQNrNyLv+/WThIVEQLAauDWU3Cp1ew6yzPFcftlooR4l1Z49NJHTU
	5xNmvR/aCCZUgUhN+x8ZAHMEh37OHWrJrdXP8io03Tw8pfB9W8/UYTk06+zklLOJNmQkkQ9yXnm
	KDi5QSgx9kYsyxbTWCZHJn+ifppcfsSf+ZJR2JiOOOWqnxipyyK25RePd+hSxpAMNU8ejrbiHeF
	eWVOKDjlTh0xjMYLWUvZzEJcZx5chnEwmsz9GvKf/4mwoV2RJcnb4GjvMVnDpEgCPUU/HQXAc0J
	8BOX9/fwXXgXdrmogQhMRlecz1WSv+MtSdJbkg4ttKFA9v4o=
X-Received: by 2002:a05:7300:8817:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389bc39c578mr58452eec.35.1796747517634;
        Tue, 08 Dec 2026 08:31:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm58702869eec.3.2026.12.08.08.31.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:31:57 -0800 (PST)
Message-ID: <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
Date: Tue, 8 Dec 2026 09:31:56 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Sil What <silwhat96@gmail.com>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <20261208141559.4153-1-silwhat96@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208141559.4153-1-silwhat96@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:15 AM, Sil What wrote:
> Hi,
> 
> A busy SQPOLL thread pinned to an otherwise idle CPU never voluntarily
> context-switches, so it is permanently an RCU Tasks holdout. RCU Tasks
> grace periods never complete while it runs, which blocks anything that
> waits on them system-wide (BPF trampoline attach via
> register_ftrace_direct(), ftrace dynamic ops, livepatch). Stopping the
> io_uring process lets the grace period complete within seconds.
> 
> We hit this in production: an io_uring-based database (Monad's TrieDB)
> uses SQPOLL under constant load, and our eBPF-based security agent hangs.
> 
> Reproduced on:
>   - 7.4.0-rc6 (kernel.ubuntu.com mainline build), preempt=full(lazy)
>   - Ubuntu 7.0.0-43-generic, preempt=full(lazy)
>   - Ubuntu 6.8.0-151-generic, preempt=voluntary
>   AMD Ryzen 9 7950X3D, 32 CPUs, HZ=1000, two hosts. No isolcpus,
>   nohz_full or rcu_nocbs on the command line. SQPOLL pinned to CPU 31,
>   fio on CPU 0. fio 3.36/3.41, bpftrace 0.20.2/0.25.0.
> 
> Reproducer (identical run without --sqthread_poll shows no stall on
> all three kernels):
> 
>   fio --name=sqp --ioengine=io_uring --filename=/dev/shm/test.dat --size=256M \
>       --rw=randread --bs=4k --iodepth=32 --registerfiles=1 \
>       --sqthread_poll=1 --sqthread_poll_cpu=31 --cpus_allowed=0 \
>       --time_based --runtime=600 &
>   bpftrace -e 'fentry:vmlinux:vfs_read { @c = count(); } interval:s:3 { exit(); }'
> 
> The SQPOLL thread runs at 100% on CPU 31 and its voluntary_ctxt_switches
> stayed at 0 over a 30 s sample on all three kernels. It is involuntarily
> preempted (nonvoluntary_ctxt_switches 16 -> 38 over the same 30 s on
> 7.4-rc6), but that does not end the grace period.
> 
> On 6.8, bpftrace blocks in D state for as long as fio runs (~70 s here)
> and completes 4 s after fio is stopped:
> 
>   [<0>] __wait_rcu_gp+0x17e/0x190
>   [<0>] synchronize_rcu_tasks_generic+0x64/0xe0
>   [<0>] synchronize_rcu_tasks+0x15/0x20
>   [<0>] register_ftrace_direct+0x36c/0x410
>   [<0>] bpf_trampoline_update+0x43a/0x620
>   [<0>] __bpf_trampoline_link_prog+0x10d/0x330
>   [<0>] bpf_trampoline_link_prog+0x33/0x60
>   [<0>] bpf_tracing_prog_attach+0x3c5/0x5f0
>   [<0>] bpf_raw_tp_link_attach+0x206/0x2d0
>   [<0>] __sys_bpf+0x8a6/0xa10
> 
> On 7.0 and 7.4-rc6 bpftrace itself exits, but the grace period it
> starts never completes. On 7.4-rc6:
> 
>   rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
>   rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 40207 jiffies old.
>   INFO: rcu_tasks detected stalls on tasks:
>   000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
>   task:iou-sqp-2487    state:R  running task     stack:0     pid:2488  tgid:2487  ppid:2452   task_flags:0x404050 flags:0x00080000
>   Call Trace:
>    <TASK>
>    ? clockevents_program_event+0xfb/0x1d0
>    ? tick_program_event+0x3e/0xa0
>    ? __hrtimer_rearm_deferred+0x97/0x180
>    ? irqentry_exit+0xc4/0x830
>    ? sysvec_apic_timer_interrupt+0x54/0xd0
>    ? asm_sysvec_apic_timer_interrupt+0x1b/0x20
>    ? tctx_task_work_run+0x118/0x270
>    ? io_sq_tw+0x3b/0x80
>    ? io_sq_thread+0x2d5/0x800
>    ? __pfx_autoremove_wake_function+0x10/0x10
>    ? __pfx_io_sq_thread+0x10/0x10
>    ? ret_from_fork+0x197/0x2a0
>    ? ret_from_fork_asm+0x1a/0x30
>    </TASK>
> 
> (srso_alias_return_thunk frames trimmed.) The 6.8 and 7.0 splats show
> the same holdout with nvcsw: 0/0.
> 
> The thread keeps taking timer interrupts and being preempted, yet nvcsw
> stays 0/0 under both voluntary and lazy preemption, so only a voluntary
> switch or an explicit QS report would end the grace period. As far as
> I can tell, the io_sq_thread() loop relies on cond_resched(), which
> doesn't schedule when nothing else is runnable on the SQPOLL CPU. This
> looks like the same bug class fixed for threaded NAPI busypoll in commit
> 1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll"), which
> reports the QS explicitly from the poll loop. Something similar in
> io_sq_thread() seems like the natural fix, but I haven't tested a patch.
> 
> Full results for all three kernels (environment, kernel config,
> preemption mode, context-switch samples, stall splats, fio output and a
> clean no-SQPOLL control run) and the reproducer script are available on
> request.

Can you try this:

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index b82d3a285337..7106cb6067aa 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -343,6 +343,14 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
+		/*
+		 * A busy thread never schedules voluntarily, and neither
+		 * being preempted nor cond_resched() is a quiescent state
+		 * for RCU Tasks. Report one here, or the thread holds up
+		 * RCU Tasks grace periods for as long as it stays busy.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;

-- 
Jens Axboe
