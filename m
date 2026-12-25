Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174753;
	b=WeFfI9rUYiO5eiJNJaVSTK7jTaGCWWhnl2ttN9/sal/Zq+xKWpOUJhrP+O2XEt4Ug1JR
	 Qg7kq9LjvxxCnfhKMbAoQ3Y4/q0d+tn7Di6knu08kiPJb1QZCf8UNujACcwVvNhCmTl90
	 wyyOEAaEWv+gg5vMLBc+IlliRVS2NEk7uf/YUvGctTcwu9kqOHd+rFXDGtc5OGqM9OU2p
	 zoGPmBgm+2KRP9ZZbODyzuQTuqGCH4cD5p07dhiIYuuCmqYtxA8SpXZ3zr8qLm+U0TYa2
	 ccmeFAIXt1+45Vzj9xNqCyBZzEJiztWxpD7Sn+HvzSFbTnfAaKXJSb/pjGjXfSNZ1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
	b=yH6iFI3juVam+A7acy4YMefP50/F1/hodZEssl8W5OuWFz4r4L/ZoMg7PjerxNZyz2cY
	 IrrR6eX8cz+X97w6tNWDzS3CNDV6fG5tek/bJhjQO9Bo097F/9OJlLRklK7H73pP3xX5K
	 sR7qMrjwksxcZLMdGvGrBlAQoXGzimpskHWP/qw6Yp+zFfk4TZKh78oNaqdysPEM4I8Xt
	 HPn5EajbZ/cXzngfsEpE6Z/LwQMd3iKhYO68/K+bR2F3wTp4uIQjLMy3Ea+eZA0CAUMMK
	 9ffyRHjc7nqACXOt3cAjJ/VDH1XsBLnpETbFBwIAgbvzxAwGWK7i5YxAOWkz+NV7phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF912606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF912606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3077577c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798174752; x=1798779552; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=icLYb1Ce0lDJ123a2xXq0r8pK5hLnDuJBnnuEeRjIjtTI97UK5cTf2gsfBcrzfD6NQ
         9VkGhAq8jdQadfgwunnKMj1PjL/pZWHpjtWn/t18BnyPPM2p/x0C1a1MILt4u0lZfIQ6
         oz0uv+FgQVJkHSeW3AzXWyA8AaK05abCJiFciF7yqEJqw+ISGRDKsLDMm/Bx4aS36F93
         LnAB7VHaOvQE8Xfl6RjmcPTwxFrol6dSbe7Kjo8OjCElnkxVyNWnlQIuxsiHL7AOjXb5
         cQ+k2YL/w0P5FgxRIruJCTWRWsGk/jwVsrgtJDFCWsnYoPPx2FBhKDLVZUDQzuZ1bn/j
         QvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174752; x=1798779552;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=RZlzRlSgVkYakQ4mwhcUV0DYZE9JqCvGRDlzML8oIHmWa4rv/tNSSruDpNOCMR/OCc
         ECDRCKKj14HwgqDrVekk0ykVxa8PDihgwfux3c9rqGhQy4f2MnVy4JNZ4QPaNt/tjzQX
         I8x0BAzYEvows7hiFaS0bfsVCci0r9+t2/TQ6fm2ZyrCdnTNJErVYi3H2uRH6pVZ3zWi
         +BXDtchxyQPQaFrZmzsxMtsj61Uu2ruj/kqVDOMRmbmY3K7GcjrqGmOHv5TqOabz2tfy
         TBlsdL2IgX6kBw+dYd6lb2CldnX6GiwC/VimYV1CGulwsmusFoO9VGS/P60A0tyRrK//
         9FqA==
X-Forwarded-Encrypted: i=1; AL+hErGolqgGi31RV3MDHKu/hqG5wWnPWR0GfChcOg1yM97syUepRlsLr45+GvrwnOf66gfpnuHUTpqvAUnUkHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBLidgkyC95nxOUR1wXLvjXch3Kh+ilatyus7Pns1TXnYhCZUZ
	gGS7zG2HdegCFyBofldh4mp/v0mf+gK6lrUvpzTOyaIf/6vhYHO7aCb9
X-Gm-Gg: AZFdTZdgNFn29psi9jN5GsM1TRRUTNg9dKN1HFlxKoJoZne2zxQUbXZkDnjP5859ed+
	Tr1h85igeFzLpFdp3w4a+LeYVZWXM9VLvrZarlX0iHqfDaD785o5IjqFr8aohIRnb5QtfMMELWU
	ZNpB2qPzfFeSGy3THeiRVc1gWkWKpPZkFbEMgq+06zpO7PwlSsiGnjkZk/SWDDYGJeJmEzxRDDx
	AoWFmrv1oRmibaYUzjHIt0nO0sBv77T+sdrQZK4TnBMZeg4o5z55aY0Sj2chvt1zlnJPnFoR6+F
	oGnyra6cp2Dh+JNQ33wU5x3H0bwmyXJQCsHS3M8s5+FpIL/TScd8ofoPNOAZFN8fa76jKXir7/f
	B9BgtgB5JyWG9GxZCjTYD5el0jZai83Zpyv7AWK8gijqTtiM4gRv3Qd1QYYSHBRmxMwH2Wa/LZU
	RtPoi8omR3lWW/+xt8h2OdajfgT1XnwpvDvj1fJn3+PyVo1vajzdeGpD7TSYDbBGO45Nx0f3t6P
	DGzYJ53Cxj66u0AX1c9D3Lek9iy51123wgSwbaemjo4mz1ZGERVvDVejijqhhwDHZU7QWCUesU/
	fARv3jJBHI1yg6kfjEFFKQA864u9QKoLYnqASXecgyZeXJY=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr9956281c88.9.1798174751771;
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm53458229c88.9.2026.12.24.20.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Date: Fri, 25 Dec 2026 12:58:48 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <c2vjogifvaetctng2zdoshorvqha3gkcb6lydme32gm3xtnxxf@asnbtmien6kb>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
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
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

I heard back from SpacemiT. The temperature reading is updated
approximately every 100 us in the worst case. After switching
channels, a delay of at least 100 us is required, regardless of
whether auto-zero is enabled. They recommend keeping the 1 ms delay
to account for parasitic effects on the chip.

They also confirmed that disabling auto-zero can introduce a
temperature error of 3-5 degrees Celsius.

I'll keep auto-zero enabled and retain the existing 1-2 ms delay
in get_temp() for v1.

Best regards,
Jiayu Du

