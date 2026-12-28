Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486112;
	b=q8YYeAVnCglBYDn9TQA6/E1AYGkFkYJZV5D3mzQ0Ca4COgs3GQlmlfjT/o6YB3fgI/JP
	 /1vGtVOtMyAe2aTH4J3Z3EDO2UJAEqgiFnM9uyi+OBM/5V29vXliDfGOzX1Ler0223+Yg
	 x/Q7+VOJLLOgv1+Z2F13X3RaQfgDgpC6x1hWx09+TRkBf1b3yyA06s1Oq4Hqcn7q/3lD+
	 tSCJUOM3Aj9LaMCRBhRhYPGH3Td4NE4pgTHRHXOEqjKCp9FkBROkg16pd8/Vgi/1CjWp+
	 /EabNY7tQfK7YenIWlHfJrz20SZwnPDMWq6DlafEDkSM37XRbQ4yn5AXRGaEESlch2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486112;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=5InJvQ6Q0qd62pdy693JNTpRhuBh3QwboZQKAntrZY4=;
	b=WNTdOkqyJB7BAURtUOc5NTZrspEzoTA5ld3sn9mOpOXWqMumMRGxFJNNcyFxFreAko2n
	 Zn1sF8ApHP+VyJXS717LN8Ul/lEchxqNd+jsi5HE4bpCN+VRkcMJfzpMbjvf9KT8zQROL
	 wDdPd58fFsTHAiHShf/ETtkAnlrnM9iVjN63JkrDv16Eln+XTtK2YTHkIOUKpPGYHnJBC
	 hEgCpzRM5QWo1KzbkonXlQkMK2zSOSQJT+M2o+3I7kqXadITM07A1bdArF4MAUGM3Ii6m
	 d86c2/YvMfTRV0bYqNUJZUwKV4j5f90wviv4DKikdFLckoQc0WxwV5b5glUDcboIpog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A445606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-595b3f5481bso197183b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:28:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486110; x=1799090910;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5InJvQ6Q0qd62pdy693JNTpRhuBh3QwboZQKAntrZY4=;
        b=G7pYpwLEGa3zrOxLCjKZ5b7hrrctFQklGPatp8c+eQxcqQ3sYKX99g6Ef9+LN63BMi
         heQrqb6FfR8WYj5BgaIFwXyzx6AJ/AUJd1jQmSaItddN/38FLeGIQzKWReXa0HDPXewB
         AnCdKIIZhsSMbQt8AVPTLeY+YX5qH+aL3aAQi53DvHwFhbRd1UQBZWDjtj+A9RvatrWd
         LB6LK7Ui6j95JX9NAsClRZWuM6QhKeAJcznPXFltA0LqgGWeuymYW6cAZbNwn/lTeNhm
         bdbppi1J1vrgrivXFhCbrrg5iSAOds7sZnmaWMAUpSHHp6Y7sNelOfuW2eL92dENx3nz
         W/hQ==
X-Forwarded-Encrypted: i=1; AL+hErFCn1CDp1Co4B4HRNdIpOtKiGiyIzTVaoPF1h+7XbBMbOXcHiHVWi2vVjyoo8oVaVQ1DDJVFz5JvOaAnhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzpdESkElwEUMMocmgVQqiYVBmQZOZN0G6NWHbR0qmbYI1Etqj
	gORz4U8NdL8vT96tN2H1bArUkZORYKm/fu3d8S8HclnlVztoRLBqtluoeetgiigYt3EAG2odKwe
	R0ZJfnykNzsKck4IXtd83aWEwc2S+O064OiQqS9ntndgTZ1s9HxECTHIFnrg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:670d:b0:586:59a8:f47d with SMTP id
 5614622812f47-5899d3b1b44mr18056519b6e.39.1798486110731; Mon, 28 Dec 2026
 11:28:30 -0800 (PST)
Date: Mon, 28 Dec 2026 11:28:30 -0800
In-Reply-To: <179848610848.1140.13499573356703450374@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32b85e.c835f8c0.2fdb71.002e.GAE@google.com>
Subject: Re: [syzbot] general protection fault in jfs_flush_journal
From: syzbot <syzbot+194bfe3476f96782c0b6@syzkaller.appspotmail.com>
To: engineerahmedmansouri@gmail.com
Cc: engineerahmedmansouri@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> Candidate fix for this bug. The request is to test it; it is not a claim that
> the fix has been verified.
>
> This is a repeat of an identical request sent at 20:27 +0200 today, in case it
> did not reach the bug.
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
> jfs_flush_journal() calls write_special_inodes() to push dirty metadata out of
> every file system sharing the log.  That walk of log->sb_list runs with no lock
> held, while both list_add() in lmLogInit()/open_dummy_log() and list_del() in
> lmLogClose() do take LOG_LOCK().
>
> With several no-integrity mounts the log is the shared dummy_log, so the
> unlocked walk in one umount can race with the list_del() of another umount.
> list_for_each_entry() caches the next pointer, so a node deleted underneath the
> walk leaves it following LIST_POISON1:
>
>   general protection fault, probably for non-canonical address 0xfbd59c000000001b: 0000 [#1] SMP KASAN NOPTI
>   KASAN: maybe wild-memory-access in range [0xdead0000000000d8-0xdead0000000000df]
>   RIP: 0010:jfs_flush_journal+0x54d/0xab0
>   R15: dead000000000100  R12: dead0000000000d8
>   Call Trace:
>    jfs_umount+0x11d/0x2b0
>    jfs_put_super+0x6b/0x110
>
> syzbot's report of this bug shows the same RIP in the same inlined helper
> (fs/jfs/jfs_logmgr.c:208), reached through jfs_fill_super().
>
> Take LOG_LOCK() around each walk, which is what lmLogSync() already does when it
> calls the same helper, and drop the lock between walks so the retry loop can
> still sleep.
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
