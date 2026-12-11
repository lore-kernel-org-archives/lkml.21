Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990756;
	b=i+f8DS1MONqlNT6vZeEac3tE+ljNPyOh1jzaIejJ6Gx4UKaH244qbKabXv3d42w5dDqW
	 BJ+ykEbH/mWhmuiUwrDNRTkCS4SC4QHmDJg691xmfX39RfAGTvh7ydkd7z31E+1UiWpeO
	 wmXRrncspKhT3JV6Ip74qETrPb+EqgyIHSdPfSvVkcJv5omxog+poRnxpjmcfPWifDbGD
	 G8km6sPBgDGNDFwkmXRaFDHCt76s2vA2LW/vtaZXN0iy7FCFxFpZls/i8/LzWts53Ud8f
	 bVA6x1tJI8bI6KE5WcWRNs6Uh0rs66RviGagfYv0U2ujFpT/xmxg/QPjCW9ocvjpKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
	b=cS3ygv5J9Auz6tkkIVchQs34Cw11sTks5T+yLMX/OBW0Sw5BBIJ5MKd0nwdSKPT25STq
	 Vi4pXKYAtiO6XQnwH8m60bpxvK7RUaqlDtqaM9cokMV5usBU8KmqE0SfWVPwS+xriG+Hd
	 kjNtgKK+zOw7CProS617b9C9UCnGAkLtAI/T81TSu/9U1w4NwEL1onbPW24Wa4cmrP6aO
	 P/tMClrvP1onmnuNuqnD2tscTWwnWRziLTq9C7I0i+/lKxc8pISNOys0pK33KhWu72kmZ
	 UJzvWE3XE4HppzniXOyjIF4t8g/hDSDW8HZ/fWjCN2ENR+b35eW8hJQ9svl1SmgvXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CykzJqmD;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918C4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CykzJqmD
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so827195a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990754; x=1797595554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
        b=CykzJqmDtZZD60x16r9exOkVh/Lik9QL83n9DK+j2MVKktkdxA4bgzAK/yb4kRpgr2
         7mh8lBzLiIuPH3UYTNZm3NQM8EbirM8KUzh3fBgtzxp4CjWHmXRby3Vth1YN2v6ppdmf
         ikJvHS/Qj71edVTMjQ+r6Pm6RFYjK+rOy42wxvwkwIjWOqxIUT0PGTLpuulc02CYLWGq
         i8ZPvGKfTA7RZgSRZqxGbT42/9stbfUdAlyAgSwS2s8tGKegW+cQDUAqkG84KDdr7H4l
         j7n23Yw6TLPws8LtJ2z1qno86/lwpdD9Es7zaD4a4eeAZkE6XoDVKOSJfBvGZsknOlKA
         aj1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990754; x=1797595554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
        b=sJTqdXKaTwqYhxYAAiRi+9LTbLGczq0VnxDjtya6zpnGr751kLCBAkJevA8MLCeJHr
         7BZV1usVgXl3dSKbbIu6eP9UxJimrTbAh+/dzlAOT95xFhE4UP0QnXmjqEmef7ecWa6A
         R9cvXaCVXiZoHgAPLqrEQIrOfx1SjYmsP5cKD44aTH+fVsjP2wvUJXA5H26wuiVttW3c
         GYoo/IVc8u+TvuefeoPZcPRpMS+VdPFQ5FLyNI9yaA6LTc3J3qtr/teAwkpPFrKgf4CR
         +Bkwadm3YvAqLCWa4dCK1p2C1BfXWlZ+kqmyp0KhKw7oBd5k9oXUpa9X28+vLamK3qUB
         lCQA==
X-Forwarded-Encrypted: i=1; AL+hErGu03Jmzsj9trlWx0UmYQWjgl+hySYreL9WMvjLOArn1/QQistwcow838EsXDvr7fahFQiIuZzcm2s0bvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1zQzDuzLC0pyMkk5jGaV/w1lcqWmdF+qD3MniHNwJaHvl+fSY
	20aAwLetXS7FxOurM6Y3pAsQJV07O+QrSUUawmpW5lATgcyHwgfWkSfP
X-Gm-Gg: AZFdTZdb7l1wpW1fSVcZwVZE/iozU+5r9aMXOvGvCawcExF9y6B82YlpDWgMv8g1i3H
	2vhxnqM6tAuMf8umNstBTNaxtvg21VRFWjMhrpA+S5+UF/qSGTPzja/Awm9xOPKRPGnHR08RUrQ
	zPdi5o8AuutPlq9ZvYforxPMketFCtuLSJbfRN1oQXLPjM4g3a8WJdaQafgTrNyBPbFR+Lh4O/8
	gXspOgXXyH9srNY8ay14ALntxCiNsGdFNRl+ba8i2+6fbqjhHX7uTvujJuMCH/RGlfXuhofwgUC
	gGoFYRmZOF1v+a7cCR47jGlKKsXCcuhGy9jfKJqpOireC8aP0I3IQgifYfpvoHTuadISo0/K0sW
	yoRRbem/xhW2SJnnKPK0ir+5kHcCaqVHu2fedFTjfT7D1C+EDBTrEs+0waFV2IGOSh/N+kES6UK
	gub4rPtZm45D/CZkMjQclCPAtV7cViUm0xvwFVoyWBzmx+hLuZdqKSiisW4al2b/0MmFSGe0xh8
	mu20wu+yCrCWf+IbcChpl+SvVwBXMUk5Jcx9gI5sYGN+jTa/kQ0rR86N3ZwJWH6yGkWnn5PTT+w
	XzWIOROXebSCUdCFvSBd8U89X3dYKlc0vDb19zJFr0Vy0fiFzMFBfeLHmJk6BD7BGB7Am6QlmnN
	jMW7WgS2covZ13bno92Dr4WjUCfMKt8OaxXbD2HXkHoXh+vZiwsZbSm1+rDale7BdNFrC6tpI6y
	Gs2LVTbEYEKSeRKBjchAQ2J+M/FMXrHEru8AugiNUlRsxlC9hSl/AbGdc1r/qIkxw=
X-Received: by 2002:a05:6402:c6c3:20b0:6bc:6c5c:c785 with SMTP id 4fb4d7f45d1cf-6c16c6c69f1mr1006613a12.7.1796990753778;
        Fri, 11 Dec 2026 04:05:53 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda206csm661268a12.8.2026.12.11.04.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:05:53 -0800 (PST)
Message-ID: <18525572-c2ae-4464-a193-8c5f6050d566@gmail.com>
Date: Fri, 11 Dec 2026 13:05:52 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [mm?] INFO: rcu detected stall in __dentry_kill
To: syzbot <syzbot+f8ccdac0a7eede0e1ae5@syzkaller.appspotmail.com>,
 akpm@linux-foundation.org, hannes@cmpxchg.org, jackmanb@google.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com,
 surenb@google.com, syzkaller-bugs@googlegroups.com, vbabka@kernel.org,
 ziy@nvidia.com
References: <69a69eb7.a70a0220.135158.0008.GAE@google.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <69a69eb7.a70a0220.135158.0008.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 3/3/26 09:41, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    2f9339c052bd Merge tag 'spi-fix-v7.0-rc1' of git://git.ker..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=17ee2d5a580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=af6ed0125ed44356
> dashboard link: https://syzkaller.appspot.com/bug?extid=f8ccdac0a7eede0e1ae5
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
> 
> Unfortunately, I don't have any reproducer for this issue yet.
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/80058c3aa6af/disk-2f9339c0.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/b80f7bb94c82/vmlinux-2f9339c0.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/2aca3560fd76/bzImage-2f9339c0.xz
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+f8ccdac0a7eede0e1ae5@syzkaller.appspotmail.com
> 
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> rcu: 	Tasks blocked on level-0 rcu_node (CPUs 0-1): P10337/1:b..l P10386/1:b..l
> rcu: 	(detected by 1, t=10503 jiffies, g=42749, q=1178 ncpus=2)
> task:syz.1.1104      state:R  running task     stack:26792 pid:10386 tgid:10385 ppid:5832   task_flags:0x40054c flags:0x00080002
> Call Trace:
>  <TASK>
>  context_switch kernel/sched/core.c:5295 [inline]
>  __schedule+0xfee/0x60e0 kernel/sched/core.c:6907
>  preempt_schedule_common+0x42/0xc0 kernel/sched/core.c:7091
>  preempt_schedule_thunk+0x16/0x30 arch/x86/entry/thunk.S:12
>  __raw_spin_unlock include/linux/spinlock_api_smp.h:169 [inline]
>  _raw_spin_unlock+0x3e/0x50 kernel/locking/spinlock.c:186
>  spin_unlock include/linux/spinlock.h:389 [inline]
>  zap_pte_range mm/memory.c:1959 [inline]
>  zap_pmd_range mm/memory.c:2021 [inline]
>  zap_pud_range mm/memory.c:2049 [inline]
>  zap_p4d_range mm/memory.c:2070 [inline]
>  unmap_page_range+0x152f/0x4840 mm/memory.c:2091
>  unmap_single_vma+0x153/0x240 mm/memory.c:2133
>  unmap_vmas+0x295/0x590 mm/memory.c:2171
>  exit_mmap+0x1ef/0xa30 mm/mmap.c:1302
>  __mmput+0x12a/0x410 kernel/fork.c:1174
>  mmput+0x67/0x80 kernel/fork.c:1197
>  exit_mm kernel/exit.c:581 [inline]
>  do_exit+0x78a/0x2aa0 kernel/exit.c:959
>  do_group_exit+0xd5/0x2a0 kernel/exit.c:1112
>  get_signal+0x1ec7/0x21e0 kernel/signal.c:3034
>  arch_do_signal_or_restart+0x91/0x770 arch/x86/kernel/signal.c:337
>  __exit_to_user_mode_loop kernel/entry/common.c:64 [inline]
>  exit_to_user_mode_loop+0x86/0x4a0 kernel/entry/common.c:98
>  __exit_to_user_mode_prepare include/linux/irq-entry-common.h:226 [inline]
>  syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:256 [inline]
>  syscall_exit_to_user_mode include/linux/entry-common.h:325 [inline]
>  do_syscall_64+0x668/0xf80 arch/x86/entry/syscall_64.c:100
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f663f59c799
> RSP: 002b:00007f6640521028 EFLAGS: 00000246 ORIG_RAX: 000000000000001c
> RAX: fffffffffffffffc RBX: 00007f663f815fa0 RCX: 00007f663f59c799
> RDX: 0000000000000017 RSI: ffffffffffff0005 RDI: 0000000000000000
> RBP: 00007f663f632bd9 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f663f816038 R14: 00007f663f815fa0 R15: 00007ffe16d21cd8
>  </TASK>
> task:syz.3.1088      state:R  running task     stack:26216 pid:10337 tgid:10337 ppid:5827   task_flags:0x40064c flags:0x00080001
> Call Trace:
>  <TASK>
>  context_switch kernel/sched/core.c:5295 [inline]
>  __schedule+0xfee/0x60e0 kernel/sched/core.c:6907
>  preempt_schedule_irq+0x50/0x90 kernel/sched/core.c:7234
>  irqentry_exit+0x17b/0x670 kernel/entry/common.c:239
>  asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:697
> RIP: 0010:__sanitizer_cov_trace_pc+0x3f/0x70 kernel/kcov.c:217
> Code: 05 12 a9 00 01 ff 00 74 1b f6 c4 01 74 07 a9 00 00 ff 00 74 05 e9 d1 30 88 09 8b 82 54 16 00 00 85 c0 74 f1 8b 82 30 16 00 00 <83> f8 02 75 e6 48 8b 8a 38 16 00 00 8b 92 34 16 00 00 48 8b 01 48
> RSP: 0000:ffffc90004ba7188 EFLAGS: 00000246
> RAX: 0000000000000000 RBX: ffffea0001354c80 RCX: ffffffff827e8e11
> RDX: ffff888020f90000 RSI: ffffffff827e8b0d RDI: ffff888020f90000
> RBP: 0000000000000000 R08: 0000000000000001 R09: 0000000000000000
> R10: 0000000000000001 R11: 0000000000000000 R12: 0000000000000001
> R13: 0000000001640274 R14: 0000000000000000 R15: 0000000002b60289
>  __update_page_owner_free_handle.isra.0+0x6d/0x4d0 mm/page_owner.c:284
>  __reset_page_owner+0x93/0x190 mm/page_owner.c:321
>  reset_page_owner include/linux/page_owner.h:25 [inline]
>  __free_pages_prepare mm/page_alloc.c:1433 [inline]
>  free_unref_folios+0xaea/0x1790 mm/page_alloc.c:3040
>  folios_put_refs+0x53c/0x840 mm/swap.c:1002
>  folio_batch_release include/linux/pagevec.h:101 [inline]
>  shmem_undo_range+0x5e5/0x1570 mm/shmem.c:1149
>  shmem_truncate_range mm/shmem.c:1277 [inline]
>  shmem_evict_inode+0x39e/0xbd0 mm/shmem.c:1407
>  evict+0x3c2/0xad0 fs/inode.c:846
>  iput_final fs/inode.c:1966 [inline]
>  iput.part.0+0x605/0xf50 fs/inode.c:2015
>  iput+0x35/0x40 fs/inode.c:1981
>  dentry_unlink_inode+0x2a1/0x490 fs/dcache.c:467
>  __dentry_kill+0x1d0/0x600 fs/dcache.c:670
>  finish_dput+0x76/0x480 fs/dcache.c:879
>  dput.part.0+0x456/0x570 fs/dcache.c:928
>  dput+0x1f/0x30 fs/dcache.c:920
>  __fput+0x519/0xb40 fs/file_table.c:477
>  task_work_run+0x150/0x240 kernel/task_work.c:233
>  exit_task_work include/linux/task_work.h:40 [inline]
>  do_exit+0x829/0x2aa0 kernel/exit.c:971
>  do_group_exit+0xd5/0x2a0 kernel/exit.c:1112
>  get_signal+0x1ec7/0x21e0 kernel/signal.c:3034
>  arch_do_signal_or_restart+0x91/0x770 arch/x86/kernel/signal.c:337
>  __exit_to_user_mode_loop kernel/entry/common.c:64 [inline]
>  exit_to_user_mode_loop kernel/entry/common.c:98 [inline]
>  __exit_to_user_mode_prepare include/linux/irq-entry-common.h:226 [inline]
>  irqentry_exit_to_user_mode_prepare include/linux/irq-entry-common.h:270 [inline]
>  irqentry_exit_to_user_mode include/linux/irq-entry-common.h:339 [inline]
>  irqentry_exit+0x1f8/0x670 kernel/entry/common.c:219
>  asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:618
> RIP: 0033:0x4021000
> RSP: 002b:0000000000000009 EFLAGS: 00010246
> RAX: 0000000000000000 RBX: 00007f8bdda15fa0 RCX: 00007f8bdd79c799
> RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000001
> RBP: 00007f8bdd832bd9 R08: 0000000000000002 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f8bdda16038 R14: 00007f8bdda15fa0 R15: 00007ffe5ae86398
>  </TASK>
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> 
> 
> ---
> This report is generated by a bot. It may contain errors.
> See https://goo.gl/tpsmEJ for more information about syzbot.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
> 
> syzbot will keep track of this issue. See:
> https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
> 
> If the report is already addressed, let syzbot know by replying with:
> #syz fix: exact-commit-title
> 
> If you want to overwrite report's subsystems, reply with:
> #syz set subsystems: new-subsystem
> (See the list of subsystem names on the web dashboard)
> 
> If the report is a duplicate of another one, reply with:
> #syz dup: exact-subject-of-another-report
> 
> If you want to undo deduplication, reply with:
> #syz undup
#syz dup: INFO: rcu detected stall in handle_softirqs (3)

This report has the same root cause as the referenced bug. A delayed TAPRIO
hrtimer callback causes advance_sched() to replay every missed schedule
entry in a single interrupt. When processing one entry takes longer than
its interval, the callback cannot catch up and the CPU remains in the
hrtimer interrupt, starving RCU.

The different task and top-level function named in this report only show
where the RCU stall was observed. They do not indicate a separate root
cause.

The common fix is commit 7a48731e43e3 ("net/sched: taprio: do not replay
missed entries in advance_sched()"). The December retest used the net tree,
which did not contain this fix.

-- 
Krystian Kaniewski
