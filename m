Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829897;
	b=ugzikIGAsNRlBffWUmW2CkL+sdyO0ro4KgQcxQGezE6/nRrn4UXX/acKWZA/V2PrnO7O
	 ZqLOb94uct+C/AIZXroFM/oq5+nrR133sQe9wNxZhOU9N7t3MUQreyFleGfO0NGfLlsxp
	 8YtseStlxPoF5C/VGQHn9WQQIez3IfCg8tmbTUrv4KEkY9sWvEmt78CgtTQhXIvggJvVA
	 2i1jKTrUXvYwzYQ3kyMibnKON0gb5HVXYSMB67yabrEDGq2en9bCnC7fTZmg5JzilkWQS
	 jz+cNngq4fIQ3WKpJXLWmPwJEysRR+OTdNpVeZhbdKGAqyfMX0Qb/aiI7aJZcrUs7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829897;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=yNkLK1wGW8o2einEvUKS+ALsN200k7ukCaE30Pdm3PY=;
	b=DDklIDYC0s4VjM98SIeyHsQpflqPz3/02KoikfXfpi5x3CS0asiruJbCUSfVifIF6JEt
	 2C6JNPibK4xKUgum2kuCpPrNLnnXE1h6UaEEieoXCdpFnch5P3nyf+E/Pd1emqec3IngU
	 o8aeZbULyjoVpcJIBurxKUU0mt8XtG1lvn7lp/kiRhm6lyqroR0Y0OCSr87QJvsqi/gpG
	 PYYMlYtIRiBXkVdpicvO0o4Yc6XeQ2wxZwkzYkwPDuDUrfBA3TWhUXh7a5fK3pQbANLi7
	 elHmKibxgOeQqhyB/TRZ8MqWjxRrnkXw7gJF2smECSGmceCuv09mW+4mGuFBxtyh11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F753606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F753606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fc242db57so3289091b6e.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:11:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829896; x=1798434696;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yNkLK1wGW8o2einEvUKS+ALsN200k7ukCaE30Pdm3PY=;
        b=dpwhDuLiKKBsu4FVvVCWtxWhW9krxE5HWzScO418VQRuFECZh2WrvQuceG+YbbbzCY
         j4vl+bi0zAv5yCWVe3FDmbabKborWofhZxK6ZjIfFG/FLe7/qfRj/CXDx/+QWwrHMZc/
         5vWPPvMnnRbNfhzBsbXGk5/9zE9idZZuZFWVChV370ilTZ/Rq+V1RIlrAmmH38OArDs3
         HtAkYHk7CUsXwzIWtQib4UUa6XfHcZDPBf0XtH1S1TMlbpCcXRD/fHZw22ZDG/5TZcoq
         lyHcDjMUs6g00vF6jlceG0XkTtygT3cFz7aex7ba4E9MMqADJM0ZOf4QznKALM56O56A
         PESg==
X-Forwarded-Encrypted: i=1; AL+hErFwMnSkeoQYxj2b25nTZxkTjvRMn/U9VEQ0i6sBWDM09zJ2s4Ig+Y1gWyocFhgXTrBBE6BIxo2YlTZNnX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVmzhbBYNkEboa+ma3P8xQartE6G6o4MEvDGWL+chhzYoScnSm
	WpQMVRoX2u1ZF+OWJDObnGwPqutdae1QJ7HHZuV6N5Sybm8FUZEJeUNUB3tjvhs3EV1NMHYAdtH
	7fZmZWtdNYWukbLqHzpSkryRE32fp/zn2clWt13i02q4JyjhYbsbBnaJUGvI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2207:b0:57f:8573:1da2 with SMTP id
 5614622812f47-5856877ab50mr5001810b6e.1.1797829896492; Sun, 20 Dec 2026
 21:11:36 -0800 (PST)
Date: Sun, 20 Dec 2026 21:11:36 -0800
In-Reply-To: <6ab386e1.e8212013.2d060.0006.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b28b508.730ae3bf.1c51ce.0015.GAE@google.com>
Subject: Re: [syzbot] [wireless?] BUG: workqueue lockup in reg_todo
From: syzbot <syzbot+b733a65a200ab7aa2cbe@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@google.com, horms@kernel.org, 
	johannes@sipsolutions.net, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=111081ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=b733a65a200ab7aa2cbe
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11331f9b580000

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b733a65a200ab7aa2cbe@syzkaller.appspotmail.com

bridge0: received packet on bridge_slave_0 with own address as source address (addr:e6:e4:ec:fd:46:44, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source address (addr:e6:e4:ec:fd:46:44, vlan:0)
BUG: workqueue lockup - pool cpus=0 node=0 flags=0x0 nice=0 stuck for 30s!
Showing busy workqueues and worker pools:
workqueue events: flags=0x100
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=6 refcnt=7
    in-flight: 4885:reg_todo for 30s
    pending: 2*nsim_dev_hwstats_traffic_work, psi_avgs_work, vmstat_shepherd, drm_fb_helper_damage_work
workqueue events_unbound: flags=0x2
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=4 refcnt=5
    in-flight: 1807:toggle_allocation_gate for 6s ,13:nsim_dev_trap_report_work for 9s
    pending: nsim_dev_trap_report_work, flush_memcg_stats_dwork
workqueue events_power_efficient: flags=0x82
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=2 refcnt=3
    in-flight: 50:gc_worker for 30s
    pending: fb_flashcursor
workqueue events_dfl_long: flags=0x2
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=2 refcnt=3
    pending: 2*defense_work_handler
workqueue mm_percpu_wq: flags=0x108
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=1 refcnt=2
    pending: vmstat_update
workqueue writeback: flags=0x4a
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=1 refcnt=2
    in-flight: 911:wb_workfn for 91s
workqueue mld: flags=0x40108
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=1 refcnt=3
    pending: mld_dad_work
    inactive: mld_dad_work
workqueue bat_events: flags=0x6000a
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=1 refcnt=8
    in-flight: 1764:batadv_tt_purge for 16s
    inactive: batadv_mcast_mla_update, batadv_purge_orig, batadv_dat_purge, batadv_bla_periodic_work
pool 2: cpus=0 node=0 flags=0x0 nice=0 hung=30s workers=6 idle: 1163 10 1194 4886 11
pool 8: cpus=0-1 flags=0x4 nice=0 hung=2s workers=9 idle: 1179 42 14 61
Showing backtraces of busy workers in stalled worker pools:
pool 2:
task:kworker/0:4     state:R  running task     stack:0     pid:4885  tgid:4885  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events reg_todo
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __local_bh_enable_ip+0x16c/0x234 kernel/softirq.c:480
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 __alloc_skb+0x1c8/0x610 net/core/skbuff.c:700
 alloc_skb include/linux/skbuff.h:1391 [inline]
 alloc_uevent_skb+0x78/0x1ec lib/kobject_uevent.c:289
 uevent_net_broadcast_untagged lib/kobject_uevent.c:326 [inline]
 kobject_uevent_net_broadcast+0x2d4/0x53c lib/kobject_uevent.c:410
 kobject_uevent_env+0x518/0x944 lib/kobject_uevent.c:611
 call_crda net/wireless/reg.c:575 [inline]
 reg_query_database+0x2b8/0x514 net/wireless/reg.c:1131
 reg_process_hint_core net/wireless/reg.c:2747 [inline]
 reg_process_hint+0x1b8/0x9d4 net/wireless/reg.c:3094
 reg_process_pending_hints net/wireless/reg.c:3187 [inline]
 reg_todo+0x1cc/0x848 net/wireless/reg.c:3278
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
net_ratelimit: 156056 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source address (addr:aa:aa:aa:aa:aa:0c, vlan:0)
