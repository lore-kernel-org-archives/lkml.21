Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055389;
	b=vAnJrGtL90HJse0T3NxNG93GPmqo7gQluNzbMfGa7/zxjoK0LT/NEEb5NkX7arCewcEB
	 FpdbwmRptKTjoZbaT6nPv1uanL0ON+KCSvU3GThZjiC+nvHI3DPMlXqOGJtmWzKfz9u51
	 mzUXBP/CRyGaI887N9+1GsUk7O0kNmdCFw8Z4YZoD75drW+hSoeBCWJMfzij9hCXcKsBV
	 cExD7sZ45Ds2w41rWV3KDrdCm1fTvdta0lu80iKVOURnAOZh/Q7qRN2/ouxuWgcQabub8
	 kibmAiKkhKq3CzaWuVLh9EiCDDpyp1s6IVZW8fb5go3505N7qtdc8S/g0J+K5xoiCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055389;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8fAGnVdUUqXNUZIxHOQfEqxn6PZYMiwAacCKCOUe9go=;
	b=ar9vqZBCc89L8twQWq8es0IF6dPcO1G2x1BVGtR4BXw2WY+KAVNPQrgLoQj9sYkgldkT
	 4B6Tje1+3n40JjS3xjEZRoirwkjK83sctQyM6g92sAcgquNTRVxKzkFhcyDfhjpasmJnM
	 638oQGaTphCYv9yYqQRlOxUvMmuuepxjeg6beeSeZTSYRyYRMvy6/NPYnkrfUO6cQzCPF
	 FEiCAsO8Zjw9VxtBDDW16OiU+DUpieDgK1XW15UC54tlBtGklGiN31v/+X+JKrgZcU3tk
	 87X4XML0RP2prJA8T9WlzfwFX6x4LT6j0Xss1im4so1rzvTkpXOUFlZPZzZ8+1J+vIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F20D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F20D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-866a9a463aeso82688a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:49:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055388; x=1798660188;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fAGnVdUUqXNUZIxHOQfEqxn6PZYMiwAacCKCOUe9go=;
        b=Rl6lUV1C3EnAhqkbjnxalg9bWCap/Mg+f4gVSPdjg35Bsl7zUO/07Nqp4Oq3nUzvgV
         lpjPT/VEG7NwP9jtrZ+vImCj50Kec2BbCFtdpAeYDoBozReeVpDdm4E/IQQ5f7NdJPIH
         VKiE+g+LX1ABqNcA+4rp5VAfPYk9EvXU/DmC+XHizvfFA2DJIyIaS4jQol+p3BRJ6KqO
         Mq1nwrX01FzvsEzDOtaDNsLO8aa8h4ofy5MVAfVoIwsOd9DZB6Sh7BlgN+van0kyYFHH
         X+pwUq6c3cgBxRuFMi0fbpwqPgZsjkLUHUKw2lsedE5tqwPs4N+Mr4N4iUPLIeO2JK6b
         VDOw==
X-Forwarded-Encrypted: i=1; AL+hErGTi/a+d/O/DM8LsIEloaGJpcN9yIaszREmKmZ30eRFmaUssZRgJRGo18+spINRB0uHM8kolZXLIuMRXoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ1MVzPIfUjvq2/9HCbBfOz7uVtJoi6WwPi6CWESiKqwzqjVT7
	i+rbuvQbd23JhAjozq8JnO4GUg6s4zHk7G93Ud8zc2pC4tTV4RfOR9XgyVhIXaouxJO+W4M+UM/
	iUy5Kyn26JJinF/nEGMY1wuFuImALXgkcAEvtvVNkthsuWUES5GdoVk+3oes=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5198:b0:567:c44d:c1fa with SMTP id
 5614622812f47-5899c4c0459mr5812282b6e.16.1798055388504; Wed, 23 Dec 2026
 11:49:48 -0800 (PST)
Date: Wed, 23 Dec 2026 11:49:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c25dc.17e21be8.380889.0512.GAE@google.com>
Subject: [syzbot] [wireless?] WARNING in __rate_control_send_low (4)
From: syzbot <syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com>
To: andrei.otcheretianski@intel.com, emmanuel.grumbach@intel.com, 
	johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    64d0b2eb8742 Merge branch 'wait-tail-only'
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=16bcfe4b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=745ec80abea45127
dashboard link: https://syzkaller.appspot.com/bug?extid=c08a37bdf16a0f4e0e39
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/002a10b00eae/disk-64d0b2eb.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/0b0eec72020f/vmlinux-64d0b2eb.xz
kernel image: https://storage.googleapis.com/syzbot-assets/21a9b1c1d409/bzImage-64d0b2eb.xz

The issue was bisected by AI to:

commit 1d2d350bbf4a1ba6cef5e3dbb63c66da11814d9a
Author: Andrei Otcheretianski <andrei.otcheretianski@intel.com>
Date:   Mon Oct 14 09:04:28 2013 +0000

    mac80211: respect rate mask in TX

reasoning:      https://syzkaller.appspot.com/ai_job?id=d0429e63-0b3c-49f4-92ec-d7adc522f8dc

AI-generated root cause summary:
A zero legacy bitrate mask (sdata->rc_rateidx_mask[NL80211_BAND_2GHZ] == 0) can
be configured and left active for an AP interface on band 0, causing
__rate_control_send_low() to find no matching rate during beacon generation and
trigger WARN_ONCE. First, nl80211_parse_tx_bitrate_mask() accepts a zero-length
NL80211_TXRATE_LEGACY attribute (setting legacy = 0) whenever HT/VHT/HE/EHT MCS
masks are non-empty on that band. Second, ieee80211_set_bitrate_mask() skips its
basic-rate overlap check when deflink (sdata->vif.bss_conf) is inactive, ignores
link_id for MLO interfaces, and does not validate masks for non-current bands,
while writing sdata->rc_rateidx_mask[i] for all bands. Third,
ieee80211_start_ap() never invokes ieee80211_check_rate_mask() (and
ieee80211_check_rate_mask() itself returns early without resetting the mask if
basic_rates is 0). When ieee80211_beacon_get_finish() later passes
txrc.rate_idx_mask == 0 to rate_control_get_rate() -> rate_control_send_low() ->
__rate_control_send_low(), every bitrate is skipped and WARN_ONCE fires with
rate_mask 0x0.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c08a37bdf16a0f4e0e39

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 1d2d350bbf4a ("mac80211: respect rate mask in TX")

------------[ cut here ]------------
no supported rates for sta (null) (0xffffffff, band 0) in rate_mask 0x0 with flags 0x0
WARNING: net/mac80211/rate.c:411 at __rate_control_send_low+0x652/0x900 net/mac80211/rate.c:406, CPU#0: pr/ttyS0/35
Modules linked in:
CPU: 0 UID: 0 PID: 35 Comm: pr/ttyS0 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:__rate_control_send_low+0x67c/0x900 net/mac80211/rate.c:406
Code: 48 8b 34 24 48 8b 44 24 20 42 0f b6 04 38 84 c0 0f 85 da 01 00 00 8b 0e 4c 89 f7 48 8b 74 24 10 44 8b 44 24 1c 44 8b 4c 24 0c <67> 48 0f b9 3a e9 36 fe ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c
RSP: 0018:ffffc900000078f8 EFLAGS: 00010246
RAX: 0000000000000000 RBX: 000000000000000c RCX: 0000000000000000
RDX: 00000000ffffffff RSI: 0000000000000000 RDI: ffffffff91b092f0
RBP: ffff888056253300 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000004 R11: 0000000000000100 R12: ffff888056250fa0
R13: ffff88807c338668 R14: ffffffff91b092f0 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff8881235e0000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055557a498a38 CR3: 0000000075638000 CR4: 00000000003526f0
DR0: 0000000000000008 DR1: 0000000004000007 DR2: 0000000000000004
DR3: 0000000000000008 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Call Trace:
 <IRQ>
 rate_control_send_low+0x1a7/0x7b0 net/mac80211/rate.c:434
 rate_control_get_rate+0x20b/0x5d0 net/mac80211/rate.c:942
 ieee80211_beacon_get_finish+0x385/0x6c0 net/mac80211/tx.c:5670
 __ieee80211_beacon_get+0xe2b/0x1920 net/mac80211/tx.c:-1
 ieee80211_beacon_get_tim+0xbd/0x2c0 net/mac80211/tx.c:6084
 ieee80211_beacon_get include/net/mac80211.h:5937 [inline]
 mac80211_hwsim_beacon_tx+0x378/0x820 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2512
 __iterate_interfaces+0x2af/0x5a0 net/mac80211/util.c:775
 ieee80211_iterate_active_interfaces_atomic+0xdb/0x180 net/mac80211/util.c:811
 mac80211_hwsim_beacon+0xaf/0x240 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2548
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x3bc/0xa10 kernel/time/hrtimer.c:2136
 hrtimer_run_softirq+0x1e3/0x2e0 kernel/time/hrtimer.c:2153
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0xc6/0x220 kernel/softirq.c:786
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:1062
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:__raw_spin_unlock_irqrestore include/linux/spinlock_api_smp.h:211 [inline]
RIP: 0010:_raw_spin_unlock_irqrestore+0x47/0x80 kernel/locking/spinlock.c:221
Code: f7 e8 0d 95 93 f5 f7 c3 00 02 00 00 74 05 e8 00 5b c0 f5 9c 58 a9 00 02 00 00 75 29 f7 c3 00 02 00 00 74 01 fb bf 01 00 00 00 <e8> 64 77 84 f5 65 48 8b 05 6c 7d b2 08 48 85 c0 74 18 5b 41 5e c3
RSP: 0018:ffffc90000ab7ca8 EFLAGS: 00000206
RAX: 0000000000000006 RBX: 0000000000000206 RCX: 8000000000000001
RDX: 0000000000000000 RSI: ffffffff8e692f96 RDI: 0000000000000001
RBP: ffffc90000ab7e18 R08: ffffffff919e76bf R09: 1ffffffff233ced7
R10: dffffc0000000000 R11: fffffbfff233ced8 R12: 0000000000000002
R13: ffff888020aa9f40 R14: ffffffff9c031fc0 R15: dffffc0000000000
 nbcon_emit_one kernel/printk/nbcon.c:1165 [inline]
 nbcon_kthread_func+0x724/0x8d0 kernel/printk/nbcon.c:1271
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
----------------
Code disassembly (best guess):
   0:	48 8b 34 24          	mov    (%rsp),%rsi
   4:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   9:	42 0f b6 04 38       	movzbl (%rax,%r15,1),%eax
   e:	84 c0                	test   %al,%al
  10:	0f 85 da 01 00 00    	jne    0x1f0
  16:	8b 0e                	mov    (%rsi),%ecx
  18:	4c 89 f7             	mov    %r14,%rdi
  1b:	48 8b 74 24 10       	mov    0x10(%rsp),%rsi
  20:	44 8b 44 24 1c       	mov    0x1c(%rsp),%r8d
  25:	44 8b 4c 24 0c       	mov    0xc(%rsp),%r9d
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	e9 36 fe ff ff       	jmp    0xfffffe6a
  34:	89 d9                	mov    %ebx,%ecx
  36:	80 e1 07             	and    $0x7,%cl
  39:	80 c1 03             	add    $0x3,%cl
  3c:	38 c1                	cmp    %al,%cl
  3e:	0f                   	.byte 0xf
  3f:	8c                   	.byte 0x8c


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
