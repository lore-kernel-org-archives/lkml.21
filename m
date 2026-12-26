Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263878;
	b=EkCDlDwwsldw+mSHS/XXIHVLiGmiGe1l6gUAlVXsMYj0+qfToMhlj0LBrM9T16ZKzM8w
	 nN+Ya8FmRIA94PzKwZP1Bs1PDxYOX4m/1LCaxdTaU2Nn1k4nfpeF+vTt8txs8sq7NHfjq
	 hJiFqyc+igmdwjgXAmKNdN0MKGgqgbNUngiaDqEhzJYxcGCgR+7xtF1J8uEJKuV/8iP7I
	 +hJ3wgRM7MspPATp/ePEt4+psn6dmaK7hPjBLj79K2QJ90lVneZI25kQy0CXKYdSyQBTw
	 rIYPmLw78euvIjOrvis5djBpnKaDadYztSt7XSP8q2xRNPZmZeCTsm2ssWRtHDqeOWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263878;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=qhbUajEiFPCSO5gFON/GIsRiSW4NQrQ2k4QUP/wIuNw=;
	b=nL2vSVMeeeO1N3Km6+cuumiACiWVxsLQ4pK3xVG7t87+UoaLcx+h/5Sz2EoLsexqM08P
	 ybsXfu6Rv4VJYEl8kQ9JiK7bH+L3I32R2tnmecwrDk5FWfS69fe7vK1XCHdbI/9H1sjwe
	 gsB73A31TI7tzVjg14kB5ci8m9PsBTj4nz5OWiw9wZAxJ2IHMrlWby68ylyXKgryRBwNQ
	 MF7+JJ97Qplc8h0tb2IJ83eNl3EKCcyJxJarZmzD6Jy7b3A7+tm9Ej4huaGDn6XFU4GIk
	 FbuwiShiQMT860u49H4M2hBzokQaiFhNuNH5oRRExI44GgjvLqvXfbHAiXoT+6HtROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3C8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A3C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso4779856b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:44:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263877; x=1798868677;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhbUajEiFPCSO5gFON/GIsRiSW4NQrQ2k4QUP/wIuNw=;
        b=usgFl9uLn7yoxUzxYJtmLFnPqQbEAG+96HgnH1AmSSFuXMtNWMor6JTibN/8bd2cHx
         mK4S4S2xbdCkzQFRxD9xYtlReW/17k4yg68zB0r0IZ+4r6I7Vi7mkCj+PQu2naPzmLxV
         64353A1A5dLiYZF0b7vs15GVSfJFz2MEGR8NNhJOTpOtmYhS8rYA+DDR1mcRzVghpChJ
         ymTlpgM6pgCxeyxrVDSjGIwrqc+N69+VtZv9o75p5oF6TA68qR/KPgxHlYWyobA/n4WS
         SYGgFjQCVRRaYc8/JS8RLznjp3ZGQv69DuGS22/cyU+XaCln46BzGxvzzqKvRFknfNKw
         lEQw==
X-Forwarded-Encrypted: i=1; AL+hErGQ9lReO12YDBN/N+M5ikv5LOehWtUc0y2lTXZvd/o92iAdfVdYLS9QPUkbVwLoL5zO65WXB8cKKtUkMAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uElW6E7uf377qjVUS0k4aoUvZ+ju+MGUmdWT8LUr81vM8bip3vH
	kbRcFalQUBE2D/jiM/SLNuxRZLXxTVvi+5EMgoHxF5UVjSqSLgEm51pccfwvHm4fFJu/x+qJPya
	ppY+HPZgxL2GlrUbyTe8fyFTnJXlpXrhmCBK8RrZGfx/DrBF5+Npk8xppFi0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4441:b0:587:ee90:1971 with SMTP id
 5614622812f47-589a3a75789mr12615538b6e.62.1798263877555; Fri, 25 Dec 2026
 21:44:37 -0800 (PST)
Date: Fri, 25 Dec 2026 21:44:37 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f5445.c821cf8b.1dec71.0013.GAE@google.com>
Subject: [syzbot] [wireless?] [kasan?] WARNING in kcov_remote_start (7)
From: syzbot <syzbot+a0122b7eb790da415875@syzkaller.appspotmail.com>
To: johannes@sipsolutions.net, kasan-dev@googlegroups.com, kees@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, nogikh@google.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=14174fb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c40cbe7e946dc2ed
dashboard link: https://syzkaller.appspot.com/bug?extid=a0122b7eb790da415875
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1114b66b580000

The issue was bisected by AI to:

commit 261e411bb283d348a6a977cccb5db393594e7695
Author: Aleksandr Nogikh <nogikh@google.com>
Date:   Thu Oct 29 17:36:20 2020 +0000

    mac80211: add KCOV remote annotations to incoming frame processing

reasoning:      https://syzkaller.appspot.com/ai_job?id=68f71e84-36f5-4be3-adaf-c6b5008ff2c2

AI-generated root cause summary:
ieee80211_rx_list() unconditionally calls kcov_remote_start_common() and
kcov_remote_stop(), which may only be used in kernel background threads or while
serving softirq (in_serving_softirq()). However, ieee80211_rx_list() is also
invoked in process context under local_bh_disable() (e.g., via
ieee80211_stop_device() during SIOCSIFFLAGS teardown, or ieee80211_rx_ni()),
where SOFTIRQ_DISABLE_OFFSET is set but SOFTIRQ_OFFSET is not, so in_task()
remains true. When a user task with local kcov enabled reaches this path,
kcov_remote_start() hits WARN_ON(in_task() && kcov_mode_enabled(mode)) and
returns early without modifying current->kcov*, but the subsequent unconditional
kcov_remote_stop() cannot detect the mismatch and proceeds to tear down the
task's own local kcov state, placing its userspace-mapped kcov->area onto the
global kcov_remote_areas[0] pool and dropping its kcov reference prematurely.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a0122b7eb790da415875

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a0122b7eb790da415875@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 261e411bb283 ("mac80211: add KCOV remote annotations to incoming frame processing")

------------[ cut here ]------------
in_task() && kcov_mode_enabled(mode)
WARNING: kernel/kcov.c:912 at kcov_remote_start+0x55b/0x7e0 kernel/kcov.c:912, CPU#1: syz-executor339/6072
Modules linked in:
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor339 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:kcov_remote_start+0x55b/0x7e0 kernel/kcov.c:912
Code: f7 c5 00 02 00 00 0f 84 86 fc ff ff fb e9 80 fc ff ff e8 48 fc 65 0a 41 f7 c5 00 02 00 00 0f 85 67 fc ff ff e9 69 fc ff ff 90 <0f> 0b 90 e8 2d 1a 66 0a 89 c0 48 c7 c7 18 57 0e 95 48 03 3c c5 d0
RSP: 0018:ffffc90003747158 EFLAGS: 00010002
RAX: 8000000000000200 RBX: ffffffff81ca162c RCX: 8000000000000201
RDX: ffff88802af12b80 RSI: ffffffff8eb5a153 RDI: ffffffff8cb053c0
RBP: ffffc90003747410 R08: ffffc90003746f38 R09: 0000000000000020
R10: dffffc0000000000 R11: ffffffff81a4e910 R12: ffff8880b8329718
R13: 0000000000000246 R14: ffff88802af11f80 R15: 0000000000000000
FS:  00005555640b0400(0000) GS:ffff888123244000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f660ebe57b0 CR3: 000000005ee52000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 kcov_remote_start_common include/linux/kcov.h:48 [inline]
 ieee80211_rx_list+0x77e/0x4300 net/mac80211/rx.c:5779
 ieee80211_rx_napi+0x1ad/0x3d0 net/mac80211/rx.c:5822
 ieee80211_rx include/net/mac80211.h:5509 [inline]
 ieee80211_handle_queued_frames+0xe4/0x1d0 net/mac80211/main.c:452
 ieee80211_stop_device+0x3e/0xf0 net/mac80211/util.c:1658
 ieee80211_do_stop+0x1e22/0x2460 net/mac80211/iface.c:805
 ieee80211_stop+0x1ab/0x200 net/mac80211/iface.c:899
 __dev_close_many+0x361/0x6e0 net/core/dev.c:1839
 __dev_close net/core/dev.c:1852 [inline]
 __dev_change_flags+0x3f5/0x820 net/core/dev.c:10095
 netif_change_flags+0x7c/0x1b0 net/core/dev.c:10162
 dev_change_flags+0x128/0x260 net/core/dev_api.c:68
 devinet_ioctl+0x966/0x1c50 net/ipv4/devinet.c:1189
 inet_ioctl+0x42a/0x560 net/ipv4/af_inet.c:1009
 sock_do_ioctl+0x101/0x320 net/socket.c:1326
 sock_ioctl+0x57a/0x7e0 net/socket.c:1447
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f44466f87cb
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007ffd0b5e30a0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000018 RCX: 00007f44466f87cb
RDX: 00007ffd0b5e3220 RSI: 0000000000008914 RDI: 0000000000000005
RBP: 00007ffd0b5e3220 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000005
R13: 000000006b2d273f R14: 00007f4445640000 R15: 0000000000000004
 </TASK>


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
