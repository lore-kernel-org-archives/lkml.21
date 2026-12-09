Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849420;
	b=jJKcP79HpRb6HlAy+TBgFU76VIrBElbRpaOJ+x3KAUlihvSengzo1f0jKssVtai9qxoW
	 +MaV9+9UiTtQjmY7Ref+Vipy2EyAPMFcN1k8u6gcPJAKwyHp/Qr9LwETvmc/u372clcSh
	 c4N21kORQHDXirtUHhplg5pQIOw3mVl0G2n0fpTd5KKS3KFESww/NDDEYYtMBmVFSFsO7
	 jqiA4fe9lF0pIkTadg1Qw0J5JPCd36dv3LTMpf2G48ApPY64UaI9t2vcj5TvyJMzBJ6Ii
	 H6IDHUY+5caFtzOFPdS77FpVfpxubPIb4ab5C4prwYNIx25lH43tWaCQfxf1Epq5arw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849420;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9HJQkGKemef8OH5A2CN5NRkn+4Na4KeSxYfYZTHaqDY=;
	b=KWckAMdBDuTWVCFihYhRUouliAeiYxTnlWI96t++WFldJADZJdlOqhC4pQ8Zq8WfCQDk
	 rimU/tYQzexsgWiduP4VcpSCyWZ5dNyh3pzGTReSyuahuMJOjXypiefwBfv2xpwvHA3cB
	 dBNniHcU9t4Io3nZcHyurR01Ah1UNzgheKgs+x6R4DN495OacVJAkJt1romR3MtCpGw8a
	 biwtdWHsgMKjsdf5UmWCZ6MoEMj3k6+esN6YwUP9JYpcVqoE/iGcBRqJT1TDAVRxXBKbe
	 1L49N51q6pNc8ZO/O98nAEYlCKEqX+C7A3rSBJyUDWCzaKFMI4/JGLiXOvolb5ee6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B412D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B412D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57289376805so1228879b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:50:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849419; x=1797454219;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9HJQkGKemef8OH5A2CN5NRkn+4Na4KeSxYfYZTHaqDY=;
        b=Cw0XpUiSbxzsqAB1BRFaARfBpfhX022MD2xRntjEaIo87QRpq0QB6aciMRjsZr/EvW
         ZqHfnJy2hc36GPEt5pgq0cQPa/ygdoewpwuk18h1sAXEJOBMwg8sXWE+kzJuMZXtdEAW
         REih1gjM/zf4rXfJzJ7LapYfThy/SI1akXt0Tyl56zA6hXzsXr1gK7R/2UpmMFTinPn3
         gecDIcxMVV4/9YRUq6JudCsyOEj1UtcyINw9SbD07V3cANVrd2QzeEq0NI5DvWjyixqU
         0vi/H8gQh9Jb+s6qG/9N4mAw9chN/gT31TPg4+zIwUQRl5kTcB4ZRplgwbpWeWPPvmuq
         B4pQ==
X-Forwarded-Encrypted: i=1; AL+hErFL7BiIaBxzxK29BKHzocTlPOf23/GG36zCKfM2eAcOKxmGN3On3JwR/SFaIlFKXTh08gnzWYTMCReYFbM=@vger.kernel.org
X-Gm-Message-State: APuU4Z87cZvazukLEQF8/2hoLsVjXF3X00mb+6s9AfGBgSxpLzJxs9+h
	suQ9Sp6g3CQ9bK19fisvvi33ejjV1AgCsZvH4DQW01uQ7Z7qw5a2KikN0jLQFa7WkNVawiVOlse
	bjFBpRslFvhrHKw4lKf4cwHZ1f6OTEaB3vBZpGR52Q/0EljS2GqBRR0udNUo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3a0b:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-57f93f748b5mr3621442b6e.61.1796849418780; Wed, 09 Dec 2026
 12:50:18 -0800 (PST)
Date: Wed, 09 Dec 2026 12:50:18 -0800
In-Reply-To: <20261209205015.1056935-1-linuxsatellite@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19bf0a.f5dae6ca.1f2df2.001e.GAE@google.com>
Subject: Re: [syzbot] WARNING in blk_register_tracepoints
From: syzbot <syzbot+c54ded83396afee31eb1@syzkaller.appspotmail.com>
To: linuxsatellite@gmail.com
Cc: linuxsatellite@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-7.5/block

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index c779263d2937..277b56097933 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -62,7 +62,7 @@ static struct tracer_flags blk_tracer_flags = {
>  static DEFINE_MUTEX(blk_probe_mutex);
>  static int blk_probes_ref;
>  
> -static void blk_register_tracepoints(void);
> +static int blk_register_tracepoints(void);
>  static void blk_unregister_tracepoints(void);
>  
>  static void record_blktrace_event(struct blk_io_trace *t, pid_t pid, int cpu,
> @@ -502,12 +502,18 @@ static void blk_trace_free(struct request_queue *q, struct blk_trace *bt)
>  	kfree(bt);
>  }
>  
> -static void get_probe_ref(void)
> +static int get_probe_ref(void)
>  {
> +	int ret = 0;
> +
>  	mutex_lock(&blk_probe_mutex);
> -	if (++blk_probes_ref == 1)
> -		blk_register_tracepoints();
> +	if (++blk_probes_ref == 1) {
> +		ret = blk_register_tracepoints();
> +		if (ret)
> +			blk_probes_ref--;
> +	}
>  	mutex_unlock(&blk_probe_mutex);
> +	return ret;
>  }
>  
>  static void put_probe_ref(void)
> @@ -736,6 +742,10 @@ static struct blk_trace *blk_trace_setup_prepare(struct request_queue *q,
>  
>  	blk_trace_setup_lba(bt, bdev);
>  
> +	ret = get_probe_ref();
> +	if (ret)
> +		goto err;
> +
>  	return bt;
>  
>  err:
> @@ -774,7 +784,6 @@ static void blk_trace_setup_finalize(struct request_queue *q,
>  	bt->flags = buts->flags;
>  
>  	rcu_assign_pointer(q->blk_trace, bt);
> -	get_probe_ref();
>  }
>  
>  int blk_trace_setup(struct request_queue *q, char *name, dev_t dev,
> @@ -1348,49 +1357,106 @@ void blk_add_driver_data(struct request *rq, void *data, size_t len)
>  }
>  EXPORT_SYMBOL_GPL(blk_add_driver_data);
>  
> -static void blk_register_tracepoints(void)
> +static int blk_register_tracepoints(void)
>  {
>  	int ret;
>  
>  	ret = register_trace_block_rq_insert(blk_add_trace_rq_insert, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		return ret;
>  	ret = register_trace_block_rq_issue(blk_add_trace_rq_issue, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_rq_insert;
>  	ret = register_trace_block_rq_merge(blk_add_trace_rq_merge, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_rq_issue;
>  	ret = register_trace_block_rq_requeue(blk_add_trace_rq_requeue, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_rq_merge;
>  	ret = register_trace_block_rq_complete(blk_add_trace_rq_complete, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_rq_requeue;
>  	ret = register_trace_block_bio_complete(blk_add_trace_bio_complete, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_rq_complete;
>  	ret = register_trace_block_bio_backmerge(blk_add_trace_bio_backmerge, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_bio_complete;
>  	ret = register_trace_block_bio_frontmerge(blk_add_trace_bio_frontmerge, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_bio_backmerge;
>  	ret = register_trace_block_bio_queue(blk_add_trace_bio_queue, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_bio_frontmerge;
>  	ret = register_trace_block_getrq(blk_add_trace_getrq, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_bio_queue;
>  	ret = register_trace_blk_zone_append_update_request_bio(
>  		blk_add_trace_zone_update_request, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_getrq;
>  	ret = register_trace_disk_zone_wplug_add_bio(blk_add_trace_zone_plug,
>  						     NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_blk_zone_append_update_request_bio;
>  	ret = register_trace_blk_zone_wplug_bio(blk_add_trace_zone_unplug,
>  						NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_disk_zone_wplug_add_bio;
>  	ret = register_trace_block_plug(blk_add_trace_plug, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_blk_zone_wplug_bio;
>  	ret = register_trace_block_unplug(blk_add_trace_unplug, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_plug;
>  	ret = register_trace_block_split(blk_add_trace_split, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_unplug;
>  	ret = register_trace_block_bio_remap(blk_add_trace_bio_remap, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_split;
>  	ret = register_trace_block_rq_remap(blk_add_trace_rq_remap, NULL);
> -	WARN_ON(ret);
> +	if (ret)
> +		goto unreg_block_bio_remap;
> +	return 0;
> +
> +unreg_block_bio_remap:
> +	unregister_trace_block_bio_remap(blk_add_trace_bio_remap, NULL);
> +unreg_block_split:
> +	unregister_trace_block_split(blk_add_trace_split, NULL);
> +unreg_block_unplug:
> +	unregister_trace_block_unplug(blk_add_trace_unplug, NULL);
> +unreg_block_plug:
> +	unregister_trace_block_plug(blk_add_trace_plug, NULL);
> +unreg_blk_zone_wplug_bio:
> +	unregister_trace_blk_zone_wplug_bio(blk_add_trace_zone_unplug, NULL);
> +unreg_disk_zone_wplug_add_bio:
> +	unregister_trace_disk_zone_wplug_add_bio(blk_add_trace_zone_plug, NULL);
> +unreg_blk_zone_append_update_request_bio:
> +	unregister_trace_blk_zone_append_update_request_bio(
> +		blk_add_trace_zone_update_request, NULL);
> +unreg_block_getrq:
> +	unregister_trace_block_getrq(blk_add_trace_getrq, NULL);
> +unreg_block_bio_queue:
> +	unregister_trace_block_bio_queue(blk_add_trace_bio_queue, NULL);
> +unreg_block_bio_frontmerge:
> +	unregister_trace_block_bio_frontmerge(blk_add_trace_bio_frontmerge, NULL);
> +unreg_block_bio_backmerge:
> +	unregister_trace_block_bio_backmerge(blk_add_trace_bio_backmerge, NULL);
> +unreg_block_bio_complete:
> +	unregister_trace_block_bio_complete(blk_add_trace_bio_complete, NULL);
> +unreg_block_rq_complete:
> +	unregister_trace_block_rq_complete(blk_add_trace_rq_complete, NULL);
> +unreg_block_rq_requeue:
> +	unregister_trace_block_rq_requeue(blk_add_trace_rq_requeue, NULL);
> +unreg_block_rq_merge:
> +	unregister_trace_block_rq_merge(blk_add_trace_rq_merge, NULL);
> +unreg_block_rq_issue:
> +	unregister_trace_block_rq_issue(blk_add_trace_rq_issue, NULL);
> +unreg_block_rq_insert:
> +	unregister_trace_block_rq_insert(blk_add_trace_rq_insert, NULL);
> +	tracepoint_synchronize_unregister();
> +	return ret;
>  }
>  
>  static void blk_unregister_tracepoints(void)
> @@ -1981,8 +2047,11 @@ static int blk_trace_setup_queue(struct request_queue *q,
>  
>  	blk_trace_setup_lba(bt, bdev);
>  
> +	ret = get_probe_ref();
> +	if (ret)
> +		goto free_bt;
> +
>  	rcu_assign_pointer(q->blk_trace, bt);
> -	get_probe_ref();
>  	return 0;
>  
>  free_bt:
