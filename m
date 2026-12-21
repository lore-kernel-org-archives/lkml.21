Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880785;
	b=1482JT1ylT51olC05f03PjX0T4yrsTgAP/Sx/gXsyQeBlubRrcEKAPG85bhiyott1BbL
	 lUseK2FalAXy4FhXgc+f3hbLmljo32lAR2MXyy470rDHZw+tnH+6CpKgQLJbZX9EJuYff
	 apE92gN/nkG+FEXtEW8eto/ZM+zlczHm1CZ3PBJiuMIh/fX7mgr0z50zBWERJ1rQQXTKk
	 wnnrHASBVG16TWr4kbL2W84cUNmolUqWUk356Z35NDbDdlHRr4IrbrN5z/VhlcaXxbYH2
	 aQRof0rMK+l0yZFP0u6fkAakYwR4XUDkwkv+H9QNTxRmSVVJv1lx3epfbDcOAtOjKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
	b=Cfn1PpS0Z1WVesDblqqCQ0cidF9Q+yip5SbegljGW52Q/YVl/IpkjvPtK0K8k+PliAZr
	 JiecrAyYU71duc9OaqOsR3UKPV5mQwrXZWs1H5of79Eygb8Cz4AlI7/c9Q2xB+iT3uK93
	 4sRZ6g7TILH3m5PjtpdvxcFc/xtaQqO3QjNihi2m6BaoCkFYM9RvK4D5F2iwm23GKIHp3
	 gOLxaAyBFA6GkzsXovdgyljaITVo1jzJNIkDU8zSURPYt2kqIYeiZAjbypgTA0IEHcNWG
	 shhUTxhs6N/KMq14HCU9pTgQVS8BqwgnlexeG1bcNXbe8Scz2FA6cqAeb3g+R8jwUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="I3ngL8/G";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675FD606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I3ngL8/G
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9545d18b1bdso121913285a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797880784; x=1798485584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=I3ngL8/GlOau0YH+WXsNLQ+JoMgJ9xuc5N7WMDgcQiiRyqv3yyjq6BtEVvpbLlgQ1x
         pUOb6CUiivs8Hw5Alkv8XU1ySZi+orEfG40vq2lfbZR7REBbQ+D2n6xg/FIgLcQe/6tf
         YyibDxzMHhzJxvi2if1qcL05WothR+Z81naVpMTLytgVDBuqhN847F8pqq9MZNv+1rGz
         Sb0SaYWcBoH4/3ydLtTVNbV14uwnN7OOJ/K4z22g4LRR/nLPlf2TyZ0/+DU60aH/+h0F
         dgwgMOxF+fTeWx1i4d2SYqYdi33X61vwEIisQLuzANfm9/2PrEbdT9NZLXkCXxUaHm7h
         Z1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880784; x=1798485584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=SVYbLyjLySTbQprapTcG8QuSiY2PoSuCHPSZ2sKF3X67YfKglU0PdPDQWP7r+QN0sI
         2FXHoOlcQRDK9zF+WWeuy3cuIoroJdefS32k3ZsDJrqF/rcqxYPAhlB75MIZ74FxXVLh
         GUMJbQx7OUl+n09RNpHAcYG2kMk6V4dFbefGHHOsvmg6kClPvsZR5DZsdhTySs0R9jPj
         QHhyrrCZSRj3ALn31CasEJDOyXAxz12QhJnwSZHz1BoM+ffWbLHSJ8RV0sp4XSKAZ8g4
         JaBCtcg4FqljFM1ntfvrB+5LZQboWAJDodIjXnOaA0PGkPJpoRrIekOlFPbTIOzuDnxl
         J/pg==
X-Forwarded-Encrypted: i=1; AL+hErGWPHMEnA7z0ohnCFZcV0eMvTH5x47/SGFsDdR4uEM8IzhNM44gVfmA2rlaIFGTxhWKEzzLigsT/G8lLZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHZ/1NupEmvZ2ufHeG6uLSLp437Z9+rVdBtOYMwmfMUlZQ2+lx
	r+nAYkGH/+gnSAqZPWwwkqWLg2HU19H/c14LHeDrLvsLm+NrnDtTC0ZLTZIETQ/3mQ==
X-Gm-Gg: AZFdTZelEhYAJn49Z3f3e7RWEGe3GAr/NezgMvI+hQBUQ5rWVBrTQxjlKdMfshZeht1
	2Yxmn+p04Pdm3nrtMmaDZ5MH6EiOUKb+k5MxulG9Qr8qAz3okfBfZKLaIuXTcY4XwMYhL3LdaOb
	ZRREujymNCE5MK9pUMfvfWGUha277pFzFuqnljKnIp6/hP0zgXvwUcPbpZfO8teSn4DnEzTcyKW
	9G8tGrxRDipjLv5fZStGklXrtocajSQEsq6QSohxG5/haoslaIfQTUODpkTzb9g81MtfHrW1agD
	nRnuNkD+1KKwCWLgsrNcL+aBiwrp2hBDopbnNdPdrcihUFeLVCkWLSSc8n+WeiVpNWPZo07Pyvl
	F3zghG6KfmBjoT+C9rMj2eXj+n9z9waxxx2ZwIQ5TStXbRnDHLdFnttv+woPHcl3E+yGq7he/CG
	pkF/V/w2ogZE9NLU0rXj1ok5C5TrfNauhPBB3QOU4or1wB0Q24G4IcP2diuMAXMYKYlx1Lxrwhb
	OinUT4yY8B5FTmCmNUuNvVawpTlLbm74OifDl1xqKKCHTyoBoshPVKydWG/BDD+gj1qAGcoA1B2
	RBV8OblMd0I5zva7kYZ7nMmiYwrT0jzGHDZzSkazni2crpJQ9sjOue0jhrRqR1MmIt6UKaOOLul
	nqdpyxhqLoqRL4Stwaxs/48g8gUMOWRDJ49d051c=
X-Received: by 2002:a05:620a:230a:20b0:93f:5ab9:fda7 with SMTP id af79cd13be357-951de08a300mr1133123985a.42.1797880784183;
        Mon, 21 Dec 2026 11:19:44 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm614293985a.24.2026.12.21.11.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:43 -0800 (PST)
Date: Mon, 21 Dec 2026 14:19:41 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> For a delegated control-IN request, ep0_write() prepares dev->req and
> copies the response from userspace with copy_from_user() after dropping
> dev->lock.  A control request that arrives during that unlocked copy can
> point req->buf at dev->dev or dev->config, letting copy_from_user()
> overwrite a descriptor buffer, or supersede the transfer that userspace
> is responding to.
> 
> Copy non-empty control-IN payloads from userspace into a private buffer
> with memdup_user() before calling setup_req() or leaving STATE_DEV_SETUP,
> and count setup callbacks in dev->setup_generation so ep0_write() can
> discard a superseded response after retaking dev->lock.  This eliminates
> the copy_from_user() race window, leaving only the unavoidable window
> after dev->lock is dropped to call usb_ep_queue().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

A few comments...

>  drivers/usb/gadget/legacy/inode.c | 69 +++++++++++++++++++++++++++++----------
>  1 file changed, 51 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index f2047e9c0..024bae89f 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -143,6 +143,7 @@ struct dev_data {
>  					ep0_req_queued : 1;
>  	unsigned			setup_wLength;
>  	void				*ep0_req_buf;
> +	unsigned int			setup_generation;
>  
>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  
>  		len = min_t(size_t, len, dev->setup_wLength);
>  		if (dev->setup_in) {
> -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> -			if (retval == 0) {
> -				dev->state = STATE_DEV_CONNECTED;
> -				++dev->udc_usage;
> -				spin_unlock_irq (&dev->lock);
> -				if (copy_from_user (dev->req->buf, buf, len))
> -					retval = -EFAULT;
> +			unsigned int	generation = dev->setup_generation;
> +			void		*kbuf = NULL;
> +
> +			if (len > 0) {
> +				spin_unlock_irq(&dev->lock);
> +				kbuf = memdup_user(buf, len);
>  				spin_lock_irq(&dev->lock);
> -				--dev->udc_usage;

You should keep the increment and decrement of dev->udc_usage around 
this memdup_user() call, just like the code does for the copy_to_user() 
call in ep0_read().

Also, add a comment explaining that we need to allocate kbuf separately 
in order to prevent interference from a new setup request arriving 
during the memdup_user() call.

> -				if (retval < 0) {
> -					clean_req(dev->req);
> -				} else {
> -					if (len < dev->setup_wLength)
> -						dev->req->zero = 1;
> -					retval = queue_ep0_req(dev, true);
> -					if (retval == 0)
> -						retval = len;
> +				if (IS_ERR(kbuf))
> +					return PTR_ERR(kbuf);
> +
> +				/*
> +				 * Reject the write if a new control request
> +				 * arrived while dev->lock was dropped.
> +				 */
> +				if (dev->setup_generation != generation) {
> +					kfree(kbuf);
> +					dev->setup_abort = 0;
> +					/*
> +					 * Do not overwrite STATE_DEV_UNCONNECTED
> +					 * or STATE_DEV_UNBOUND.
> +					 */
> +					if (dev->state == STATE_DEV_SETUP)
> +						dev->state = STATE_DEV_CONNECTED;
> +					return -EIDRM;

It's not entirely clear when dev->state should change to 
STATE_DEV_CONNECTED, and the driver doesn't say much about this.

My feeling is that if the memdup_user() or the queue_ep0_req() call 
fails, the user program isn't going to retry the transfer.  It'll just 
wait for the next ep0 event.  So dev->state should be changed before 
either of those things happens, right at the start of this hunk, rather 
than here.  That's approximately what the original code does.

Also, I don't really see any benefit to clearing dev->setup_abort here.  
That flag means a new setup packet has arrived since the user program 
read the one it's responding to, and this fact remains true even after 
the -EIDRM code is returned.  (Of course, the same reasoning applies to 
the code at the start of this function, and the two places should behave 
the same way.)  In the end, the only difference it makes is whether we 
return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
reading the next setup packet, so it's not a big deal.

The rest of the patch looks okay.

As for Sashiko's complaint, I think we can agree that this driver is 
meant to work properly only if the user program doesn't make multiple 
concurrent accesses to the ep0 file.  If you want, you can add a comment 
to that effect at an appropriate spot.

Alan Stern

>  				}
> +				if (dev->state != STATE_DEV_SETUP) {
> +					kfree(kbuf);
> +					return -ECANCELED;
> +				}
> +			}
>  
> -				return retval;
> +			/* Pass 0 so setup_req() does not allocate a buffer */
> +			retval = setup_req(dev->gadget->ep0, dev->req, 0);
> +			if (retval == 0) {
> +				dev->state = STATE_DEV_CONNECTED;
> +				if (kbuf) {
> +					dev->ep0_req_buf = kbuf;
> +					dev->req->buf = kbuf;
> +					dev->req->length = len;
> +				}
> +				if (len < dev->setup_wLength)
> +					dev->req->zero = 1;
> +				retval = queue_ep0_req(dev, true);
> +				if (retval == 0)
> +					retval = len;
> +			} else {
> +				kfree(kbuf);
>  			}
> +			return retval;
>  
>  		/* can stall some OUT transfers */
>  		} else if (dev->setup_can_stall) {
> @@ -1500,6 +1529,10 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  	u16				w_value = le16_to_cpu(ctrl->wValue);
>  	u16				w_length = le16_to_cpu(ctrl->wLength);
>  
> +	spin_lock(&dev->lock);
> +	/* invalidate userspace copies started for an older control request */
> +	dev->setup_generation++;
> +
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
>  			/* Cast away the const, we are going to overwrite on purpose. */
> @@ -1508,11 +1541,11 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
> +			spin_unlock(&dev->lock);
>  			return value;
>  		}
>  	}
>  
> -	spin_lock (&dev->lock);
>  	if (dev->ep0_req_queued) {
>  		/*
>  		 * An earlier ep0 request is still being submitted or
> 
> -- 
> Git-155)
