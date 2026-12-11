Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002809;
	b=tXBecH5cgiOMwzVsObT59pP2e6eJ73Buwu9hxkuTkJCsVHvQ0a4Mhdnw46tBMManD49s
	 72TWkmnx9NqwzBXMLLHZqskYBRgEo58zD2PI+vy1pNccJjRLKUAEs9yFqo0vMRfte4OJb
	 s7f+naHONRVq93nQ8Is7UYy+T5rTFdo/wFeW07ze93u6aSrNya1qsrh0E4T5F2FdZwt+O
	 CGsXzjv8i0ge+Q3aviUHDJgTdqEG15LQQ6AOuD6DDNgjCOsrDFJ33HHRktHrhuaUx6SfG
	 gnoH/r7rCo2fsjukThV8TaLsngSQrayHBqgkig4OFPH72IAu2CxC5UluuMz/Ab0JNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
	b=jaNJceAeJ6doSIyv3QwQmAwFoKDh7ONt4OuQ9PPFtlgeAW5SKmtGTdNWCg+ThL0f5eMc
	 uA3BljYlY7g7mqU8xEEYPUoevFic68C535Bi4m3PEcGGELMZkdKeAF/FVrEEufhUjv9gx
	 sE5bgGc4LlEIbreLMLcSrOBZrnswc13cxyAgm48CIXBWtFPF5W9gL/5/x3Bx9clz8cyxv
	 Ma3WlOfo0wH/nvsnMLcLb9TwDzpxK3VXBVFVN5Ip7AwoSf0x3U8VrLToHmjPL66z2Gfh9
	 QjUahaNdgyOZHe9Gk9Jwg6VmQQmAlCHiDn+2/TYjC6XYnydIYnpqMtgrvBQnXnvi2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076E9606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso428715d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002808; x=1797607608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=R+GyoN1v4PgW0vW8fWvQ7K437ZJWkq2mvCgVr+7qn4WjkJ3XdrhOD1GpqTs4KuWTL+
         N1VkbzP25uLCrgR+rRTDej5ShRfB0uEOLf32/oPjGaduHyIDNfFqYqnfsIKeb84wKIls
         3oaE5GnRND3J/M9l+O2gswpTUOZDm8iof9vydp9m38llAKiZ5Q99eiml7MnH8xi85X8b
         fMD37zRqSchmnERT7Ad3Q/xGFFRSTXYDiqtAktIDjVE6mX4xAKrUzp13N+cRd2p62WYz
         kiZnmFSJ7C+BQnlsRO5NGg1de8+rN2UQUJiIqZ9CycKGHX5dHKrqmBJgd10C91SXU5vz
         09hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002808; x=1797607608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=DKfbdnP1YmVGnKzHN/P1n9FEhBIoml3zlsP++19Se/w8AhZA474NH5qoFYnpTBHsVE
         QtyJLL1Z8PvJOX6zKYhRvT3j+nd//wPqz/D4/v9TAonGcT3c+bPjXxrcnTc2HMuqWfxX
         +fvYTJqr07K8CGRcRha0p/gol71Ih4AdlIReNJVtJ/V+RAG/7xh2OgeaiufLNXZ8wA/5
         yHdZOZzxKBWWGzMxUtos+DLP/9p1YnYUFsh1JBswWHO+t1B1FLM9Qh/a8ejbZID2F058
         BC6Oax9BW/x+B9Lz5F5LdTbhH6ExKeinjMBZ4m5Vhcvt5LSISj0rC//13M/S3p0mEC3x
         GJug==
X-Forwarded-Encrypted: i=1; AL+hErGL/bgfUGG4NBvJcLMEVEOtc0MH7ZOfr4plnduI8a4GPSKc1lICLgXWBYgU4rLT+26IQhVaMXE4P0oQlck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeNr5tIO3PAaq8ZPep6MR68RyCkmSlnaAP2pmBHiHq5DCg5yNR
	4O81cD0ov7aBZLdheNiQOc41n78mPJniC7ZyL2L/X8OlwuFG5+T2JFyT
X-Gm-Gg: AZFdTZdS1PAHofXjIVxxcha3C00+60J5Ctxrr6l+7/Wxp9aww7JZLbyoEfwvJmTJn4D
	+l8LgR4YI1UP0eBJCKOmp3uiXNwFZ1Et7beWRZGS+ETvZWRC2vplMdC7l71MNNHj8yc+zPifQmu
	K5OVP4qkXUNO6jsa3sLS1X+d023Ea8FbkBg574n9QZvPVkD99R2rSmiHiZW3Ya/Y+fep4o0j8Uj
	A+agkEKzbBqN5COBbjyX9KIqgrWs0tZsNTlCbZ1ycx8nAISZb7tb1qRuVMi3AoRO4q1uL4Kg/UX
	FY3pqPLvicuwSvXvjTHFBV2zERW6tOog5dRuUAERzbDzhcJRbebKqWyBCgpimuv5lrOEr/6FrGf
	9ph/cxSPcCE+8Tg7yq81DkbInLDFoBvB0RmsGu8RNwt+OTbJRlWAySVXdp6Zn19F9f9SLljiQ4G
	OMYGv3kRa+1SCLV7v/1D4KyaBp/pF1I4ppnTAPspMpuMBoFm+RMLamJ2DlmewBPMNX0mcnIKsNR
	wMrBRxLfbhYGtl+qgYEkPP+L6bfh+GXfwcM6cY6eT99tGXTWT0/aFr6mIB7vwNcG2p8WTxqNwQz
	zWIJJ9aaM8luYC9yL7mDgUJ5mSQCOdqHXbYrbP0JYRbo7u/mHZUgFezb
X-Received: by 2002:a05:690e:4797:10b0:679:f97f:fdf6 with SMTP id 956f58d0204a3-680501036f7mr1163989d50.66.1797002808031;
        Fri, 11 Dec 2026 07:26:48 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm11847187b3.30.2026.12.11.07.26.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:26:47 -0800 (PST)
Message-ID: <d66f2e9e-e29c-4238-8e96-b9be01ded28a@gmail.com>
Date: Fri, 11 Dec 2026 10:26:46 -0500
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
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
To: David Laight <david.laight.linux@gmail.com>,
 Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151111.4f0c9007@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151111.4f0c9007@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 10:11, David Laight wrote:
Hi David,

Thank you for the review.

> I also think you could kill the 'update' flag by making the caller pass
> crypto_info == NULL (or have I misread the code?).

You read it correctly. The helper uses crypto_info only for
tls_set_sw_offload(), which already takes NULL for the first install.
RFC v2 will drop the 'update' argument: the caller passes NULL for the
first install and the new key for an update. This also removes the
int/bool mix.

> This line isn't long enough to need splitting.

On one line it is 84 columns. The block moved unchanged from
do_tls_setsockopt_conf(). Without 'update ? :' it will fit on one line
in RFC v2.

> That code could go inside the other 'if'.

Agreed. RFC v2 will set tx_conf and rx_conf inside the tx and rx
branches.

Martin
