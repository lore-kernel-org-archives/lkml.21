Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902758;
	b=qP2qyUu6gZDovDwqkvnYrwC0C40A7v+7msTuRNOql7Etqr5BAndUp+4XI56Zt4kbmQlm
	 kS8+88bImUMxUgRj4+pS++COnveHt+jFwQO7+YLoKjdXWEnbtAO3TyQZVBfQEuSicUHtD
	 l+R0uNnf3vQbIae7JtG8FSPQr205aFaRf7x23nmw7yuE4/9b6d6wD6ZB+p630Fo0mi98M
	 4ScfG2gI0omy3vZmlP0fYfRGE6uBI538ervXjQX4H4wXA5uE6mYbCrkBGS7WxqXkgzlVX
	 KL1FBW5ECWEHscy3TXAN7s7v71gjcAhUHY5M4Nb9CLLzN/GQ5LxowP+Z4vIlFZ7bc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902758;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5T8dRAuzWpyUeZM4MqpS+Yp1jhwEBha2mm5UI4vZs50=;
	b=J4meJeZ22PbJvNsccv7mvhhMoBp5uMWcXYye/oBXQB9U3ETs07nZNfS6owyh8PwlD+IV
	 cz2YIloByhqNU6TDUBJ+K9I+RaduV1YZb2zslyWIbHllEHWhJaogJvh3sGQXpPBwvv8cW
	 My9FWmO5fAb6XI796Q8mCUFwzBZzaqCu2J/WMMifhjdAfJ5VUocGv5J1Tk67EPaWxyBUR
	 WQB5OG4nmiiikXII/vn/Nx2qfy9+F9HAPuk1JUCpNtc5lMnY2RLgLuUtbNGCzdTuAg5JG
	 gyK0HCtHwE/imn/xg2xrVfqNgpr5d/95wv78+Y5VYZmITLKIKqz39Q22Nr9DHfl8U5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9E3606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jtcqx3PBWz1rq9B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:25:01 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id A6ED640561
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:25:52 +0800 (CST)
Received: from [10.67.110.36] (unknown [10.67.110.36])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgCHcJee0SlrJqEUCA--.9281S2;
	Tue, 22 Dec 2026 09:25:51 +0800 (CST)
Message-ID: <0cd494a1-fc08-495b-815a-ef4d120cd0b3@huaweicloud.com>
Date: Tue, 22 Dec 2026 09:25:50 +0800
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
Subject: Re: [tip: perf/urgent] perf: Fix sigtrap vs fast-switch
To: "Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: x86@kernel.org,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261125161342.GP2669272@noisy.programming.kicks-ass.net>
 <179569708042.92412.17777095770950546772.tip-bot2@tip-bot2>
Content-Language: en-US
From: Tengda Wu <wutengda@huaweicloud.com>
In-Reply-To: <179569708042.92412.17777095770950546772.tip-bot2@tip-bot2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCHcJee0SlrJqEUCA--.9281S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JFy7GF18Kr48Zr1DAw48Crg_yoWfKr4kpr
	1rtrZ7Cay8ur1YqrsrK3W3Jr17JrykZanrGr97Kw18Za1aqw47XFyUJr4jgr1rtr4qya47
	Aa1qqr1xtr98JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgvb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIev
	Ja73UjIFyTuYvjxUzsqWUUUUU
X-CM-SenderInfo: pzxwv0hjgdqx5xdzvxpfor3voofrz/

Hi Peter,

On 2026/11/26 20:44, tip-bot2 for Peter Zijlstra wrote:
> The following commit has been merged into the perf/urgent branch of tip:
> 
> Commit-ID:     34dc983cc1628dea5054baa8687477cbb8683e28
> Gitweb:        https://git.kernel.org/tip/34dc983cc1628dea5054baa8687477cbb8683e28
> Author:        Peter Zijlstra <peterz@infradead.org>
> AuthorDate:    Thu, 19 Nov 2026 09:51:01 
> Committer:     Peter Zijlstra <peterz@infradead.org>
> CommitterDate: Thu, 26 Nov 2026 13:41:02 +01:00
> 
> perf: Fix sigtrap vs fast-switch
> 
> perf_sigtrap() contains:
> 
> 	WARN_ON_ONCE(event->ctx->task != current)
> 
> The warning assumes that an event's ctx->task always matches the task
> that ends up running the pending task_work. That assumption can be
> broken by the context fast-swap path.
> 
> The failure sequence is:
> 
>   1. A -> B switch, perf_event_context_sched_out() takes the fast path
>      and does WRITE_ONCE(ctx->task, next) / WRITE_ONCE(next_ctx->task, task).
>      An NMI then hits while the context is swapped, and
>      __perf_event_overflow() queues pending task_work on the *current*
>      task (A), even though the event now belongs to B's swapped-in
>      context view.
> 
>   2. B -> A switch. Because A now has pending task_work,
>      nr_no_switch_fast is non-zero, so the slow path is taken and
>      ctx->task is *not* swapped back.
> 
>   3. A returns to user mode, task_work runs perf_pending_task() ->
>      perf_sigtrap(), and event->ctx->task no longer equals current,
>      tripping the WARN_ON_ONCE().
> 
> Therefore; the task_work_add() should in fact use event->ctx->task, rather than
> current. They are always the same, except in this narrow window between
> perf_event_task_sched_out() and switch_to().
> 
> Fixes: c5d93d23a260 ("perf: Enqueue SIGTRAP always via task_work.")
> Reported-by: Tengda Wu <wutengda@huaweicloud.com>
> Tested-by: Tengda Wu <wutengda@huaweicloud.com>
> Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> Link: https://patch.msgid.link/20261125161342.GP2669272%40noisy.programming.kicks-ass.net
> ---
>  kernel/events/core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 10dc3d0..08f0e0f 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10970,7 +10970,7 @@ static int __perf_event_overflow(struct perf_event *event,
>  		 * claim the pending_work before task_work_add() recurses.
>  		 */
>  		if (cmpxchg_local(&event->pending_work, 0, 1) == 0) {
> -			if (!task_work_add(current, &event->pending_task, notify_mode)) {
> +			if (!task_work_add(event->ctx->task, &event->pending_task, notify_mode)) {
>  				event->pending_work = pending_id;
>  				local_inc(&event->ctx->nr_no_switch_fast);
>  				WARN_ON_ONCE(!atomic_long_inc_not_zero(&event->refcount));

We just came across a warning that appears to be caused by this patch.

Inside task_work_add() there is a WARN_ON_ONCE(task != current) check, and
the event->ctx->task passed in by this patch is not necessarily current,
which triggers the warning inside task_work_add(). Below is the log we
reproduced. Unfortunately, we failed to catch this potential warning in
time back then:

[  164.361046][    C1] ------------[ cut here ]------------
[  164.361057][    C1] WARNING: CPU: 1 PID: 2053 at kernel/task_work.c:67 task_work_add+0x1b6/0x240
[  164.361090][    C1] Modules linked in: rpcrdma nfsd auth_rpcgss nfs_acl lockd grace sunrpc uinput openvswitch nf_conncount nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 libcrc32c crc32c_intel tun loop
[  164.361173][    C1] CPU: 1 PID: 2053 Comm: DTS261123000249 Not tainted 6.6.0+ #1
[  164.361183][    C1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.15.0-0-g2dd4b9b3f840-prebuilt.qemu.org 04/01/2014
[  164.361191][    C1] RIP: 0010:task_work_add+0x1b6/0x240
[  164.361206][    C1] Code: c7 c7 a0 0b 03 00 65 48 03 3d de 66 08 7e e8 21 f4 24 00 e9 72 ff ff ff 65 48 8b 04 25 00 49 04 00 48 39 c7 0f 84 d3 fe ff ff <0f> 0b ba ea ff ff ff e9 56 ff ff ff be 08 00 00 00 4c 89 e7 e8 f1
[  164.361215][    C1] RSP: 0018:fffffe48b21dd8c8 EFLAGS: 00010087
[  164.361230][    C1] RAX: ffff8881e2d20000 RBX: ffff88813d61cb90 RCX: ffffffff822cb7d9
[  164.361237][    C1] RDX: 0000000000000004 RSI: ffff88813d61cf00 RDI: ffff8881398e8000
[  164.361244][    C1] RBP: ffff88813d61cf00 R08: 0000000000000001 R09: ffffed1027ac39e2
[  164.361251][    C1] R10: ffff88813d61cf13 R11: 0000000000000000 R12: ffff8881398e8000
[  164.361257][    C1] R13: ffff888104dfc400 R14: 1fffffc91643bb19 R15: 0000000000000004
[  164.361267][    C1] FS:  00007f61f7fab740(0000) GS:ffff888159300000(0000) knlGS:0000000000000000
[  164.361275][    C1] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  164.361281][    C1] CR2: 00007ffc4bb47068 CR3: 00000001ce018004 CR4: 0000000000770ee0
[  164.361287][    C1] PKRU: 55555554
[  164.361291][    C1] Call Trace:
[  164.361295][    C1]  <NMI>
[  164.361300][    C1]  ? __pfx_task_work_add+0x10/0x10
[  164.361314][    C1]  ? __perf_event_header__init_id+0x47/0x220
[  164.361328][    C1]  __perf_event_overflow+0x39f/0x590
[  164.361347][    C1]  ? __pfx___perf_event_overflow+0x10/0x10
[  164.361360][    C1]  ? perf_swevent_set_period+0xf3/0x150
[  164.361370][    C1]  ? __pfx_perf_swevent_set_period+0x10/0x10
[  164.361379][    C1]  ? perf_trace_msr_trace_class+0x19c/0x200
[  164.361398][    C1]  ? do_trace_write_msr+0x6c/0x80
[  164.361410][    C1]  ? perf_event_update_userpage+0x84/0x2d0
[  164.361421][    C1]  ? tracing_gen_ctx_irq_test+0x86/0xc0
[  164.361435][    C1]  ? perf_swevent_event+0x134/0x1a0
[  164.361445][    C1]  perf_swevent_event+0x11f/0x1a0
[  164.361456][    C1]  perf_tp_event+0x220/0x4f0
[  164.361468][    C1]  ? __pfx_perf_tp_event+0x10/0x10
[  164.361477][    C1]  ? __pfx_x86_perf_event_set_period+0x10/0x10
[  164.361495][    C1]  ? handle_pmi_common+0x2c9/0x640
[  164.361506][    C1]  ? do_trace_write_msr+0x6c/0x80
[  164.361520][    C1]  ? __pfx_handle_pmi_common+0x10/0x10
[  164.361534][    C1]  ? perf_trace_run_bpf_submit+0x78/0xe0
[  164.361545][    C1]  perf_trace_msr_trace_class+0x19c/0x200
[  164.361560][    C1]  ? do_trace_write_msr+0x6c/0x80
[  164.361573][    C1]  ? __pfx_perf_trace_msr_trace_class+0x10/0x10
[  164.361591][    C1]  do_trace_write_msr+0x6c/0x80
[  164.361604][    C1]  intel_pmu_handle_irq+0x2c5/0x330
[  164.361616][    C1]  perf_event_nmi_handler+0x37/0x60
[  164.361629][    C1]  nmi_handle.part.0+0xc4/0x1f0
[  164.361647][    C1]  default_do_nmi+0x43/0x110
[  164.361664][    C1]  exc_nmi+0x100/0x190
[  164.361693][    C1]  end_repeat_nmi+0x16/0x67
[  164.361703][    C1] RIP: 0010:switch_mm_irqs_off+0x465/0x4f0
[  164.361717][    C1] Code: 3e 16 7e 66 39 c1 74 08 65 48 c7 02 00 00 00 00 83 c0 01 48 83 c2 10 66 83 f8 06 75 de 65 c6 05 a4 3e 16 7e 00 e9 87 fc ff ff <45> 8d 6c 24 01 41 83 fc 05 0f 85 96 fc ff ff 41 be 01 00 00 00 65
[  164.361727][    C1] RSP: 0018:ffffc900038f7b58 EFLAGS: 00000087
[  164.361734][    C1] RAX: 0000000000000ac9 RBX: ffff888100077500 RCX: 0000000000044a00
[  164.361740][    C1] RDX: 0000000000000ad0 RSI: 0000000000000008 RDI: ffff8881000778e0
[  164.361746][    C1] RBP: ffff8881e4717500 R08: 0000000000000000 R09: ffffed102000ef1d
[  164.361752][    C1] R10: ffff8881000778ef R11: 0000000000000000 R12: 0000000000000002
[  164.361757][    C1] R13: 0000000000000002 R14: 0000000000000001 R15: 0000000000000009
[  164.361768][    C1]  ? switch_mm_irqs_off+0x465/0x4f0
[  164.361781][    C1]  ? switch_mm_irqs_off+0x465/0x4f0
[  164.361793][    C1]  </NMI>
[  164.361796][    C1]  <TASK>
[  164.361801][    C1]  __schedule+0x716/0xf20
[  164.361814][    C1]  ? __pfx___schedule+0x10/0x10
[  164.361824][    C1]  ? wait_task_stopped+0x2d/0x360
[  164.361840][    C1]  ? wait_consider_task+0x144/0x320
[  164.361852][    C1]  ? wait_task_continued+0x21/0x2b0
[  164.361864][    C1]  ? pid_task+0x20/0x60
[  164.361876][    C1]  schedule+0x87/0x140
[  164.361885][    C1]  do_wait+0xe8/0x1c0
[  164.361897][    C1]  kernel_wait4+0xeb/0x1b0
[  164.361910][    C1]  ? __pfx_kernel_wait4+0x10/0x10
[  164.361925][    C1]  ? __pfx_child_wait_callback+0x10/0x10
[  164.361939][    C1]  __se_sys_wait4+0xfe/0x110
[  164.361952][    C1]  ? __pfx___se_sys_wait4+0x10/0x10
[  164.361965][    C1]  ? __cgroup_rstat_updated+0x63/0x1b0
[  164.361979][    C1]  ? lock_vma_under_rcu+0x17d/0x220
[  164.361993][    C1]  ? __count_memcg_events+0xc5/0x160
[  164.362008][    C1]  ? handle_mm_fault+0x111/0x4c0
[  164.362017][    C1]  ? __audit_syscall_entry+0x177/0x200
[  164.362031][    C1]  ? ktime_get_coarse_real_ts64+0x4a/0x70
[  164.362049][    C1]  do_syscall_64+0x58/0x110
[  164.362060][    C1]  entry_SYSCALL_64_after_hwframe+0x78/0xe2
[  164.362074][    C1] RIP: 0033:0x7f61f809b087
[  164.362092][    C1] Code: ff ff ff ff e9 0a 00 00 00 66 2e 0f 1f 84 00 00 00 00 00 f3 0f 1e fa 80 3d e5 52 0e 00 00 49 89 ca 74 10 b8 3d 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 59 c3 48 83 ec 28 89 54 24 14 48 89 74 24 08
[  164.362100][    C1] RSP: 002b:00007ffc4bb47168 EFLAGS: 00000202 ORIG_RAX: 000000000000003d
[  164.362109][    C1] RAX: ffffffffffffffda RBX: 00007ffc4bb473c8 RCX: 00007f61f809b087
[  164.362116][    C1] RDX: 0000000000000000 RSI: 00007ffc4bb4718c RDI: 0000000000000898
[  164.362122][    C1] RBP: 00007ffc4bb47250 R08: 0000000000000000 R09: 0000000000000000
[  164.362128][    C1] R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000000
[  164.362132][    C1] R13: 00007ffc4bb473f0 R14: 0000000000403df0 R15: 00007f61f81c6000
[  164.362142][    C1]  </TASK>

