Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979689;
	b=XogLgceEvWhQwnDNKJnG5jiSUEtmrCS9ebtZRc3KXn/Cupuy4ufO/9b0hDruGLbR8byK
	 7Kghaxtj/0j8PLddZdbwVCppz5M7OcwwQlYdIEInVp/rabNCtpk5Rggqrn6RAkreZmm9G
	 NRr3umwu5TpQuH/tv4LO3q3OmbE3L4uJIXHk/gt5iAbajwAuvKn2ebEJvvjFp/czrjzDB
	 H7a35VkfQriGLG6Bp2AND7eQ2JjpFKEDOkm817YSAB3ozW0/A7/rhDo4lOwaGzfug48C2
	 fWcR6r2+7lqoKOOwXYOVKTBSl0XViqBOApXdyLkuIrEnYrdnNTbjwv4eb38Yp0tG9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
	b=n8J9Z7mmNIRPLYx32oxOvpZxDcbgIWH5Zz/jMhwFmPh9nYzlevJx3dwTEsOfKtPgxiKu
	 XlkTkV55V0GtXYIilVdGzqPWWwI1IGykubslo87BP2vnI46efHUsRaJaCvumWaddOUuyy
	 pQ3kgDErZtj/rNzd96rjzAWSVC9cctpZsRs1/iwMitM8W9MeiRvmGhZ93OffBdz6m8NTJ
	 EB0D+EoTwcALXVwR4eFpM9kpKpZjwTEfkrNSLVK1dv6Cs4xiQfm+TW1ngAIt46SBaLYJ9
	 HW6MY0mq6qj+qZdQdPxMg6Xr28BqhUFNwsR2CTn+PrrCVTn6o1EFgALScCx3tyedMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y+QXZhNa;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4824606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4824606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y+QXZhNa
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso786020a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796979685; x=1797584485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=Y+QXZhNaqxDjegX/wYobmYtS7qKq4Gzjrt+jNE43OHReruSIQx33KGswUAUKdcnNYx
         7mEiIZyX3dsGrS9OOvn1mafLJVXhrKSBkjh4hJ+WFFBhrspysFF8+gw/9PdYyRRvzpAp
         Z2QMJiqKg9Up4Gk0MP0RJR9qcxgdGk2na1kINEevExKxngFYi+37ZK7ESFv3EhNkjeZo
         NtqihQpqBuXFoxYfHCjgnN3aMqPOwIVptaFjG2dshQzVfe7HI2UuEwgtuN0XLFzMbsvU
         +mOlTSRC3tNWEBTgKcnti8X6ib3N+d/RHHOC+m9mE/MCXRTMcoRM+EryQtyKTkZz2AwQ
         QCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979685; x=1797584485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=cPs7PkjwdpuouFK+WyMlcO0J6wkXO/+JGEZ262tA3FMzZEl06gIVjpg0GL09uhhEaY
         Pdr35DgktJ4rbAj4jXWyI42gsoKR4/pTyrxZIoOpZOsLN0SPb40oH018yjNm7G735+sv
         p4ceCU3SzfwLtEveIsG0BEtBHWX7FYEqfetWYV1SexECy0z2wAfaKEszosVfj1aUjsAA
         GtTvacETS4gH/UeyIFskuwdXwzf/b21S01pUzE2Q7HlMk1B6BlbLkLQj4cHqe8ilxiyd
         n1jnMDWaKN0cNuzurf0eI76jqW1Nx96WTa0jEx5i88r6wmsIzCDgwA/cEo0Q6NY3kCIJ
         UkRA==
X-Forwarded-Encrypted: i=1; AL+hErGynfxZqNOJIp4o676a3eEEQWKUdBgLbF8IJhpVvh3acslE7j415YtQDXw8+IjHmJSwREPP8vYy/HIBjtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFca+R2HWO07EsrTZb06v82NsjTk451gQasNk61UMsGj8m//qo6
	MHQdZXXZAUtURkFJXrEui+TboS04eiRzLqvjTS6zhjdXsLfYD60pRR3jLY43nR8+FSo=
X-Gm-Gg: AZFdTZfFBTXWxaFYS9bAIbbVdZFtWZgF43Im6F8/Ln1q9imKpUJ2hpO2JEzVDuOzyVL
	7oZhLsVWdLZhdntMZnBvSuaxwekG6f0iyZmz+ldV5veb92aJU9Ao99rrr84SBU+NKbkVJhS1V0P
	9OBsfcEXbdkozDOdSUeosXXsD2c336KLf+J6xQBnogt9NzGmBLoNo3suCKCFGyG7KH3D/w0cFRc
	Pudk60vbMOrB9YZirpH/3fgM3zr4uThgfOT4rGnGeetIs84a0+F1xMTqUhoHRgGnp5N8qnAMiBa
	wYuDIC1wSgdwfUewIMLgnR5S7QyjFkxI0HIVblSv9C6e1Gp6phpUgSGOYkgV7yt30Qyi0oYuLnT
	1lISVk7dLKSK4RZihHlS2wQOnLH8zwvNzsjzi2yt+o/vSh9+GAmfyLvxabe9g0yQL/ubg1ysXhe
	pQCNjhJb067hOb5caXbjW3rMukrcSB1UEB2cLUrFPszUPcMMllnMZyFxqq4OxnS+2fg7n4l+am8
	MJGUzK5v84Twf1amdK96JHZBOVR6F+3OllJgXYNVs5NR5U3VqKgkRYI4z98VhEwt7mFmTKhZv4C
	mluMu4mL0AwvdfEo6peDm+Q6TR9aXu49pwx2/Vly1iEU8gdjh0/dKB2PIQT7hU5j2pvrQw==
X-Received: by 2002:a17:906:9fd0:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c55d10f3623mr118337366b.12.1796979685081;
        Fri, 11 Dec 2026 01:01:25 -0800 (PST)
Received: from ?IPV6:2001:a61:13af:5e01:a8c9:ea37:9a79:710? ([2001:a61:13af:5e01:a8c9:ea37:9a79:710])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm4365246f8f.12.2026.12.11.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:01:24 -0800 (PST)
Message-ID: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
Date: Fri, 11 Dec 2026 10:01:24 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 17:45, Chinmay Singhania wrote:

Hi,

I appreciate what you are doing. But I am sorry, a few issues
remaining. Let me comment inline.
  
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..ce81a0a 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -606,10 +606,26 @@ static void acm_write_bulk(struct urb *urb)
>   			status);
>   
>   	spin_lock_irqsave(&acm->write_lock, flags);
> -	acm_write_done(acm, wb);
> +	wb->use = false;
> +	acm->transmitting--;
> +	/*
> +	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so the
> +	 * device cannot autosuspend before acm_wakeup_work() runs.
> +	 */
> +	if (test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +		usb_autopm_put_interface_async(acm->control);

This will either block autosuspend ...

>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);
> +}
> +

[..]

>   
> @@ -1679,7 +1696,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	spin_lock_irq(&acm->write_lock);
>   	if (PMSG_IS_AUTO(message)) {
> -		if (acm->transmitting) {
> +		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {

... or this test can ever trigger.
I like caution, but we need to be consistent.

>   			spin_unlock_irq(&acm->write_lock);
>   			return -EBUSY;
>   		}

> @@ -1710,6 +1728,13 @@ static int acm_resume(struct usb_interface *intf)
>   
>   	acm_unpoison_urbs(acm);
>   
> +	if (tty_port_initialized(&acm->port)) {
> +		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +			schedule_work(&acm->wakeup_work);
> +	} else if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
> +		usb_autopm_put_interface_async(acm->control);
> +	}

This would be much less complicated, if we handled just the autosuspend
case with -EBUSY and forewent the manipulation of the PM counters.
The race should be rare. It needs to be handled correctly, not
efficiently.

	Regards
		Oliver

