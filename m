Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080523;
	b=3XiSqn2Xy+4ZeybQzPzTJZqSa9uorLTK5OC6J1jWSH+EXJxqYdJEODvL8kjO+fXgwlm7
	 23aHPitZQqlpGjyLeU3SBGFcSMX31T0BP+HlAIuNNxYXV1TAMYTEQF3tE5bdoub1nJFVj
	 LPIsItqpCl0RBuHFxFzeMzB+j11h/wZ8zlUOA+ldl9/llrkw8CraRvmgIyj8NEWSI9wmi
	 jKbWyNSu/kYwAUvCdAK/LczZVTRes9oVy0Tcv9gNFcxrbYB70w5ARukwRiI7qDmkianGM
	 A1DqEuT7cLj/Fzjk/FHoA6B5kOYEPLWGMEIpDSbUe3RTytFiQ3pJfh2iwXkRK8CiJIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080523;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=iSL1wRR5mTGglB42gs2D45re3Blm8P0cKnCxYXo/KF4=;
	b=XL7663Y40XO7jjzMBYR0dynwoGUCHj+2HKCRFRVRZBFuibkxVEyIS0e7K6iUrX2nFFpq
	 hsHqxlJ4UBiW01B4I3EZKqaw4WaQLS6f5a49u46oGLnZjl9cxRs/uh4HMVbz/G3e2bgO5
	 zR7m6yQSPh9URs7rs1aCs7b/Z6PexF8bLrJD8c0d71V808vNnVsBKmDYOyDef5CVNqQs2
	 Ww55qqNQm5o6tNS4rG7aHJpO99N60HQSWrM+3tQigj+3pS3MThFXZ1M3KPWVrFBgiYgr7
	 gPiEkulrmirJvBEbBwgwLnMSS9Ns9RQCyGg2bUdwKpnfyuHPIfaobXPsgaTGJKZ+TXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A707E606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A707E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86680491f52so2264362a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:48:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080521; x=1798685321;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iSL1wRR5mTGglB42gs2D45re3Blm8P0cKnCxYXo/KF4=;
        b=ZEX92OSvT1EEb22jEVHmqhR+ZwlcVhj0G+Ttm4gA3osye0TkxWuu385r8UGhPdKvbH
         FOhpFlKMd8oUotX2Cb7hS8yK1NTioNh8Ey6Oaxv7HtdtUmNR8PVsOnQQK567h+04ajhx
         IDAtiCNiXC/lGMDIgb+Wu4zf3+91i5e/BsOqvT+jOx5qFRWC9GTMsZNE2MXl3ymwzxEh
         yULa14k+kVZVgmWg3Jm1gDkFxITRrtJqyFff4Rv2F2/UQRoJleuh8vY7PjNxb/SkU+7n
         CKTrrX3hue9VlEfOesCxxA7qsr52Lk44gqnreNxLrY9sBcwS8SHoFijo5U9sM6JmeZ1s
         rYQg==
X-Forwarded-Encrypted: i=1; AL+hErENslJInHq8BiMYvlXFyG+fxJRLj66KsK2fxiLuBfcXpL8InBqjdMEWJaqJiRBuFv3Ix2It7fk2h/SW4Sw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdQ/tGdKML6shlvY3QAcYEXeOiVbdfbdAyPY6KZc3DrAplzSsx
	FaXeshKTMf7Sn26vcuZJR7ypPhQDAn83PP6AOp9hfKA8pLZtp2i9pdkQ1HrU3fFVR/IGDArHImt
	bRj8W0XzUQHEh7+p21A1KMhAAj3/RyUgB4uY2GgdZo0vFcgRIDraJX/mCVYU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c137:b0:586:85aa:f250 with SMTP id
 5614622812f47-5899cabccd6mr6844088b6e.30.1798080521731; Wed, 23 Dec 2026
 18:48:41 -0800 (PST)
Date: Wed, 23 Dec 2026 18:48:41 -0800
In-Reply-To: <6b2c6891.730ae3bf.1c51ce.003a.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c8809.649a30c8.2d8e6e.0529.GAE@google.com>
Subject: Re: [syzbot] [wireless?] WARNING in mac80211_hwsim_tx (3)
From: syzbot <syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com>
To: johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, ryder.lee@mediatek.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11749773580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8b2efacf5ef9ffd2
dashboard link: https://syzkaller.appspot.com/bug?extid=aff609de9ebd785bf4b2
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13eb48ed580000

The issue was bisected by AI to:

commit d5edb9ae8d568745f893c5c5fa3837d85311b131
Author: Felix Fietkau <nbd@nbd.name>
Date:   Tue Mar 14 09:59:53 2023 +0000

    wifi: mac80211: mesh fast xmit support

reasoning:      https://syzkaller.appspot.com/ai_job?id=cd3c5066-8075-42be-96fa-581cb90a7276

AI-generated root cause summary:
On mac80211 drivers that implement legacy .sta_add/.sta_remove callbacks instead
of .sta_state (such as non-MLO mac80211_hwsim), a mesh peer station added
without NL80211_STA_FLAG_AUTHENTICATED remains in IEEE80211_STA_NONE with
sta->uploaded == false and uninitialized sta->sta.drv_priv (sp->magic == 0).
Such a station can still be installed as an active mesh path's next_hop via
NL80211_CMD_NEW_MPATH/SET_MPATH (mesh_path_fix_nexthop()), and
mesh_fast_tx_cache() caches the path without checking sta->uploaded or
WLAN_STA_AUTHORIZED (unlike ieee80211_check_fast_xmit()). On subsequent frames,
ieee80211_mesh_xmit_fast() calls __ieee80211_xmit_fast() with this unuploaded
sta; ieee80211_queue_skb() returns false because ieee80211_get_txq() rejects
!sta->uploaded, causing execution to fall through to ieee80211_tx_frags().
Unlike __ieee80211_tx(), ieee80211_tx_frags() does not clear control.sta when
!sta->uploaded, so it passes the unuploaded station directly to drv_tx(),
triggering WARN_ON(sp->magic != HWSIM_STA_MAGIC) in mac80211_hwsim_tx().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=aff609de9ebd785bf4b2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")

------------[ cut here ]------------
sp->magic != HWSIM_STA_MAGIC
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 [inline], CPU#2: syz-executor171/6109
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:255 [inline], CPU#2: syz-executor171/6109
WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 at mac80211_hwsim_tx+0x1f18/0x2a20 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2262, CPU#2: syz-executor171/6109
Modules linked in:
CPU: 2 UID: 0 PID: 6109 Comm: syz-executor171 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:258 [inline]
RIP: 0010:hwsim_check_sta_magic drivers/net/wireless/virtual/mac80211_hwsim_main.c:255 [inline]
RIP: 0010:mac80211_hwsim_tx+0x1f18/0x2a20 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2262
Code: b6 58 1b 89 de e8 58 e9 7c fa 84 db 0f 85 e5 ee ff ff e8 3b ef 7c fa c7 44 24 38 0f 00 00 00 e9 0c ff ff ff e8 29 ef 7c fa 90 <0f> 0b 90 e9 7b e5 ff ff 48 8b 44 24 10 48 05 88 04 00 00 48 89 44
RSP: 0018:ffffc900031bef58 EFLAGS: 00010293
RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000201
RDX: ffff888025d90000 RSI: ffffffff87924b8f RDI: 0000000000000005
RBP: ffff88804e09ad58 R08: 000000006d537749 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000000 R12: 0000000000000000
R13: ffffc900031bf110 R14: ffff88806c982d80 R15: ffff88804c60adc0
FS:  0000000000000000(0000) GS:ffff88809519e000(0063) knlGS:000000005676b3c0
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 00000000ff870000 CR3: 00000000692b9000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 drv_tx net/mac80211/driver-ops.h:38 [inline]
 ieee80211_tx_frags+0x5c9/0xa70 net/mac80211/tx.c:1810
 __ieee80211_xmit_fast+0x834/0x2b70 net/mac80211/tx.c:3896
 ieee80211_mesh_xmit_fast+0xbc1/0x1260 net/mac80211/mesh.c:824
 __ieee80211_subif_start_xmit+0xb36/0x16a0 net/mac80211/tx.c:4484
 ieee80211_subif_start_xmit+0xf8/0x7c0 net/mac80211/tx.c:4741
 __netdev_start_xmit include/linux/netdevice.h:5501 [inline]
 netdev_start_xmit include/linux/netdevice.h:5510 [inline]
 xmit_one net/core/dev.c:4078 [inline]
 dev_hard_start_xmit+0x121/0x760 net/core/dev.c:4094
 __dev_queue_xmit+0x1bef/0x48d0 net/core/dev.c:5114
 dev_queue_xmit include/linux/netdevice.h:3502 [inline]
 packet_xmit+0x24b/0x320 net/packet/af_packet.c:277
 packet_snd net/packet/af_packet.c:3176 [inline]
 packet_sendmsg+0x32f4/0x5020 net/packet/af_packet.c:3208
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 sock_write_iter+0x560/0x5d0 net/socket.c:1267
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:672
 ksys_write+0x1f8/0x250 fs/read_write.c:724
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf7ec4fbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000ff8737e0 EFLAGS: 00000246 ORIG_RAX: 0000000000000004
RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 00000000ff87392c
RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
----------------
Code disassembly (best guess):
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0x8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	c3                   	ret
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8
