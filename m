Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119955;
	b=NORNdS6rt5AI82CrDzIiMkJW+F0Z10EpHpbBUdpxHvyT9Z+D68IXQD51mu9l4M5nVoik
	 fcde+X2d+2d0jNdMIfc13BYQVcVdaIS4jckxj/cWNo3M9dKe6BHMlxvzBBY30cF/yOUI3
	 PJKOt78eprwdubu5hssQGOi/mukNLLtw0Bt7MMnpy3OzuHW9/BbogkbRGAqKvJhzXT0SR
	 tssnMs+yUlYkWiukGWI2nXDSTvNVXwSXxvH0LxUlMRZIVkpFCjJrLrLlT/0PFtS5a0+bm
	 f7DGXUQlZksZDaHtE3XIoM7cTnlbj9meZQ3Fg5AtUQTP7KGyUgvQvusDdq8kl9UK3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
	b=PAbLPaMln4laGT6CvlJU5PT7OFA6n7Pk6Rj8nnH5yZoGMRlsMtHU6CIZRn9c6jNuZ6pM
	 aylE7g7dIvI2ODc9cqRIBB2RU/XAPeHVe1ew2eLLVgYEvXoL3kfRmT3bO0zxLv53asZv4
	 FMgdYgnDOdedHI95xMz1pE3o+yKLiNwwAYCbzpOMclCtrNrmmiuA7CcSpoRW4rqzbfOJl
	 +FKNJJ+Aozg8pPP/iCyJhQbcHmu3by3kDMVIKG8fpFxArtTOxhcOnS1U7PyziUzXKJngP
	 viwYVCFvGjT3mA6IqCZyE7SHiQoyp0X8bOeYi7Yl2KYMsQaN+WgeZUY9NcFqK6raKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC01606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so17170365e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119954; x=1798724754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=rOyHn1FTMqnlvQjzt9QniQte46rjdbl15vVcioBVxGg+R27nCUO5FRVFMlTIrFXX65
         I/xlJY6G7f5Nd2KYFqzQ2nBDuBbkSDg4xrtIfQbwg3JOAXbdF6O3u6zNTsdXguhOnxZ0
         lfT+2OodIPSnfqBNKxrvk9C1a1lsGZkD0RA65YcoUIVo3165Ab6VBtmX29ccoV2WlOyv
         /O+mo8s1DsJc5lCH5RBiy6HCyNU4MZ+cgxiPtGB0q4eb46JTzilu5qv6odj/SeyU4twf
         aJo8X19haR9HTrf7ATqNLEuJQiHRdhRjXbAAcc2fE6G3ewj/R4hu0irRgWR0pFWEC/m1
         B+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119954; x=1798724754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=fktyTEb+NTWhysFc/mdPDPRFYftXYAttB3KqzqgD2p3V3N/NRgfC8SNafkvk+n5k1a
         NvrmrI0QqGnq5G8R1L9PcIrkxXm+pcz1ZxalCpJRltFaHGFzSjRviCFFTI2Mkj+QuG8J
         Fnt0Yk4rbQilysZZdJNSOsOX0fmLx5dfmFmarpUYL4VqxSGHNApQID/pKYY6ORvx6mpR
         /P69YQqKai7jqTEYi9wNWUomb43U6tEGtAp+kS6mOLkXWqFlN1EpapPHt/7N7qdr/Ubt
         7XQh8O/h77Dp/Eai1agM60oqU7sA1DWCYAn0EOmpFVgoESTKM7z/DIoV1Z0tX2zUgS9v
         NyOg==
X-Forwarded-Encrypted: i=1; AL+hErGsW2s4HubOE9e4s3esP1aU4JzROfBwfuL3Y1MRxH6Socnq63KcaTS/F3Ov/ahYm4u0sxtdNJRqNRVcfCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4LDjX09Jd1ULlg3nf4aDigrllLlYRjxHCfGa4Do5/m/+v2Qf1
	Mhc/HKQCqNkNlVZjl7Q5WpgbW3P415qHVLlkKxBufrj5bFlADi8jyXWd
X-Gm-Gg: AZFdTZfwLnM6tWynvmR/ci4DpI5NuMbHuQcNB9CJf8iXLoHVdfuDvpmcVKxZYgE7UDf
	WisnESbZzEep+K5RdubDVo24cdgFeNHXDaVPjTrTctQBAFNOVSxLDVva/u9kefMUgQKBkL7Ns/4
	1cZvW71QeuvrKWYD8k79lsVai+/nEw2WUpflewA2H/gQfMc8kiT6IoxTOWZ70wowRoVNd43XOsX
	Ls14YviHNfmZ+6eARfqc2aXMgQbcwiL/45qD+Ttsjc8XyBqmzd/MdphYGoibuCoT9ieNRNDw4yk
	HcBvSI1lFK6UwAAXZUsHYXAnCwmKWfvK1Smpwz6Ey22z8gEf7PRPpnhNJcMBhAIlKqT0b1kDj3L
	1CwJyVJBlidIhLSx7C+dkFA1M8oiQBmc9MgCLJlZuNeOMgX5wfkK1pNZtLBezGUzML0ZzGGPKzR
	LJYIVnWepEIvrA1ZppNlXUibqGt1nXAedvpLII9HfWLkGApwz8zBHP9tRc9IQOpKwHX53+k9afv
	+7QtAriQree1G7cJ1hAAP6TlCBmfGg2YuWE4NdtZaS8kMfzM0FZt+8gHsf57V6Sc2A9OYhSYbUL
	FOBeeKS2VDRrwQBXuBLUnUIhKGEoP3LK0m7xUG0cqU6zi0VsNK67kqh52+F5GHMedd2GKb3I5Vk
	DggBz1aKs+wUqChKVpl/lkDb28wSHVugYnwesenIO1d3et1Fcuw==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr167290515e9.23.1798119953536;
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm429378095e9.14.2026.12.24.05.45.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Message-ID: <ad13570e-f560-4312-ab80-135707daa7b9@gmail.com>
Date: Thu, 24 Dec 2026 14:45:52 +0100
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
Subject: Re: [PATCH net 1/2] ipv6: ioam6: fix entries missing from namespace
 and schema dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> ioam6_genl_dumpns() and ioam6_genl_dumpsc() take the next entry from the
> hash table walk before they know that it fits in the skb. When it does
> not fit, the walk has already moved past it, so the next call continues
> with the entry after it. One entry is lost at every skb boundary, and the
> dump still reports success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds entries over generic netlink in a new network namespace, dumps them
> and compares the IDs:
> 
>    entries                 receive buffer   dumped before   after
>    1500 namespaces         32 KB            1499            1500
>    1500 namespaces         4 KB             146, -ENOMEM    1500
>    100 1020-byte schemas   32 KB            97              100
>    100 1020-byte schemas   8 KB             88              100
> 
> Fixes: 8c6f6fa67726 ("ipv6: ioam: IOAM Generic Netlink API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>

You beat me to it, had this one in my queue for a few weeks. Thanks!
