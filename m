Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365223;
	b=a1nKR/hvigSDWfPJqWOdaHuDiMECCGdHItcr+PrJGVCQ9cuw88Fwlte7Df8fyaakbKue
	 nMGe2O/TsWwmIlRTXqOZsrvcG5ysdEJi9AMfDnZMrSena4oEpylnsP+wAV9AvhNYqnMbr
	 6RiIGJ9BZUHqFogbLb+u9X0j8AMWq4jHAivoLFWk1+H0WM18q90SAtDYt2K/mO4c/a1K0
	 OosLWTQ+7Ztn5KzvPenUt7jOtmrwtgt7PUvjig2+89fg77mR41Auw+V3oulE/T7h7fN7l
	 rkJn0LURxXGmLSHXIu/MyNLx6E4Fe5pqBgaKwCFSlCQG3HMgynpCckABZBswcaSj/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365223;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7DKix3tncyOLHQ6INdLUDNF+9h5/dvLC2hyYqKNvEQg=;
	b=TFxCTlAiYVbMYBaRaQCvUoGlNTBi/DUVBOkfDoJLU8JEHJGJeN5MZcvzXtGOrqErFVQj
	 ouqabtJLfWtJz8p9zphEgWcctOc7m5Zu0EzE5ObroPIoViN0o+gcUqaDks2wZhVhgy543
	 iHbXtcIQnLCjLsWfT1085ROoKGBs0OB6xWY31XZNXx2G5abwUitnVW1+Cg2vB6Y7o5j6q
	 EhnvOtgUSsAQUttjNL1lZij7WMQ7WPVfofDNPVQAO+3emQDV+wR/iTKDtTg14cU6cWOzv
	 S0KqXofglnobaKR/6GCV0Sw+Zd0TxafDgpOSX+XaNgaZv5DN4cYCzLXd7DWDWYE1euw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B13606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-586319a7a83so2105274b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:53:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365221; x=1798970021;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7DKix3tncyOLHQ6INdLUDNF+9h5/dvLC2hyYqKNvEQg=;
        b=dVXhTCQnd9xss8BvT0Fyek7g2nqQfxwxUQytUa/WQQpj3lVe0b+r+0HX+3gVnIri0h
         BJT2SeOgqcUjANeQesoV84sBG0V1Z29ZhKsXh9rOtbU9l3PghZ04VBNqdhD1UxBwkXx8
         0f6EaUQIzZ+tj62b+LXVLFb2vXuksj/TSaGAFIVkkz3MnIWkYYVuIT7w4sdrKTdLJ29k
         1ykcT4B7s3fIs3jdPR5/kYk02/PKWGf4ulqdAQs3vjyFv6AxekIn3emcnJCU0/1ycMz3
         AaYdfMq13HaD8wAKb9S22Yn/VfCa9asreNC66l1LVPBYHB2pMDQJwLA/kfWzTd5q/8/U
         /TZg==
X-Forwarded-Encrypted: i=1; AL+hErGA/rlrHCI4U1MFQ+9K/bMlbmR2ahNDhy9cxg9kVP65ZB1qmtj9W81iTRDx6zwl9GrttosUkRxihy+mDLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7y3qG0QAmd8C3rneuohhRD5NqvP47O2/5YsBFOY0ebd+/Ofpb
	Va8CAnNPJqLugR3yy3vIvla8WOshV4tguLAvnBPHLYSnFoldaXT4zzk5kdwPFua9teVdD6zcdgm
	QpkQFfva3qJQ7MgzXcz8dur9xU9bfnDZ7hk3n/GSqFY8hL0ws0RWyay9oWcs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1388:b0:581:b833:6c7f with SMTP id
 5614622812f47-589a3972e49mr15371388b6e.55.1798365221171; Sun, 27 Dec 2026
 01:53:41 -0800 (PST)
Date: Sun, 27 Dec 2026 01:53:41 -0800
In-Reply-To: <6707f07f.050a0220.64b99.001b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30e025.61d2ff64.2be1a.001d.GAE@google.com>
Subject: Re: [syzbot] [wireless?] INFO: task hung in cfg80211_event_work (4)
From: syzbot <syzbot+5506b2556159a1ab6923@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@google.com, greearb@candelatech.com, 
	johannes@sipsolutions.net, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, lizhi.xu@windriver.com, 
	netdev@vger.kernel.org, nogikh@google.com, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=111d1fea580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=5506b2556159a1ab6923
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1188d039580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15bb5187580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d69a14993349/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1e5ad6b8b12d/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/58bcbfa0dea3/bzImage-a79543c1.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+5506b2556159a1ab6923@syzkaller.appspotmail.com

INFO: task kworker/u8:18:3310 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:18   state:D stack:25160 pid:3310  tgid:3310  ppid:2      task_flags:0x4208060 flags:0x00080000
Workqueue: cfg80211 cfg80211_event_work
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7846
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 class_wiphy_constructor include/net/cfg80211.h:7065 [inline]
 cfg80211_event_work+0x27/0x40 net/wireless/core.c:491
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Showing all locks held in the system:
locks held by kworker/u8:0/13: 4, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888056800958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_constructor include/net/cfg80211.h:7065 [inline]
 #2: ffff888056800958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_work+0xb4/0x430 net/wireless/core.c:595
 #3: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
locks held by ktimers/0/17: 4, on CPU#0:
 #0: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #1: ffff8880b8424c08 (psi_seq){-...}-{0:0}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #2: ffff8880b8424860 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #2: ffff8880b8424860 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_lock_callback kernel/softirq.c:942 [inline]
 #2: ffff8880b8424860 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_action_common+0xc5/0x600 kernel/softirq.c:992
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by rcub/0/19: 1, last CPU#1:
 #0: ffffffff8f7c7008 (rcu_state){+.+.}-{0:0}, at: rcu_boost kernel/rcu/tree_plugin.h:1230 [inline]
 #0: ffffffff8f7c7008 (rcu_state){+.+.}-{0:0}, at: rcu_boost_kthread+0x30d/0x4c0 kernel/rcu/tree_plugin.h:1255
locks held by khungtaskd/42: 1, on CPU#1:
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x2e/0x180 kernel/locking/lockdep.c:6870
locks held by kworker/u8:2/47: 3, on CPU#1:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000b87c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000b87c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000b87c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000b87c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888020eae310 (&devlink->lock_key#3){+.+.}-{4:4}, at: nsim_dev_trap_report_work+0x57/0xca0 drivers/net/netdevsim/dev.c:834
locks held by kworker/u8:3/49: 7, on CPU#1:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000bb7c40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000bb7c40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000bb7c40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000bb7c40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: cpus_read_batch_lock kernel/jump_label.c:190 [inline]
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: class_cpus_read_batch_lock_constructor kernel/jump_label.c:203 [inline]
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: static_key_enable+0x2d/0x70 kernel/jump_label.c:310
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: jump_label_lock kernel/jump_label.c:27 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: jump_label_batch_lock kernel/jump_label.c:167 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: class_jump_label_batch_lock_constructor kernel/jump_label.c:181 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: __static_key_enable+0xd0/0x690 kernel/jump_label.c:293
 #4: ffffffff8f665018 (text_mutex){+.+.}-{4:4}, at: arch_jump_label_transform_apply+0x17/0x30 arch/x86/kernel/jump_label.c:147
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __pte_offset_map+0x29/0x200 mm/pgtable-generic.c:302
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by kworker/u8:4/298: 8, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900041c7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900041c7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900041c7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc900041c7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888026a48310 (&devlink->lock_key#5){+.+.}-{4:4}, at: nsim_dev_trap_report_work+0x57/0xca0 drivers/net/netdevsim/dev.c:834
 #3: ffff8880568c7920 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #3: ffff8880568c7920 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report drivers/net/netdevsim/dev.c:787 [inline]
 #3: ffff8880568c7920 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report_work+0x1e0/0xca0 drivers/net/netdevsim/dev.c:847
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
 #5: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by kworker/u8:6/1171: 3, last CPU#1:
 #0: ffff88801def5940 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801def5940 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801def5940 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801def5940 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90004d5fc40 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90004d5fc40 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90004d5fc40 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90004d5fc40 ((work_completion)(&(&ifa->dad_work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff90c3f5d8 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_net_lock include/linux/rtnetlink.h:134 [inline]
 #2: ffffffff90c3f5d8 (rtnl_mutex){+.+.}-{4:4}, at: addrconf_dad_work+0x123/0x16e0 net/ipv6/addrconf.c:4285
locks held by kworker/u8:7/1187: 4, on CPU#0:
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90004e7fc40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90004e7fc40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90004e7fc40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90004e7fc40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff8f7c0ee0 (rcu_callback){....}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffffffff8f7c0ee0 (rcu_callback){....}-{0:0}, at: kvfree_rcu_bulk+0x6d/0x180 mm/slab_common.c:1595
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: class_rcu_constructor include/linux/rcupdate.h:1224 [inline]
 #3: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: unwind_next_frame+0x8f/0x2550 arch/x86/kernel/unwind_orc.c:495
locks held by kworker/u8:10/1295: 2, on CPU#0:
 #0: ffff888032605940 ((wq_completion)udp_tunnel_nic){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888032605940 ((wq_completion)udp_tunnel_nic){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888032605940 ((wq_completion)udp_tunnel_nic){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888032605940 ((wq_completion)udp_tunnel_nic){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000520fc40 ((work_completion)(&(&utn->work)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000520fc40 ((work_completion)(&(&utn->work)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000520fc40 ((work_completion)(&(&utn->work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000520fc40 ((work_completion)(&(&utn->work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
locks held by kworker/u8:11/1394: 3, on CPU#1:
 #0: ffff88801bef8940 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bef8940 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bef8940 ((wq_completion)netns){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bef8940 ((wq_completion)netns){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900054afc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900054afc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900054afc40 (net_cleanup_work){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc900054afc40 (net_cleanup_work){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff90c306a0 (pernet_ops_rwsem){++++}-{4:4}, at: cleanup_net+0xf5/0x810 net/core/net_namespace.c:684
locks held by kworker/u8:12/1395: 6, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900054cfc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900054cfc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900054cfc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc900054cfc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff8880259c0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_constructor include/net/cfg80211.h:7065 [inline]
 #2: ffff8880259c0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_work+0xb4/0x430 net/wireless/core.c:595
 #3: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by kworker/u8:15/3124: 6, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000cf37c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000cf37c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000cf37c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000cf37c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff8880543d0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_constructor include/net/cfg80211.h:7065 [inline]
 #2: ffff8880543d0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_work+0xb4/0x430 net/wireless/core.c:595
 #3: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #5: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by kworker/u8:16/3126: 6, on CPU#1:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000cdc7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000cdc7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000cdc7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000cdc7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88801d7c4310 (&devlink->lock_key#4){+.+.}-{4:4}, at: nsim_dev_trap_report_work+0x57/0xca0 drivers/net/netdevsim/dev.c:834
 #3: ffff888024a3b520 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #3: ffff888024a3b520 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report drivers/net/netdevsim/dev.c:787 [inline]
 #3: ffff888024a3b520 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report_work+0x1e0/0xca0 drivers/net/netdevsim/dev.c:847
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
 #5: ffff88801bc40d58 (&n->list_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #5: ffff88801bc40d58 (&n->list_lock){+.+.}-{3:3}, at: get_partial_node_bulk mm/slub.c:3916 [inline]
 #5: ffff88801bc40d58 (&n->list_lock){+.+.}-{3:3}, at: __refill_objects_node+0x89/0x5b0 mm/slub.c:7488
locks held by kworker/u8:17/3137: 2, on CPU#1:
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcaa940 ((wq_completion)kvfree_rcu_reclaim){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000cee7c40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000cee7c40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000cee7c40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000cee7c40 ((work_completion)(&(&krcp->krw_arr[i].rcu_work)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
locks held by kworker/u8:18/3310: 3, last CPU#1:
 #0: ffff88801def6940 ((wq_completion)cfg80211){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801def6940 ((wq_completion)cfg80211){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801def6940 ((wq_completion)cfg80211){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801def6940 ((wq_completion)cfg80211){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000d357c40 ((work_completion)(&rdev->event_work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000d357c40 ((work_completion)(&rdev->event_work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000d357c40 ((work_completion)(&rdev->event_work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000d357c40 ((work_completion)(&rdev->event_work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff8880259c0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_constructor include/net/cfg80211.h:7065 [inline]
 #2: ffff8880259c0958 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_event_work+0x27/0x40 net/wireless/core.c:491
locks held by kworker/u8:19/3313: 5, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000d367c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000d367c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000d367c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000d367c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888025776310 (&devlink->lock_key#6){+.+.}-{4:4}, at: nsim_dev_trap_report_work+0x57/0xca0 drivers/net/netdevsim/dev.c:834
 #3: ffff8880580b9120 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #3: ffff8880580b9120 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report drivers/net/netdevsim/dev.c:787 [inline]
 #3: ffff8880580b9120 (&nsim_trap_data->trap_lock){+.+.}-{3:3}, at: nsim_dev_trap_report_work+0x1e0/0xca0 drivers/net/netdevsim/dev.c:847
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by kworker/u8:20/3325: 8, on CPU#1:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000d207c40 ((linkwatch_work).work){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000d207c40 ((linkwatch_work).work){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000d207c40 ((linkwatch_work).work){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000d207c40 ((linkwatch_work).work){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff90c3f5d8 (rtnl_mutex){+.+.}-{4:4}, at: linkwatch_event+0xe/0x60 net/core/link_watch.c:313
 #3: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #4: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #5: ffff888052c60470 (&tb->tb6_lock){+...}-{3:3}, at: spin_lock_bh include/linux/spinlock_rt.h:90 [inline]
 #5: ffff888052c60470 (&tb->tb6_lock){+...}-{3:3}, at: __ip6_ins_rt net/ipv6/route.c:1399 [inline]
 #5: ffff888052c60470 (&tb->tb6_lock){+...}-{3:3}, at: ip6_route_add+0xdd/0x1d0 net/ipv6/route.c:3997
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #6: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
 #7: ffffffff90c9c148 (nl_table_lock){++++}-{3:3}, at: netlink_lock_table net/netlink/af_netlink.c:450 [inline]
 #7: ffffffff90c9c148 (nl_table_lock){++++}-{3:3}, at: netlink_broadcast_filtered+0x88/0x1060 net/netlink/af_netlink.c:1563
locks held by kworker/u8:21/3372: 3, on CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000d1a7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000d1a7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000d1a7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000d1a7c40 ((work_completion)(&(&nsim_dev->trap_data->trap_report_dw)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88801da12310 (&devlink->lock_key#2){+.+.}-{4:4}, at: nsim_dev_trap_report_work+0x57/0xca0 drivers/net/netdevsim/dev.c:834
locks held by kworker/u8:22/3397: 3, on CPU#0:
 #0: ffff88802eac5140 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88802eac5140 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88802eac5140 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88802eac5140 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
