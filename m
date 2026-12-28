Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464092;
	b=Oz43lli6Sw9Kk9wnUGgdAcYXEtTttduIqjUJUy8/FzPFhz65qyYo1C9EiNV4dFJDz2FY
	 YlesP2J8ZDmZTKBwtrxbkJkYcMYmWJOhVDceF/vUETTVBPEkY05GEmcLO4ei6lZs1qDXi
	 YcOpnSoR7jBnOtOBnGuXI4Cm9mqxECws0PxfxYamDYF9XLW1vp8jX06cAM4zC0ItTKuzt
	 lWfHyz6oWV+VN1S2aW4TPDpOcMAsOMZsJ59qy6QRP48IjtICZjZgXFGGsXaU0IV07SyfY
	 wJur3yxT7+gOHmpv8ek8YVcGYExsYwHsM4xWKyx8AAXGSI1watsq2PEMeYylmZ4WStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464092;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=+l8Hiu2biRmhukcVrN4eAHSg5iJeXW98qqv0RJf9xY4=;
	b=efrslqto6j6IFCapDQEWlvIvQjBKDU19bxnyPyNQoInACZicRQRW2VfUc6YzvR2WLWAS
	 yWM9RDVugB7w3cgUi+pHzSiJSiW7VpaPPEeSCGeseo5L5qKOWt4H99oddWkTkhtmYIi+8
	 tZC8apPOx5MMZjRB7mydUiVPmiC69eszK08s5oEsEdP0OFH/RXpJroVe71o6S1LjntisN
	 OsYEyWzk7+m0md0E7xwrOT1uXk7NWGsWSozusCC7Zv29Bv+uC3RYdgAsMWRh4Uel9aFsi
	 WhVtkndSyRWiVFAqPsU+NhmzY8VwnYbajfunuABqjCJs64C3u7WDEZSga21lW/wPaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF718606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF718606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-58602f55a18so2068983b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:21:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464091; x=1799068891;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l8Hiu2biRmhukcVrN4eAHSg5iJeXW98qqv0RJf9xY4=;
        b=tDEWh7DhGCjcQYRameo5FI9xunkSuJLT4lF+94iOz4IPfJSA06ej7S5IS+5a+7Q9aH
         PtN/vQDyrQSq5Qj3/B09lRgxH15Ez/foFA+6YqecJLWi1zJ0p2QtSuZPEo69KzvWlDSO
         lPFtNaA+hfL0RcUGQmZl4Y6/6qAu/GvTYK5u1ggTZ2Yol9t4u2NHSxpwnsXSMip5jxoW
         XbgYCzS/HHmxzb+0YKyefoYJ2z4OqteuBXLWRY9HenJ6K2kCOxv1EqI01I6P2Xn2ZxBN
         pqroMUcXZ2nd/sriIpxlQRB3PwOujS0CZRbafG/7WD1jIB3vyb+PbZXP+sGigVPPfofy
         oPNQ==
X-Forwarded-Encrypted: i=1; AL+hErEHY5uoKmSZIR/H+IC4PVdJCOSTJ+8PyUQYn4a9ABzOQ0BV2J4YaIA1PU/Id3iAnlMEpqbFl4hlPAe1glE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2DjgujPqmqvzWv2bxcrCaObMRf723Kczw2FWUBIKxqzLOg3QX
	DPqUmyDxxPncgQomWfy9TxO8/kQs4EMbRjkF5RkHUwdrPEEZiWF+I9ofd2nV+jEOPirIyf5iexW
	jA03o35ZjLD2uc5DGN7K3zrkKz3a9K63em60oAYv0gSve12jaY2RlhImMdgA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:3cb:20b0:593:b767:2478 with SMTP id
 5614622812f47-593b76725d7mr1684961b6e.11.1798464090990; Mon, 28 Dec 2026
 05:21:30 -0800 (PST)
Date: Mon, 28 Dec 2026 05:21:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32625a.be6d0952.1f44bd.0014.GAE@google.com>
Subject: [syzbot] [tipc?] KMSAN: uninit-value in tipc_skb_dump
From: syzbot <syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	jmaloy@redhat.com, jon.maloy@ericsson.com, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, tipc-discussion@lists.sourceforge.net, 
	tung.quang.nguyen@est.tech, tuong.t.lien@dektech.com.au, willemb@google.com, 
	ying.xue@windriver.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D16e8d8ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3De827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dd00b329f053c4ed77=
a7a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/f126a81af098/disk-=
c4a6ad67.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/61bd6f5274d3/vmlinux-=
c4a6ad67.xz
kernel image: https://storage.googleapis.com/syzbot-assets/76f6c3c506f8/bzI=
mage-c4a6ad67.xz

The issue was bisected by AI to:

commit b4b9771bcbbd5839b0f77aba55e2f85989ed6779
Author: Tuong Lien <tuong.t.lien@dektech.com.au>
Date:   Wed Dec 19 02:17:56 2018 +0000

    tipc: enable tracepoints in tipc

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D6f4b9a76-7da6-491=
1-8b35-c5d3abb0f6f5

AI-generated root cause summary:
In `net/tipc/trace.c`, `tipc_skb_dump()` unconditionally calls
`msg_destnode(hdr)` at line 74, which reads `hdr->hdr[7]` (bytes 28=E2=80=
=9331) without
checking `msg_short(hdr)`. For short-header TIPC messages (`SHORT_H_SIZE` =
=3D 24
bytes, words 0=E2=80=935), such as the 0-payload FIN message created in
`__tipc_shutdown()` via `tipc_msg_create(..., SHORT_H_SIZE, 0, ...)`,
`tipc_msg_init()` only zeroes and initializes words 0=E2=80=935 and intenti=
onally leaves
words 6 (`orignode`) and 7 (`destnode`) uninitialized. When the
`tipc:tipc_sk_filter_rcv` tracepoint dumps this message in
`tipc_sk_filter_rcv()`, `msg_destnode(hdr)` reads 4 bytes of uninitialized =
skb
tailroom memory and formats them into the trace event string via `scnprintf=
()`.
Unlike `msg_orignode()`, `msg_destnode()` does not check `msg_short()`
internally because `tsk->phdr` keeps `hdr_sz =3D=3D SHORT_H_SIZE` while sti=
ll
storing `peer_node` in word 7 for `tsk_peer_node()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Dd00b329f0=
53c4ed77a7a

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: b4b9771bcbbd ("tipc: enable tracepoints in tipc")

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
BUG: KMSAN: uninit-value in tipc_skb_dump+0x24fc/0x3150 net/tipc/trace.c:74
 tipc_skb_dump+0x24fc/0x3150 net/tipc/trace.c:74
 do_trace_event_raw_event_tipc_sk_class net/tipc/trace.h:207 [inline]
 trace_event_raw_event_tipc_sk_class+0x422/0x6d0 net/tipc/trace.h:188
 __do_trace_tipc_sk_filter_rcv net/tipc/trace.h:228 [inline]
 trace_tipc_sk_filter_rcv net/tipc/trace.h:228 [inline]
 tipc_sk_filter_rcv+0x459f/0x4680 net/tipc/socket.c:2353
 tipc_sk_enqueue net/tipc/socket.c:2465 [inline]
 tipc_sk_rcv+0xd02/0x4c50 net/tipc/socket.c:2517
 tipc_node_xmit+0x2c9/0x1b00 net/tipc/node.c:1708
 tipc_node_xmit_skb+0xc6/0x100 net/tipc/node.c:1776
 __tipc_shutdown+0x1d77/0x2b40 net/tipc/socket.c:598
 tipc_release+0x9a/0x2870 net/tipc/socket.c:642
 __sock_release+0xcc/0x2c0 net/socket.c:733
 sock_close+0x27/0x50 net/socket.c:1527
 __fput+0x682/0xff0 fs/file_table.c:512
 fput_close_sync+0xbe/0x230 fs/file_table.c:618
 filp_close_sync+0x52/0x80 fs/open.c:1632
 __range_close fs/file.c:919 [inline]
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range+0x196a/0x1f60 fs/file.c:954
 __ia32_sys_close_range+0x9a/0xf0 fs/file.c:954
 ia32_sys_call+0x31ed/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:4=
37
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 msg_word net/tipc/msg.h:207 [inline]
 msg_destnode net/tipc/msg.h:638 [inline]
 tipc_skb_dump+0x24f5/0x3150 net/tipc/trace.c:74
 do_trace_event_raw_event_tipc_sk_class net/tipc/trace.h:207 [inline]
 trace_event_raw_event_tipc_sk_class+0x422/0x6d0 net/tipc/trace.h:188
 __do_trace_tipc_sk_filter_rcv net/tipc/trace.h:228 [inline]
 trace_tipc_sk_filter_rcv net/tipc/trace.h:228 [inline]
 tipc_sk_filter_rcv+0x459f/0x4680 net/tipc/socket.c:2353
 tipc_sk_enqueue net/tipc/socket.c:2465 [inline]
 tipc_sk_rcv+0xd02/0x4c50 net/tipc/socket.c:2517
 tipc_node_xmit+0x2c9/0x1b00 net/tipc/node.c:1708
 tipc_node_xmit_skb+0xc6/0x100 net/tipc/node.c:1776
 __tipc_shutdown+0x1d77/0x2b40 net/tipc/socket.c:598
 tipc_release+0x9a/0x2870 net/tipc/socket.c:642
 __sock_release+0xcc/0x2c0 net/socket.c:733
 sock_close+0x27/0x50 net/socket.c:1527
 __fput+0x682/0xff0 fs/file_table.c:512
 fput_close_sync+0xbe/0x230 fs/file_table.c:618
 filp_close_sync+0x52/0x80 fs/open.c:1632
 __range_close fs/file.c:919 [inline]
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range+0x196a/0x1f60 fs/file.c:954
 __ia32_sys_close_range+0x9a/0xf0 fs/file.c:954
 ia32_sys_call+0x31ed/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:4=
37
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 kmem_cache_alloc_node_noprof+0x779/0x1100 mm/slub.c:5165
 kmalloc_reserve+0x25f/0x450 net/core/skbuff.c:628
 __alloc_skb+0x7e4/0xf70 net/core/skbuff.c:737
 alloc_skb_fclone include/linux/skbuff.h:1448 [inline]
 tipc_buf_acquire net/tipc/msg.c:72 [inline]
 tipc_msg_create+0x66/0x5e0 net/tipc/msg.c:104
 __tipc_shutdown+0x1cd1/0x2b40 net/tipc/socket.c:593
 tipc_release+0x9a/0x2870 net/tipc/socket.c:642
 __sock_release+0xcc/0x2c0 net/socket.c:733
 sock_close+0x27/0x50 net/socket.c:1527
 __fput+0x682/0xff0 fs/file_table.c:512
 fput_close_sync+0xbe/0x230 fs/file_table.c:618
 filp_close_sync+0x52/0x80 fs/open.c:1632
 __range_close fs/file.c:919 [inline]
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range+0x196a/0x1f60 fs/file.c:954
 __ia32_sys_close_range+0x9a/0xf0 fs/file.c:954
 ia32_sys_call+0x31ed/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:4=
37
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

CPU: 0 UID: 0 PID: 8134 Comm: syz.0.475 Not tainted syzkaller #0 PREEMPT(la=
zy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D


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
