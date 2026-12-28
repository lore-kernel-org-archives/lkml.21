Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463810;
	b=Y92Pmm9WBMdYpn8hDSPGF3/LKupBM0uQ9bGqjq+dslGwrwehwMm/qFsm1pRz+leHXx6x
	 lY5gypMlFQ2Ua4+4ORX9S22eTP7zrouVh/cXslzPCCSTO5KeVo+RUA6jvomEnVVbX0sgO
	 HeCcvGzbHhNrulsrzwTM1GMQeU65Wa0gv5CeR3GkQFFxODlH9KnmMUUits0zlonP6Hdk8
	 DtF8RbWkrHNZHEfYfFsYGXlrOgHZtOQVyirDKzwYRIPVtz7oAP5JLUnXCaZn0L6u9mmvP
	 u0PaB8vGZYllVGLgZ2TThQfrn3JN8GqMk8aMmZ9I33KWDpJZetbfwRWk2PQCq8J1jDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463810;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=MYXV1SNSBV81AW0eAyu5vqZ0HBjTTpaYQQEOMdFdDHs=;
	b=GlWKa1YWkGgEuYTIFEP+EfIp/KSwCKFwr7W/UDPwsXnkfR2o4bls8AxOuyOgSUVLHgam
	 9QfWCq1T8U+oeaF9au+km9MXIgsA/RW3nM97zZbMDEvHj29o312EMITLv/mU+ztRFxYmr
	 CML+zPiqLcFHT08u4gWD0W3L4M23vEjJ/34LT/LhZhwqPZvstZ8xbkzcM68cXsXhZ2ls4
	 2J1Zj+cAIPKKT4+XaMZTnTYUZAqEXsCGwbPvqJaHft2lxGUavT7UIjp6YveDQMCAzyblX
	 2RaDhk7395g3GuZeR0+PDH1gPHnF03QJF8JklMjJDbdAeS9HC2f6m3Feu8P7Hm8CrxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C1A606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C1A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-588370d9f6aso1706398b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:16:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463809; x=1799068609;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYXV1SNSBV81AW0eAyu5vqZ0HBjTTpaYQQEOMdFdDHs=;
        b=wzbbKHvplMLhRjgfI+nkkJcPTtH5M1LQR3ETS21r9dkSLdo+i/C81m9jgXB3CaCrJQ
         pcYb4cTm3/JpuQ7TQ70j5Ujt5An6bCFqQ4/S1SwJfuDNBB98KcCb6C0oQB5ZEczpabOL
         NuSws45Q1lAu28cZOzgfQ4f6vCEf7xHB0JkRqhCIgpNynn2jyO8YeGCggxA6g5CO674+
         yt92M6A+qoGherWDzQuIY7ifUrY6fUpppYgPAzjbGFwlrrO20pBEhzNLBpGnQ4Yqz3qs
         T9agCadPk1OPCky3EFB5K6XZplAalsQJobp/rgFpxfE85aqxK68WH+XQMaMbgq7jKcxB
         mCPw==
X-Forwarded-Encrypted: i=1; AL+hErHMtx5/sLnVcmG72+xOvQZBdK/bNDYaPiB/DRC8iukc6maxznSriV89b7nYDB8EMVkFttw+1q161XwzBLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJD7UtRKMCUxONKd/F2CDsLebKCheVLI9nbaUbpeD2mFHgwT9W
	cMmeFsJPUKDI2DWgDhDHGA/3zc73qxgjQf9tcZIdBL0RdTsibpRGX0f9V1vEK1cEJDM+6+zoil6
	x4yMq/BEc26LUhulwXxoVmJUI7Z8CDrqpnNHF2W/pedaEnNK3YE09rkwqelo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6712:b0:580:5088:baaf with SMTP id
 5614622812f47-589a27279demr14429076b6e.19.1798463809063; Mon, 28 Dec 2026
 05:16:49 -0800 (PST)
Date: Mon, 28 Dec 2026 05:16:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b326141.00b9346b.be1cf.0761.GAE@google.com>
Subject: [syzbot] [trace?] WARNING in trace_rb_cpu_prepare (2)
From: syzbot <syzbot+37d430547a79bb52b56d@syzkaller.appspotmail.com>
To: bigeasy@linutronix.de, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, mathieu.desnoyers@efficios.com, 
	mhiramat@kernel.org, rostedt@goodmis.org, syzkaller-bugs@googlegroups.com, 
	tglx@linutronix.de, vdonnefort@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    5789f030ad97 riscv: hwprobe: Document that keys describe t.=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux=
.git for-next
console output: https://syzkaller.appspot.com/x/log.txt?x=3D12c0d187580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D3d8ad646ea6fb76=
a
dashboard link: https://syzkaller.appspot.com/bug?extid=3D37d430547a79bb52b=
56d
compiler:       riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GN=
U Binutils for Debian) 2.44
userspace arch: riscv64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/a74=
1b348759c/non_bootable_disk-5789f030.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/58d503ca4d07/vmlinux-=
5789f030.xz
kernel image: https://storage.googleapis.com/syzbot-assets/10d5537be659/Ima=
ge-5789f030.xz

The issue was bisected by AI to:

commit b32614c03413f8a6025d8677c2b7c0ee976e63d4
Author: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Date:   Sat Nov 26 23:13:34 2016 +0000

    tracing/rb: Convert to hotplug state machine

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D2bf65d02-b62e-4dc=
7-afb7-633aa3660c51

AI-generated root cause summary:
During tracefs instance creation (instance_mkdir -> __ring_buffer_alloc ->
alloc_buffer), alloc_buffer() allocates the ring buffer for the current CPU=
 and
then registers the buffer with cpuhp_state_add_instance(CPUHP_TRACE_RB_PREP=
ARE,
&buffer->node), which synchronously invokes trace_rb_cpu_prepare() for the
remaining present CPUs. When rb_allocate_cpu_buffer() returns NULL=E2=80=94=
which can
legitimately happen due to memory pressure / __GFP_RETRY_MAYFAIL,
si_mem_available() falling below nr_pages, a pending fatal signal in
__rb_allocate_pages(), or allocation fault injection
(CONFIG_FAIL_PAGE_ALLOC=3Dy)=E2=80=94trace_rb_cpu_prepare() unconditionally=
 calls WARN(1,
"failed to allocate ring buffer on CPU %u\n", cpu) before returning -ENOMEM=
. The
failure is otherwise fully recoverable and cleanly unwound, so the WARNING =
is
triggered by normal/recoverable allocation failure under panic_on_warn=3D1 =
rather
than a memory-safety or state-corruption bug.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D37d430547=
a79bb52b56d

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+37d430547a79bb52b56d@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: b32614c03413 ("tracing/rb: Convert to hotplug state machine")

WARNING: [] kernel/trace/ring_buffer.c:8094 at trace_rb_cpu_prepare+0x41e/0=
x58e kernel/trace/ring_buffer.c:8094, CPU#0: syz.0.491/5145
Modules linked in:
CPU: 0 UID: 0 PID: 5145 Comm: syz.0.491 Not tainted syzkaller #0 PREEMPT=20
Hardware name: riscv-virtio,qemu (DT)
epc : trace_rb_cpu_prepare+0x41e/0x58e kernel/trace/ring_buffer.c:8094
 ra : trace_rb_cpu_prepare+0x41e/0x58e kernel/trace/ring_buffer.c:8094
epc : ffffffff8057e178 ra : ffffffff8057e178 sp : ffff8f80035975a0
 gp : ffffffff8b14b300 tp : ffffaf801ba01ac0 t0 : 0000000000000000
 t1 : ffffffff8007e1ea t2 : ffffffff9238fae8 s0 : ffff8f8003597620
 s1 : 0000000000000000 a0 : ffffaf801ba01ac8 a1 : ffffffff87038ce0
 a2 : 0000000000080000 a3 : ffffffff801563c4 a4 : 0000000000000000
 a5 : 0000000000000000 a6 : 0000000000000003 a7 : 0000000041b58ab3
 s2 : ffffaf801dbc6080 s3 : ffffaf80219aecb8 s4 : 0000000000000000
 s5 : ffffaf80219aec10 s6 : ffffaf801dbc6080 s7 : 0000000000000000
 s8 : 0000000000000000 s9 : ffffaf80219aeca8 s10: ffffffffffffffff
 s11: 0000000000000002 t3 : ffffffff882fda08 t4 : fffff5ef0e597d91
 t5 : fffff5ef0e597d92 t6 : 0000000000000000 ssp : 0000000000000000
status: 0000000200000120 badaddr: ffffffff8057e178 cause: 0000000000000003
[<ffffffff8057e178>] trace_rb_cpu_prepare+0x41e/0x58e kernel/trace/ring_buf=
fer.c:8094
[<ffffffff8015caa6>] cpuhp_invoke_callback+0x1c0/0x808 kernel/cpu.c:204
[<ffffffff8015e788>] cpuhp_issue_call+0x1a0/0x8b8 kernel/cpu.c:2354
[<ffffffff80163f6e>] __cpuhp_state_add_instance_cpuslocked+0x200/0x462 kern=
el/cpu.c:2423
[<ffffffff80164200>] __cpuhp_state_add_instance+0x30/0x31c kernel/cpu.c:244=
4
[<ffffffff80573128>] cpuhp_state_add_instance include/linux/cpuhotplug.h:37=
7 [inline]
[<ffffffff80573128>] alloc_buffer+0x422/0x147e kernel/trace/ring_buffer.c:2=
922
[<ffffffff805741b0>] __ring_buffer_alloc+0x2c/0x3a kernel/trace/ring_buffer=
.c:2964
[<ffffffff805a28b2>] allocate_trace_buffer+0x57c/0x876 kernel/trace/trace.c=
:8535
[<ffffffff805a2fe2>] allocate_trace_buffers kernel/trace/trace.c:8568 [inli=
ne]
[<ffffffff805a2fe2>] trace_array_create_systems+0x436/0x9d2 kernel/trace/tr=
ace.c:8746
[<ffffffff805a3824>] trace_array_create kernel/trace/trace.c:8789 [inline]
[<ffffffff805a3824>] instance_mkdir+0xc0/0x138 kernel/trace/trace.c:8804
[<ffffffff814c885a>] tracefs_syscall_mkdir+0x104/0x172 fs/tracefs/inode.c:1=
21
[<ffffffff80db5230>] vfs_mkdir+0x2f2/0x74c fs/namei.c:5428
[<ffffffff80dcedee>] filename_mkdirat+0x446/0x58e fs/namei.c:5461
[<ffffffff80dcefba>] __do_sys_mkdirat fs/namei.c:5482 [inline]
[<ffffffff80dcefba>] __se_sys_mkdirat fs/namei.c:5479 [inline]
[<ffffffff80dcefba>] __riscv_sys_mkdirat+0x84/0xbc fs/namei.c:5479
[<ffffffff8007b610>] syscall_handler+0x92/0x114 arch/riscv/include/asm/sysc=
all.h:112
[<ffffffff86730a42>] do_trap_ecall_u+0x4ca/0x658 arch/riscv/kernel/traps.c:=
341
[<ffffffff867604ac>] handle_exception+0x168/0x174 arch/riscv/kernel/entry.S=
:237


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
