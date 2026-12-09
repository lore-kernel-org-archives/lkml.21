Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814188;
	b=VaIOBzl9MTa1D6AJ5P0W0oCRDioaFIJfoXnYbnO69XUmN8cYdW2XdvOhor5okMZ6qOPx
	 E+y+AiGzXk5JaEaTxt1eQR2PML2GVbFnEOXWzYFCQcNZQaQoCNc4PAedDEI01GEookg/K
	 c18cgyy21DFSF/Up36TWIdWY/Fz6s5WYN09WkPDvgR78Fet/8Qg03+b/6qAz2w/lBdGIp
	 s86Rkw9dhUSScYmIOEFx7JqqnXToIKsoGCjQ/wHa6MxLfdFcI56IUPPWJOh9rXUpyyhdo
	 t33HYwdJEt4W0lLgRy2PNSYwy2/L++UDPm8eYYYfnP54/pVgyCIPiJvRCWG/JHdm+qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
	b=NlaSeSqf6Nx6e4M/oyDVdCpEkLw8WoDOxW/51dkfD2b1UhJxYAAg63D7DneiGR4OJFK7
	 y9OsI0wHvgcY3ylaZ2yj3T0TyStGC1nmUan052i40uHSvkQeZFlCBHJOJk+5365VaKjVf
	 uSpm8TMnIZQo+dsp9wCljYwoin3fCMhOXEmwkfitR4G/HmsMU/4TE6KZlgOlDi7hPR6Sk
	 znwP4YCNM6h3y85Kc2upYl5LoFWWE9MIH+a3vm2tBvUbv8pcdLawayFfeD2nTE9stO39a
	 tJswev+ORLF+2TWIWWnC/134WeSJ1MwYeHPua/7y/3BGn8Hi4nO5KsRabXAPBvDroaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDs7AeFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFE5606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFE5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDs7AeFd
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921ddd1c983so8533616d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814187; cv=none;
        d=google.com; s=arc-20260327;
        b=KMIznl1X2ClgQO6zjV4HIHzyQMvSvQO8EbbaPGUjOjjWET+tdp/7GV/hA/NsePYj0G
         Yc+qPjj+8dE3yv5ps5Y4cSXPXyYR14rmY0s3oU75FJ5SBztAGv8pXOzGVw6NHLrZ2Ky0
         cqvYbauQv+G95XuT/gyGvpIvFIi4cOnKmoKIOKWpubbq54K9FQy7XdFI7xHZtMsTyxS6
         UdLQklHNeRaun30Z/KfO96Xm1oG+ncnYpWbXFGKAj4+EDDHcIWhdBv3lQTE8geeQFS3c
         59Cwa07l3oVe2jGa1sGwvkkoqKgiHa72l6xOXwaq/skJPM86pnezxNzJS7xBl5Yhitpa
         vYkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        fh=Xl2NZKXknoxHolqQIVP+/zMU3vPOLSmPEotcVceLt7s=;
        b=JQKM1spJZxQzDGLvhvYLW6VagKt4S+lmFHsGL3c1rhuBsNnI+I5WCO4zHGWXjRMFKC
         CzrLnK3rdA+RjXG/oOUVF9wbR0EW/5Cmktm6Y299UsR7Oep0t2/xALSLo62D12AsoSDj
         y/JeiwtR3yWOaqcyUdRg7a+WmcFvr+5Lk2SSHq6WyJtP+Of+fyAvsAwrvAdJ7Rtj7d6W
         LNoV25/dX6GGxT0nME00XN32+cCbVP2GJe62F0FddPlPTgX33w5DLbJD3giMYrCqA/JZ
         RfAd0l08d4YUcdW7oO6ILOidaj5sT1dL8oXQ1JEjGSf2VGqgHzRuDx0dQ6LA9cXohLc4
         WdbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814187; x=1797418987; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=nDs7AeFdoConeZffntSalT+6wAarUX2g1PIG61XoCB9pH0I1mX0rge8HIImZWg+i2O
         cnUKVaOifFoEOPTc5o6P1rRmZt/PEE0g31Q6aYEVQLwTyzdqKNJsCACKTlU5KHkvipNj
         9CICfFzF5P27sJQol/FqQtwrizZpndXqCDJHXb+tMFfEbcJkY3xClopfvmhSq3diloJy
         eK9Pps6BK/dtaCpww80hA2JoE1w+UAYdNaAbD/3L81UPkqG+uiTwG1Ua2Wf2Y+RFLPQx
         jBEZaeRFMQ1WJbomTm4nw1QOr9wLzxaoe1bbpPWsHf4lkPFXf+/P4RZ49tAFGUVl2/Vj
         JH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=iQrLoF/85PDMSwT0PZtBE/+r4L8MWgA1Iu5/KWLPwwHy923/L+CoI4RnuCqhVwvejj
         Z+4vDngNGZZR0oCNXgqhJpVMQL3w2OK97g7cOBFaupi5VEiOCSc5rgGtgKLudn/lf2dx
         pD2x+PAB1CIbt/ab8K8hTq7zN0yP4vtQbKjGLSLNdnvry8wEwFPIb0U5uGdOPrDbREm2
         Hp8U3s8dDaBIPbaGvzwAlOnS69327PbfHw2McBl0LQBS8HDIEqB90sCqBcqaX9tVfBj1
         HR6UrsUhBzk+qYrofwZP6CZIscoDI9YZjUDPh9YYtMJTqwLn1rLTwHvuNBItk0XeIVJD
         R2tw==
X-Forwarded-Encrypted: i=1; AL+hErH5xeYaRnhbhqiPMlUBVAjXByl5bNhYMOG+XGlZszd9yYiukfP7HzW8yA9KTegzBWGNqIPCgWDR8sQ5GjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0HQS4LQcAQy/5PX1AH0Sx1lFlLn6Yh1OwUP5UmFyHWK3ev1xW
	Lb3ZICbDtpJE0HNpYRv40stQ2PzV6yPLaitJdWxbcihf4H3jp6NxmgHgrkO5mxZeHba3c7ITEsU
	M0gnotkrMKgy7LcuRMBw2i3gHxzdZ5rs=
X-Gm-Gg: AZFdTZdVPncLVPcMGcX7RpNf8kcmxqQms44GMTUtLA1FdV54mJHHIqJagiwBwyMeyB+
	xnNP/YSKcnSn/eClucq5vufGo9WUfktn9jaVhq0KRAZah0eQ4Ht4fqZGWLQMvmFPQYmgt2hWM6e
	QdWRjVbKJVaxH80gx0ntkw/OkAru4jbXF/KlZcs5fxQrk4OOE2kEuDxxTFCkir5lJXva6sreoAb
	PRcHT3N2IHzWVmrck+lPtQtgcMNFDR1gxeayXjqWgKXWrg0V8diof5AW72St4hFmGt9t2HTxkXR
	VGRpRfBkE0OP33NkMMMUS5VTppV5NJB98EtU5Jx8VVW9AWaiBiw89oYJx2CREIEKwqLQPxu081F
	gbRBQdWGB2Byr1yPTf5aw7jLjoKUopRs7eXdueSdF0yyGycGj/2qrUgCnwwrDn5/c15mebOJT1L
	zyGjwFG1Vom2VF7Yftr3DXgHVCfZQtuoBfiOy5Z4cG6uJpac2PNZsPl72RH/3qUvYigY/xUBp1M
	oGE3g8F0NiUe7Mm6MBYrd2tWDebI9IjyiEV
X-Received: by 2002:a05:6214:27eb:b0:921:1e23:3e9c with SMTP id
 6a1803df08f44-923c36f315amr33663636d6.18.1796814187062; Wed, 09 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <sashiko-outbox-257026@kernel.org> <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
In-Reply-To: <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 12:02:56 +0100
X-Gm-Features: Aa3M54rnDUMAROF47dh-Vi_PTONUcacDxFWmSfo4_srQgjfoJmF5Tv4-RSOWZH8
Message-ID: <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 11:33:47AM +0100, Oliver Neukum wrote:
> On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
> > Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
> > usb_hcd_unlink_urb() work already done by the first two loops?
>
> Yes, but it also waits for the completion handlers to finish. Hence it
> cannot be left out.

The wait on use_count covers that as well: __usb_hcd_giveback_urb()
decrements use_count only after urb->complete() has returned, which is
what usb_kill_urb() relies on too.

> > Since all URBs are already blocked and unlinked, could this loop wait
> > directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
> > = 0) for each URB with non-NULL urb->dev and urb->ep?
>
> Yes, but that would be a layering violation. A device driver for an
> interface is not allowed to touch the use_count member of struct urb.
>
> If we really wanted to do that it would take a new API provided
> by usbcore.

The helper is in drivers/usb/core/urb.c, next to usb_kill_urb(), which
waits in the same way, so no driver would touch use_count. But the
second unlink only costs a lock round trip per urb when stopping them,
so I'm happy to keep usb_kill_urb() there if you prefer.

Mateusz
