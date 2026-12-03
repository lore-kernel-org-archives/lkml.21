Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299220;
	b=d1LLfR57mnkM/etrgHyTkqo/Dv1EWJg6RhA8r/l61LyStOQOroNRcRh11uS3lX/2iAwT
	 JVga7pIap5uMdz6RB4NybyoVOqSPxF6eFVNZaUvGsz0O5Wg8h+4yE55mJ2pT7Pel9I1uG
	 DiQfH6uvMyhbRgE6VAHvMZ/hC0EIh6zOaMTHcCgnWyWIFIrgEIX1Za7Th671wCP6UniIn
	 spvLkLjVtyPX2mk/S1YGLYB5zEnr9g270Y+WxkPx9ZmLQ4WjaW1Qyf0VKp4eSAd9aUi5b
	 b1FOuBc9duk+8pSQtWQyjM6ja2Vv0iZsN5hQWJyEdnux2Yt6VIOSy9ruZAPSPgen/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299220;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=G5DwEpDpq5IjPx0gYe/6GwFmcWGQC1gRFv50tSlZ6Pg=;
	b=ryyvwhBEkcjpkzMqL2vpjImLRVsRjVYSgcXgX0KgHAz0LkFEBJvV6Np66BK3RCXEN9Q1
	 fAgvjoc0PO8aBheV8pCbldLtH92uv5ALVEVPvqBx6JHH9USsk/ffaLA1OGS/mPDQjgvKD
	 XRBVDhPrdof8gJl2hy3lUWPMz9zPeCUu2wpjSJH08fmURyzx0V+rHRU1cy/EczOW1/hNF
	 dNPDx7OIlk2yheHWxCHYp72xoDoLQpK42OsKOI8NXP8nibkC5KRJ13xNUeD1Qxl0eyC2h
	 u+S/See4LyHeKf5yc/655jxmEuhJNJz94v4kytmf4gpAHGXKhaES5M4GqD56b8sHKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AHDqKOE2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D77606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D77606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AHDqKOE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796299218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=G5DwEpDpq5IjPx0gYe/6GwFmcWGQC1gRFv50tSlZ6Pg=;
	b=AHDqKOE2I2CesSeIkLbATt1/YgVnJTaSK5ML3dDZOAzU6gF4qwiYNtL9+W+DFs6cLDnz4y
	kb6Dp9bRL5rBguHKpa9aJCOmBJqoiQDOjdoMlsz1Hqk+PPhDHwwbTDHFix/9fIX666NY2p
	Jqu2uyjAxV71FzXAL/S7ms1p4Z0PHwM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-_V18OIxoNuK3An0kZsvw3w-1; Thu,
 3 Dec 2026 12:00:14 +0000
X-MC-Unique: _V18OIxoNuK3An0kZsvw3w-1
X-Mimecast-MFC-AGG-ID: _V18OIxoNuK3An0kZsvw3w_1796299212
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2E38B19783BC;
	Thu,  3 Dec 2026 12:00:12 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 548F218088AD;
	Thu,  3 Dec 2026 12:00:09 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 13:00:11 +0100 (CET)
Date: Thu, 3 Dec 2026 13:00:08 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	linux-kernel@vger.kernel.org,
	syzbot+0718f65353d72efaac1e@syzkaller.appspotmail.com,
	syzbot+fab52e3459fa2f95df57@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] pid: use READ_ONCE() and WRITE_ONCE() for
 pid_namespace::pid_allocated
Message-ID: <axFZyNmJlxd_sZMM@redhat.com>
References: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/02, Jiayi Zhang wrote:
>
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2507,7 +2507,7 @@ __latent_entropy struct task_struct *copy_process(
>  	 * child missed SIGKILL.  If current is not in the same namespace,
>  	 * we can't rely on fatal_signal_pending() below.
>  	 */
> -	if (unlikely(!(ns_of_pid(pid)->pid_allocated & PIDNS_ADDING))) {
> +	if (unlikely(!(READ_ONCE(ns_of_pid(pid)->pid_allocated) & PIDNS_ADDING))) {
>  		retval = -ENOMEM;
>  		goto bad_fork_core_free;
>  	}
> diff --git a/kernel/pid.c b/kernel/pid.c
> index adf7216..7b31ec7 100644
> --- a/kernel/pid.c
> +++ b/kernel/pid.c
> @@ -121,7 +121,10 @@ void free_pid(struct pid *pid)
>  	for (i = 0; i <= pid->level; i++) {
>  		struct upid *upid = pid->numbers + i;
>  		struct pid_namespace *ns = upid->ns;
> -		switch (--ns->pid_allocated) {
> +		unsigned int nr_allocated = ns->pid_allocated - 1;
> +
> +		WRITE_ONCE(ns->pid_allocated, nr_allocated);
> +		switch (nr_allocated) {
>  		case 2:
>  		case 1:
>  			/* When all that is left in the pid namespace
> @@ -331,7 +334,8 @@ struct pid *alloc_pid(struct pid_namespace *ns, pid_t *arg_set_tid,
>  	for (upid = pid->numbers + ns->level; upid >= pid->numbers; --upid) {
>  		/* Make the PID visible to find_pid_ns. */
>  		idr_replace(&upid->ns->idr, pid, upid->nr);
> -		upid->ns->pid_allocated++;
> +		WRITE_ONCE(upid->ns->pid_allocated,
> +			   upid->ns->pid_allocated + 1);
>  	}
>  	spin_unlock(&pidmap_lock);
>  	idr_preload_end();
> @@ -363,7 +367,7 @@ out_abort:
>  void disable_pid_allocation(struct pid_namespace *ns)
>  {
>  	spin_lock(&pidmap_lock);
> -	ns->pid_allocated &= ~PIDNS_ADDING;
> +	WRITE_ONCE(ns->pid_allocated, ns->pid_allocated & ~PIDNS_ADDING);
>  	spin_unlock(&pidmap_lock);
>  }
>  
> diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
> index 127a5fd..53b0793 100644
> --- a/kernel/pid_namespace.c
> +++ b/kernel/pid_namespace.c
> @@ -270,7 +270,7 @@ void zap_pid_ns_processes(struct pid_namespace *pid_ns)
>  	 */
>  	for (;;) {
>  		set_current_state(TASK_IDLE | TASK_FREEZABLE);
> -		if (pid_ns->pid_allocated == init_pids)
> +		if (READ_ONCE(pid_ns->pid_allocated) == init_pids)
>  			break;
>  		schedule();
>  	}

Reviewed-by: Oleg Nesterov <oleg@redhat.com>

