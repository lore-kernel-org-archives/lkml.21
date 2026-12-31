Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708727;
	b=dc3RwdnxNaOcJ+4bGc/bK74vXlziVvQcpam51XRG/ZVnnbv9gR1Do4IOLrv3UEXWwTc4
	 9MbluCoeqBMr8vcPcfPlLXSWVcafDY+9tVj3H5w/uDc/aHkjjzg/ubnFzzxv2HLCAfjNG
	 4gOi1xFz0Dx37sVRN3r1u7g9XbLcu7TXc07SyYAozkr6+HJ1QBPAHrjpMqdqd1rmKDMX9
	 1k12HHFJN8gDkezmAoVsndDsAAjTysaP2f/t9hxgkU/HJQyqNy7G0eXG4+NUJBNLXQhFL
	 7jPcT5shXgyRwXEZrdB8nuE0aKhRsHeAyS58M+sEtzt63imiItWmU57mbNZq2oHlShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708727;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2Ywa+k6csL06JSQg+WMg3kRS9YgEtpzMR23s+E+jwlo=;
	b=OTtOjyYeuyKelGggBLIEt4huNf+lQIutYulaOI0UJoJm4MIwiFtKkumIRmm5ZeJywRkQ
	 F12dQUy+EOaidGGCi2caiDlabygH/k5sUNx3EKLSgHhFIsLLBSyoMnvlqP9HFVPiwzu0h
	 pvJUf56rBgegZYuPMm9k34ZotqJjX+xK2/wSy+NOABZNsgXtKAYkCJn0Mb2A2RsQWGqLO
	 vKWwAHWsd7w/xlm8lMoTWsV3aqMRgrg6d/Z0OykPxF6Vc0ydos6dM0R5YWdicOeRJG5rb
	 F+U4ecCCae6U5fRoN2btuDREJaknBbm59qxMzE/PtDteWz0qzobog4JVgnXN7AHSFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3CC606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso1408733fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:18:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708726; x=1799313526;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ywa+k6csL06JSQg+WMg3kRS9YgEtpzMR23s+E+jwlo=;
        b=R9BzF/8jyWceiAiQifYlUawZZF6HIk+fzG85UZHA8SRAt52FlUg60YG5YE+3IXWyBN
         Awb/LkkNLBPlvm2Z9xavX5CcqiJvjGMS/rkflt1XOHWyOYH+sqf8Vi4Y2YpCAM+IrY2p
         n9eA8PM9VMeOt4OUFZh4vgfBmIHLS9nbPWpvyYK0kuXL8TsWHY1r4QIPHPy15A/VWhbj
         J7tBHOSWbdtkFE64Gg2Hv76QTxCB36JDvj2s9Sve1+NBtVMJt2CXFjqQDKrtw5hUsrwB
         zBS5iJzsSV25lVLmIwgIBixtR6bSaAtzSGKjDatnp1KiVcBMWmHyzSqJX6XjJUKKAY8U
         Wk7A==
X-Forwarded-Encrypted: i=1; AL+hErFrw+e/bAfx/ki/dCBMaWQwrZn630bmt363uWW6GnKLMJfCvdU1m7G6RKyW438Q5hTvvggIrksztyzkA2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMWCfIjRWGEMXeM5UvY+Eru3C96b8TiT5jEZm0P07yMyxVNdAZ
	XnpygxlCfob1SsgNSL/2iYXK7x/2JW1WOq1WnPFlg3HnXJ0zZzL9MkYFGo0HcOL9D1ZU5upOp7j
	RhfDO7tjgvh0xDyG39kfcUYOhHuPpH4ucWv/5qxR+28euZ0qRkm0LitRPbz8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3029:b0:598:6702:9479 with SMTP id
 5614622812f47-598670296d4mr3162045b6e.16.1798708726296; Thu, 31 Dec 2026
 01:18:46 -0800 (PST)
Date: Thu, 31 Dec 2026 01:18:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b361df6.2d87765f.1a89df.0024.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING in __cfg80211_bss_update (3)
From: syzbot <syzbot+250730404ee40d1055e2@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    7fb701e686ca Add linux-next specific files for 20261229
git tree:       linux-next
console output: https://syzkaller.appspot.com/x/log.txt?x=13869511580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=63a20815b6d17cb3
dashboard link: https://syzkaller.appspot.com/bug?extid=250730404ee40d1055e2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16a91587580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10469511580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d43eb1c3332b/disk-7fb701e6.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7316fc74252e/vmlinux-7fb701e6.xz
kernel image: https://storage.googleapis.com/syzbot-assets/cad9938f4918/bzImage-7fb701e6.xz

The issue was bisected by AI to:

commit 9853a55ef1bb66d7411136046060bbfb69c714fa
Author: Johannes Berg <johannes.berg@intel.com>
Date:   Tue Nov 15 11:05:11 2016 +0000

    cfg80211: limit scan results cache size

reasoning:      https://syzkaller.appspot.com/ai_job?id=2ae42802-7745-4692-afc1-cdcd02d13374

AI-generated root cause summary:
The cfg80211 module parameter `bss_entries_limit` in `net/wireless/scan.c` lacks
bounds validation (allowing values such as `0` or `1`), and
`cfg80211_bss_expire_oldest()` emits `WARN_ON(!oldest)` whenever all entries in
`rdev->bss_list` are ineligible for expiration. When `bss_entries_limit` is set
to `1` and an interface joins an IBSS (which holds its BSS entry via
`cfg80211_hold_bss()` in `__cfg80211_ibss_joined()`), receiving a beacon or
probe response for another BSS causes `rdev->bss_entries >= bss_entries_limit`
to succeed and call `cfg80211_bss_expire_oldest()`. Because the sole entry in
`rdev->bss_list` has a non-zero `bss->hold` count, it is skipped, `oldest`
remains `NULL`, and `WARN_ON(!oldest)` fires. After the warning,
`cfg80211_bss_expire_oldest()` returns `false` and `__cfg80211_bss_update()`
cleanly drops the new BSS entry and returns `NULL`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=250730404ee40d1055e2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+250730404ee40d1055e2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9853a55ef1bb ("cfg80211: limit scan results cache size")

------------[ cut here ]------------
!oldest
WARNING: net/wireless/scan.c:513 at cfg80211_bss_expire_oldest net/wireless/scan.c:513 [inline], CPU#1: syz-executor/5798
WARNING: net/wireless/scan.c:513 at __cfg80211_bss_update+0x12b0/0x2060 net/wireless/scan.c:2117, CPU#1: syz-executor/5798
Modules linked in:
CPU: 1 UID: 0 PID: 5798 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:cfg80211_bss_expire_oldest net/wireless/scan.c:513 [inline]
RIP: 0010:__cfg80211_bss_update+0x12b0/0x2060 net/wireless/scan.c:2117
Code: c1 e8 03 42 80 3c 38 00 74 08 4c 89 f7 e8 d8 fc be f6 49 ff 06 e9 ae 01 00 00 e8 0b cc 33 f6 e9 a4 01 00 00 e8 01 cc 33 f6 90 <0f> 0b 90 4c 8b 2c 24 48 c7 c0 f0 86 23 92 48 c1 e8 03 0f b6 04 28
RSP: 0018:ffffc90000a481c8 EFLAGS: 00010246
RAX: ffff8880203b1f80 RBX: ffff88807c8bcc00 RCX: 8000000000000300
RDX: 0000000000000100 RSI: 0000000000000001 RDI: 0000000000000000
RBP: dffffc0000000000 R08: 0000000000000100 R09: 1ffff1100b01f889
R10: dffffc0000000000 R11: ffffed100b01f88a R12: ffff8880580b0190
R13: ffff8880580b0190 R14: ffff88807c8bcc00 R15: 0000000000000001
FS:  0000555578271500(0000) GS:ffff888122d5e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f0d3f215440 CR3: 0000000078c48000 CR4: 00000000003526f0
Call Trace:
 <IRQ>
 cfg80211_inform_single_bss_data+0xc50/0x1df0 net/wireless/scan.c:2444
 cfg80211_inform_bss_data+0x25b/0x3be0 net/wireless/scan.c:3305
 cfg80211_inform_bss_frame_data+0x51a/0xae0 net/wireless/scan.c:3401
 ieee80211_bss_info_update+0x791/0xa50 net/mac80211/scan.c:237
 ieee80211_scan_rx+0x552/0xa40 net/mac80211/scan.c:371
 __ieee80211_rx_handle_packet net/mac80211/rx.c:5448 [inline]
 ieee80211_rx_list+0x376d/0x4300 net/mac80211/rx.c:5797
 ieee80211_rx_napi+0x1ad/0x3d0 net/mac80211/rx.c:5822
 ieee80211_rx include/net/mac80211.h:5509 [inline]
 ieee80211_handle_queued_frames+0xe4/0x1d0 net/mac80211/main.c:452
 tasklet_action_common+0x2d7/0x490 kernel/softirq.c:1003
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0xce/0x250 kernel/softirq.c:794
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:817
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1073 [inline]
 sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:1073
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:deref_stack_reg+0x1/0x220 arch/x86/kernel/unwind_orc.c:418
Code: ff 48 89 4c 24 18 e8 7e 5c dc 00 48 8b 4c 24 18 e9 f2 fe ff ff 0f 1f 40 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 55 <41> 57 41 56 41 55 41 54 53 48 83 ec 10 48 89 d3 49 89 f0 49 89 ff
RSP: 0018:ffffc9000330f910 EFLAGS: 00000283
RAX: fffffffffffffff0 RBX: ffffffff92d0e7a6 RCX: 0000000000000000
RDX: ffffc9000330fa08 RSI: ffffc9000330fe10 RDI: ffffc9000330f9c8
RBP: 1ffffffff25a1cf5 R08: ffffc9000330fe10 R09: 0000000000000000
R10: ffffc9000330fa18 R11: fffff52000661f45 R12: dffffc0000000000
R13: ffffffff92d0e7a7 R14: ffffc9000330f9c8 R15: ffffc9000330fa10
 unwind_next_frame+0x19bd/0x2550 arch/x86/kernel/unwind_orc.c:-1
 arch_stack_walk+0x11b/0x150 arch/x86/kernel/stacktrace.c:25
 stack_trace_save+0xa9/0x100 kernel/stacktrace.c:122
 ref_tracker_free+0x11e/0x830 lib/ref_tracker.c:306
 __netns_tracker_free include/net/net_namespace.h:393 [inline]
 put_net_track include/net/net_namespace.h:408 [inline]
 __sk_destruct+0x546/0xa30 net/core/sock.c:2405
 sock_put include/net/sock.h:2051 [inline]
 unix_release_sock+0x9c9/0xbd0 net/unix/af_unix.c:757
 unix_release+0x92/0xd0 net/unix/af_unix.c:1218
 __sock_release+0xa0/0x1f0 net/socket.c:733
 sock_close+0x1c/0x30 net/socket.c:1527
 __fput+0x408/0xa40 fs/file_table.c:513
 fput_close_sync+0x11f/0x240 fs/file_table.c:619
 filp_close_sync fs/open.c:1632 [inline]
 __do_sys_close fs/open.c:1655 [inline]
 __se_sys_close+0xa2/0x160 fs/open.c:1642
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007fb00f5a8e07
Code: 44 00 00 48 83 ec 10 48 63 ff 45 31 c9 45 31 c0 6a 01 31 c9 e8 3a c0 fb ff 48 83 c4 18 c3 0f 1f 44 00 00 b8 03 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffe3f6f5af8 EFLAGS: 00000246 ORIG_RAX: 0000000000000003
RAX: ffffffffffffffda RBX: 0000000000000005 RCX: 00007fb00f5a8e07
RDX: 0000000000000000 RSI: 0000000000008933 RDI: 0000000000000005
RBP: 0000000000000003 R08: 0000000000000000 R09: 00000000fffffff9
R10: 0000000000000002 R11: 0000000000000246 R12: 00007ffe3f6f5b80
R13: 00007fb00f63e9ff R14: 00007ffe3f6f5f20 R15: 0000000000000003
 </TASK>
----------------
Code disassembly (best guess):
   0:	ff 48 89             	decl   -0x77(%rax)
   3:	4c 24 18             	rex.WR and $0x18,%al
   6:	e8 7e 5c dc 00       	call   0xdc5c89
   b:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
  10:	e9 f2 fe ff ff       	jmp    0xffffff07
  15:	0f 1f 40 00          	nopl   0x0(%rax)
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	90                   	nop
  1f:	90                   	nop
  20:	90                   	nop
  21:	90                   	nop
  22:	90                   	nop
  23:	90                   	nop
  24:	90                   	nop
  25:	90                   	nop
  26:	90                   	nop
  27:	90                   	nop
  28:	90                   	nop
  29:	55                   	push   %rbp
* 2a:	41 57                	push   %r15 <-- trapping instruction
  2c:	41 56                	push   %r14
  2e:	41 55                	push   %r13
  30:	41 54                	push   %r12
  32:	53                   	push   %rbx
  33:	48 83 ec 10          	sub    $0x10,%rsp
  37:	48 89 d3             	mov    %rdx,%rbx
  3a:	49 89 f0             	mov    %rsi,%r8
  3d:	49 89 ff             	mov    %rdi,%r15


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
