Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095297;
	b=A/PBeGD2AGJSQbCiZ+x+gTiNyARND3tOjJ1osiSFuYuXV/VSo+2ZWZGREY1Hw9Fbm/mU
	 sGKdGZPeE62IJw5GBnlh/QDecMtpf12ucSsmcP6ppbBwYY79teDjKSPqhTJD6Q/tD6DR0
	 R944o822b1lWS4t/SyFA2wuy+FTolUyMA1Oe8BJ3z06NPhUR7rzJCCnOS4bjSA3OLy1my
	 h++2JyCno0f7lRRbtts9vStDnGY+F9LTemp6tPCuwRCkIswARrys2i2KZWrORLLOzZTUb
	 2KyaxQhrmNs1yH9B9MbTCWwtH34wmGM1465h7tA9y5qnRbjH/5ncm4lnlGBUO/cqt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
	b=j6Ou47Yn0Sy5itU06l9OlK+rd2y7Dd7TyDXvOB4NcV/xCSxr2A4cPKKZ2QNQMhn4ER4R
	 mI/mHJGvnsUY3dmW5D5Coo+pThggHrF7gfIsTnySLY9fDSMUVBIomtLlqp5ARM3dILbrW
	 6saRm+UWIOUGVKRaSw+pVlWX9QBGq3jRdwXMDHAbkMx0WTP7p7kS5WrYTAGxhwI9eKrzU
	 L53hc3Q8QSAdpkaWpeVFE8nzw3glp/neHPYuuOsA+UcaJA8r9hDCYeID09B9ol1L5JiLv
	 gur0oJ79MO2MdK7QLEZ6B1iok9w18ZNLHc/rZIJJnWPDGaHp0FhQKZ0zYtiMi/J2ztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5C2606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921365696d9so14047396d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797095296; x=1797700096; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=t+u63IGvQIp2RQKnlR9xDlK3qtPLVuFt9gQahJN76OODOILFljjFGHqStJMpBqrLgp
         dUPoaU+7r8bJPjHkTw1Xs0IYDPQJFwgRwp4uC3HcaPvfyrDOwV3vkv5/4EpaT5hiWRUs
         tN39XzdeY3Eb7dFIhwDhD55ijpGim3M8JHCSQuudy/FpyKERtjoYHaAU5ioztco+V0L0
         HcRr9GjWyLqQnHk/ai2yA91YRnePXYrQBemiJKHabuPN3SC091NLKj+nfliXPdy/l8Dl
         q3ax9eSIW5fGt5Na39+TEtEAP3oSMgWxLJJr8d/Na7AI8kxOlG5T6HxAlF2WYeH6ay2f
         as1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095296; x=1797700096;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=Ynpiz39l30tcMgPfxFC2b3K6hCJPF40IHTub4i79M9ftZ9tQrhwLD9Rpw63qrvVMMH
         BUOuW9JkOBFNRxCqjsdRhid7CYr1700BOp4iE5dEod3umfPpWaFlh0wUNvrZz8Iwxw+a
         Uty0XeFR0H+5yU/UKa7/zP0YRz3Uq6T4AQoMoPyMOxgrfQiIjpTCMi7KqsTRQQGVfFe8
         nsCY0YrqSzJ0zOHkRd4CkD2L6/daGhSzVw5EQ5832Ej0LD8UwCocDabgET++CKU6EIZX
         kDmsCZ7qWsCMOfoZblFCxkXtbAEbGkbeibvpM64pV4MAsBTqE0bLPH3GM3+SpWE+J0Cu
         BvOQ==
X-Forwarded-Encrypted: i=1; AL+hErGpBdqB4RVrdRzQEowCEdp85YOn54ImoS+SisWxzJyrOr0iA14OUyBfIKvJW4M/ospOQzONggRXYohPJVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8FnSv5DtOMFzG9qWT6pb9LRPLUmBHr+mo8LwCqQlV13Ql2kg3
	637IguNSd4DkuJ0O47dIW1dfgglEbklMN9MF3VZ7bQHKTJPpfu77eN0paylwQsAHfQ==
X-Gm-Gg: AZFdTZfjhUjAgS/2Uxyt8I1uNTl6UvOznnokM0oUgIfdF+IJlImUtf0+xIyaSU3VFuX
	ifrvQXWItEDJCERK2wsauV+bZ79YSsWwC8corTYSSMkP53otKFTeJFDAvwhYZp9ubDtgLTrLOKv
	ZeOtUHKZsTIVpXPMQYGC2TARpGcyjrVadlCbydDqGT47nf9egUBJaWqDkCDua+LEkknbZsUQQmp
	EYgp6z1cByx+rWcKRZxgutbPZT/mTF/xmtKH3EysJVeGHJno/h1fUCWx9DgGTQEGEJyJOWEBu64
	ZDKtBXEAR2oTBqzeV3fwzSD4mKEjul3ODQ/G6q3zB3Pqcc2cNShVJPoX9JAPEUQDX6lpQb0RcOv
	m5b1zf3hyRgJ8GuLtC+zZo/cf9IvxoX1I9yHdvaaanl3O5LMlVxyIyQ7PbwCbBuCcqQmrjWGPjP
	gQbhCuraqyu1ia1PW6MSazOByPu+q1zeIw/ULkS7KU3qQnCeWAFJ5iLA2io8laJjrX+DwY5KHxr
	Sv6lWN/A3Xyv1Z9d+qag3lQzsghYfxFFTvp9X0CZ6mIdKsizLJOmsu3qOIra6Eti5Qs90IknNsb
	ZFGwSgBN5VbCWDprPY4NetR8XF+23yFaF+9uVUW2ryPcgblgqkM=
X-Received: by 2002:a05:6214:c66:b0:923:d044:964b with SMTP id 6a1803df08f44-923fbeb0144mr24938216d6.6.1797095296335;
        Sat, 12 Dec 2026 09:08:16 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f11cc0sm48810366d6.39.2026.12.12.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:08:15 -0800 (PST)
Date: Sat, 12 Dec 2026 12:08:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	"Jiangong . Han" <jiangong.han@windriver.com>,
	Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Message-ID: <2b7cf788-a064-4409-87be-5668330a8b1b@rowland.harvard.edu>
References: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>

On Fri, Dec 11, 2026 at 10:52:40PM +0800, Yuanfu Xie wrote:
> mon_init() publishes the usbmon character device before it initializes
> mon_bus0.  mon_bin_init() registers the device region with cdev_add()
> (drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
> while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
> run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
> which mon_init() calls at :350, after mon_bin_init() at :347.
> 
> An open() of minor 0 in that window goes mon_bin_open()
> (mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
> (mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
> links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
> mon_bus0 is a static object (:28) that is still all zero: the lock has
> magic 0, and list_add_tail() adds to a head whose prev is NULL, so
> __list_add() stores through a NULL pointer.
> 
> Observed on a v7.3 test kernel with CONFIG_DEBUG_SPINLOCK and the
> unmodified usbmon module, with an open() of minor 0 in that window:
> 
>  BUG: spinlock bad magic on CPU#1, dd/87
>   lock: mon_bus0+0x10/0xe0 [usbmon], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
>  CPU: 1 UID: 0 PID: 87 Comm: dd Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   do_raw_spin_lock+0x160/0x1b0
>   _raw_spin_lock_irqsave+0x48/0x60
>   mon_reader_add+0x29/0x1c0 [usbmon]
>   mon_bin_open+0x1d0/0x270 [usbmon]
>   chrdev_open+0x159/0x370
>   path_openat+0x96d/0xe40
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Move the three initializations to the top of mon_init(), before the
> first call that can expose anything.  They take no resources, so the
> failure paths below them are unchanged.
> 
> Fixes: ecb658d387dc ("usbmon: bus zero")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/usb/mon/mon_main.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN,
> lockdep, DEBUG_SPINLOCK, DEBUG_LIST and BUG_ON_DATA_CORRUPTION, usbmon
> built as a module from the unmodified v7.3 source.  A test module with a
> kretprobe on cdev_add() held the insmod thread for 2 s after that call
> returned, and opening minor 0 from the other CPU then reported "BUG:
> spinlock bad magic" for mon_bus0+0x10, "list_add corruption. prev is
> NULL." and "kernel BUG at lib/list_debug.c:25", with mon_reader_add()
> and mon_bin_open() in the stack, in 3/3 runs.  With this patch applied
> the same trigger opened minor 0 with no report, in 2/2 runs.
> checkpatch --strict is clean, and the patch applies to master
> 07aa4b02beee, where the order is unchanged.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/usb/mon/mon_main.c b/drivers/usb/mon/mon_main.c
> index 600c9de84c7e..c040ed6bec2b 100644
> --- a/drivers/usb/mon/mon_main.c
> +++ b/drivers/usb/mon/mon_main.c
> @@ -306,10 +306,6 @@ static void mon_bus0_init(void)
>  {
>  	struct mon_bus *mbus = &mon_bus0;
>  
> -	kref_init(&mbus->ref);
> -	spin_lock_init(&mbus->lock);
> -	INIT_LIST_HEAD(&mbus->r_list);
> -
>  	mbus->text_inited = mon_text_add(mbus, NULL);
>  	mbus->bin_inited = mon_bin_add(mbus, NULL);
>  }
> @@ -342,6 +338,10 @@ static int __init mon_init(void)
>  	struct usb_bus *ubus;
>  	int rc, id;
>  
> +	kref_init(&mon_bus0.ref);
> +	spin_lock_init(&mon_bus0.lock);
> +	INIT_LIST_HEAD(&mon_bus0.r_list);
> +
>  	if ((rc = mon_text_init()) != 0)
>  		goto err_text;
>  	if ((rc = mon_bin_init()) != 0)
> -- 
> 2.43.0

Acked-by: Alan Stern <stern@rowland.harvard.edu>

Although personally I would have done it the other way 'round: leave the 
initialization stuff in mon_bus0_init() and move the mon_text_add() and 
mon_bin_add() calls to mon_init().

Alan Stern
