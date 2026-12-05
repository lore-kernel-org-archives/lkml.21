Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484958;
	b=tEFUHmVkQMtptgqJFeOlZXaeqR32sxlJrxvAqeOMwTdesSFZVnxHRkmc7koK/qoqKz6Z
	 NLMXTCS95q+MGWON2MTudkQYKpRNciPU1Wr/AKkvC1D5JYGy3I3JHMa3Qf5TeotW1myvI
	 rp4xbiIF/EDAqNDBmdKbZeLS8bdoNKb7UF5yE7FITs0CUxmwld4T13OL1DiihfDANxD0R
	 eG33qL7Eoftj9R0zx/dmsXhgEKKkNghNrczPfBtLwEQ79wyJFCBikxy8WWD38gnHpsmmw
	 UNR8XYHJ+vq+ZeihsZXKubNtPW+SO0f6A8aTsdEQPAMBjag4iV1cp8Ih3GDhaHd6CsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484958;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=h4WK0kA/H1rfRd/7z/4m+sOnBNs4LRPVHHtRbBLdZXAeoec3wUnYmBJOiBYtRUgsYhJH
	 gMks7ScFnMTrEocloeioo58HGKLp0KdRm9tm3cf910yh1kg0mLQqo9GdovkkcbEmja4XC
	 nF6sG/cuXOXju5QefDI0q7vPyrP/pj++ZbFjvEvLZkkfKSjp4Jh9/ew+LS6PWVqLCbEsv
	 1Db4b69n3lESNDZRg3dybqLKGmOMowwFhxYXfmfZIL0RFwKCJa8paSY16JUm9BnlaMI7g
	 4JlYvkcvHktsP99xaZ5rKEu4jZKQlLdMc0tRwjqCT5NbMwYbp87j3rZ0E+gWc7gQiPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7e9FW7B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2398606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2398606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7e9FW7B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=U7e9FW7BGusT3tI/Fc4cUSW3Ds0iHohpC9U6mzR4YMh85FzTRGwR5okrImkvaOv+I5L3x6
	4yvTR/C7uxRpfggIPMN6FwNcmkuXAuousU6LF9kZA/m1QH/uGkR2OLJKuwoUtg3bI5pDYL
	x0VqkYBBtvA52VXofJSn1YHhAiZ3j4o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-uHHmGOFmNYK_kfmuumqXZg-1; Sat,
 5 Dec 2026 15:35:49 +0000
X-MC-Unique: uHHmGOFmNYK_kfmuumqXZg-1
X-Mimecast-MFC-AGG-ID: uHHmGOFmNYK_kfmuumqXZg_1796484946
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD03F19560B3;
	Sat,  5 Dec 2026 15:35:45 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B1CC9180054C;
	Sat,  5 Dec 2026 15:35:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:35:45 +0100 (CET)
Date: Sat, 5 Dec 2026 16:35:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 2/8] exec, cgroup, prlimit: prepare for group_leader
 resets
Message-ID: <axQvSHPDwnJ2rH3z@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-3-mason@kernel.org>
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
In-Reply-To: <20261204233428.14861-3-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/05, Chris Mason wrote:
>
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
>  	 * spin_lock_irq() implies RCU critical section here.
>  	 */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_task(task, mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_task(task, mgctx);
> +	} else {
> +		cgroup_migrate_add_task(leader, mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);
>  
>  	return cgroup_migrate_execute(mgctx);
> @@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
>  
>  	/* look up all src csets */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> +	} else {
> +		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);

This change in my TODO list, but for another reason: avoid ->group_leader
in next_thread(). I'll try to send for review. If it can work, then at
least some changes from this patch could be dropped.

Oleg.

