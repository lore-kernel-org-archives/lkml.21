Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790973;
	b=S4kZQlunApSyZp4oRLv2zEuA+VfW+/qTxVQM0ASuBjKbyiZfCD0cdnIu6qu8e5n6NU+T
	 qeIcWcd0nreom1yhLOQPDe//pDLv7ZFEydKonmg3D1nQPF/4suOfhDlgXMq8ltH138Eq3
	 rhHGtXnVWgx9q8/7cUv2dypMU4fguXCLgAlQZ9auMfMvqdMaw509in0BnJyGAz+/OMj8o
	 MhrpxLdrtFcHBrgGyVlIiH8hvhpxlG0fBnMLhIN/VmUSbuRWLMI9hg9NdkxuLmfoEgWi7
	 Nv0owRITf08Mr5OZUpT/heq1xh6EHssziVEMeDLggXurMz7W4ffxtU3eJTYt0p4vAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
	b=mo6jQwJ361Xdu6m8iaK/68T2A3YM86n6S6NLMbNlhRBdFVR4hVy4AvK6Mf+2B1gN88Tg
	 +ujx/QUu/fYOTg2rgHYAvi95lGnvNNY3wSrpVw1mAJ5+KlgC3wfDg19kr5ZWR22nTHTCo
	 3X3+XzCbcaubAhLKBVeyOYgBAm4YlwPjUCymDu3O9sknNsGz20W/oRXueHI8EwWIxvoFq
	 /e1TAu+E6WgNhmugRupp8QCyXC2Kjobx7b8R1Llku5ztu0y3LkLtkE0kUTr2KtIzy7dmw
	 1ssGxETHIhRRk67IQlxZJI5Ut3Bxa8FraPxCv7s78IH3ThdHbQ/Ubm1s1JRCO40dmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMW76Bfx;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C09606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C09606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMW76Bfx
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso529448eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796790972; x=1797395772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
        b=AMW76BfxBR2S+JPfDrE4ohoqtbKucV/sTmyDMM4hsrnu3quIkWSigfZGGgQMB7Gqxk
         MycW3dCA9LMO78H1NF0RsHjcNDKef4d/J2kn1O5skxKdqURnEBWgP1noFYegmqw+Pw2k
         bCod05wRnbIM512mtIFIdhR+PJHPSndoSDhm1vpBzQghDQzrAnnr4gJ9XsEpAr0u9HJi
         OtKCaU3fd36I+k7OuZPWyduHuUHSjzf8yKtEXdk+ADUQk8ciGYpHOkktYWuKinPMm0Om
         nOwagfs44ClV9fzV5f40c4biO/OYhZJAago5kM1y2Uggra6KEFFB9cG5zpnQzvRcnqm/
         ZMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790972; x=1797395772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
        b=U1POwTGQCLevDvrwkbKbBZkOM+y7NCvXSlO6BiYS2CwLET/FuM51Ruo5OAAc+vcaBT
         FObvpJHhSwInFRlG2NVXMVRxF8qLmfHgFQ0cT4+HwRsmxJIXTSr2sYjEmypWGdXjvydg
         Wd4OQPBBci6pur1x4h4bE5tQ0k4vqAzGGReEXqCBVWZczWtxXFR+I/CJz1lxyITj2x1P
         hw89ae+eKwBEqrqafYTCXUhG4w6xJ4K6Q0vd3YrjMLwVM29WZbMtUqGsLGU50Fst5Uty
         FOkEYlXb6qHC1pLAtdutMu7ki6xUGtDEAh3ymHdxgoHPuZzX/B8nz55/ZmhOE2hslXFD
         8mGw==
X-Forwarded-Encrypted: i=1; AL+hErHwmOPW9I+muNJmkEp8ssSg6NFxCVeTZ0s1h8tnzeMnifyBWvdXCC90Yb/MNUq0l97c7xloyuyKbJJQ9c8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKv5SoazAQOXtSNJ/BKFC9L7NZNC369QHPFNcjM2aS5rvsjfOx
	WRZ4xgH6whSVOvwbC5uVce+xgONP/+gg6izDI5uZlFs0j2nupPJBlFR3
X-Gm-Gg: AZFdTZfug8ukwmlKgfkFC4L1i+RsxWZEwnk0/srSd8iVGiwl/qnWt7poTo3H4QcHRkh
	qCVh0wsnD17OwMP5sxTCN2y8J0z7Alg58aQWZEQhpannnAXrSNIcN7G0I1KPMAQMMyiilmKrJTI
	1L1lObPANK9fvkotuCAENd23g6UW8iPG2X6ZxqCTlR0//DArHANLKUYcRBQ80AyNnN8FkxWY3Fi
	cpfegi8cK+nzEk83MznSR+w/7VghSincW06yiDlDsl+XSdHZ2uBgNaGWZbGNPdUmk88ysgzFhuq
	obktZyU7OQGNRhpNJGIgYEdugHSucZCNdpnGQw9cymT+nZ1xJr0ocuLH0W+3CoTpCbLwnbxtswB
	1EoqVo+8N7PIU94VPemN0og2axx1XfcA+cxajtO9LDjzbU36CJwbGw2W+JWnbqBob/2HpTAp65x
	VktlK4AikaHTIeUuoP/KmOCkGRM9AGLncxJlWlmn6vjCPe4S9dGlTU9VlK7SJ6fB6vYc8G5ZCWD
	A7ZCtQokzZsUYpDRzS1I2Xr/sYnp9pTK4qlZCLTBN3Fjh2nVxG1bVtS48I0bhN/qydQ9gQKEeHV
	NOGSshW8maEJXW88DV+2cZDExCzSFqOWhSf/ccwqGQG1pTm5JbfTJpAtqNFVX7gtnRRRd6O3w+x
	IXra30P3DJ0z3kPIl2jaLZAWtGsA+JSLGdfHC/+QvmixcDKDARyJB+YJEiN2WQpC7/vk5epkRlz
	JBwxzggkH7qw==
X-Received: by 2002:a05:7301:6185:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389bc208719mr1597767eec.5.1796790972157;
        Tue, 08 Dec 2026 20:36:12 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm4201080eec.27.2026.12.08.20.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:36:11 -0800 (PST)
Message-ID: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Date: Tue, 8 Dec 2026 20:36:11 -0800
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
Subject: Missing from stable Re: [PATCH net-next v3] net: starfire: fix ioaddr
 sign-extension causing ioremap() failure
To: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernek.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20260910094328.GR40544@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 9/10/26 02:43, Simon Horman wrote:
> On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
>> ioaddr is declared as a signed long, but is assigned the result of
>> pci_resource_start(), which returns an unsigned resource_size_t.
>> On configurations where the BAR address has its high bit set, the
>> value sign-extends when passed to ioremap(), producing a bogus
>> 64-bit address and causing device probe to fail:
>>
>>    ioremap: invalid physical address fffffffffe480000
>>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
>>
>> Change ioaddr to resource_size_t, matching both the return type of
>> pci_resource_start() and the type ioremap() expects for its physical
>> address argument, rather than unsigned long, which is not guaranteed
>> to be wide enough on all configurations. Switch the associated error
>> print to %pa accordingly.
> 
> Sorry for not noticing this earlier, but probably this should
> have a Fixes tag. No need to repost just for this but I think
> it should be:
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Hi, Simon (and Ivy),

This patch didn't make it into stable because the version committed 
didn't have a Fixes tag.

It fixes the driver failing to work at all, and was tested on real 
hardware, so it should absolutely go to stable.

It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
causing ioremap() failure") in mainline.

Is there a process for forwarding someone else's commit to stable 
without destroying the attribution?

Ethan
