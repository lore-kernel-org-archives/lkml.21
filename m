Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538795;
	b=xsM61LNCMwkT6vbi0W54pDxEp+vyp/accxcsbFVU/pJ6hmiqiGGspq47WlpsDjtYRjIY
	 wLogLEIEK8JG+791DnFjzFEbbjIUZgf5VmCfh061Sz23o0e1RTOtqesMfvBiMthTKcYBp
	 wEKmcU73guyzWlZmCEkMryHMj2B6VemuTSx+XvDVqr/1GAj+pE5/Fo1JEzBaiPD+ojCmS
	 cpCYMHz2WzQog5nHASQ8GGG7kLZQs1L/+fhJoNYiWj9fOiBo3hIUyjnw3sqpbiIFwMRXr
	 9lNbNZwAH2/KS4uUOBU5QAyUN+jkoo51kWzD+eyljSmhNn0WK5YAUIIN0rxlMz66biQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FcHR+tFSOtpD+lgTeBqUDfbRpWuONPDFqxPaVwszzk4=;
	b=i4JTtJG5V9TBu261581N2O6zEnRxX02xoz9JURSQPn+rGMDGkSe6r5GN3yrJeBfe0RZv
	 ghqoIaonyNuNcVLbsHjkqYPPtn8azTC4ciZk4q/DY5lgMvm0vDLb7WD4buvB7Au1aZ/MY
	 YwRvqOKoTE4ePwsj39+CzYLbnYeNoOiQAmIahRkzzF8xIBUIHhPErcPdI3zDNdATlSD6G
	 4wP0hnkDeg8M/Y1Y3YTNzsepmhMao9eJtwYjkTrr6aF6BZ4aMyuOz0fFNJCMV2y6KYzqh
	 DDnJMquS6Ba1jJ/xjuetShAitR+KeY/dyQPPuIY5vWi6+XlCSlnrOZDALDtlivtkGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ogn4i9N3;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7045606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7045606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ogn4i9N3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2500251a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796538792; x=1797143592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcHR+tFSOtpD+lgTeBqUDfbRpWuONPDFqxPaVwszzk4=;
        b=Ogn4i9N3pGfynlXe9x4bwKZFFYAe4waGiXIXP1LiQ4PykOiQ62aPC0b93Y46JjRFMR
         qcx0Z/o4t5L5MDac5a/0Jg1oaiAb6MLyV3APyoA7xwenUyJbBKvrgRPxyeXGRPOsk3Ok
         bH+wmNlekkQuEtUi8LDoUr3p4b5G7J9bUlxXrn4EFecuZgb4RjRYG06gAI9eRptCJiUE
         0uH9Nr+pldjIfKp+ErJ3JC3X2h4qSJDBedfrtkyRqM0MXGImPTZaKiASFQ/snp7bidoJ
         I4hAGkT879rQ8HQ6qf/+6o4030Qy7wx/bEueOcFVMVY5txvMDQYVgq8FiBVjYJDhZdzK
         D6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538792; x=1797143592;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FcHR+tFSOtpD+lgTeBqUDfbRpWuONPDFqxPaVwszzk4=;
        b=i4p0FBjT+phLB574iAJNTv9bT7Lpk2/kLteJhwnPyeHs2x0ZQDdxpNr21LH5j0b3aR
         k6xEer3mi1Oj1ZR66awOWbNKPcPWsXG0XTi7VMXJ05yRM8SDYQ7dGd0pwZvaL1pjd2RI
         hLju4K7kF1ON07JRb0Y8pnDoOIT9UwXWNgFt+79dIBTBtDqwlfZ+wLjCWxZ1fqzw5PqY
         /WCVUvsGz2AySIjSwaWjHDxf7s2zhJpdSWGtESfIYsF8Md6yMMH/Ey6kX5kblj5FwwFL
         6LkOOQGnxNmGI4CXVj0hIDolnKUbkx+q79K4XwpZkFqfJgWiRPawP2w0Wy02urIQKRT0
         uJ5Q==
X-Forwarded-Encrypted: i=1; AL+hErGBTDBu6r3CwUWl/tT1luaMyIEo43IomWxEBqdqn01c20sLRH6izfshDlsC8HJvksNsocnDOaqilFMcnNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNBruNpLzghmjKPlvGV8Y0OutjAPzXxf9bIAq1oA5IFOLZC66
	E1BY36Oc1NABG8ZXcVBRg7Uu0UgtBfC2bLOUoQl30I9kuwE2pLKJuMM28cOGmLgdMHY=
X-Gm-Gg: AZFdTZcDk8eaLa80NQRhXSJWISnYk6xMM4BBjI95HRIJnIOS0c+lyqU9AJmycPsLeYu
	x17mflb/L3xD+u+SqHQnD4eWiuD+c66SQhgkj9HOdEGCFHzwSULg3CYFcgBUDMlqEiVeZH/UtrJ
	wwdP04c3pBFVVgCPdAxyb6WHlyQqXg4+05Cgd7gRB7Qv9ZCDslhKLCfjCbtdF3GlMWRN/TZzbYz
	XMxvDJaG6bNxHrBFZRPvKtfjh6Ab5uXd2YYruMyqJmy3bGZNvOx4VKJTz2ovWA9rxr8opRVeHWV
	c4rREvY88fbyHJECnY5669WiYIYCd2kcBjiekiYBMoiJMyf7MLdnzlWIdnlnP2jfU5IVzAAAobP
	31J5O9jin2XSLo+Dix4LIb8o4wUd4pvFiQBSdLs9nNhnPJ9OekMBYbN5UQxIu4Atpq5vq2ht1wg
	vO99gdut7MC951Jt98ZV/HBzzQHUxII5OX3HaGjQuFhskQ8ZnsEkysrO4QsAsoI5GYdAreKrJPl
	Ne1AuV3lhcdmUhZdq5mXAGNpZzqp6kLLUhIvkkNcaH7RaQfTHk5jQhzpIpOBBiaOueQexI86Pa9
	Jvg5k4Wq8tdbikHonJQ5
X-Received: by 2002:a05:6402:1cc9:b0:6b8:823:9b4f with SMTP id 4fb4d7f45d1cf-6bcc2258628mr3553099a12.38.1796538792015;
        Sat, 05 Dec 2026 22:33:12 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm17034708a91.6.2026.12.05.22.33.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 22:33:10 -0800 (PST)
Message-ID: <a92b9c06-109c-441b-8dda-57451c51ade4@suse.com>
Date: Sun, 6 Dec 2026 17:03:04 +1030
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in btrfs_writepages
To: Jiaming Zhang <r772577952@gmail.com>, David Sterba <dsterba@suse.com>,
 Nick Terrell <terrelln@fb.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org
References: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 16:50, Jiaming Zhang 写道:
> Hi Linux kernel developers and maintainers,
> 
> We are writing to report a hung-task issue in the Btrfs subsystem,
> reproducible on the latest version of Linux (v7.4-rc5, commit
> fe6ff8d5d675).
> 
> It is triggered by mounting a Btrfs image with zstd compression
> (requiring CAP_SYS_ADMIN to mount) when memory pressure causes workspace
> preallocation to fail,

Test again on the latest for-next.

There is a patch changed the zstd workspace behavior:

btrfs: zstd: use a dedicated hidden max level workspace

> then writing and syncing a file while workspace
> allocation fails again.  Below is the kernel report:
> 
> INFO: task kworker/u10:0:28 blocked in I/O wait for more than 5 seconds.
>        Not tainted 7.4.0-rc5 #62
> Workqueue: writeback wb_workfn (flush-btrfs-78)
> Call Trace:
>   <TASK>
>   context_switch kernel/sched/core.c:5615 [inline]
>   __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
>   __schedule_loop kernel/sched/core.c:7514 [inline]
>   schedule+0x165/0x2b0 kernel/sched/core.c:7529
>   io_schedule+0x80/0xd0 kernel/sched/core.c:8201
>   folio_wait_bit_common+0x6cf/0xce0 mm/filemap.c:1327
>   folio_lock include/linux/pagemap.h:1216 [inline]
>   extent_write_cache_pages fs/btrfs/extent_io.c:2786 [inline]
>   btrfs_writepages+0x96f/0x2540 fs/btrfs/extent_io.c:2965
>   do_writepages+0x32e/0x550 mm/page-writeback.c:2562
>   __writeback_single_inode+0x130/0x1210 fs/fs-writeback.c:1809
>   writeback_sb_inodes+0x93f/0x1860 fs/fs-writeback.c:2120
>   __writeback_inodes_wb+0x111/0x240 fs/fs-writeback.c:2196
>   wb_writeback+0x43f/0xae0 fs/fs-writeback.c:2307
>   wb_check_start_all fs/fs-writeback.c:2433 [inline]
>   wb_do_writeback fs/fs-writeback.c:2480 [inline]
>   wb_workfn+0x983/0x1060 fs/fs-writeback.c:2518
>   process_one_work kernel/workqueue.c:3497 [inline]
>   process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
>   worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
>   kthread+0x38c/0x480 kernel/kthread.c:436
>   ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
>   ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>   </TASK>
> INFO: task repro.out:9443 blocked for more than 5 seconds.
>        Not tainted 7.4.0-rc5 #62
> Call Trace:
>   <TASK>
>   context_switch kernel/sched/core.c:5615 [inline]
>   __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
>   __schedule_loop kernel/sched/core.c:7514 [inline]
>   schedule+0x165/0x2b0 kernel/sched/core.c:7529
>   zstd_get_workspace+0x25a/0x3a0 fs/btrfs/zstd.c:317
>   get_workspace fs/btrfs/compression.c:876 [inline]
>   btrfs_compress_bio+0x2de/0x470 fs/btrfs/compression.c:1021
>   run_delalloc_inline fs/btrfs/inode.c:2323 [inline]
>   btrfs_run_delalloc_range+0x198f/0x2080 fs/btrfs/inode.c:2410
>   writepage_delalloc+0xeee/0x1990 fs/btrfs/extent_io.c:1685
>   extent_writepage fs/btrfs/extent_io.c:2081 [inline]
>   extent_write_cache_pages fs/btrfs/extent_io.c:2834 [inline]
>   btrfs_writepages+0x1363/0x2540 fs/btrfs/extent_io.c:2965
>   do_writepages+0x32e/0x550 mm/page-writeback.c:2562
>   filemap_writeback mm/filemap.c:386 [inline]
>   filemap_fdatawrite_range+0x1a5/0x250 mm/filemap.c:411
>   btrfs_fdatawrite_range fs/btrfs/file.c:3872 [inline]
>   start_ordered_ops fs/btrfs/file.c:1492 [inline]
>   btrfs_sync_file+0x377/0x1240 fs/btrfs/file.c:1574
>   vfs_fsync_range fs/sync.c:186 [inline]
>   vfs_fsync fs/sync.c:200 [inline]
>   do_fsync fs/sync.c:211 [inline]
>   __do_sys_fsync fs/sync.c:216 [inline]
>   __se_sys_fsync fs/sync.c:214 [inline]
>   __x64_sys_fsync+0x12a/0x180 fs/sync.c:214
>   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>   do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
> INFO: task repro.out:10074 blocked for more than 5 seconds.
>        Not tainted 7.4.0-rc5 #62
> Call Trace:
>   <TASK>
>   context_switch kernel/sched/core.c:5615 [inline]
>   __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
>   __schedule_loop kernel/sched/core.c:7514 [inline]
>   schedule+0x165/0x2b0 kernel/sched/core.c:7529
>   wb_wait_for_completion+0x405/0x7b0 fs/fs-writeback.c:227
>   sync_inodes_sb+0x224/0xbc0 fs/fs-writeback.c:3072
>   __iterate_supers+0x24e/0x3d0 fs/super.c:953
>   ksys_sync fs/sync.c:102 [inline]
>   __ia32_sys_sync+0x94/0x100 fs/sync.c:111
>   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>   do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
> 
> Showing all locks held in the system:
> locks held by kworker/u10:0/28: 3, last CPU#1:
>   #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
> rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
>   #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
> rcu_read_lock include/linux/rcupdate.h:849 [inline]
>   #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
> process_one_work kernel/workqueue.c:3462 [inline]
>   #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
> process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
>   #1: ffffc900004ffc40
> ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
> rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
>   #1: ffffc900004ffc40
> ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
> rcu_read_lock include/linux/rcupdate.h:849 [inline]
>   #1: ffffc900004ffc40
> ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
> process_one_work kernel/workqueue.c:3462 [inline]
>   #1: ffffc900004ffc40
> ((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
> process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
>   #2: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
> super_trylock_shared+0x23/0xf0 fs/super.c:642
> locks held by repro.out/10074: 2, last CPU#1:
>   #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
> __super_lock fs/super.c:62 [inline]
>   #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
> super_lock+0x2a7/0x3a0 fs/super.c:124
>   #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
> bdi_down_write_wb_switch_rwsem fs/fs-writeback.c:397 [inline]
>   #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
> sync_inodes_sb+0x208/0xbc0 fs/fs-writeback.c:3070
> 
> Following is the root cause analysis for this issue.  Note that the
> analysis was performed with the assistance of an LLM, and we have tried
> our best to ensure its accuracy.
> 
> The hung-task report triggers because a writeback worker in
> btrfs_writepages() waits forever for a folio lock held by an fsync()
> task.  That fsync() task sleeps permanently in zstd_get_workspace()
> waiting for a zstd compression workspace, while a concurrent sync() task
> blocks waiting for writeback to complete.
> 
> In Btrfs, zstd compression uses scratch memory buffers called workspaces
> managed per filesystem by zstd_workspace_manager.  Higher compression
> levels require larger buffers, so Btrfs protects a single maximum-level
> workspace from reclaim as a fallback that any lower-level request can
> reuse when allocating a new workspace fails.
> 
> Since commit 330f02b136a8 ("btrfs: add workspace manager initialization
> for zstd"), zstd_alloc_workspace_manager() preallocates that fallback
> workspace at mount time, but if allocation fails it only logs a warning
> and still returns 0.  The filesystem then mounts with no maximum-level
> workspace in the pool.
> 
> Later, when zstd_get_workspace() cannot allocate a workspace during
> compressed writeback, it puts the task to sleep in TASK_UNINTERRUPTIBLE
> on zwsm->wait to wait for the fallback workspace.  Because
> zstd_put_workspace() only wakes zwsm->wait when a maximum-level
> workspace is returned, and none exists, nothing ever wakes the task.
> 
> The fsync() task remains asleep forever while holding the folio lock,
> even after memory pressure clears.  This permanently blocks background
> writeback in btrfs_writepages(), sync(), and unmount on that filesystem,
> and triggers a hung-task report.
> 
> To fix this issue, we can fail zstd_alloc_workspace_manager() and return
> the error when preallocating the maximum-level fallback workspace fails,
> ensuring every mounted Btrfs filesystem has the fallback workspace that
> zstd_get_workspace() relies on:
> 
> diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
> index 588d7af2953f..fe0fe3d79ba4 100644
> --- a/fs/btrfs/zstd.c
> +++ b/fs/btrfs/zstd.c
> @@ -196,15 +196,16 @@ int zstd_alloc_workspace_manager(struct
> btrfs_fs_info *fs_info)
>    INIT_LIST_HEAD(&zwsm->lru_list);
>    for (int i = 0; i < ZSTD_BTRFS_MAX_LEVEL; i++)
>    INIT_LIST_HEAD(&zwsm->idle_ws[i]);
> - fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;
> 
>    ws = zstd_alloc_workspace(fs_info, ZSTD_BTRFS_MAX_LEVEL);
>    if (IS_ERR(ws)) {
> - btrfs_warn(NULL, "cannot preallocate zstd compression workspace");
> - } else {
> - set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
> - list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
> + btrfs_err(fs_info, "cannot preallocate zstd compression workspace");
> + kfree(zwsm);
> + return PTR_ERR(ws);
>    }
> + set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
> + list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
> + fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;
>    return 0;
>   }
> 
> 
> The kernel console output, kernel config, and C reproducer are available
> on Google Drive:
> https://drive.google.com/drive/folders/1Rzi0mqFJKhABYjizpImIgFy182RRwk1T?usp=sharing
> 
> Best regards,
> Jiaming Zhang

