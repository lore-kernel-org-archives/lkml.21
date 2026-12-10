Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903165;
	b=M+vm772Mrth9Rtkd1l9P69ADeNxx1zxjkrKbhHkJs6FTR6u6qyaNeGyKV8OLoAotloFe
	 foYhlU+5Dy6KLn+5TadI9cmGSwvouJ5z1yifiNvOjJYXm9CrDxrUsTOXGRfylxq2blgyc
	 GqPJBYGkj3CmdL4/Zld8m7FuWzcoYcV25aR2Tso+QxNLJoV8X/0iXwPIio6rebPpdi9Gz
	 nS0Wwxw/R60w795+TE2NkfLxUCWt/9yBIK69zecQytw6lc8LWxI4HA/l94rhfWr0mri4L
	 R7yJrihUGIxTsx1GInL0oDTwQ6QAM/ak6MYh9mPDTmZZzAvwh1pgcmTcF6jsti6TIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
	b=3WHRR/31F/jlpiNYeAGp9fwPqM5TREikmNq4VLNkKu25xPU2mirLK4CIBGfpvj4UyLhs
	 nd8wVoXrlVuF/lg7cf7MoAMOBAOj8nTTVf5xs9F2NZJHYCqtSL3KEW8AJkEJUa6B59v7S
	 aG9Se/3wpDddiFP/zBVEXbqLvVqQEJu4mKaBPxcba5rGdpdoQ+vxdECeMKbiGnIWlvrUI
	 T61JS8r//mml0Hyl/sCQdivZHo22Rh/lMBrZVbPJSjWFgGxQVD3k5buqIe8TeaEVsuCVY
	 k8xH1yloEkczUYJAXvhqfwJ55f3BQbEtVCSS9sULmH9/Ds9hRYJCbserQBdxH/feyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FD0606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FD0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so492044f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796903163; x=1797507963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=OIJtzKMZdmau7L8bhk0hppOuv1zOp/5fZP4EvggmY67MF6DqStf0rECSp9m9RnAYlx
         7hlmpHZ+wwrPTdTqTW/BTNam6A2n8bT4GUKeQl7yPqPmFfHLx+cDT/e8qsGuz7Rt9hwV
         bUKxxfLWLUGd0pXKZXYRRtKBsir/MmNlfoTOQ5hCA5dkzL6bVYc6b0kSABSJza1TlQ+1
         bTAg9Jxt9uctOJfGhrhuESBhvON5dhLhB6lRsqlrc0IknxPV1g/+BUHf/whO2vhmGHGB
         6chp7MgXGqOqbuvutR1d+hyD8AhPVVyGngNodq/UYPTuOnhn8BHNgsAwFJcRJQym3CQa
         ZIzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903163; x=1797507963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=PzXz0vHuAm7E7Dp6psYz1LO7rfq2nZc28BxrYThXwy65m8hn7LLkuPwgNCGpo8yNfB
         DW65kTgKH34DBvIVuGGNxBRkzSOkHb+533MFj9zKr2zSUH0PS/ZE/l0EE+WFcg++mFJi
         bifG8a/rgxC8+RJOCcR3yzBblkCVEBnVLrSTiFf7n9W2Zi9d2FLf77uyvkU1ulvAYi0j
         YsU75UL3hKLWoV3Y2U/EPMl66RR5llP+1GoD2T1xh56l/Nojtj1CYX4d19HVshcCrksc
         GSrrLxjc2kS/iSdUJydgYJbfqOIDvuKVmyuNG5h7max8PFHkzLqmz5PSVrcDdr7b/oGi
         JALA==
X-Forwarded-Encrypted: i=1; AL+hErGZvlhn2coVDqcAmbpdyFXhn+i6Uej598H5ex7qq8wMEUSDllPnjCO2FPFLJMRKI7qh6+lHePGSxDAdKJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVscVS1XWaOhrzqbndKClnHr4GJfVRDnDooL/Q3gP3WGK/isEP
	D1oIRLxgpVed38pujixGALfO6tbhgCt70lf5W29aZ44OTsDVEwepWdldxSCeFeNaHqw=
X-Gm-Gg: AZFdTZf9zimr78m91BC9vRX6tky0bwMYAVKw0mjh/ZgAbExSmNAOqcrD7o27Ec4hXJI
	t8amkT0JexWLnVJcLmUSFOP6NIlglfzHUl1llLMy5aYFTOUDIFK1W9oeB8UxGG9SdOxTs3ISY8l
	2CovTjMEQb8ws7j67epZ0BQWtcEQMWcxgblg3bDDaYukJy1bfwMqGFo8hgC+A2QuGXZcgVQWfVc
	Idx3yE/xmNG9tu0T1ruI2m+MYccgBlFfLS8NSUcgFJMp5t48mkd8Elh7uWBaas5zde8CtrlUWzy
	pPeLOfPIW/6hy1fRIwPEfsARKCUQr3zEG2AmVqObmVKJnmX4ZqXAIhKe0tFSg1NJvFIaIyJoKAh
	afsfpRzx5wqsQdGHJ2dMgL0HEbB6hzSyq9SEU583iJPCwODbWGtCSxIgNy1YVKwGq5NHZs9+APp
	3jIOvXxWFyZK/ZnAbXsMDwvBVJeATSQIPAGIk6I1qSNmXyDLST/iiz3e6Kk+6bHOEi7nvPRsKAP
	HYI9Nn29lAI+N0M8Du9EK4Zwy/97YolKALuqIRtnQladmRq+ejvYBs5dKXqcbzlG+t1jm/9xqeW
	Msd77meqRSp+xKQQlb6a4j3YkNGbloPAplicYCAM10+t8MZrifZXdniqfS/EDMvFAI8FLQ==
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4e047fecdb6mr10396515f8f.21.1796903163146;
        Thu, 10 Dec 2026 03:46:03 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12663204f8f.59.2026.12.10.03.46.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:46:02 -0800 (PST)
Message-ID: <38f411a8-ec1c-498b-95fe-4c257308c009@suse.com>
Date: Thu, 10 Dec 2026 12:46:01 +0100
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
Subject: Re: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 23:04, Chinmay Singhania wrote:

Hi,

thank you for looking at this.
  
> Move tty_port_tty_wakeup() onto a dedicated struct work_struct
> (acm->wakeup_work), matching usb_serial_port_work() in usb-serial.
> Keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork, and
> cancel acm->wakeup_work alongside acm->dwork in acm_disconnect() and
> acm_suspend().  Because schedule_work() already re-queues running work
> atomically, the EVENT_TTY_WAKEUP flag is no longer needed.

There is an issue with that. Let me comment inline.

> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
> ---
>   drivers/usb/class/cdc-acm.c | 16 +++++++++++-----
>   drivers/usb/class/cdc-acm.h | 10 +++++-----
>   2 files changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..94c2106 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -608,8 +608,14 @@ static void acm_write_bulk(struct urb *urb)
>   	spin_lock_irqsave(&acm->write_lock, flags);
>   	acm_write_done(acm, wb);
>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);

This is the only record that tty_port_tty_wakeup()
needs to be called.

[..]

> @@ -1650,6 +1654,7 @@ static void acm_disconnect(struct usb_interface *intf)
>   	tty_port_tty_vhangup(&acm->port);
>   
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);
>   
>   	tty_unregister_device(acm_tty_driver, acm->minor);
>   
> @@ -1692,6 +1697,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	acm_poison_urbs(acm);
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);

Here you cancel the work before it may have been executed,
while the device is in operation.

You cannot reschedule it in resume() because you don't know
whether it needs to be rescheduled. Thus an event can be lost.
I see two ways of fixing it.

1) the conservative approach: keep the flag and check it
for a reschedule in resume()

2) let the work run on a suspended device

What do you think? As is I am afraid the patch is not usable.
We need to close this race condition.

	Regards
		Oliver

