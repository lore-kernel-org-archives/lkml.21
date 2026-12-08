Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741178;
	b=qyrZjbB4O0aBA2ZCn+hqjBYfpPYhgDsOUhT8IApOAcGQXgTjI2fm8ohgfVi12IdtMSVh
	 FRHQp3h2NBjTXaOzban3zgDhyDvAGf55e8wAIOONJdWOpsOcUN3baEBZFJRzdjeWd2LWV
	 utqu6QtMCxV+qJsFAHE5iAqTI9A0xTLbzQexypc7vPfSipT6av4oBYjzHBZj45Uuxumu6
	 qOQbRPNOA2zQfte9lcuLYBYI2mxh3cJ4sJIRLzrPwOcts9JU+A8Wdj2x85Z553kjbzKY5
	 0a4zng8qob/qiJg57L5ahOmyntGJGhAHWrEG72LwTRgpEm4pbX4PVpXBMupKBpAxiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
	b=McWZ/iTCT2e915wpVSSSqgXycSDWHeZtd7AidAmOuDnIvvgVrLwRhPlj12BNUDfpcTJ0
	 2sksTNqlyAR/q/Gkm0aPOCHBzCqRc1fasFrIAstme80K8Ji/C0Q4abr7DZwEi/0HhuYoU
	 jX4tyXnJONjpRJoCcUGJL/VbO/NZ7RSsdlXyeF4cISBO1P8GQLweWvNGG6ciOzBJ6dnYT
	 YFf8r7yDgtu36JEorkMJEDN39w4QOsTd78gpZ1X5VsdmvX+ZRH6ppYWe+4s7gLlemY6gq
	 UY8aFLvid0afjz6Gx1ZWhEBU87JNRYvP454Fab+eOpDyFg5RyA0v801tQ2XMsfpHyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405E8606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405E8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso5821699b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:46:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741177; x=1797345977;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8KBK9KGOUL1z3yrA9xcJUWhEyhDCkYrjiaE5w2t5ou0=;
        b=AaIWPEZtyAmhWebiv72bq57b+6uHT8h+6tKmFBAnmF6K30+lKoZ6HabJ9OsjkM5Kfp
         ENct5f5aBj8xAIkXkNZh2aJ+UOENsrH462VnOPq7DWzIz8hmTHN6TUesRr2PBfsvFGOL
         FPDZlSCcTvkgmw1NObTwFbizce2ICLmk4PYS3dl5lvDUbExWzIfx4ZNHxY71sqmiwMQe
         LuW5GnrO+hyfEfPYUv/8e9r9fm2tsuUVDlNxw90LsAZfYEYFv2WkgY1qKc0sxH0c4+Ej
         ObvPkbAKYkiqFahMjH6oiDkPSJ2HQPeVbORpB8rRe5O78ot+OpPNZjWsbzC9k1HQuyL0
         lhBQ==
X-Forwarded-Encrypted: i=1; AL+hErEoOPfmsF8BzuZb7vu6cUARqO9hyHCalt3a4VoK7JXFyVmwE6/Q/4Z548JqmXP5+DrD0KYSpLlX/9YgkWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M6dlFhaM+egRvEL6dDQ9Y0mYHNEwxpA1cRO/qOf+9s70eacYQ
	jtgovF/0cC3Z+0d7TP8WsMkGhHQZjT/XxNT5r9Ztskk9UMdTlJWtQrojVnGh9e0q9qZ63Ych8ut
	MH6JF94pOQuu/toTwpgNBjiD2s9DloLhuhuE+t9PW9GaiCRcJrKIBj+2PpEk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:3c2:20b0:573:7a6b:f33d with SMTP id
 5614622812f47-57f20830af4mr8627434b6e.42.1796741177254; Tue, 08 Dec 2026
 06:46:17 -0800 (PST)
Date: Tue, 08 Dec 2026 06:46:17 -0800
In-Reply-To: <20261208144601.4012388-1-listout@listout.xyz>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b181839.ff2048de.248e57.1280.GAE@google.com>
Subject: Re: [PATCH] DEBUG: blk-mq: check freeze lockdep snapshot at unfreeze
From: syzbot <syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com>
To: listout@listout.xyz
Cc: bdas@suse.de, listout@listout.xyz, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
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
