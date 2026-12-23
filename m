Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992076;
	b=Di1Urqw+64F1bO8H+UmkF9bN8kn+rpWhnSAEOqX7bvwU0W1tz03K3HCMQaDeIsCKCG/K
	 aSbOz2lzy5A4PhrFRgZyMFd3raVxZ7bVOck6Gp5lhawc2NmVHJVS5bO31ctJ0t0q1PT6u
	 YO4LxYLilDBJ3uSV+rbybOkXYV35xOhvsOzvBnJmZGofxbj5or8M5aHbQXeg2ikyX0h6V
	 idYH8BU4LoqBqJ/1I6/QbsreVZn8hUiHdeBtc0qRhUP//Qudum2Aoput12qDv6umhDLIY
	 Yhq3oi6Xmt9whebobs3tjxkT6xDBzR5d/hkHi9iivmxWNTp0d6sIULAb1ThfiQVSCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992076;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=5L5ROIop3DGWr+yyqXxKqHLrZ5sQECqnifPHyIVk9Yk=;
	b=PwYWjtSGsfhMnCKsWGz5bDBldcfR/vSGUZ9ElMFayFVZX/3hulSq3buIkkRZLgdJqUUB
	 X6K39mVmr4IWMvu1e+Cm+pgYmkNcDhRrwAXAnB15xwFcn0Z4iIAJ7k+PQmRrHDjmwub79
	 uWoPkY20VMYuCggqrjd/EGTTNfM1pBSMdGmbGcwBEE8bCesymGbWHb5P61i6FtWHqEe0a
	 xQLR4Ue/93oy5Ep3MFMj5puLoihW6lRVii3ZHRMy71ivad5LH2gSeyiRIdY8ECvxvRWjT
	 qv53GuGGAmRn3DQi12j0PgxzNgN8y2L51Qr7J9qhxm+ThyDv0G9xE4sPCBW3IqLxMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irnpE9Yz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FBA606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irnpE9Yz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425E71F000DB;
	Wed, 23 Dec 2026 02:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992076;
	bh=5L5ROIop3DGWr+yyqXxKqHLrZ5sQECqnifPHyIVk9Yk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=irnpE9YzZ0aBse70twZAdoqr7z0p7VXmHhHAOotqFlnXlsXqb1pXxrJldjk5OvTHR
	 KhXrgY6n1XE9CUI9Em7hBpoGkVfgUQ8YZZUet0CD+kjtFnROrMd1zCMk5NZNKkMtRL
	 WAzKmAkdkhY4gzCS1UhClErahGMr9M0ys8w5DVKcc/xifG73mCibH8ZUryhVFuqeEo
	 upSR7+wf2pvoO2gIzoRA8/MifurclM5TssBUfomiRVeeg1kdAXeGzrm8r44bEeZVrs
	 LkXlVo570qbkvdIru8EL8qllTnYeOL2CIKvFtdxt7gsbGWZ6hglgYzEPXFLuDMkJFj
	 6S7c8PbwUaFJA==
Date: Tue, 22 Dec 2026 18:14:34 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] xen/pvcalls: deadlock in backend_disconnect() holding
 socket_lock across destroy_workqueue()
In-Reply-To: <179792717634.243262.9598188321358830915@whu.edu.cn>
Message-ID: <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
References: <179792717634.243262.9598188321358830915@whu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 22 Dec 2026, Keqin Zhang wrote:
> Hi,
> 
> During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
> deadlock in the Xen pvcalls backend driver when backend_disconnect()
> tears down passive socket mappings while holding fedata->socket_lock.
> 
> I am sending this as a bug report rather than a patch because simply
> dropping fedata->socket_lock around teardown while fedata->irq is still
> bound opens concurrent request-ring races, whereas moving
> unbind_from_irqhandler() earlier conflicts with work items still calling
> notify_remote_via_irq(fedata->irq).
> 
> 1. Deadlock between backend_disconnect() and __pvcalls_back_accept()
> --------------------------------------------------------------------
> In drivers/xen/pvcalls-back.c:1003, backend_disconnect() acquires
> fedata->socket_lock via down(&fedata->socket_lock) at line 1014 and
> iterates fedata->socketpass_mappings (lines 1020-1032), calling
> pvcalls_back_release_passive() (line 1030) while still holding
> fedata->socket_lock:
> 
>   backend_disconnect() (drivers/xen/pvcalls-back.c:1014, holds fedata->socket_lock)
>   -> pvcalls_back_release_passive() (pvcalls-back.c:467)
>   -> destroy_workqueue(mappass->wq) (pvcalls-back.c:478)
> 
> Meanwhile, pvcalls_back_accept() (pvcalls-back.c:754) queues
> mappass->register_work (__pvcalls_back_accept) onto mappass->wq.
> __pvcalls_back_accept() (pvcalls-back.c:522) calls
> pvcalls_new_active_socket() (line 567), which attempts to acquire
> fedata->socket_lock:
> 
>   __pvcalls_back_accept() (drivers/xen/pvcalls-back.c:567)
>   -> pvcalls_new_active_socket() (pvcalls-back.c:316)
>   -> down(&fedata->socket_lock) (pvcalls-back.c:372)
> 
> If __pvcalls_back_accept() is pending or running on mappass->wq when
> backend_disconnect() calls pvcalls_back_release_passive(),
> destroy_workqueue(mappass->wq) waits for __pvcalls_back_accept() while
> __pvcalls_back_accept() blocks on fedata->socket_lock held by
> backend_disconnect().
> 
> Note also that backend_disconnect() currently drains
> fedata->socket_mappings (lines 1015-1018) before
> fedata->socketpass_mappings (lines 1020-1032), so any active
> sock_mapping created by __pvcalls_back_accept() during passive
> teardown would be added to fedata->socket_mappings after active sockets
> were already drained.
> 
> 2. Why a simple lock-drop in backend_disconnect() is unsafe
> -----------------------------------------------------------
> In backend_disconnect(), unbind_from_irqhandler(fedata->irq, dev) is
> called at line 1035, after the socket teardown loops and up(&fedata->socket_lock)
> at line 1033.
> 
> 1) Dropping fedata->socket_lock while fedata->irq is still active:
>    Releasing fedata->socket_lock around pvcalls_back_release_passive() /
>    pvcalls_back_release_active() allows the threaded IRQ handler
>    pvcalls_back_event() (pvcalls-back.c:896) -> pvcalls_back_work()
>    (pvcalls-back.c:868) to run concurrently and call pvcalls_back_bind()
>    (line 667), pvcalls_back_connect() -> pvcalls_new_active_socket()
>    (line 372), pvcalls_back_accept() (line 734), or pvcalls_back_poll()
>    (line 782).  New entries can be inserted into socketpass_mappings or
>    socket_mappings after backend_disconnect() finishes draining them and
>    before kfree(fedata) (line 1039), causing leaked sockets/workqueues
>    and use-after-free of fedata.
> 
> 2) Moving unbind_from_irqhandler(fedata->irq, dev) before teardown:
>    Simply unbinding fedata->irq before draining passive sockets is also
>    unsafe because __pvcalls_back_accept() (pvcalls-back.c:584-591) and
>    pvcalls_pass_sk_data_ready() (pvcalls-back.c:612-624) write to
>    fedata->ring and call notify_remote_via_irq(fedata->irq) before
>    mappass->sock is released and mappass->wq is destroyed.
> 
> 3. Possible fix directions
> --------------------------
> 1) Quiesce incoming frontend requests first (e.g. disable_irq(fedata->irq)
>    or mark fedata as disconnecting under socket_lock so pvcalls_back_event()
>    stops dispatching new commands), then tear down passive sockets
>    (releasing socket_lock around pvcalls_back_release_passive()) before
>    active sockets (releasing socket_lock around
>    pvcalls_back_release_active()), and finally call
>    unbind_from_irqhandler(fedata->irq, dev) before unmapping the ring and
>    freeing fedata.
> 2) Ensure pvcalls_back_accept() / pvcalls_back_poll() / pvcalls_back_listen()
>    also do not race with sockpass_mapping lookup-then-unlock against
>    pvcalls_back_release() while the event IRQ is active.
> 
> I have not reproduced this on hardware; it was found by code inspection
> against v7.4-rc4.  Maintainer guidance on the preferred teardown order
> would be appreciated.

Thanks, the deadlock is real. I suggest to do things in this order in
backend_disconnect():

1. disable_irq(fedata->irq) to stop new requests. The irq stays bound,
so notify_remote_via_irq() still works

2. Release passive sockets, dropping socket_lock around
pvcalls_back_release_passive() like pvcalls_back_release() does

3. Release active sockets

4. unbind_from_irqhandler(), unmap, free.

Would you send a patch?

All ring requests are handled one at a time in pvcalls_back_event(), so
I don't see the other races you mention.
