Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754030;
	b=TumN3nEwH88gXpvC061yhoqqL5jU61Gz0VjEqkVK6J7YtIuy3frmZWVPpAjlE2YuEb9x
	 dHiGzcjX2yO6/rmURqvffhEcEWb+VCXart4UnUSzWMUCAA2r356cMeiUsS9PFzUVMBJVi
	 1xFji37fvJDDQIEK8LKHPYI+U/ahcsmUMrx3ZLR493F+0CVKwm3dvGoMQa+QInynkyVj4
	 HL++t8uIaPvrRZgf3xl2i0UzEw/2g8s9lk4YWiIaE1x88qX/kplpCDJ669gQDeJCaHbbr
	 pyRlgQPeABQNY3l2uO/L71ncuaznSs52soiE7eQO7jY/N+tBbCRj7D2WQ8GtmW0HRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754030;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3FTmdH5vvRvy/N8v9PGrrt8TaHhPeqMThmN9nrMtEnY=;
	b=e2mmhmR3fRwe2xW8gV2w3+aKZDvhI2p1rati7N/2FCvd0dTMxfETugsHhW5UOjTE3HXi
	 qhF/zxRgbZBt1hBuhvVpSoRGn5Bx8ChrK3F3Td85bdoD237geQUD43F87pfrNq6BWkM6e
	 9S9H1oZHFuYnhW1crXSPTqrJw9xZYvBjs1WW6EdDnJVCEDi2eCgDI9o432ppLu2ydoHZA
	 kBFFCHUeQvfTnlvHge2RPYYb5yyrpJ7rwvTn/Bj1mmZGO0ZhI4b3r+Nwpi1pzVS3BTZ7L
	 7v1090p+hoDjFmEfJgdamLr/w4TRy9alNlPPb+bsL4hGVesWN2eXZ6KTz+hQrIY4JMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26308606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26308606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso1495542fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:53:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754029; x=1799358829;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FTmdH5vvRvy/N8v9PGrrt8TaHhPeqMThmN9nrMtEnY=;
        b=mMiKF0QKhtwqrbu6iGCgo7/OeS++Aif83upwEJlDCyjqIrmN+qVaySLQTzjfuwDHwT
         ffsZbwkUpgOxN4nyQq3cHALe1pnlAib8Xru4jGwQMqlagZemHwYliNm+yBOCVCQamQ/J
         u2+awSLCZmb0JM2yrBaUV8qk5bHE3dMPm5/6qI/WMUgYLQs7+i8VfJSpXcHj6o1I/+al
         FbC8Uka/3a22rtHf+gWKOAgYp/SFhCc6HLxjDop4EucJvZPeEgovPM6Pjub5OzbhEMgg
         LAvQbLiu22QmNX6b/R70ex5NyFPuywejztVcJKLyVg/JpZ5VchlFr3Ypu9pCkuuIilnV
         ZfmQ==
X-Forwarded-Encrypted: i=1; AL+hErFcvdFOdXWnRjMp464Kv64EXzO7fRELCCCbY+jtz8z6TeVss77dwFwJKvxFaqwowd/v5q4Zeany4zoMn4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbU9zaWHs+lZnKFj1oik5uTiGkRCIPSoJ31WgFAYKLJSYGV/X0
	LUMRml0EcMrJ7BIBsR7xko0LAu643NdHZgOwuBo3clKlCfY1AD1wlCTon9uIAYzXr6+xNojW1nT
	4abU2DjhsyoDY1QiNIFHf7jsL/QWdDuUZvaiFRYFEZdBn4c/X7ApGVtq2Is8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a1b:b0:596:f041:7fb1 with SMTP id
 5614622812f47-596f04193a5mr6425171b6e.4.1798754029033; Thu, 31 Dec 2026
 13:53:49 -0800 (PST)
Date: Thu, 31 Dec 2026 13:53:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b36ceed.2bb10d91.2b21c9.0290.GAE@google.com>
Subject: [syzbot] [bpf?] kernel panic: kmsan.panic set ... (5)
From: syzbot <syzbot+fd82807b0dcc4752d336@syzkaller.appspotmail.com>
To: andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, 
	daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, jolsa@kernel.org, 
	kafai@fb.com, linux-kernel@vger.kernel.org, martin.lau@linux.dev, 
	memxor@gmail.com, rdna@fb.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    ec4bfec84a86 Merge tag 'scsi-misc' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=173624ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c06bae6d9b981ade
dashboard link: https://syzkaller.appspot.com/bug?extid=fd82807b0dcc4752d336
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/56be6f6e2285/disk-ec4bfec8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/5a5859512b47/vmlinux-ec4bfec8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/8e5882219a87/bzImage-ec4bfec8.xz

The issue was bisected by AI to:

commit 41c48f3a98231738c5ce79f6f2aa6e40ba924d18
Author: Andrey Ignatov <rdna@fb.com>
Date:   Fri Jun 19 21:11:43 2020 +0000

    bpf: Support access to bpf map fields

reasoning:      https://syzkaller.appspot.com/ai_job?id=d593ec56-3b3c-42ed-bd2b-206ce76328d2

AI-generated root cause summary:
In check_ptr_to_map_access() (kernel/bpf/verifier.c:7410), the local variable
u32 btf_id is declared uninitialized, unlike its sibling
check_ptr_to_btf_access() which initializes it to 0. When btf_struct_access()
returns SCALAR_VALUE or PTR_TO_MEM (from WALK_SCALAR or WALK_PTR_UNTRUSTED), it
does not write to *next_btf_id. check_ptr_to_map_access() then passes the
uninitialized btf_id by value to mark_btf_ld_reg() at line 7456, triggering
KMSAN parameter checking under CONFIG_KMSAN_CHECK_PARAM_RETVAL=y. Because
mark_btf_ld_reg() only reads btf_id in the PTR_TO_BTF_ID case (where
btf_struct_access() always populates *next_btf_id), the uninitialized value is
never actually used.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=fd82807b0dcc4752d336

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+fd82807b0dcc4752d336@syzkaller.appspotmail.com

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
 __x64_sys_bpf+0x111/0x310 kernel/bpf/syscall.c:6883
 x64_sys_call+0x1203/0x3350 arch/x86/include/generated/asm/syscalls_64.h:322
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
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
 __x64_sys_bpf+0x111/0x310 kernel/bpf/syscall.c:6883
 x64_sys_call+0x1203/0x3350 arch/x86/include/generated/asm/syscalls_64.h:322
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
Local variable btf_id created at:
 check_ptr_to_map_access+0xc8/0xec0 kernel/bpf/verifier.c:7410
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990
CPU: 1 UID: 0 PID: 9447 Comm: syz.3.510 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================
Disabling lock debugging due to kernel taint
Kernel panic - not syncing: kmsan.panic set ...
CPU: 1 UID: 0 PID: 9447 Comm: syz.3.510 Tainted: G    B                syzkaller #0 PREEMPT(lazy) 
Tainted: [B]=BAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack+0x26/0x30 lib/dump_stack.c:94
 dump_stack_lvl+0x50/0x1c0 lib/dump_stack.c:120
 dump_stack+0x1e/0x25 lib/dump_stack.c:129
 vpanic+0x57b/0xee0 kernel/panic.c:662
 panic+0x15d/0x160 kernel/panic.c:788
 kmsan_report+0x32c/0x330 mm/kmsan/report.c:218
 __msan_warning+0x1b/0x30 mm/kmsan/instrumentation.c:315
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
 __x64_sys_bpf+0x111/0x310 kernel/bpf/syscall.c:6883
 x64_sys_call+0x1203/0x3350 arch/x86/include/generated/asm/syscalls_64.h:322
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0d2c9a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f0d2d902028 EFLAGS: 00000246 ORIG_RAX: 0000000000000141
RAX: ffffffffffffffda RBX: 00007f0d2cc35fa0 RCX: 00007f0d2c9a9c99
RDX: 0000000000000094 RSI: 0000200000000580 RDI: 0000000000000005
RBP: 00007f0d2ca3e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f0d2cc36038 R14: 00007f0d2cc35fa0 R15: 00007ffcafcd5748
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
