Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266658;
	b=SbNztDNG01KlbwbS2pBUi34/b0pGXH4c+3raFe6NWrNWkvwL6RBKJYRVEFjw2dhmlJ6G
	 D4EWVdK8e8YCX0sv45KcQj3qk+QD886c4eQR8Mng7iyPov7UqOE0m3ESJHTdGeBWdcDA0
	 SL+XgvrYo4NZT9Gr6wj7wAvEi8p4cjTJN0X2Bu9+08uAsvBpOLriajsyVQSlgzZAxWNmx
	 CHlyYcCFtKShQL/dIN1vtGlVqL0S/elhySRByfLQPI8XNGZYiOSbFdlc/dbh502iLi33F
	 EW/AsGCaseStp+04KqRAFopTHLPTBU15YjtghPVruqvR2yeB2/uHLauxpqrmvjjWidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
	b=UN9K1qxFKoDn36bou5Uzwg/zczkdmCGpIE1WuJ7T8x3a2gUQcVuyBA14fOn/WKleo71y
	 FQgdJhVDzO+73NP0Kyv7tiWdd7LFd0w8i5bWiLxG4+j7CYXAWy3tZvEVMhD/fxj3sWUan
	 PuCHEyOd7D0TyF+rj6qfnctuO1f5Y13Xf8YdR8WW22B9Jpkn4DwID313BchqbGYlVF8/i
	 jhvmpKw9w5XIH2MkZk1jnBUEro43MT4nIHzKvmZ57tX2dyYftGLlEMr299yr2oBEFV+G3
	 F/o2VQ/ppiFf0AcM1urXpmv36T+gECFkU38+69thy9uNjhGDkYqGAnOEFp55wYC2ZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RXpC5bUO;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F67B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F67B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RXpC5bUO
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92123971d1bso29635286d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797266656; x=1797871456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
        b=RXpC5bUOdaXUPkj0QZDbOWuYcWwiAnrS03pzR6Ob1imxAHRLmep4/+9/W/V91GYcQX
         9y7XIAC3mh5qFwEMWvKU/ZlAD9pJV88dBLH0+enq34nYix+N68xciKYBcMEOuUlIaklR
         ZUakAX+TnjZGkvlz76AVa2VlQwrl76+PM9+cumqn9JStMOarWYE1zXyD9YZ06Nr/qOzL
         XrHWsQJhB2pC9Cdm68PLT1Bf9dDaQHmbm4kpzB9tA8y657OOM+AcQRJD/DC2nqb59OgN
         S4sZHTjLvba/o89CfLK8UGPqUnlhP9xt3IFwMDSxXEIT2g1qyj8f3n+45Jm/GvqzDpbB
         QJbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266656; x=1797871456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
        b=xh809znmMMzJZWYOzeJOZv2EPAZT2uoGVuYon7pcSPt+nkpKD7wZvGXfJm0/TRQ99D
         r7LosAy/tQEXy+Dmj5ArsxlhKPEQShA4epfLaN5IdLUCx3ZZ/n2SssXDdx138iNjLcCg
         XpOZrp5oktHrECAWT6fepUfYKpgL/X80/kwCRXzyoD1Ct6zIQlbI2ViNPQMM/n+OEziT
         gcj4CtfGzb4I/jg727YxqjLejWsJJSBa9tlcOwWtp+g2oIWOf0WVVqlKndvUNsgIqj0T
         8/rxcuaJ1i44Qz8OoGF/7u3bCC0D5Q9305J7rg+hoUrj0xGBLL7Qjb78ueEBONput1Lu
         SQSw==
X-Forwarded-Encrypted: i=1; AL+hErE5JdyY7Wfcsp8nlTAIMad/dbymK/d/dmOfr5OylriWouCEzA7sfasNPkBSNMxoNaDYnDR8TY6fDk8nFrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdYoa7Y7/VjJUgkWI6VHmHToh9mMzCtwzMKVWgu9UDc6cV+3ay
	4xW8FqD+jCJzHYpj72XBUjy2QEwjtuCegisMHpDonfA8PqGXr8fHm4DvmmMl78SiAEVNDBesiBa
	Abrw=
X-Gm-Gg: AZFdTZfB6RuJivTma1k/dyL7XxZjls1K5imqiLlq83QpbXDWYAvNqrZQhdJTm5GXuWD
	WBrwhPawPXczjqz3aa4cN7I7DTXThqKzFxqZLLgSthlHJHtwA/4EwnSpX7V+qFDN7E8MyEg2sJr
	X3dZeUqy6QAST1rBt/C+Hv/LYIt7YdNhiNzYljxKSTnT12Su5uYH7UR7VFVdLr9YDHX5SQYqDaJ
	HyOc5pJX3p5SsFvaPDdb2PJ4XYCsg/AM29Sfnye7GiMcWrIpi6zK6LAjgPG4R2FSDqTCsg6sbmn
	Q9nnseEDZrprvFgB2kK5/uqrv/XVCo2Iy5KS4rfvPs+nziAgIasqapmmLruS1L/7Mct0TTMpSmv
	A19RJgcDEsIEvDtgZ6EhJtnzeHQOPzJbmL7qCNofRFfjGht8n+9GxGXcVlyGKaJzJUf/U4XMaoS
	jg/ywNQASdpT6RKGDPcXoWtkSfZG3fvPIRWX7nWZTjfec/wk2VZfOcD1Uo5Qn6qSw1egNY8342c
	ERES743xYe1chR2pXAwYhTLB7ix0NDfYdCCxQxEgvNKAidzR3y1fMqywaH4Xe+XShRcidVT/kFc
	I0OHulV/knqfv2zKh/VRW52BRzjLBF8EH5dpZCBmz9/41P29uKmO1qdM0CUcGpNLOP5o
X-Received: by 2002:a05:6214:328b:b0:921:e107:72b with SMTP id 6a1803df08f44-923f5e70ecemr138363266d6.47.1797266656305;
        Mon, 14 Dec 2026 08:44:16 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407b9543dsm38949986d6.14.2026.12.14.08.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:44:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:44:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <45962665-37f5-46de-9b45-7344da75962e@rowland.harvard.edu>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
 <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
 <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
 <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
 <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>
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
In-Reply-To: <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>

On Mon, Dec 14, 2026 at 05:20:56PM +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:46:09AM -0500, Alan Stern wrote:
> > Actually, I'd really like to have the unlinks done in reverse order
> > starting from the last URB submitted (which means adding that extra
> > argument).  Anything else just doesn't make any sense.
> 
> Before I add it: usbcore already knows the order, as
> usb_hcd_link_urb_to_ep() appends each urb to urb->ep->urb_list, and
> once all the urbs are blocked that list can only get shorter. A small
> helper in hcd.c could take the order of the array's urbs from that list
> under hcd_urb_list_lock, and usb_kill_urbs() would then unlink them
> from the last one submitted to the first.

Things get a little more complicated when the URBs don't all go to the 
same endpoint.  But that's all right; there's no guaranteed order of 
delivery relating URBs sent to different endpoints.

Also, note that you must not hold hcd_urb_list_lock while unlinking an 
URB.  And while you don't hold the spinlock, list entries can disappear.

>  That would be exact for any
> submission order, including after a throttle, where both drivers
> resubmit the free urbs in array order, and the callers would not need
> to track anything. xen-hcd and oxu210hp-hcd do not put urbs on that
> list; for those the remaining urbs would be unlinked in reverse array
> order.

Okay.  If those two drivers don't call usb_hcd_link_urb_to_ep() and 
usb_hcd_unlink_urb_from_ep() then they already contain bugs.

> Would that be acceptable, or do you prefer the extra argument? With
> the argument I'd also make both drivers resubmit after a throttle
> starting from the urb after the last one submitted, so that it stays
> right.

Either way would be acceptable, if you can make it work properly.

Alan Stern
