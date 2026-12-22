Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926171;
	b=EydeF6jWRuBCBEFMnbrVfbfK2EWJoADr59lRHvRRT4kQKnfYjv9PqkETS+NyEhKRRZBQ
	 /TG0bwnGrOadZLA1HVmD8aE+5QWloN9udSS+3zTYU85Mk82a+U0Dy0TkDux2moRl/N4X2
	 4xa9Uiccee+HLQkAZTWiR6gYoAVbsy99m1GUt0Q9GPYXgy0JyotzlNXjde8IqBfvzwkmU
	 4Zj+EC1d6QtYgMLh8qGEGZ/FlJyfgUfaQ6rx4hKLfUzC7kAVBRO5c5/UzM3F/hcZa5Qfs
	 7oAFnEveY/2C6NXw8wMYWkbpmSSV7DKEzZBywcZZLg89RkSNA6xCeQjLvuk9WOQEC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926171;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Eg8vPR4fo+h9kwOrvHvrVmeiew5MAnHbiAHuccwS4i4=;
	b=ntb/lAFl4C+Z+7bpRekd0jZe1070qa1v0hgv0ZxEne40iK7b0nnu5NEGyw9XmHvfkkoo
	 KlLoLmUFktgaRGiSv2bxJGlsQhmEP3RxycC4iGY14JnuOH4ZLIKpO+RD14w3GDYH7BlSq
	 k1a0nO0HvQD+0CA9B3SozctAjReGp8kEYf57GB3dHr0zQK3uewmONsvnWxgKE8+atkTzL
	 f2vilZTGDb10bhrui2ZM8itKBaL8c5bfepqLekzWSfW2OJiqbMuKcoWoxxtwLPnhNkN7o
	 Ih6ZCA2EhC0+lvDpWnFC/kgpXYozlnRnCv6389CakPxqa6+v/sZJmWAkth2b7Y8Avug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcXSmHEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6245F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcXSmHEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21CF1F000D9;
	Tue, 22 Dec 2026 07:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926171;
	bh=Eg8vPR4fo+h9kwOrvHvrVmeiew5MAnHbiAHuccwS4i4=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=LcXSmHEsDJ23I+SmGQUmNni1KHIYCOkHb/lkbqUJhLYAY7uEcmt6ENPcMD95xJh3A
	 PMkFZkp26XlIf8DnIZfPmNM+U8BSPrv3e1VoL05sQyX83EumHjkHlkM+kvwmHGSqdp
	 RC+fz2l0Owzycr+Hmzjef3DM3IEXMe/N/xvJaG+HNIF6ovFYlaMeXkTFXx9EdC3ZAI
	 b+WD5PITBeJClgDzCwnXnR+CSTu6qiRr1J6i5r1NHbE7Pt11/5HhMrnpvEFL1ntm7I
	 PoIZ+A3rcYPAslKQK2i0ALTFDClJXS8IKdZV63nB3Yncvk2eAuitNx5lTswzSN2uat
	 LIL50tbVVrYrQ==
Message-ID: <e2d50289-43eb-4164-b577-3b5dc8b7e033@kernel.org>
Date: Tue, 22 Dec 2026 15:56:08 +0800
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
Cc: chao@kernel.org
Subject: Re: [syzbot] [f2fs?] WARNING: suspicious RCU usage in
 __f2fs_add_ino_entry
To: syzbot <syzbot+014a7b70788139e6196d@syzkaller.appspotmail.com>,
 jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
References: <6a834262.4d75e56a.c9a88.0002.GAE@google.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <6a834262.4d75e56a.c9a88.0002.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

#syz fix: f2fs: reduce memory footprint of ino management

On 8/18/26 01:18, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    4477a78374a5 Add linux-next specific files for 20260814
> git tree:       linux-next
> console output: https://syzkaller.appspot.com/x/log.txt?x=150bea25580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=9b32a36dd637b06f
> dashboard link: https://syzkaller.appspot.com/bug?extid=014a7b70788139e6196d
> compiler:       Debian clang version 22.1.8 (++20260613092233+e80beda6e255-1~exp1~20260613092250.77), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12d3fa79580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/994c1c8c560e/disk-4477a783.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/cd54543d69ae/vmlinux-4477a783.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/407cdf8f3fc2/bzImage-4477a783.xz
> mounted in repro: https://storage.googleapis.com/syzbot-assets/12687adce9ef/mount_0.gz
>   fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=171cd949580000)
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+014a7b70788139e6196d@syzkaller.appspotmail.com
> 
> =============================
> WARNING: suspicious RCU usage
> syzkaller #0 Not tainted
> -----------------------------
> ./include/linux/radix-tree.h:179 suspicious rcu_dereference_check() usage!
> 
> other info that might help us debug this:
> 
> 
> rcu_scheduler_active = 2, debug_locks = 1
> locks held by kworker/u9:3/5775: 4, last CPU#0:
>  #0: ffff88807f597940 ((wq_completion)f2fs_evict_wq){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
>  #0: ffff88807f597940 ((wq_completion)f2fs_evict_wq){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
>  #0: ffff88807f597940 ((wq_completion)f2fs_evict_wq){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3352 [inline]
>  #0: ffff88807f597940 ((wq_completion)f2fs_evict_wq){+.+.}-{0:0}, at: process_scheduled_works+0x97a/0x1630 kernel/workqueue.c:3470
>  #1: ffffc90003fb7c40 ((work_completion)(&ew->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
>  #1: ffffc90003fb7c40 ((work_completion)(&ew->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
>  #1: ffffc90003fb7c40 ((work_completion)(&ew->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3352 [inline]
>  #1: ffffc90003fb7c40 ((work_completion)(&ew->work)){+.+.}-{0:0}, at: process_scheduled_works+0x97a/0x1630 kernel/workqueue.c:3470
>  #2: ffff8880b863a820 (lock){+.+.}-{3:3}, at: local_lock_acquire include/linux/local_lock_internal.h:46 [inline]
>  #2: ffff8880b863a820 (lock){+.+.}-{3:3}, at: __radix_tree_preload+0x82/0x870 lib/radix-tree.c:334
>  #3: ffff8880338688c8 (&im->ino_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock.h:347 [inline]
>  #3: ffff8880338688c8 (&im->ino_lock){+.+.}-{3:3}, at: __set_ino_bitmap fs/f2fs/checkpoint.c:781 [inline]
>  #3: ffff8880338688c8 (&im->ino_lock){+.+.}-{3:3}, at: __f2fs_add_ino_entry+0x14c/0x830 fs/f2fs/checkpoint.c:842
> 
> stack backtrace:
> CPU: 0 UID: 0 PID: 5775 Comm: kworker/u9:3 Not tainted syzkaller #0 PREEMPT(full) 
> Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 07/24/2026
> Workqueue: f2fs_evict_wq f2fs_evict_inode_work
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  lockdep_rcu_suspicious+0x140/0x1d0 kernel/locking/lockdep.c:6938
>  radix_tree_deref_slot include/linux/radix-tree.h:179 [inline]
>  __set_ino_bitmap fs/f2fs/checkpoint.c:784 [inline]
>  __f2fs_add_ino_entry+0x782/0x830 fs/f2fs/checkpoint.c:842
>  f2fs_record_inode_state fs/f2fs/inode.c:877 [inline]
>  f2fs_evict_inode_work+0xa1/0x120 fs/f2fs/inode.c:887
>  process_one_work kernel/workqueue.c:3387 [inline]
>  process_scheduled_works+0xc3d/0x1630 kernel/workqueue.c:3470
>  worker_thread+0xa47/0xfb0 kernel/workqueue.c:3551
>  kthread+0x38b/0x480 kernel/kthread.c:436
>  ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
>  ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>  </TASK>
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
> If you want syzbot to run the reproducer, reply with:
> #syz test: git://repo/address.git branch-or-commit-hash
> If you attach or paste a git patch, syzbot will apply it before testing.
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

