Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797283563;
	b=wVAtijIqccE4b6Y5n+RS/BWuFPw3iMlMyHXyPSgpQHxIvcXwdG+gaVAVJv3dSOZBfeix
	 5BxhxX4ToWtTu9r4pe8ZwUAdQAE/T0CPv7UOTPqw9tAa2EF4LnsZYe0H584bloRw4DZmu
	 QrB/UGsc56oob2Q7lzLOQNVXLLmn0hc4hOxsptJBuHsayvAYR/Qh41OmHGqt+lnJ6hG+s
	 f24I02BvzxyPXsokaWp0WSOyZpo2QIqbpvI1ZlGjAAm+Dqh9kd9LSM3vv2zhRcLVpD9w+
	 qq63hQwCqmU7CAJZMMGq/jySbLI9ghH10cFzFJ3j21WHwiasyDMTYXbstDGR9KogSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
	b=lfRmtgKMdA8JN6B0zKx+p+72K1gBYg1wXsvJSYvevGv3oR3/HyHkw02fgGExTd+BJ1Ta
	 hHXCbofb3OJUyFvRRFC0lKSQtsHSdRiG7Dm1zNjpov1TsNT3hupDUZWo4/5mtyakOudVZ
	 xjR74b+b21FDaVvhkbjwk2at92kENyGGHZqqjySrWtolY4c03o4yXfY4G+Z1r0WPL1eIu
	 /8oLKgk1TJj0jrQ1MRRZv5EVOcS2bmvzRUNQyxoy1DJ15VHfryAtjeiMLGtpkAOfCysjM
	 IW7U5ZNU4scvqWH8zjrdon6ZlJJUbFSYxW/lNysKLC5Scj9LJ1SD1pHDjNG0pVKnCkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFdVzEiN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211DA606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFdVzEiN
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso14970566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283561; cv=none;
        d=google.com; s=arc-20260327;
        b=RJXWUYYXqUL/tExb2S6TTpYuoztES2jE6ZOyTKvmMdPNnLR1SCRqqpkMSz0lUfAZ9+
         rVx57rZUuIXDuyYuY7i1rjze1lZGwOksg76zPQ0A9GAuBxdtZ0xYzBtacCTBBZZD7G6C
         IuPVbRI9AHsHtZUZkaU1L8TB9OfH7wEoKUx9QpDRbXo2GDgm4jxbRm0WGoPffzunragF
         kAAY8TeW6Vr98nivkmh/dzkcGefvGEJNlXHI7ZoPjb1XBndHGyUsVivE9nztKeZ8KLnl
         RVC70jrRzWCP3SbeluIlzP+JzNt+F7xHV9Oce2pCmM045oUX1mTeTcoZHreFU2CJ0Z9f
         6rqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        fh=oYMjNMFnfHkiZYNk70ZyQu8WDX6K1wxuYNlFnhAYgYw=;
        b=kWGwYw5D6f0bZsBvYM4QzYTqZdAc9Pjk7mPdplcDQL/pINik6+Hjyak+hseGxRp/E+
         8LXnZSu9f19FXwK2ONj4gRglRsv8MsZU78qJGbmB67OUNrziqrkgd3/pSsb4uqYccU9K
         BwiTXfH9XqA/GRBLbhkeuRb9aILcQW9P2soFAM4xzAYzlSJNzQdr2w+tYPNUNhzHkKAR
         Tu9Rk4REeJxw9sNfFSFnsP+83wMJwqnE8Vm5SEtZWog4YnuIX4b6iHquSunCNBG9EqGr
         +1/z3z9jcWp1gxm/0EQzGmGjAo8PioBAJNX86iSd9wCrZTLRH6wvImu3rcEdUpIrNwBd
         LhuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283561; x=1797888361; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        b=WFdVzEiN6G3Spfg7M2rEKfIX0BjVGmbOrQMf9kqhgi1qOtIga/bfVks+NZ1PKLxONh
         kPW61J5ZQHdSLqfVSSXyx//i/PMd7mNCgCgV506J5hP13uSECxAB/0GcA+qSBBA4/PhZ
         0eR2kZ5k5r88t1Sc0Ww21978+HZ/XA9PO031Shtlvnrr1SlrNjn5SD3jGc2814wdQ+ZO
         P/KSOTHBglsczkeddgxd9rYc3Qul7rl0va1zLQBhw2y4Qz//M7C+olYaEQHwz0ZbEbJ3
         rORw8gDRUci5fFYYfG6G0/DPBQHiWeaz7EWkZAY0Edn0Tf7weREt/CY3L0ufPWNkOqay
         07YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283561; x=1797888361;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4n+v4PbBezO1t3ycxZVcHDsj7McT3wnDzuwkFlizx4=;
        b=1CN8N2DNmt9Is0dkZ3dLJ4+AO4mAHG6y6v+JNT2Y1Ubq0dVNJkPEpQWdh/wsN+yA3F
         TQaBa+P1Dda5ZBMluIxtkiAvd+GseFsV5vkeRygomGe3TpItfokDyjdMLfnLiIDBXbEG
         XdLgva2niJ2oURCB+8niTq13eCxIYbnijygTvnLIrtiZ9AbjhWlmUt8jBfxJtfQqCoCx
         gliv3RtSFmZGMojjz2V8FS19C0GetiU8uvKEqQb50asTUILIEIHN/tFQ/OQowWbZLDt9
         asGDgHznAf97uYn+HY/Vltt5VnO6/VC5MVAbUFjObYAmwWEwzd7h6cThK/bbetfoHntQ
         6gJQ==
X-Forwarded-Encrypted: i=1; AL+hErG2R7JhbqW9BIFkPUPyl7IvpkTSv/3XukkWol9tBdbcVAclb0GUgylq/hOXXIsGbuA78DXsV/vFu4z7jc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s7ckx+rflTPq3BVr8j+JOpVhAnWloPWNp8Uobh425IC2GV/Fc
	bkP5+2dmg0TW8UZg6LqDtDgN9xcGCLxHe7DomDSVJIN2WqQg/QW/zVwbFUZxNhfL5TONE9N2hKP
	dHytrgkfxV61KfsPRosrh80JCr4zx7dI=
X-Gm-Gg: AZFdTZeS8d3u+IdrNZGxEnjusldNx1AO1g6oEBO27euek9ARbszG0JQg9Vdy8KE5tpv
	xNsTsH8Ajx3pUzSBzrtdlYeGUDrER8sC735RexXOLWMTL6oEVhdcbQ5005WfPtphF89oAVn1idW
	LZQ+cNpSOZy6H25Z6YoOXNc5exP6Zv1rCqdhMBNxl+B0kWh6SbQzXg7TdrMO2IV2M4EAjpx+R7J
	akVjK8oJIoV02SVDwnmSQ+pBp7Wn6nhUi95+M6VJlKRFcrLdSefxftJTZ9pxY2QR+wpJK8Nsw9C
	Ls3ODC0fBA9NnxzpJeGbef0K6HeDlCQmwUXRM90ZeCAK6z/OWkounapB1XocRkeyseGCNkD3emD
	7P2lpR828K9niK9oN8AwRPPB7QGAiif37Hng=
X-Received: by 2002:a17:907:d91:b0:c55:854a:55a7 with SMTP id
 a640c23a62f3a-c55f3864591mr478183066b.10.1797283561360; Mon, 14 Dec 2026
 13:26:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 16:26:00 -0500
In-Reply-To: <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org> <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
 <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Mon, 14 Dec 2026 16:26:00 -0500
X-Gm-Features: Aa3M54rP3V0A0PtyXvu49MLPjtcL_yOUhDk2y6tofZSSvCcsEMKcQhrUDvyhwNQ
Message-ID: <CAFvbL32ZAgdc8ruvfKFfTdVBL6qJC4+HgGciAFkY89Tqzik6Pg@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

I have obtained new runtime ACPI measurements using a small diagnostic
module signed with my enrolled MOK.

Both tests used the stock Fedora kernel 7.3.8-300.fc45.x86_64, with
Secure Boot enabled and identical ACPI command-line parameters.

Without the DKMS workaround:
- TSOS = 0x70
- TPOS = 0x70
- THPD = 0x03
- IC3E = 0x00
- I2CD._STA = 0x00
- TPDD._STA = 0x0F

With the DKMS workaround:
- TSOS = 0x70
- TPOS = 0x70
- THPD = 0x03
- IC3E = 0x01
- I2CD._STA = 0x0F
- TPDD._STA = 0x0F

This confirms that IC3E is the failing condition in I2CD._STA under
the tested Linux configuration.

The remaining question is why the firmware leaves IC3E cleared. This
may also explain the Windows failure, although I have not measured the
variable under Windows.

Regards,
Davi

On Mon, 14 Dec 2026 21:50:10 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 14-Dec-26 21:44, Davi wrote:
> > Hi Hans,
> >
> > Thank you for looking into this.
> >
> > I've generated the requested acpidump. It is ready for upload to
> > Bugzilla #2597506.
> >
> > An additional update: the touchpad also fails under Windows 11.
>
> Ah, ok well then the problem is likely broken bios settings.
>
> Sometimes the layout of the bios settings in nvram changes
> after a bios update and the bios updated fails to clear nvram
> making a mess of things.
>
> The fix typically is to enter your bios setup screen (e.g.
> press F1, Del or Esc early during boot) and the select
> "load setup defaults", follow by "save and exit".
>
> If you need secure-boot disabled you may need to re-disable
> secureboot after this and sometimes yoy may also need to
> manually restore the boot order.
>
> Restoring the boot-order may involve needing to boot Fedora
> from a livecd and then run "efibootmgr -c" to re-add
> the Fedora EFI bootmgr entry.
>
> Regards,
>
> Hans
