Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127030;
	b=aLwS7Yao+BEXkPvlssL8MZcDoMDMXqRJKucJvfqXeOqv4MSr7GDzktYuYPK9xFfpjq+J
	 4WOKqcWvnpQDLcPlhZR2jtWr5IJCXwHlqR7qSXCmSeTbA8/HR/5IF3LV+rlNLlIDIf4BL
	 HpOKr8zpdATVg8ylJF1igIK5CvuVXiKNMhBCGS5CDgUUgKIsfcVC2G+I3TUwerjGULM88
	 nK9wh8FheICeX2HmgP1ajDCAfKVGZatN6tOFAcrSZd5y1Sb7u7rKg9W/KHmHohENd9Nsd
	 vy5GEHXcxfBPcYtHWUO0v5vli1Lq7ppYEF97AUOXFV6t0DOOs4n7LM6zOyktQsOve3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
	b=Bs6Sptt2Rg5NsfJalpmAxvWsgNk+twvKPJk89cUEevPn2Kih9zI48vVxp8CcOb/+Cn8o
	 5Kj7WMN/uKYmLnc9l0V8RY6NiNBW9ckUObpsxm69iIaqj3bDtcIMugp/I3msyNCG9h+0N
	 o+f0MES9Ti06oto/LSHNf3+ESViC4A+Zanjbktg/2XlW/xgIxRXQ8k+al5ZJY2zIr/toY
	 HbMpxitG8lEpI4GijxQUPh+o9k6Eu2acrYWoF8zs33wc4TDrS1ONs2gcjPMU+t7uXP9ga
	 bPFqCl8oq9cblvCTH68CGQnAEiU/UPwjymxRps44+0cccsya3JfWLkfhz1QXm2UGiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DA3606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fd7f75ff2so27800701cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127029; x=1798731829; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=u99VQZoVGxNlyV60MZQ8Tzvw9bJVSO7I01E64ZU4gzEDyRXfNgQg6LKz7yF/23gwfw
         fkmPJfyg5+UuejRaMrcejqRbQIRhp4WPoxpha6K0U8dDUZihb+RdS9J53Z/I2+m8g98U
         SXr7b/LXTaaeVo+cocvbt40zYBEFvkIlt2v6Xyx8HJzuFaHTETcRNcaCfNB0lKlsnFHR
         rF46zKrWwPNXYO++6U0gG1MBlmDJk677+iEQxkTQhhcstma+L9klsXDK/k2qf/iYV6J5
         mYncozItu+UY2m14qTRWP+QPsfvcH5qZ9ZHPrSqJoYjePSzYGl1KmUoU34xOsXM0PxpV
         OoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127029; x=1798731829;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=xDpCndefRJcfOx26a7dKdDZ04GztmqbgRaXYkYlmvgnPRECjWFJt2t4vmTjXlp9exq
         RPm6IJs4KfC8TeZzD2EM1doyJupVXOljDLUypKoi+elYJAn4EzNGC1qcg5z1iUCs1H/H
         vDr57L3kKIUd/vqSV5JqeUyaQ/BQDUi71Dmtbd7cHmryyNTcdFvTPRNIwCQYzdQQbk4n
         c8oGEsfLG+lDZ59rtGgt8tr+4VLAUG1XUTYWzT84XufQieUYUBKSCSXHOYLH3i+Qr7sw
         mAcsn7bx4S+w612EdQHODhgBo8xdZLNmxJmndIbKhsAQkv177cAc8Jxuj/CaL9IvFLCw
         ktrQ==
X-Forwarded-Encrypted: i=1; AL+hErFcuSvqDJ4LxOUHJqE3tlYs73PZjPyayjlZk3FoiDzlqb2BU5C8PN1byBv7A+Qc2LHCKpSRBb87YyUEx2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk4pa5O/PYq0akr0ebfH+43W2EVgaeyEd+NZlwP3hWHDsXZiv4
	SZhKrEjiJ04SgzG74od915QGnvzKAvwk2tAP4MoGIefKCH3Jpyd8VP3B3/u9mX5J1w==
X-Gm-Gg: AZFdTZd/St1FF2301aL+hSK3n+eSIKpWre+llJagkdoCmivDlF+94OclEE3DkHMDURX
	289zsHbHAdPF5DkfGprktL76ae5FDRdvCTMLfPz2lUEeDG0YrEaPoKFPVQWvatAR98Qo3EInJdR
	XUWT3l1nGCvxa1+DfqUbhcItIzrOG5mRp6tKIu9tR8CUX9/vAFuGu0xieBdJefZxBWl9KBO2GWd
	ylxHswQ77qsRGMgs/btRK0Zrjd1QoXlXrv/jJflRy0YyqwyGGBk6rEMgdVHM/2OB4A7oWaF2jsp
	tIOAhjhMyub9PsQmcZLtmFMVQD/98xVVtpokdNmbaFAF05zAoLK079M3bXiNT6Ld7CpMY2UCh/P
	wifal4Zzc3nNTRf+Q4YcLuDqCplczzzMwxWCuhp912Ytn0iPhsrJPBNL+2LDoHxs509QER1w7z2
	lS0YA5gPIxOt9olEKZBWYyJYn0UrreJtS4MuO8GFEHN99TulUi6/7wygr7Lot+OGNry69BDJGlc
	EECkPdDlvFXmXLL9xEL8LXS/CjeJSLGjbAg2/BO5Zk8MfZaEqZxX81Wj7Jt9T0/D1ll/vam5WnH
	pYf5cCPYxprKokkC9qM0L+bGdbmBykt0llJany886USxyLY/rzQ=
X-Received: by 2002:a05:622a:448:b0:560:8046:a9ee with SMTP id d75a77b69052e-5608f45b640mr162418941cf.32.1798127028632;
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm143909341cf.0.2026.12.24.07.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Date: Thu, 24 Dec 2026 10:43:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:20PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> gadgetfs_setup() receives the setup packet as const, but clamps an
> oversized control-IN request by casting away the constness and writing
> the truncated length back into the caller's wLength field.
> 
> The setup() callback has no business modifying the setup packet, and
> ctrl->wLength is only used afterwards when initializing event->u.setup.
> Store the clamped w_length into event->u.setup.wLength directly instead.
> 
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch needs no comment.

Now that I've gone through the entire series, one thing sticks out: 
Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
maybe I should say, could be) rendered unnecessary by the later patch 
5/6.  Consider dropping it.

Please feel free to respond with your own thoughts about my comments if 
you disagree with any of them.  And go ahead with resubmitting the next 
version of the patches when you're ready.

Alan Stern

>  drivers/usb/gadget/legacy/inode.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index e0657b395..54de44388 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1664,10 +1664,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
> -			/* Cast away the const, we are going to overwrite on purpose. */
> -			__le16 *temp = (__le16 *)&ctrl->wLength;
> -
> -			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
>  			return value;
> @@ -1823,6 +1819,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  			/* state changes when reader collects event */
>  			event = next_event (dev, GADGETFS_SETUP);
>  			event->u.setup = *ctrl;
> +			/* Report the length we can actually handle */
> +			event->u.setup.wLength = cpu_to_le16(w_length);
>  			ep0_readable (dev);
>  			/*
>  			 * Return USB_GADGET_DELAYED_STATUS as a workaround to
> 
> -- 
> Git-155)
> 
> 
