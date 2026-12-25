Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233347;
	b=semrj4+1/64p9Ia6Gg22Dd7FWeFERGvzxhIE8Qg2LsQEPP7Z1rOw3IIu9MesGoV/bXHU
	 j4l67y0v6llLp9Jy/+/yBzL7JkxwcpuwQIMVbNElSekciUxcO+bRqb3J22eQ8uLFVxUbv
	 xD78UFlVmojXSzWxWzyxJ9BgK/bUewd9dPCkHd8h8XzMJhp6zRoUwWpxV4B4s8o0+gayI
	 FbWFUWy554vTzIecpXclQUgl+iAN/30xKsVbB1feu/hSeUjbIJifHG1+XcPucjvkiCO0G
	 wdCNO4+bPyKaGqwaPqVFYapDZWzTCwPdJWaHk1pV8iyrMMLOyaw/mAGi9f3z2s6yOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233347;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=xrM5SdT9l3bBHhU8A0+LO89ETQSx6sgLNYg0pCpKrRA=;
	b=ojhXXbTz7J+COyTYu5xBJrqlgQLQcBErCe9MUvtjTtmSe9VxuUZWiJ01tvZ/z1e6uSFb
	 IUjVh2HZ8y3MhHCgR+c0uJohdG0k02pOa5vClK3/YcX+/QFBU8bQLmA3AsysREtaaptlg
	 5D2Yq6ZOGlEhugJdRagvhGDOFSOXukxMfHFBX3qvphPEdXhiq0SlFdhtl/vX1rqq7+D/M
	 guxfW160T1cxdOcRO8ogcqJkBE7f3AxDqcAxWY/HL8sb5ykUD7MgdnqcWTWy7DrFKDplN
	 xzHujCrs9VSm3PxsPoMkwynsIG4wHZDG+4jhm3Tkn6DoLUIDM8Tf1UW8lvfsCg2kK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713A3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-4b94bb43008so397067b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:15:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233346; x=1798838146;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xrM5SdT9l3bBHhU8A0+LO89ETQSx6sgLNYg0pCpKrRA=;
        b=ze2p7Nz5f92D01WFrSs8VNiStYdaIRQCHNbtUaHTKB1RWAKjZgxv7NWHgEFf6s71W5
         KUqo6FnYapf7aflDrjahKavOWIcTwc8H1AVpg8hLtXpOGDguwMZR798xxWToqwQpmgOb
         OBQ6V8fw0Z1y7cogFqVV4vRUnR+Y43HK5R9kRPCwjnRg9TeJPDTvBO93Tk7vDndK3epO
         rSrOoZO6nd6fXtKwzE8RImtXuBXB+aQS6bu3+nmTEQe8YQWrU+oT9uPgpc80DelIIyxa
         LuwmV1jk/eoazcl4WvmL9TkA3Xkm1lCnfUF+wGBgi+c0GWfEzZjwVu+sfwrOaFNHVRj5
         crIg==
X-Forwarded-Encrypted: i=1; AL+hErF5rX15W0cPw7006Fs6MWdM/tTrEhqc3j2/VX92hze5AbujtCVczlr5lp+I3iPnqkUqbm5kRNUm79f3C7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhtVO5su7gKtVFVlZq+sIRssYj1dgN1DbP5iLT6cbn9wggR3t0
	gG8Hn2XuLC4wkwuwSNrS0IO4YseOc0LfmTc4Vn4YFK+f2cs+uLq6xywISnuUS5io32w2FltjI4s
	6nnZeuJDoQVsWUgTypYYtVLAhkXZPBVpMFUtB2aUwX3+tgNwnB+i75lNonDU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:30a6:b0:572:d0fb:ae5f with SMTP id
 5614622812f47-5899d8b0dddmr10952028b6e.22.1798233346437; Fri, 25 Dec 2026
 13:15:46 -0800 (PST)
Date: Fri, 25 Dec 2026 13:15:46 -0800
In-Reply-To: <6b2c1623.eb87b31e.378437.0012.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2edd02.4e65ba38.df62d.021e.GAE@google.com>
Subject: Re: [syzbot] [bpf?] KMSAN: uninit-value in check_ptr_to_map_access
From: syzbot <syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com>
To: andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, 
	daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, jolsa@kernel.org, 
	kafai@fb.com, linux-kernel@vger.kernel.org, martin.lau@linux.dev, 
	memxor@gmail.com, omermetekaya0@gmail.com, rdna@fb.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=103941ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=b91a44b39eb17d062f5c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16b2014b580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=17c95f9b580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/299566f4ffac/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/28298482c882/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/75e07973354a/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 41c48f3a98231738c5ce79f6f2aa6e40ba924d18
Author: Andrey Ignatov <rdna@fb.com>
Date:   Fri Jun 19 21:11:43 2020 +0000

    bpf: Support access to bpf map fields

reasoning:      https://syzkaller.appspot.com/ai_job?id=1b4e9fee-b7d8-487f-9074-db0c3e205797

AI-generated root cause summary:
In check_ptr_to_map_access() (kernel/bpf/verifier.c:6914), the local variable
`u32 btf_id` is declared uninitialized and passed to btf_struct_access() at line
6955. When a BPF program reads a scalar field (WALK_SCALAR -> SCALAR_VALUE) or a
pointer to a non-struct field (WALK_PTR_UNTRUSTED -> PTR_TO_MEM) from a
CONST_PTR_TO_MAP register, btf_struct_access() returns without writing
*next_btf_id. check_ptr_to_map_access() then passes the uninitialized btf_id by
value to mark_btf_ld_reg() at line 6960, triggering a KMSAN uninit-value report
under CONFIG_KMSAN_CHECK_PARAM_RETVAL=y even though mark_btf_ld_reg() ignores
btf_id for all types other than PTR_TO_BTF_ID.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b91a44b39eb17d062f5c

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 41c48f3a9823 ("bpf: Support access to bpf map fields")

=====================================================
BUG: KMSAN: uninit-value in check_ptr_to_map_access+0xe5f/0xec0 kernel/bpf/verifier.c:7456
 check_ptr_to_map_access+0xe5f/0xec0 kernel/bpf/verifier.c:7456
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990
 check_load_mem+0xfbf/0x1a60 kernel/bpf/verifier.c:8107
 do_check_insn+0x1cae/0x11f00 kernel/bpf/verifier.c:21664
 do_check_block kernel/bpf/verifier.c:23295 [inline]
 do_check kernel/bpf/verifier.c:23429 [inline]
 do_check_common+0xbc2a/0x19140 kernel/bpf/verifier.c:24785
 do_check_main kernel/bpf/verifier.c:24892 [inline]
 check_funcs+0xffb/0x2d90 kernel/bpf/verifier.c:25168
 check_pass kernel/bpf/verifier.c:25186 [inline]
 do_check_all kernel/bpf/verifier.c:25456 [inline]
 do_check_mains+0x3760/0xbb20 kernel/bpf/verifier.c:25712
 bpf_check+0x7637/0x78a0 kernel/bpf/verifier.c:27992
 bpf_prog_load+0x1f5/0xd70 kernel/bpf/syscall.c:3367
 __sys_bpf+0x16a4/0x1860 kernel/bpf/syscall.c:6764
 __do_sys_bpf kernel/bpf/syscall.c:6886 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6883 [inline]
 __ia32_sys_bpf+0x110/0x310 kernel/bpf/syscall.c:6883
 ia32_sys_call+0x2c9d/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:358
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 check_ptr_to_map_access+0xe58/0xec0 kernel/bpf/verifier.c:7456
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990
 check_load_mem+0xfbf/0x1a60 kernel/bpf/verifier.c:8107
 do_check_insn+0x1cae/0x11f00 kernel/bpf/verifier.c:21664
 do_check_block kernel/bpf/verifier.c:23295 [inline]
 do_check kernel/bpf/verifier.c:23429 [inline]
 do_check_common+0xbc2a/0x19140 kernel/bpf/verifier.c:24785
 do_check_main kernel/bpf/verifier.c:24892 [inline]
 check_funcs+0xffb/0x2d90 kernel/bpf/verifier.c:25168
 check_pass kernel/bpf/verifier.c:25186 [inline]
 do_check_all kernel/bpf/verifier.c:25456 [inline]
 do_check_mains+0x3760/0xbb20 kernel/bpf/verifier.c:25712
 bpf_check+0x7637/0x78a0 kernel/bpf/verifier.c:27992
 bpf_prog_load+0x1f5/0xd70 kernel/bpf/syscall.c:3367
 __sys_bpf+0x16a4/0x1860 kernel/bpf/syscall.c:6764
 __do_sys_bpf kernel/bpf/syscall.c:6886 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6883 [inline]
 __ia32_sys_bpf+0x110/0x310 kernel/bpf/syscall.c:6883
 ia32_sys_call+0x2c9d/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:358
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Local variable btf_id created at:
 check_ptr_to_map_access+0xc8/0xec0 kernel/bpf/verifier.c:7410
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990

CPU: 0 UID: 0 PID: 5983 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================
