Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281777;
	b=yDvMxPUKgsOcfGbNnLLPib4HIAAJhYG7FN1DsxX9gby4bx2cLwqlAAL5eByZDfhVKsVE
	 KbIPHWQ3sYRAeWuof/gG/VJjEAL+OhXKM7Yq5H65cuDfLdpwYd1T6mY4pTusMSDPQsdSL
	 GnZ9xu6logZdpMq2BT5X4TLgMpER8as4K7U7uYzvTyWWzPBMkJfamISw7uc/86OhaqVKR
	 fraZcrc8x53e8BN2XI7MSI74dAJJnHf7AU7i+Czni4WhC+8KDbd8gBU8xzgM6VEu6P+Wx
	 CGt3lkQz4CeRh1C4BrSEqAndbOx9O6KDR+c6yxbGpJlhwrOdhCAt4DLxmBDH1DVA61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281777;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
	b=QEuOVRr5adQSs7sfENZc6cqD8sf3ZJOz+G8lCsSkHSXTuPAtoE0hi4xuT6eBpg9Dk86l
	 0HS0od7ta6r1AsKRMa3gh3mW6rHr8m4mMlt+RqBHbLmSFejUBTmSJiy0ZYgSqdXc/MBsr
	 3f5SlUVzuF8AuFbL69+bZXpGxbpyrHfDbqNbrsA+bn0TwfzRnyISC5MdKHiQyaak4cM9l
	 eJlglv4lUrFpxqPjEOZi8wWIzVfsXRYQe4tlBjg4DaHxr0P0wFLyTj0BFwz4y3567Chyl
	 +B8fznuHjwZbpUXn2HbdWR1vwzMSHQOe+2/wWRcp/qjx5pSjVoVXYS3L0Yl7fZXrt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnCaPbKc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t2jxggk+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E80B606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E80B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnCaPbKc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t2jxggk+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796281775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
	b=TnCaPbKcR5MlZIlWLV54EKQ/A6mWpzyEvWkE6uiEJAsGN2vA5HIOLo0AHMn7t6xSOs1lVz
	hcxRIQp2jqbYXOavK/vfFHbBQ8Xlr2O8wsDXyqWBKFh0p/f73GEI6BXRm1PwGdE7UxAmEY
	DzoSPbgLOP7CZxVIGpJXQ2/5KfZYjrg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-S3D6cs6-NGGA3l8WfYAAbQ-1; Thu, 3 Dec 2026 07:09:33 +0000
X-MC-Unique: S3D6cs6-NGGA3l8WfYAAbQ-1
X-Mimecast-MFC-AGG-ID: S3D6cs6-NGGA3l8WfYAAbQ_1796281772
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so2571085e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796281772; x=1796886572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
        b=t2jxggk+ddxnWkxOFeAqtLtH2Tio5h2UC3RhzBXx1g18mWOZha6Nlk/xFjZk1cSKT8
         27FBuBO7oI/KeexTC4rwpOsdjVv4RJ3KgvhvEdX/vfGCFmjh3GhFtBEjzaI2E1bjHkYr
         mBbH7TntKcuW/djbAbfOrQPBTbvR5iYxNnbzO6erCpZgxdY+IIPmJGUU/Mkfou0Kru2X
         m+0Agtvhwkm0v2KgvCsqVlAOobgpaiEbpcw3MbBT9V3zVceOMilt0QjpxJzThS/3CsL5
         nAsN9vUGMRFaFRAgXtUGV6Gy6R5duNdh5qDwAcyMAS7Ckp/mePODLjlMWdu9t8YEhi4F
         /CsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281772; x=1796886572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
        b=l+/62cXp9o+PnuTMpMZTd7ggEnwJJynp56Ujikypm5IShRx/ur6eWJ9h/O59roXOOp
         x6kwZGsv+fOyH2F8RWZK9BNFFYHd04W5KNwZJ4KQDVE10Vco43UumavvZ111xyKPALMJ
         pDGg4u0sT++G2qiZ4jKLmGn9D4PjOaufYJIfB793XLcKN89vNIRhXQE1KShn+Q+ikfp1
         uI0BZJo/IQXh/SGzuTd+9YrBmG9DgU665uufeDWy9A/jMEmkNlmPNYZatNGKQ81lZuqm
         lRd7N2/gNlG0lgoMKex5mvSs4MGH3yJO1G6BRxq+TS3iqfdOYWaCaxQOQVhECdM/dzaO
         7q2Q==
X-Forwarded-Encrypted: i=1; AL+hErEYST495RFkKyau7UUKmOehqX3lrNczSscJgClXVshiA3k81EIoqYW1r8IBXVtOUYjBTCk26+hqfmTiQqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d7bWKkzGyXHbXGr7WPwE5Uyx9BEVC3x7rRHfVbkzyYeBIWE6j
	fzkpxOR+jUyMZ5JJIBMCskNPzXfMFhRkGENKqrQKUYlZtus4nUhNKvM7ZX9j1YaDJKKMnnaKYwk
	IFS1u/gwa6zRyDkK5KE3eTYz9O3LRqIR57GgGm+G6pQQ5IUM66DSh29BUmGEDonRULA==
X-Gm-Gg: AZFdTZcJP1EDJ90mkX8JG+Kd5k6I5o4G76WOmP6bbfIGzcmdnWCZgGfJzM/oDVPqGWY
	E0PG7FZ7iL5gDuL5HAUEz8OOq+EOat6pWiCJHv6X+9sWXOpR2+aEK7HYY+aV6acwKnF5mKSTXES
	j8wLRZEOwLgEQTstKxpRx4RESEOVsxCDLuAwT6OtBSFaIK/XA6uP1FnT+ZG7PbW2Ua6OzGSv/hF
	H4zpKUJ3umEk0SVjZ3JtyK18DTF26FNjYT4GOANAtcXXlSoWNqqvw8w+HYvBfb2rH/DqErF5lyg
	CwT3kWGezXv5P7R3K5UAcD/oufolNjE30/VSokpkPRYPDyvF3RTtHv+DWQrhkP3PMwPWpM32Uvs
	rft2AlyWpcg0T+jrlfIq1HIosxiRqEbVR3y2raE1a2g==
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr15079085e9.14.1796281772234;
        Wed, 02 Dec 2026 23:09:32 -0800 (PST)
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr15078545e9.14.1796281771567;
        Wed, 02 Dec 2026 23:09:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm13697571f8f.32.2026.12.02.23.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:09:30 -0800 (PST)
Date: Thu, 3 Dec 2026 02:09:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Cc: Jason Wang <jasowang@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: Re: [PATCH] vhost_task: avoid hanging in vhost_task_stop() when
 worker is frozen
Message-ID: <20261203020714-mutt-send-email-mst@kernel.org>
References: <20261202062516.677164-1-K.Prabhakarr84@gmail.com>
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
In-Reply-To: <20261202062516.677164-1-K.Prabhakarr84@gmail.com>

On Wed, Dec 02, 2026 at 11:55:16AM +0530, Prabhakar Reddy K wrote:
> vhost_task_stop() currently waits for the worker thread to exit by calling
> wait_for_completion(&vtsk->exited). But, vhost_task workers run as
> PF_USER_WORKER threads and call get_signal() when a signal or freeze
> request is pending.
> 
> This causes an indefinite hang in the following scenario:
> 1. A process holding a vhost_task worker (for example, KVM's
>    kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
>    cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> 2. Another unfrozen process closes the last reference to the VM/device and
>    calls vhost_task_stop().
> 3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
>    get_signal() immediately loops back into the freeze/stop trap without
>    returning to vhost_task_fn().
> 4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
>    forever in D state.
> 
> Instead of waiting for a frozen or stopped worker to exit, split the
> two tasks that wait_for_completion() previously did:
> 
> - Lifetime of struct vhost_task: Replace struct completion with a
>   refcount_t initialized to 2 (one reference for the worker, one for the
>   caller). Whichever side finishes last releases vtsk->task and frees vtsk.
> - Lifetime of vtsk->data: Extend exit_mutex to also serialize vtsk->fn().
>   In vhost_task_stop(), set VHOST_TASK_FLAGS_STOP and wake the worker
>   first (so callbacks sleeping in schedule_timeout() wake up immediately),
>   then briefly lock and unlock exit_mutex. This waits for any in-flight
>   vtsk->fn() or handle_sigkill() to finish without blocking on a worker
>   trapped in get_signal().
> 
> When the cgroup is later thawed or the process receives SIGCONT/SIGKILL,
> the worker leaves get_signal(), sees VHOST_TASK_FLAGS_STOP, skips
> vtsk->fn() and handle_sigkill(), drops its reference, and exits cleanly.
> 
> Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
> Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
> Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>

Sorry I'm not inclined to add extra locking nd refcounting all over the
place for the sole benefit of the slowest of the slow paths of freeze.
Pls find a way to do it without so much overhead.


> ---
> Tested with the syzbot cgroup v1 reproducer, custom cgroup v2 and SIGSTOP
> reproducers, and a 100-iteration race loop under KASAN and Lockdep with no
> warnings or leaked worker threads.
> 
> This is one of my first kernel patches, so any feedback on the approach
> (especially regarding exit_mutex in vhost_task_fn's loop) is very welcome
> 
>  kernel/vhost_task.c | 40 +++++++++++++++++++++++++---------------
>  1 file changed, 25 insertions(+), 15 deletions(-)
> 
> diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
> index 3717885a5..56b908046 100644
> --- a/kernel/vhost_task.c
> +++ b/kernel/vhost_task.c
> @@ -3,7 +3,7 @@
>   * Copyright (C) 2021 Oracle Corporation
>   */
>  #include <linux/slab.h>
> -#include <linux/completion.h>
> +#include <linux/refcount.h>
>  #include <linux/sched/task.h>
>  #include <linux/sched/vhost_task.h>
>  #include <linux/sched/signal.h>
> @@ -17,13 +17,21 @@ struct vhost_task {
>  	bool (*fn)(void *data);
>  	void (*handle_sigkill)(void *data);
>  	void *data;
> -	struct completion exited;
> +	refcount_t refcnt;
>  	unsigned long flags;
>  	struct task_struct *task;
> -	/* serialize SIGKILL and vhost_task_stop calls */
> +	/* serialize fn, SIGKILL, and vhost_task_stop calls */
>  	struct mutex exit_mutex;
>  };
>  
> +static void vhost_task_put(struct vhost_task *vtsk)
> +{
> +	if (refcount_dec_and_test(&vtsk->refcnt)) {
> +		put_task_struct(vtsk->task);
> +		kfree(vtsk);
> +	}
> +}
> +
>  static int vhost_task_fn(void *data)
>  {
>  	struct vhost_task *vtsk = data;
> @@ -38,15 +46,19 @@ static int vhost_task_fn(void *data)
>  				break;
>  		}
>  
> +		mutex_lock(&vtsk->exit_mutex);
>  		/* mb paired w/ vhost_task_stop */
>  		set_current_state(TASK_INTERRUPTIBLE);
>  
>  		if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
>  			__set_current_state(TASK_RUNNING);
> +			mutex_unlock(&vtsk->exit_mutex);
>  			break;
>  		}
>  
>  		did_work = vtsk->fn(vtsk->data);
> +		mutex_unlock(&vtsk->exit_mutex);
> +
>  		if (!did_work)
>  			schedule();
>  	}
> @@ -62,8 +74,8 @@ static int vhost_task_fn(void *data)
>  		vtsk->handle_sigkill(vtsk->data);
>  	}
>  	mutex_unlock(&vtsk->exit_mutex);
> -	complete(&vtsk->exited);
>  
> +	vhost_task_put(vtsk);
>  	do_exit(0);
>  }
>  
> @@ -88,20 +100,18 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
>   */
>  void vhost_task_stop(struct vhost_task *vtsk)
>  {
> -	mutex_lock(&vtsk->exit_mutex);
> -	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> -		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> +	set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> +	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags))
>  		vhost_task_wake(vtsk);
> -	}
> -	mutex_unlock(&vtsk->exit_mutex);
>  
>  	/*
> -	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
> -	 * freeing it below.
> +	 * Wait for any in-flight vtsk->fn() or handle_sigkill() to finish
> +	 * before returning so callers can safely free vtsk->data.
>  	 */
> -	wait_for_completion(&vtsk->exited);
> -	put_task_struct(vtsk->task);
> -	kfree(vtsk);
> +	mutex_lock(&vtsk->exit_mutex);
> +	mutex_unlock(&vtsk->exit_mutex);
> +
> +	vhost_task_put(vtsk);
>  }
>  EXPORT_SYMBOL_GPL(vhost_task_stop);
>  
> @@ -134,7 +144,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
>  	vtsk = kzalloc_obj(*vtsk);
>  	if (!vtsk)
>  		return ERR_PTR(-ENOMEM);
> -	init_completion(&vtsk->exited);
> +	refcount_set(&vtsk->refcnt, 2);
>  	mutex_init(&vtsk->exit_mutex);
>  	vtsk->data = arg;
>  	vtsk->fn = fn;
> -- 
> 2.56.1
> 
