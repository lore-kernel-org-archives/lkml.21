Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128221;
	b=EaiDb9HvECDqX9jU10nygnk5Kgki4P4igReEc+09NGsA7HPtx96210xfZCZlpD6Or+tQ
	 M5qe0Jpd/fIQ11uwhQUxpse3Bjaz55dkqhyWNa6iLcvh2Hz4xvP0ZH4C9PRMXZBCDhrJ5
	 sSQ4JWuivftSD7AEJmOu2OYYYHNGbdznaj4B8+BwmoQNFL0Z8WpGghrWAAwfS28rtvlt7
	 Dhvon72OYEhd1VTCy5K/mZnD5LvRkssVHmscjNKBFWJC3Z0sM2EVdS5Bqi7pShdIvb01g
	 zFj9BA3oQTVQKGgZ+8GsImFoIgmpqjf7l0w7W+31DodNgyzpcPDJDXOBW0LTIto4bkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128221;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=h9HWdr2lmNLebjUiMuobddwsx5R8w0q39haSNuk+qJY=;
	b=WIWd5AMq4NozrclrY3IjiY2Jrk3a1Y06DGBZ5EWfk6zzHKHOkavMgzOyjLd0Qb8QSMEM
	 cBVTQkXFdqnTkCsIW6LUXvFDr1z20Zthho3qybGACo8Lg315XMdzadv1djhZ1OX8QJLoQ
	 Yzr6ROfNG1xdL/esdLSVgJPa1IIgGr8gRatPfpwd3a/fxU8iYOaBzgr6m4iZtMXyJdFMf
	 zzT8OGCcOz3EI5rcAaf7U09bDBdNFa6AAZtvBl8sCONONaVOuIvV8+qLdEX2AYH3wjDDv
	 oVo+yhWKOnYQfkJgXDKBcEggnZKIt4WUCyRW8ejeL2obU8pwCikC1TVlv771fgSt5Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4982A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-586686806a8so3372039b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:03:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128220; x=1798733020;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h9HWdr2lmNLebjUiMuobddwsx5R8w0q39haSNuk+qJY=;
        b=bsogOuKo1De4QYsEb5M7atlxrHsaJ7Fhsu4b9rgue8j64zB3U5X/+ZGh3ibndrvryf
         ZTzGF9jQAQM1vub8c7qNiZ0F9T5CKktf8i3KVw0bLxHweEIhu3AVqF1kbeSlGajPpTgz
         eas4tIZyRgh9ySBdZsqbolqv89HSSJ8H+Us2QdojbJ4aEw8zNJ1tcgs0AEHjhVrdScWL
         cNVSmoO1QUKeSeP4w3yo2X9aZfpmyoTnxMaOip7VtAvDq8J39JOnFLqs7gbxcQZIdr9S
         9sNd9tb0AxJtH3GNB/Lseuvzgmvfo8z/vesHii+wE+Hy7AGUSVGzKDI0bO1jY6cNiUtU
         ej9w==
X-Forwarded-Encrypted: i=1; AL+hErHHpawGZ45OAOupvDPAQS4Tv2vDQsZujhgoG/YAdsxsVLylzikbZBX3xJw0CLP/ItHBXAnGIiUJsIKbmCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc+PSd9/xXPx9AtTtDByaFIbkD4FuHjkeBlQdZfofylruneA0L
	MO227rBja47bnN8ERjNnXKUIezCNTISijQDB26maSndrdZzfTElmPbZghX+ZscViRTc9PKZm//5
	C0fQ/JiBknusKnmuVy0WpL2Q92dmGw5iBY7HsRhCVMf5yzb5FCN4jU2y4K1o=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6415:b0:4e5:c2b4:33a4 with SMTP id
 5614622812f47-5899d0ae50bmr8030114b6e.50.1798128220319; Thu, 24 Dec 2026
 08:03:40 -0800 (PST)
Date: Thu, 24 Dec 2026 08:03:40 -0800
In-Reply-To: <6b2c25dc.17e21be8.380889.0512.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d425c.c821cf8b.1dec71.0005.GAE@google.com>
Subject: Re: [syzbot] [wireless?] WARNING in __rate_control_send_low (4)
From: syzbot <syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com>
To: andrei.otcheretianski@intel.com, emmanuel.grumbach@intel.com, 
	johannes.berg@intel.com, johannes@sipsolutions.net, 
	linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=13c5a7b5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=f90d88f0a3d2d65f
dashboard link: https://syzkaller.appspot.com/bug?extid=c08a37bdf16a0f4e0e39
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=171ada87580000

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
WARNING: net/mac80211/rate.c:411 at __rate_control_send_low+0x652/0x900 net/mac80211/rate.c:406, CPU#1: dhcpcd-run-hook/6076
Modules linked in:
CPU: 1 UID: 0 PID: 6076 Comm: dhcpcd-run-hook Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:__rate_control_send_low+0x67c/0x900 net/mac80211/rate.c:406
Code: 48 8b 34 24 48 8b 44 24 20 42 0f b6 04 38 84 c0 0f 85 da 01 00 00 8b 0e 4c 89 f7 48 8b 74 24 10 44 8b 44 24 1c 44 8b 4c 24 0c <67> 48 0f b9 3a e9 36 fe ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c
RSP: 0018:ffffc90000a486d8 EFLAGS: 00010246
RAX: 0000000000000000 RBX: 000000000000000c RCX: 0000000000000000
RDX: 00000000ffffffff RSI: 0000000000000000 RDI: ffffffff91f27470
RBP: ffff888142732e20 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000004 R11: 8000000000000100 R12: ffff888142730fc0
R13: ffff8880765a77a8 R14: ffffffff91f27470 R15: dffffc0000000000
FS:  00007fe5e5a32c80(0000) GS:ffff88812322b000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fe5e5c967e8 CR3: 0000000059b08000 CR4: 00000000003526f0
Call Trace:
 <IRQ>
 rate_control_send_low+0x1a7/0x7b0 net/mac80211/rate.c:434
 rate_control_get_rate+0x20b/0x5d0 net/mac80211/rate.c:942
 ieee80211_beacon_get_finish+0x385/0x6c0 net/mac80211/tx.c:5670
 ieee80211_beacon_get_ap+0x19d5/0x20c0 net/mac80211/tx.c:-1
 __ieee80211_beacon_get+0x117f/0x16e0 net/mac80211/tx.c:5948
 ieee80211_beacon_get_tim+0xbd/0x2c0 net/mac80211/tx.c:6090
 ieee80211_beacon_get include/net/mac80211.h:5955 [inline]
 mac80211_hwsim_beacon_tx+0x378/0x820 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2526
 __iterate_interfaces+0x2af/0x5a0 net/mac80211/util.c:774
 ieee80211_iterate_active_interfaces_atomic+0xdb/0x180 net/mac80211/util.c:810
 mac80211_hwsim_beacon+0xaf/0x240 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2562
 __run_hrtimer kernel/time/hrtimer.c:2109 [inline]
 __hrtimer_run_queues+0x3bc/0xa10 kernel/time/hrtimer.c:2166
 hrtimer_run_softirq+0x1e3/0x2e0 kernel/time/hrtimer.c:2183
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
RIP: 0010:unwind_next_frame+0x19cf/0x2550 arch/x86/kernel/unwind_orc.c:-1
Code: 00 00 48 0f bf 03 49 01 c0 49 8d 56 40 4c 89 f7 4c 89 c6 e8 33 0e 00 00 84 c0 0f 84 4e 01 00 00 48 bb 00 00 00 00 00 fc ff df <48> 8b 44 24 10 0f b6 04 18 84 c0 0f 85 7b 08 00 00 40 b5 01 8b 44
RSP: 0018:ffffc900037e7200 EFLAGS: 00000202
RAX: 1ffff920006fce01 RBX: dffffc0000000000 RCX: 0000000000000001
RDX: ffffc900037e72e8 RSI: dffffc0000000000 RDI: ffffc900037e76d0
RBP: 1ffffffff2512675 R08: ffffc900037e76d0 R09: 0000000000000000
R10: ffffc900037e72f8 R11: fffff520006fce61 R12: dffffc0000000000
R13: ffffffff928933ad R14: ffffc900037e72a8 R15: ffffc900037e72f0
 arch_stack_walk+0x11b/0x150 arch/x86/kernel/stacktrace.c:25
 stack_trace_save+0xa9/0x100 kernel/stacktrace.c:122
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:258 [inline]
 slab_post_alloc_hook mm/slub.c:4769 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 kmem_cache_alloc_noprof+0x2b4/0x600 mm/slub.c:5107
 anon_vma_chain_alloc mm/rmap.c:143 [inline]
 anon_vma_clone+0x3b1/0xa20 mm/rmap.c:345
 anon_vma_fork+0x129/0x4d0 mm/rmap.c:407
 dup_mmap+0x7f3/0x1c10 mm/mmap.c:1782
 dup_mm kernel/fork.c:1560 [inline]
 copy_mm+0x2ae/0x640 kernel/fork.c:1613
 copy_process+0x1dbc/0x4380 kernel/fork.c:2348
 kernel_clone+0x2d7/0x940 kernel/fork.c:2837
 __do_sys_clone kernel/fork.c:2979 [inline]
 __se_sys_clone kernel/fork.c:2963 [inline]
 __x64_sys_clone+0x1b6/0x230 kernel/fork.c:2963
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007fe5e5bcc636
Code: 89 df e8 6d e8 f6 ff 45 31 c0 31 d2 31 f6 64 48 8b 04 25 10 00 00 00 bf 11 00 20 01 4c 8d 90 d0 02 00 00 b8 38 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 52 89 c5 85 c0 75 31 64 48 8b 04 25 10 00 00
RSP: 002b:00007ffe6524dc60 EFLAGS: 00000246 ORIG_RAX: 0000000000000038
RAX: ffffffffffffffda RBX: 00007ffe6524dc68 RCX: 00007fe5e5bcc636
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000001200011
RBP: 0000561441f5fe60 R08: 0000000000000000 R09: 0000000000000000
R10: 00007fe5e5a32f50 R11: 0000000000000246 R12: 0000561441f61f70
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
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
