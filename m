Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798593625;
	b=jJo9oc8fmumA+Gp02RKZvEhotXgpLvte/wx6N/HTfiaZsKyi1J/uDTfM7QHeiOIJf7iV
	 8bXOO+whLqZ4GP1fcffbSpKPeNGH3wAOHeQrnFVvsM4fhxym2T2XCrvk11F47KtR67MY+
	 jCUyt32S3SNhCOiA/Twn6r3qx9uKYdJHchzeW5um97in7/yv181lkFAMwtb6Yqf7VubqY
	 5BncqTOx5NGRKejardQRFsQq2aZTGWBTV2lZghz35+gXDa6g7/8kek6vBQAudd1Fg6CRH
	 ZeZrOsEdTH6E+X+S2cS0xScR3CpmZiD/00T9ZxiQTJZI6m11DzpZMxY/1CL2iCkJ6ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
	b=netkZyhzeYfrPiUnRXKQHYeQz1iY8giDanW46l/8BPPrfE1EU7QQkzfHvVn1PCmGr/mF
	 6TxUtbkH5ay79KIS5ONGQWakUoDVnpslWYcng9fWDPZKulZc0xmlXFmQusRj84dCJkuGW
	 gJ/4ZMnNJqMwkpOnrNQ2YzFkBPlW4RmF1fCiPfJqTeC+w/cjbQgJ2JDdaurG7f86unJa1
	 V7ds5uzhBmFCPDNxZ3kcipv+YCvKsDHzIP8ufczxXgxgOyi62ZLx6ZN9/pFg/DkeDEb7x
	 +ygVblB64Ae3YB2oFIwp76/M+r0Qt1cHOyCAxuvKMghTjpuR2AV/VvOP0/lBq4fBbSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTz98Spd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27CB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTz98Spd
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f515db4bso58248417b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798593623; cv=none;
        d=google.com; s=arc-20260327;
        b=BIIWndm3SIhD3q7mkNY9z01LPY5x1ONxhzuTlT3ZEMZ/sJUtLxzom8g/asecPnE9Ej
         mGL1zktCWQHzDkCumwVF7Q2zIJV7g4pxJEYygLz77XLEjZ4iPCxmorMpIivdKXFT+Se1
         +CpUMLplVappo+aK3RqDefclnHl9xk3J022DexcUOh2U12BsL/PfhMW+8betkjieakup
         x7WCveo2CbLdpBkQAJDIftSxmckdA36d/3qKbaItGoxSelQ2EhTiI9Q7X+39ubhPFncy
         UZ/Rv2RbVR2QKlzjY1mRz49nGsjIWV0rGfBQMNUVbxK7rzIIt8Y8gAkHPURjyeI0wmli
         mUdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        fh=4nhN4RcI/lQa0Vz7JUibM+bvrfkGTmUpvDSZ7A/vusY=;
        b=n+lnjXUS/O00kUXCkcKXGpcTzmndG/mvD0eFU/l7SWQXMZ35EdUE2frKNt3EFSjs/M
         LPLDvjn9mAclktkDYXmSfu7/xaxQ6X2MxqQaNAdRvn49Py7gJraukZh96IPEnCKwwM3Y
         QsOtWQIrCu/iq2cNcGNIr5cmtJHHYov6c/n1SAs0VP+dL/IyoE4gE3KUAYsmX896XpGQ
         adNVDJ/MrenYr7PG+UZYC53xVZuCOhOhgTgpSa/FbdZHqvq8+xT5YssRfONXItfXXJnc
         ZXRKLvq06bF+Zvlut/+LjEUNkQAoZChj0mdBGiWdbox86JHDUtytjLrzlOBVcYQjfNmd
         UZoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593623; x=1799198423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        b=OTz98SpdePmrpEhps3PfufSJqUALNJhkDQVCgBZQ9rDSv++2v7t1F5B1gx5RdS+1QF
         4DtdeytzsKsRuqPegeOUPu7tKvEm2nkAcnTINmAE8VSKUF9EY+X3zd67sr3TJopIZSyV
         q5TF/dZKVW8OjuZE+0etOgDKVN+Q6bg6x9OJ/lil7J8hu+ZGe4EvuKSP58M/kL8YMU0O
         iqSV7leTxyD2OxbewI4mbdG7gH+vi+rjHAVGum2nOkGAEp9yrGYBi0F4Qp/TSVJzUYSt
         qb1RcMQ1r747/QQLeF8ZU4rpUcb0oeMslVYAUCp/29VlLvmH93hxQgsm0p7bY9sY2cgr
         rt8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593623; x=1799198423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        b=Imw4OqIAlelcECqwcWfygk3DO4M/c2xmlo65+HAOjeLNvI5jNwAzfIUv+hBCMF9xzk
         E2E0NwUF+TcxIG7g9+hZC635rx/qoka/1VpR6kp5OWbrPc9UQ++vbOlS4GO4efToFMag
         qQ6GoFWTASazY7zL4oRJJKgUR3x9/m4c+Kq6EOkDDyKLHE86QhAOs6cUttu0A5korZZ7
         QwQIVRajLTxO7YE0bdFhXfyueAbpOFXITylr74yVhwY6Zqcnf4Iwy6cBpRcUmyE1s3ko
         GTtTXls+oeEMnhuEZTfQ1v8sBMRGEB5ljkFQ19R3njMKpTbpU46XdCRN1oENzWwGcgoY
         GIXQ==
X-Forwarded-Encrypted: i=1; AL+hErEyPhlSnpNJh2I1QQBXw0gSpeXAosBHhZg4wR/5L83dygQBoRSLesp73K9QGVeDZiKbMe8AIEkvRrxZ+X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGESdKwIp2varqcNLi2tDqdqSIL8bM+uGZxFuWzo0NQ0Qb5rG7
	IX4ETEWcRrT6ZxUCZEdadVUqjBhNj4swRVsU+tJi3cRjZWaU/8Q8FOZtq5Nn2fOu1gN/3JQ0V3C
	mW6CV+zHMy0Iu+jgXePUtxY21sZIrpXddBSdzJsLICVSB
X-Gm-Gg: AZFdTZe6yeW3XLbBQulhTXO/P9OrM6gKlhwvqGlblhSIEdGfNldpN3Feh7IFKZm2Ez8
	PbUMY0YCy4IzbyHV4/Yf64v3POKJ0StYjus42wJl0XippkkXSnyoI3OZeRFXCTl4FafGFqHQ0KN
	oTE/UqsAi73SRr7BDmyvtR3wHND+BSBZDfxAwO9W+JDMsA0pHhVf0XnVBGAkk9rsQmtD3mP9mTD
	RvD+do0qluEwB/B6u7YI0B5UjnKI6zTSM2GODIZMqJb5K2xtEN+2afDVRWtPni/Y86CkQd0ijaX
	5392/lSgwYe11j4QcJY040/gcILNTOCKr/DVggO21FqFP+spNOwf+/mO/qqrmjqQzohDAu8oCpC
	bRDq7d0vgxsZnBVajVB196xAW6PX7fTH5cQlRh4u3owI3nv7k5er2OKhL7CnsEtrPp35bRonMTN
	8mwJmy
X-Received: by 2002:a05:690c:6e83:b0:8b9:4914:1bf0 with SMTP id
 00721157ae682-8b94914217fmr37913547b3.27.1798593623656; Tue, 29 Dec 2026
 17:20:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179836415049.27068.6011191152364476713@gmail.com> <79124a08-a94e-4c23-9b0d-ee88b9b867c3@lunn.ch>
In-Reply-To: <79124a08-a94e-4c23-9b0d-ee88b9b867c3@lunn.ch>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Wed, 30 Dec 2026 09:20:09 +0800
X-Gm-Features: Aa3M54pVqLLQ_tuQ4oO-FMxgvPF2uYoHZg_nDcvT03L7Z3QDkPBwprcrh3W63NI
Message-ID: <CAOhL8pafcQtd1xEOyW_23v7aVP2PyrFWv100q0qGR7sEC=bg8Q@mail.gmail.com>
Subject: Re: [PATCH net] atm: copy device type name in __alloc_atm_dev()
To: Andrew Lunn <andrew@lunn.ch>
Cc: Chas Williams <3chas3@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 06:52:00PM +0100, Andrew Lunn wrote:
> On Sun, Dec 27, 2026 at 05:35:50PM +0800, Taiqi Ding wrote:
> > __alloc_atm_dev() stores the caller-provided type pointer directly into
> > dev->type without copying it. However, usbatm_atm_init() passes
> > instance->driver_name, which is embedded inside the heap-allocated
> > struct usbatm_data.
>
> What is the life time of driver->driver_name?

In the four usbatm mini-drivers (cxacru, speedtch, ueagle-atm, xusbatm),
driver->driver_name points to a static string in the mini-driver module,
so its lifetime is tied to that mini-driver module.

However, nothing in net/atm or usbatm holds a module reference on the
mini-driver while struct atm_dev is alive: usbatm_atm_devops.owner is
THIS_MODULE (usbatm, not the mini-driver), and neither atm_dev_ioctl()
nor sysfs (type_show() / atm_uevent()) takes a module reference when
accessing dev->type.

Once usbatm_usb_probe() fails or usbatm_usb_disconnect() returns, the
USB interface is unbound and the mini-driver module can be unloaded
immediately while a concurrent atm_dev_ioctl() or sysfs reader still
holds a reference on struct atm_dev / dev->class_dev. Passing
driver->driver_name directly would then leave dev->type pointing into
an unloaded module.

That is also why usbatm_usb_probe() copies driver->driver_name into
instance->driver_name, though instance itself can still be freed before
atm_release() runs (both on the atm_start() failure path and even on
normal teardown, where atm_dev_put() calls dev_close() before
put_device(&dev->class_dev)). Copying type in __alloc_atm_dev() ties
dev->type cleanly to the lifetime of struct atm_dev itself (and avoids
the same module-unload issue for other callers like solos-pci as well).

Thanks,
Taiqi

On Wed, Dec 30, 2026 at 1:52=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Sun, Dec 27, 2026 at 05:35:50PM +0800, Taiqi Ding wrote:
> > __alloc_atm_dev() stores the caller-provided type pointer directly into
> > dev->type without copying it. However, usbatm_atm_init() passes
> > instance->driver_name, which is embedded inside the heap-allocated
> > struct usbatm_data.
>
> What is the life time of driver->driver_name?
>
>      Andrew
