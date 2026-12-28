Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482468;
	b=dYu5qIckmDL86xeEHot+805SuobjP/n8kvcI/fZFG+Gv9RgoDENG8htKmA3bKFP9vcp3
	 Cvni+iGFqQqsKabzPO6J/MvQdbv/5vB8qrBnR6AXbDYKdaaDE5kJgOBTzBMiW4+azLCvH
	 SudbQ9QrewdOASX6KLl6pGRsGmjshbaDfycz1qOhkraQdJkGKu5QV0i0VsJ/d7JBZYw7e
	 HPii3q299LBKBxAFCynkYDQLxG+6Gz9Ol58rbc+LC+Pr3PbFQWdXhhp7twqtUZpZLajDR
	 BSxasiQHGkrU1rlumUntYw7J51jY2SBsHk6mGtCTJibNbO72XubrcZEqsKStBE+t/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482468;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=+US8OkAPHhhtJnrUAZ5shWSPxAhx5udq/mc7bMUvAtY=;
	b=MaeTXJqnH8lTGIYBCqgVWg5fzI/4wxosX44dHrdEUjhJ7OiB9HJcVf0FRdKPjOdQ04Kq
	 VE4hms0aSmX7L5EcjUdLetPaRGFgivrTjWaqExbFNO0xHivDiuNJsODi6PRhQv5OF54SQ
	 hbJsWt6S6Az45vYecQh0zOORvNsylZ5brqx3+wZs46nbPgdXEuXgrKEvn3KW9tb02pfgY
	 uKJiM5v+C3fIQ/dscMHjoO+qkwZLl2hCOE8vo0Rh1U9HDfj6MwKbU9oVSTOFr8jbMMnt5
	 GEFzq+7IyuLF3ipJlEVZ7UTd8WS3PTrZXKMsBAG5pyDfXo/Fyq1lsNiXeIxrp+yriGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E540606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E540606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58c1a07f9e7so2658513b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:27:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482467; x=1799087267;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+US8OkAPHhhtJnrUAZ5shWSPxAhx5udq/mc7bMUvAtY=;
        b=Z3lq0gpIXzxBDCnQtBLrYUPL2gfkPyd6pOUUBZGiFCeSq+LYOeav1c/Ap0BQzcOdQx
         u5BJQzJ9faYc9AUaqLJy7ugU2Uta4MewZGEuRpCk7blvDYWe7+It43wcrqiY6tGYUypS
         Qf9EZNFJ7nUhvrfuFPqsPtH//geKZlivQP1cwtMIO84wnwDXdliIUlmHoazn3jDnWVdn
         6NheHpNotrKOLTeo39cfAOywUZhVHPGp1bDOa8aIJV53OYtfO+tnY9VEuoVa6oIGy2rT
         7BBzvv6ckg+RX1VuMuAu/jrmuj6d9LNr2Jhaly97RZqOIvvKk+YtnVWVe/vCFZHwlGRP
         rs+Q==
X-Forwarded-Encrypted: i=1; AL+hErH5qzDYCJyKSKNDn2d3bBZ0TgxsiC5WnUTA8tZsPLhoGKg1IlVmBhOpvz48vqyG6ZYAaL2YmyFHHSAIxc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAnuv1sUK3olcNIpK3WhUPIHwA8cNwbpvqd0dw5RGcVgEBNrqU
	/SOPOWaUIC27l0lGW6Dt3KoSFBtK7mmthi7RNkY8eRvN2aC2DlZdmEPV6OYpUGpgPEqc4rJIWCj
	ZHM80Ul3qwYV0Kf60JPeZtZaU4Ai06I1RFQQPpXM48a/TCE4QBYS2Jv8TPN8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f54:b0:586:bb78:34de with SMTP id
 5614622812f47-5899e1b9cbamr16836951b6e.47.1798482467000; Mon, 28 Dec 2026
 10:27:47 -0800 (PST)
Date: Mon, 28 Dec 2026 10:27:46 -0800
In-Reply-To: <179848246548.985.15812005979096025130@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32aa22.be6d0952.1f44bd.0015.GAE@google.com>
Subject: Re: general protection fault in jfs_flush_journal
From: syzbot <syzbot+194bfe3476f96782c0b6@syzkaller.appspotmail.com>
To: engineerahmedmansouri@gmail.com
Cc: engineerahmedmansouri@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> Candidate fix for this bug. The request is to test it; it is not a claim that
> the fix has been verified.
>
> Root cause: jfs_flush_journal() walks log->sb_list through
> write_special_inodes() without holding LOG_LOCK, while list_add() in
> lmLogInit()/open_dummy_log() and list_del() in lmLogClose() all take it. With
> no-integrity mounts the log is the shared global dummy_log, so one umount can
> walk a node another umount has just deleted, follow LIST_POISON1 and
> dereference a bogus struct jfs_sb_info.
>
> Reproduced on v7.4 with this bug's C reproducer: six processes mounting and
> unmounting no-integrity images on their own loop devices, PREEMPT full, KASAN
> enabled. RIP in jfs_flush_journal reached from jfs_put_super -> jfs_umount,
> with R15 = 0xdead000000000100 (LIST_POISON1) and R12 = 0xdead0000000000d8.
>
> jfs: hold LOG_LOCK while walking the log's superblock list
>
> jfs_flush_journal() calls write_special_inodes() to push dirty metadata out
> of every file system sharing the log.  That walk of log->sb_list runs with
> no lock held, while both list_add() in lmLogInit()/open_dummy_log() and
> list_del() in lmLogClose() do take LOG_LOCK().
>
> With several no-integrity mounts the log is the shared dummy_log, so the
> unlocked walk in one umount can race with the list_del() and the following
> kfree() of another umount.  list_for_each_entry() caches the next pointer,
> so a node deleted underneath it leaves the walk following LIST_POISON1 and
> dereferencing a bogus struct jfs_sb_info:
>
>   general protection fault, probably for non-canonical address 0xdffffc0000000006
>   KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
>   RIP: write_special_inodes fs/jfs/jfs_logmgr.c:208 [inline]
>   RIP: jfs_flush_journal+0x7f8/0xed0 fs/jfs/jfs_logmgr.c:1572
>
> Take LOG_LOCK() around each walk, which is what lmLogSync() already does.
> The lock is dropped between walks so the retry loop can still sleep.
>
> Reported-by: syzbot+194bfe3476f96782c0b6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=194bfe3476f96782c0b6
> Signed-off-by: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
> ---
>  fs/jfs/jfs_logmgr.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
> --- a/fs/jfs/jfs_logmgr.c
> +++ b/fs/jfs/jfs_logmgr.c
> @@ -1567,7 +1567,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
>  	if (wait < 2)
>  		return;
>  
> +	LOG_LOCK(log);
>  	write_special_inodes(log, filemap_fdatawrite);
> +	LOG_UNLOCK(log);
>  
>  	/*
>  	 * If there was recent activity, we may need to wait
> @@ -1576,7 +1578,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
>  	if ((!list_empty(&log->cqueue)) || !list_empty(&log->synclist)) {
>  		for (i = 0; i < 200; i++) {	/* Too much? */
>  			msleep(250);
> +			LOG_LOCK(log);
>  			write_special_inodes(log, filemap_fdatawrite);
> +			LOG_UNLOCK(log);
>  			if (list_empty(&log->cqueue) &&
>  			    list_empty(&log->synclist))
>  				break;
