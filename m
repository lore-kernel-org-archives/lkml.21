Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203908;
	b=HecVwVmSB7Fn+w0hd6UebFT9lWIfpSEF9B3ZA4c4WLrRHN3PAj2S86IPYNY91tyXQPAm
	 se855SJ6ghD4R5ZWDSvBreEnar7nxZ/YMIN5//1HSkxeX85klp5hFT95bUS+K2eQ9ZTvC
	 lD0OjLZuyeQTDNQRuepqWVvO64jljjzLkfFhHsizzrC27xk/ux+ICSP2xDI1x6bLQRO4C
	 hz+pdb0JXeWDV12/sg6Q/5Hjxt3us/wuGbrQQxrMfGQcmg9KuqzaFb4HJ+7d5qiqak2t6
	 +2XRyTuAsPXPvSK3KoKJNsda03I/fqB/20eU9G5e8yGgUXFxE3S/0w1JpBHDSk4mPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203908;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PPtCIMSFLsaXAXXE5STZMnRoSUFlovOtndt3s+jOD30=;
	b=qyRF0rx4nrNvT1OQ63NRgJFfuHh353MFMvVhv0TAtrL+R6vPdqFeV3ieRvFJOBlgYLhz
	 kp9l3B5a1FHBFRfz/KrZ8/N7eEoNQeXsBculo1wAY4390yH1DlFIQ/kYV3h4Bqes5Ywyu
	 UCENjMdW3BW8gBiTEIJSw4+2f+N+5SDD3S6CdCXbTY46qhtXBQW3I/645btBXC2JcXSdX
	 6B6RqXgf1vMFXyWxqcQeFr/l2O5eM9FJTNE1INPM1SzFb4si0US0JrhfUP0yia+0s1K/Z
	 LriXz0c1rMyASbV5HE61NLobPJo6L9cEtozfHNLQXSRYTvNLZT0s8Pez8BsKJrEQWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbhKimI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C73606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbhKimI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EE21F00927;
	Wed,  2 Dec 2026 09:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203907;
	bh=PPtCIMSFLsaXAXXE5STZMnRoSUFlovOtndt3s+jOD30=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bbhKimI7ecQesHdtP2zin0z49nyZQwEYOYPdh4kjVHx1FWTfE1PpcLTc1AIHW2Da0
	 bnaOBAnnUzHlXOmiH76UXgG3Ulr8u46csI4oEWil1MUhFdrOMw+GiM/cKte3a5iD18
	 ++jhgUNTJ9PiaUTS1HQUxRno+iE9OwFEn1g8LIb6O7NMLDXs3APxy2Z7rH6EYn5w9C
	 nJx1suMRLlUwjVmjUOxdquj7kOpMevC5fD8SRZ/x9CjSrtJV5meQKcVyKD6BnbbKcb
	 cExQ886DfWCNPQ4zIwQJBVlWNX/fDjyzSwE5iShLAPgqhDcNG2mLCtr9xwnKRbSG1r
	 psS8TBgayGjfQ==
Message-ID: <05adc31c-71f6-420d-93f5-81a117c7f0ee@kernel.org>
Date: Wed, 2 Dec 2026 09:31:46 +0000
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
Subject: Re: [PATCH 0/1] misc: fastrpc: fix for v7.5 (set 2)
To: Greg KH <gregkh@linuxfoundation.org>, srini@kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201232434.537327-1-srini@kernel.org>
 <2026120257-shopper-slingshot-c921@gregkh>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <2026120257-shopper-slingshot-c921@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 9:19 AM, Greg KH wrote:
> On Tue, Dec 01, 2026 at 11:24:33PM +0000, srini@kernel.org wrote:
>> From: Srinivas Kandagatla <srini@kernel.org>
>>
>> Hi Greg,
>>
>> Here is a fastrpc fix for v7.5, Could you please queue this for v7.5.
>> The branch is based on char-misc-linus.
> 
> You mean 7.4-final, right?  Not 7.5?
I meant 7.4 final, looks like i had a typo.

--srini
> 
> confused,
> 
> greg k-h

