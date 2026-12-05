Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476582;
	b=2jA62ox7dcZ/fGvaB6zK40p/SnBY9Mu5O2nlfgDxgxpcedr1tTQmN2mVPYlMP97Q+TOB
	 55nS+tyQszn+44eJd1Kmpjq2oXl//PcEi4aQ85cfUoawRSukOY7ECciMZQQfUJKlrN+mv
	 Eik2QmSR4bCRXT73ZmsjZR6dJTifpIunv09bkHOt51/+rfvreEUbGGTvoQCoHvvTA46gv
	 BH6YTmb1hdpIzR/zIcH4WCHCGSUwAPMCfbEtQK6eIrpFSYhohXKOskLAgLaGnCH5QC322
	 vW79eeSlvsIp/hwRV9iKXVzDVigIhxccYV+/AGZHyIKUVStoAr5pZ3+Wa/C6QQIi2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
	b=V4Zre3SUKckZEub68H2jr2mlZhWsIZYTp0s2X9roOOGuVBR9azkzb06Ax2xd4KMPXIlt
	 mB1m8ms9e8N2+q3YaTmGNONdQbMhHlxQxpTv8ukDNiNbBd2vYQE71e+heT6ptjG7PG6ga
	 t9K3TdrQJTXC6wQYmapv/1VK1sfv346WZwU/6Bxq5DIQWpEgD3H2K0CYWnyvjuBLFcjYT
	 XnFMhshWy57MVNgmMIMJ40mfWPhvGCCyWvneqzvjBjiHxsannTdNSQS0Zx540cAWXegbJ
	 nYmANYQsQHEgZiSGM2y/9SGPoULmBS4GRijpEhgy+DR7WR5nic1acChEvk8Cv8T/i1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdJTeUUT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC45C606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC45C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdJTeUUT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so15855905e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476580; x=1797081380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
        b=rdJTeUUTFlT7mYpF7EGw7u9jaSFXInhrG3TlIskQOB7kRBD6OA29Ov4EqOMLPOglim
         pClk1+jnG5g4VR8niSY3komJXW4KIM7EhN4rwE6llz7WB9nsQv5jOm2U+elRuSCsPU8O
         B6z6NdhdIidlO6oZvs32Cj7RM27PqOctcl36LkL3Pic3LhMpK6HYaTnWPnp0O0/FLW2Y
         yFFqqJR2iasNmi+E7pElau2BGE+r39zc6NiWYbvN35giW4BqO2JFjJAfXNjfMqtD6km3
         06WSGASlQf1f3T2XgfI335NW6KX3GgGtDSZ9/B0LGvJOmNJkliJCqLBJH2o6/SqmzveI
         jz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476580; x=1797081380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
        b=WlnCLohVpt/xGGhnYQhtBYZqdA+GHdFIy73f4JGuseHB0yog57HzFXcLMGp4dWcsZu
         mGVkUzMDLjyj6RFxgu82dflGysMg+tDhtFOjivzumYLuThGCo4b/SXpBLB+vrZnKYtQP
         mkV/LyQP4AF4BuLl0nBXF3NqaOoz8RafJXBi0HhyuspYwRrgSv8mOCdmCSQqEpSlYM/Q
         fK11W6dAzpOsOD9xpvOW54xW2M8I/pVZYpNI8M4hw2J9T8xJtPoMXaQXMBvbShnZa30N
         Cf5pGE5kbMaXTSVWEvPojf2AlfRjBcS+CijplKPNZwaWQyFV6QN7HptwqqC8qYHOtt5k
         s8Yw==
X-Forwarded-Encrypted: i=1; AL+hErGqfkRn6Fn7ImGpDAhdvqyvPZhyQApAeVIBaH2EtYZTme4swSs93Rh7nGRDvvN+b3DSD9PWWiJgBe0wEis=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yg071GX2azhOJ/IY9I/Fk2+YPTA7Wy3LMxoHEInje8vrEe5p0
	/GebZ+gASSJ1KUaM9pC+uLyC4YFvXG2nZBdY7ybPXEql6OhKmx1ATolk
X-Gm-Gg: AZFdTZewmi6dnH/ATeTjzw4uQf60hz80BGTsYWgCYMdShUOw1jxu05/4sLtW21y8qlm
	b/TsyowrRuzCr6f3arG4bWZqU2qxa91MH/7xyYWv4dpr9FFk1NqUt/Aei86HI9VfmGcAA3GQXLK
	jBqEZuZKhPtg7Y2JzW316GOY3A8nOP3T0jVn0M5tHz5QhWIKVIPtHFxaRjGhUtYhJViOOqWu+hT
	+kILDdmJmmbCCha9Bg5haQBhpXIyLndJb36XepR5ydAnw6vrEg5TJzExphbr3txz3shpo0eX7OC
	Pp69N5wuX2uj4IVR7IJSnunLdzIfJqkKsZlx3wJ9JUiF3sFMJMIjK7+evCex+tPNRqiaJxL32/R
	KS95jESWY0AuPIuqwyrAxXQUpRRIfn/z2O1r49dtUIgGurZcbUMSFIhLTRcmr54k7yTTnRbAT5x
	RbL67NzxIw/lUCFE+hsiUqzM3E/tn+ge4g0mrTkvCA7lZGWo4tsDq/OUW7r0fBqMw/Vddh8fbYN
	4AsItXEXtR0fN2BKpZSxv/6H06y9hiiL80J8UoR1qYNZVXXVYJ1do7qKT01pgMVQOFZuFENpWeZ
	r1erJcgV319esjdjOjjnKnpmdIdpJszezMoLSaQJzQdl
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr103889305e9.0.1796476579982;
        Sat, 05 Dec 2026 05:16:19 -0800 (PST)
Received: from [10.51.95.111] ([193.118.38.93])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm234738985e9.15.2026.12.05.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 05:16:19 -0800 (PST)
Message-ID: <7722db94-6ff4-4477-83cd-8b1d0f0e5e4c@gmail.com>
Date: Sat, 5 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
To: Rob Herring <robh@kernel.org>
Cc: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
 <20261201204917.GA3857649-robh@kernel.org>
 <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>
 <20261202184418.GA3576746-robh@kernel.org>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <20261202184418.GA3576746-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02.12.2026 19:44, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 07:43:18AM +0100, Vyacheslav Yurkov wrote:
>> On 01.12.2026 21:49, Rob Herring wrote:
>>
>>>> +properties:
>>>> +  compatible:
>>>> +    const: altr,axi-timeout-bridge-1.0
>>>
>>> Where does 1.0 come from?
>> I tried to follow the naming from other Altera drivers. The IP itself does
>> not provide any version information https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip
> 
> 26.1 looks like a version to me. I imagine that's not the original
> version the IP was supported, so you'd want to use the 1st version
> (assuming no IP changes).
> 
> Don't make up versions.
> 
> Rob

I asked the HW team and this is what I got:
- The original Quartus version where the IP was introduced is 14.1
- The IP was updated in the 22.2, it has a "legacy behavior" parameter
- Probably not relevant to the DT itself, but the implementation relies 
on the interrupt and only report the address. The difference between the 
legacy and the new behavior only if you want to report which operation 
failed, read or write.

Do you think using altr,axi-timeout-bridge-22.2 would be acceptable?

Slava
