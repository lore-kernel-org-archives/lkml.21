Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436571;
	b=TX+BaN/XnaTuiNCK9yPIN1hwID3Djjy76JsuxxkW9sVvFv/EUjG/qfpk9AfDZwio3HxC
	 2ovMgvbW57VMf11CaXRwV+ewIHsKuwBkBOA3mRmiOTjoBbiIZzHcoAgNegTksDKCLSgOL
	 5n+GdNWzZGuPkPOMZ495E4ua72tLNKpUFZ4zGu9oNnrUYNF98/ZD2x1EBFYNZ3jukt2qy
	 vqb+hGgwyBlCdtMRE2L8ZEJ1tZ6UdloEPxKx8QbNyIsf5tYTE7h81gL7Kr5GoixuLtq5R
	 CHm/uBHFGq7sMGMeOVvoJnuoGUM2iUDQQq59wNd2OwNEoSkLQFAeFRyiB/ZQfdim49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
	b=3KyedC3A1LGTKGHhI6k501Sk70q29UXasVrmeEsQU4M8eWdpst89uC8PQ4Nbmc0WOYiI
	 AbAfceljwVhp7AlytY4cdS7HXAhKWaCkfsmjPqfakzXQRo4Bat4UyqsUFJt0fOjiZTRSH
	 j0RSUNcOiW08I2JYbdZJrOBgPhgozuf80qTQP2G/CgqBxBfR+FGvPjXfLxRr/NtY/QdPq
	 ktLAlL33Bq/S+WCGjCXX67keHt81x70hNFsWy3dP9fjIjG25YQdIw9gXAO2UfrB4zQmRi
	 gl9ZCJRVyl/6zRC3vSz9Dnsq01O2dE0nMoXQ/CmfIln5Gi26P0eyeWDfuq8Fs2JImSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oppp0UvB;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D24606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D24606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oppp0UvB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so16422125ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436570; x=1798041370; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
        b=Oppp0UvBROQMrS8zrEG+unrypYutIH3Mr13M8g0ig7wP3wa79dc8hmNIchZBZKB8jR
         zbUz8BVZHikuc5ll7IXaD9pyLgnjjLHufVvL+0FUkRACiTdjVp2BU8++rH1rfVfs9ggT
         92lvtUuLvKwzI3al25lumlTjUm+Fbg3cs+hoQ6Wh+lJPvHX9t9suhI6pKbe6ZCdX173I
         23ZdYxz9KFcFAQ3EY10Rl7fR6sfnlhKJUVi4XEJ8G9jKNWPvJE+y3kG33hPNQQ1G6DQZ
         CRqMoXipckkD8AxVqWc7nIYteLye2i6z+6zs2TXfr5H7ARv0YSD3oW11CLAQMvcTgXTD
         ofZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436570; x=1798041370;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
        b=I9dXaNn73YyItRWRV87GQn4h61hxCR4wAuZvcmpJamR7B6BLovPTOWOIwZ2dzAdHGH
         OjGGg152AlWWQpuysGjjZxeNRc03FoOzQWQc/fobrs7l/9N9Hz/+/XnttFLRAcczBLq2
         uXEKiOvlMd/lSBzSqZ/AEr+lq/nWvaL+v+OAwK/FY2fq8kVEjsRWJTOqpMy3YtycqYZB
         fhT7eTnCAL3WAW0DacydlCQSU03v9D7Clltw/aivZAV4TAestIS0ggbyksZhpCLZMhU5
         8XUaRGg+UrtMJpeXF0KV/rRFGq7Gzi7u9SVtglOQlDLWWxpugk4ymT30jj42WCdX31wf
         U25Q==
X-Forwarded-Encrypted: i=1; AL+hErFl+9De2LyLVio8zNMkBJIM6Nr5FmOP8/zMWdsVZ1Ng8yinVSPHQiB0NdDIXoLtwVC9NsSgD788TJXbR/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuEm0Mwh0fw2WLtWSRxNtizavs/+NRA/xUA6x89LVE3PJdKjm4
	smZhA7ZjShMZRg5ipJLzPFF4bBKJs8cWy11z732/MzXnkwW2ZVMVWTzP
X-Gm-Gg: AZFdTZc/Y1/IBKCGA0rWgugHfgGM8pTpr8y3UjAIop+DxAcJeEzg1IIbOhbzkEStuik
	IVaxT7ENSMysdd/fgo7O7AaYa4sa14zdSV3FypXsPpCCYvQSAHZxlgOvzHw/kUPjKc/VU/IqA5z
	hZpchNmZjnaVvsNpzcRmFku/THA89Wet8a/1GRjdqI2L142SCIHvTqlFu0GnEpHPt5s8Byik7pj
	a918OcPthy/nVupBq5KCods2HxT+4SCGrI+23xzhvWhSAZL+E5Z54qk3n6kwaxckT+kIES8IHwL
	YExUyB8lCXqSPXqsNfDNpjRoUOzp/NmkPgwaMjRXRpnxaDDg3rU49B35UW7zbbn1Qpk7DlzNGBI
	9/I7Vke+fx5WKPrDNagbBT2iEDLDOQTKwYWxOeWtlRpB0DlSvK5ufZRZWSwqBpJSLHHd0LAofVm
	TCyumceWEt+D6kKMBTJoy6ht9JZva8XaTfrk7hXCfrre1Z23j8KjVA1BTmwYozFenPoEkTdfZ51
	smURdsmwfvaBZ1pXvCQ3okZGFAX9SZGvTbTwRPdZwblIiuUUd9vpFOtpgLi/OoIlkfr/lEyxznf
	mf33FTrbjfnnVwZuKLw+LAetpr98e+db3HTvRNIPwmFh
X-Received: by 2002:a17:903:1b26:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f51ff920cemr33154415ad.44.1797436569039;
        Wed, 16 Dec 2026 07:56:09 -0800 (PST)
Received: from gmail.com ([183.12.113.150])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9ca1dsm51614875ad.46.2026.12.16.07.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:56:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:56:03 +0800
From: Yonghao Zhang <hyz3367@gmail.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
Message-ID: <20261216155603.bhmoic3cyswviy37@gmail.com>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com>
 <axgjGXH-ZWPKKe7G@p14s>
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
In-Reply-To: <axgjGXH-ZWPKKe7G@p14s>

Hi Mathieu

Thanks for the review.

On Tue, Dec 08, 2026 at 09:32:41AM -0600, Mathieu Poirier wrote:
> On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
> > Release the resources on the failure paths of rproc_boot_recovery(),
> > the same way rproc_shutdown() does, and void the power count in
> > rproc_trigger_recovery() when a failed recovery leaves the processor
> > offline or detached.
> > 
> > Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
> > Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> > ---
> >  drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
> >  1 file changed, 30 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > index 8c3fc85b8f04..3e700c94110d 100644
> > --- a/drivers/remoteproc/remoteproc_core.c
> > +++ b/drivers/remoteproc/remoteproc_core.c
> > @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
> >  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
> >  	if (ret < 0) {
> >  		dev_err(dev, "request_firmware failed: %d\n", ret);
> > -		return ret;
> > +		goto clean_up_resources;
> >  	}
> >  
> >  	/* boot the remote processor up again */
> > @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
> >  
> >  	release_firmware(firmware_p);
> >  
> > +	if (ret < 0)
> > +		goto clean_up_resources;
> > +
> > +	return 0;
> > +
> > +clean_up_resources:
> > +	/*
> > +	 * rproc_stop() has already switched the remote processor off;
> > +	 * release the resources of the boot this recovery was trying to
> > +	 * restore.
> > +	 */
> > +	rproc_resource_cleanup(rproc);
> > +	/* release HW resources if needed */
> > +	rproc_unprepare_device(rproc);
> > +	rproc_disable_iommu(rproc);
> > +	kfree(rproc->cached_table);
> > +	rproc->cached_table = NULL;
> > +	rproc->table_ptr = NULL;
> 
> I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
> recover a remote processor that failed to recover properly.
> 

In rproc_boot_recovery(), rproc->state is already set to RPROC_OFFLINE 
after rproc_stop() suceeds.  And rproc_attach_recovery() is also like that,
meaning __rproc_detach() sets rproc->state to RPROC_DETACHED, and
rproc_attach_recovery() cleans up the resources before calling
rproc_attach().

So if request_firmware(), rproc_start(), or rproc_attach() fails after that,
the user can't shutdown or recover the remote core:
 - writing "stop" to sysfs state calls __rproc_shutdown(), which returns
   -EINVAL because state is not RUNNING/ATTACHED/CRASHED (and
   debugfs has no shutdown entry).
 - writing "recover" to sysfs (or debugfs) recovery calls
   rproc_trigger_recovery() , which does nothing because state is not
   RPROC_CRASHED.
 - writing "start" to sysfs state calls rproc_boot(), which sees
   rproc->power > 0 and returns 0 without starting anything.
 - rproc_del() also calls __rproc_shutdown(rproc, true), which hits the
   same state check and skips cleanup, leaking the resources.

And if rproc->state is set to RPROC_CRASHED on failure so the user
could call rproc_shutdown(), __rproc_shutdown() would call rproc_stop()
one more time on an already stopped core.

Given this, would you prefer cleaning up here (similar to
rproc_attach_recovery()) so the device is cleanly offline and the user
can write "start" again, or do you have another way in mind to let them
shut it down from that state?

> >  	return ret;
> >  }
> >  
> > @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
> >  	else
> >  		ret = rproc_boot_recovery(rproc);
> >  
> > +	/*
> > +	 * A failed recovery leaves the remote processor offline or
> > +	 * detached, where rproc_shutdown() cannot release the power
> > +	 * references: void them.
> > +	 */
> > +	if (ret && (rproc->state == RPROC_OFFLINE ||
> > +		    rproc->state == RPROC_DETACHED)) {
> > +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> > +		atomic_set(&rproc->power, 0);
> 
> There is a number of failure path in rproc_attach_recovery() and
> rproc_boot_recovery() that will leave the remote processor in a CRASHED state.
> 
> Thanks,
> Mathieu
> 

This condition is equivalent to (ret && rproc->state != RPROC_CRASHED).
When rproc_stop() or __rproc_detach() fails in rproc_boot_recovery() or
rproc_attach_recovery(), rproc->state stays RPROC_CRASHED. That is why
atomic_set(&rproc->power, 0) is only done for RPROC_OFFLINE and
RPROC_DETACHED: when it is still RPROC_CRASHED, the power count is kept
so users can still run rproc_shutdown() or recovery.

The comment in v2 was a bit misleading since it sounded like every
failed recovery ends up offline or detached, and dev_err() should
probably be moved outside the state check so it prints for CRASHED
failures too.

Thanks,
Yonghao

> > +	}
> > +
> >  unlock_mutex:
> >  	mutex_unlock(&rproc->lock);
> >  	return ret;
> > -- 
> > 2.34.1
> > 
