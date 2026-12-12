Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091145;
	b=KBaOZmlnelTScci34Xu9QKG2PC6JKSNJgRH+czNmDTZCeZNV62IwwlpKRjkFy5w/NqmJ
	 qqD5tjmVk5EIMfcwOv20BaT6iCg+z8TYnGHx7q3U42SuforuD+ncDCrqlL++3XWXbKM6L
	 EGB54UIeV5Wi18JdMRIX48D3mogKBd4yaFZWaArGMESNzgpIym8htyZt57G/Wx2hoUwx5
	 Pa2jcTcezS/gco0GFIU2mxCP+JUIiqHmqcoxvQH0YNWQC+iqcdpAefnF9w+DQ8bc9x7am
	 MqNeC8uR5lz8dXcy0qj2wNHFezWGI6cipj7wkjPtidUY8men3Z0G6/RrVv/XU74AkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091145;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Az832DJds8O/V+m73vjpXHnHY7psk5iDMaUR7iGCAQ8=;
	b=C9JhNi+J6Cnf40Il3BJzb0RVNRv6xlG9npvFotfLZDD9I910MLo8v09xFmaltkhhfYhY
	 7dL+iB5bJNRjxM1xMO439NrrdeYEmNW4LWJai+rvHY6WMViRIZW4ONm8Gk1trOcFVCuaC
	 JPp/NykdVfmSN8E2qG0NUlci0/staWAgFfnzO/NXd9uld7MDuMuXWAcpQ3HsCcntwj+02
	 f1+YPip9L7210/db+rqvqnngelUYvcssPshz/eFF8Tn3XRf9BE5tLJgPxQBnOGTBo+S3S
	 yobGv3/vc70S2Z2icdHI5l+uK0OhPhGwA9HGoPx89yksQpz1UUs5XKn5Daus09MC3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="S3L/nfDW";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S3L/nfDW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797091143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Az832DJds8O/V+m73vjpXHnHY7psk5iDMaUR7iGCAQ8=;
	b=S3L/nfDWxyzNbLxeZpbNHl6Nl8gr0MrL9E9XxOpN8cpQJHepy9AGm4mJzWrrty0Uq+J4Bz
	U2IqrYIpfgrRk+EySYNrM1Gcqvr0Z1+lwtQa0W8uI6LAbF/MylpYtMMLiD8Daox+dgC8uh
	jp/aGjUyOGiG52ZQTKRbHBZol8Rg66U=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-59-WNq-Sw-lNQWtgaAeOQBFMw-1; Sat,
 12 Dec 2026 15:59:00 +0000
X-MC-Unique: WNq-Sw-lNQWtgaAeOQBFMw-1
X-Mimecast-MFC-AGG-ID: WNq-Sw-lNQWtgaAeOQBFMw_1797091139
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 80BD918003FD;
	Sat, 12 Dec 2026 15:58:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id C62CF1800351;
	Sat, 12 Dec 2026 15:58:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat, 12 Dec 2026 16:58:58 +0100 (CET)
Date: Sat, 12 Dec 2026 16:58:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pidfs: don't report ppid 0 for a task being reaped
Message-ID: <ax1vQOdPl869mgXc@redhat.com>
References: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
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
In-Reply-To: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/11, Josef Bacik wrote:
>
> On arm64 PIDFD_GET_INFO can succeed with a ppid of 0 for a task that is
> being reaped.
>
> __change_pid() takes the task off the list of its pid and then clears
> ->thread_pid.  The ppid reads as 0 once that is NULL.  But nothing orders
> the two stores or the two loads, so pidfs_task_owns_pid() can still find
> the task on the list, and then we don't start over.

Confused... can't pidfs_task_owns_pid() simply check

	task_pid(task) == pid;

?

Oleg.

> Fix by starting over if ->thread_pid is NULL as well.  That doesn't need a
> barrier, the lookup of the ppid has loaded the same pointer before.
> 
> Fixes: 172658cf6009 ("pidfs: don't let PIDFD_GET_INFO miss a reaped task")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
> I've seen this in arm64 guests with 6.18, which has that commit, and not
> any more with this patch.
> 
>  fs/pidfs.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/pidfs.c b/fs/pidfs.c
> index 8729452293a7c4..7b98739bdc8331 100644
> --- a/fs/pidfs.c
> +++ b/fs/pidfs.c
> @@ -497,8 +497,12 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
>  	 * while we were looking at it. Start over: there is exit information
>  	 * now, or a new task. Don't go by ->thread_pid, exchange_tids()
>  	 * updates it only after it has moved @pid.
> +	 *
> +	 * A NULL ->thread_pid is the exception: the task was reaped. It makes
> +	 * the ppid read as 0, and can be visible before the task has left @pid.
>  	 */
> -	if (!pidfs_task_owns_pid(task, pid) || kinfo.tgid == 0) {
> +	if (!pidfs_task_owns_pid(task, pid) || !pid_alive(task) ||
> +	    kinfo.tgid == 0) {
>  		put_task_struct(task);
>  		task = NULL;
>  		memset(&kinfo, 0, sizeof(kinfo));
> 
> base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
> 

