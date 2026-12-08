Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741401;
	b=HP9C32M5vh/X6dJSdy3UggMUqz+13x45Km1Klt07S47BJ1D/+EwodpL1RmRC07VbvDBx
	 Jsie6O1ngUkWHekgN0nP/5CoCd98QKf0iWclV1sYImXtOiITGH515LeUsYfNFiKcoBEfP
	 0qS6SBlHdm6o8UzAlqTgGjxuMXQZaiaz3fIdccFZF+tY7VM939JDjcK8OlAvquMn7OEBc
	 DT0DIQojO/FAN4b0K4eJAR7XNHZCanky98FE0ai7R9Y8hDav87byiqC7sC8h9JvuETgJR
	 VzWuVnrZJhU63dkcrElj5eDc2YhSD1ZnEJfFPuBpRgbIC6UtqqWsYiTE6X0LK90vcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741401;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
	b=vVJy/80du7J5RsNM517V6iILBIEedj7tEeqho0uie1SbhAozogGo6iDLagfOxIyGKb1a
	 /EGnXc2Lig59Qg/LmsDoHWBw+JJhsODE6IUmjtUIukyKJ3f9K8hcLrPLnW5BdDUneQt9w
	 IBAr9Nuuxm+IbgHREXl6SK61ZsVBDoOs751d+Ncp4qWWoxUziIzL/7wbMgSBOorPJrc+U
	 AmSgBi9A82oVomlGof/9imuOU7+DZeOiWhTJjUyoBFqruK9mC+TFChBlNpzFcF5swmzLd
	 3VDps9tTbOlZTy8qi2Oto5eUKy1geG02yt5hZkxWOs6kNIzsPlGw6dGnnVCHHT9xjbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8274606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8274606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862a543c4bcso5502967a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:50:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741400; x=1797346200;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
        b=M+0q1D/EBll/G253BUc+urCwPeeD0tR6ITgJgY2KEE2L53WeJZEMUr06ofc/8gKKUX
         e50YWwj6Nr3o1jEeruNS0fdPENfPDJ4MyeSG4VH2WUSENwdhLAu+GgrasWLlf4nAKEFn
         fVzPAg4GpY9gDtCv0NLgr0r9G/fnn42fjFfpbP9B/0RCiAy4/7F8LNorRq/BeXhETKr6
         AOKr/wXGaGcXQGjG5F/i1jkDUJmkyaaQsl27aQRu+6bK5KrVQuZLHjFizxg7Sysp2Qmr
         s/2HbFHCM4t/bj1UjYs96frTgZ+rnxPEiP5TI4vVbkGoYVimhoUdNJib+l3Ol5nafrpe
         Ochg==
X-Forwarded-Encrypted: i=1; AL+hErFg3zv18OW2DZDaGf5YcZl3U7FkagGDGAVWejFE2HdEYfSmaxWiTORtnav7vC/wRALz2vOUkNX+gBnz5B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG6n/RNYMED+zZoZOAlV4UXQPQld9EOxGcWJmaHm8bP4ebih9c
	33wlF4mQWCOZ8w0YfJ5WY5MBrrAhdh7baDByb283vUtEekWWR2JDe39xBaDyCLXs4zqdCRD6lz7
	D5VgS02ZTe+Z/VvAIeYxeKqvZN9p1OI55O3mw4iTLLD9L20Hn63UI66vd54Q=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1921:b0:523:dee6:7ae0 with SMTP id
 5614622812f47-57f208a4ce1mr14223258b6e.58.1796741399915; Tue, 08 Dec 2026
 06:49:59 -0800 (PST)
Date: Tue, 08 Dec 2026 06:49:59 -0800
In-Reply-To: <20261208144944.4015775-1-listout@listout.xyz>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b181917.f374d554.853e3.0013.GAE@google.com>
Subject: Re: [PATCH] DEBUG: blk-mq: check freeze lockdep snapshot at unfreeze
From: syzbot <syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com>
To: listout@listout.xyz
Cc: bdas@suse.de, linux-block@vger.kernel.org, listout@listout.xyz, 
	syzkaller-bugs@googlegroups.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> From: Brahmajit Das <bdas@suse.de>
>
> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 822ba3a89c78

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> Not for merging. Debug patch for syzbot 0c1cc7a4dd90af186bc8.
>
> Check whether q->mq_freeze_queue_dying / q->mq_freeze_disk_dead change
> between the last owner unfreeze (under mq_freeze_lock) and the lockless
> read in blk_unfreeze_release_lock(), e.g. because a concurrent
> blk_mark_disk_dead() started a new freeze at depth 0 and overwrote the
> snapshot.
>
> Prepared with AI assistance (Claude). Build-tested only (block/blk-mq.o,
> x86_64 defconfig + PROVE_LOCKING); not run.
> ---
>  block/blk-mq.c | 41 ++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 40 insertions(+), 1 deletion(-)
>
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 54ccfc43c27c..01a7704ac328 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -208,6 +208,32 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
>  
> +/* DEBUG syzbot 0c1cc7a4dd90af186bc8: snapshot as seen under mq_freeze_lock */
> +static bool __blk_mq_unfreeze_queue_dbg(struct request_queue *q,
> +					bool force_atomic, bool *disk_dead,
> +					bool *queue_dying)
> +{
> +	bool unfreeze;
> +
> +	mutex_lock(&q->mq_freeze_lock);
> +	if (force_atomic)
> +		q->q_usage_counter.data->force_atomic = true;
> +	q->mq_freeze_depth--;
> +	WARN_ON_ONCE(q->mq_freeze_depth < 0);
> +	if (!q->mq_freeze_depth) {
> +		percpu_ref_resurrect(&q->q_usage_counter);
> +		wake_up_all(&q->mq_freeze_wq);
> +	}
> +	unfreeze = blk_unfreeze_check_owner(q);
> +#ifdef CONFIG_LOCKDEP
> +	*disk_dead = q->mq_freeze_disk_dead;
> +	*queue_dying = q->mq_freeze_queue_dying;
> +#endif
> +	mutex_unlock(&q->mq_freeze_lock);
> +
> +	return unfreeze;
> +}
> +
>  bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
>  {
>  	bool unfreeze;
> @@ -229,8 +255,21 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
>  
>  void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
>  {
> -	if (__blk_mq_unfreeze_queue(q, false))
> +	bool disk_dead = false, queue_dying = false;
> +
> +	if (__blk_mq_unfreeze_queue_dbg(q, false, &disk_dead, &queue_dying)) {
> +#ifdef CONFIG_LOCKDEP
> +		WARN(disk_dead != q->mq_freeze_disk_dead ||
> +		     queue_dying != q->mq_freeze_queue_dying,
> +		     "freeze snapshot changed before lockdep release: disk_dead %d->%d queue_dying %d->%d owner %s/%d depth %d\n",
> +		     disk_dead, q->mq_freeze_disk_dead,
> +		     queue_dying, q->mq_freeze_queue_dying,
> +		     q->mq_freeze_owner ? q->mq_freeze_owner->comm : "(none)",
> +		     q->mq_freeze_owner ? task_pid_nr(q->mq_freeze_owner) : -1,
> +		     q->mq_freeze_depth);
> +#endif
>  		blk_unfreeze_release_lock(q);
> +	}
>  }
>  EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
>  
> -- 
> 2.56.1
>
