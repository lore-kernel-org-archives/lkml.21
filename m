Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833541;
	b=mYEUS27Iv7slYpgDN+CVpaACrXA0efjl6tOllOlwrhSkXIgYHqn/BfcvF1D1en2EN+4T
	 jnnDRJkpih+N0KLQyCv33RcvSVaTfqUQWPyuxum5d8bYZU/0erP0tz98HaWbeEodVN/2k
	 YeFx9c7Ek2KXWs/iKMkaXTgVO4JB2GGBPFR2tn/RViSSLF5/jH3gL2HriUACH5LRcCkpE
	 20o1v+UDw5GGCC22FB1Os800zokRRTyyL11fS8I9D9FbEixxvxefpji05HOPzh2MyKjDF
	 8LXcFo235aEclf4aOFX7wANsJ4aRVeVJt0DtJ/cRcldwoE+FT4fm6if2oK8CGfUj6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
	b=3TJIT1mPlce6jAUGwaFnTFJHN3RgiDYc5CCde6hRPvJqd7fF2U0ZbHc7F4Kl6usi6pln
	 TtUaoQocHJ4+EnUWqW8mWBW9kqcdt9p3oTK/yMzDORBVcrWVMXU6tD/Irj9hmCKZ1fMGd
	 ArCNXK7u8EqsvF9rQYIg+Su+8AApFRVw+0GYFfbPqCBlmU0xCXrNpVZk9aogjczxHMKvr
	 SnACZ2beRuZzV7wqEZOnY6nDqJB+79qCGICADHgW/5SS9rQbZqcPtM4a9ldLEFNG1m++o
	 sqbO02zPhaqKGH2YoUIojjd0zP/FZUTSFm4ESS/TWtyvmImHf5ES62Zo0fJtiqMYHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AADC606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AADC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4b190cdc9feso667897b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796833540; x=1797438340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=YhcIDdNkhEAT8sgoSkgFjqH3XfEIdO6DFlHM00poNEHWUTB2QkxqDO/u/kb9Ut9Djm
         DMdpyvW2OvOes7qalmVOrbFzrHdwKnt6pMyxTre/Ylw0cZGVwWK9qQ5iKnKKnc/d5uEi
         79PIOKzlgJu2Uz8rR8lBOlPi9z2pnWgQKplv1SmKIAZfOxnNakDAaA2fGjWf+Keiotn6
         waF+/htQQMym+yhDv830n1jLf98k3YvzQrZLg2lK7Od/ZJWo4ngx77AlUnDtyCFhJYk7
         QueAD0bJbFIs1KvfQ0im20tNpeGRXSx5oE2lRlQ+McnLr5P4QvxQ1/ZCRFmvqGHAsuhh
         3ivQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833540; x=1797438340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=Xa7h44XLq/CTXBzA0JK2ZCCL4YK8oIFwklwk3slQWvKnv0C+VfbpZ3EFvADppgBv50
         OhSR1dngmHkvQF5F8d5BOxeJsNMy8tzTgLr6P1vww3IYUyRTwADyel8bCda9jNyZiJvo
         SMt+Hn8ovihsRUqDeBI4PXg37TpIocafhbHpCFwN/fGFQaflzVMcYNbVzKOELFvPGjVC
         uJtc4LNrO7k8W6eWPlbY2nHZHxkE73QMzpgRj3b9sqB4NIanGrNaTMR1FsImyedbm4CF
         HicdZSmQU/IeKCOdSvL5ZUHdZ7baNf6KcTYuVu/Y1ntPtWEi5TYGIIiMmy/GOHFt6UTx
         t/kg==
X-Forwarded-Encrypted: i=1; AL+hErHesQM1vFXuctenld2NhuoCdYB7oMIEEZkf9wQ0x5QYCT5vx9LOu5e0og/cTbVFMcbbqG9QU6rAmEPbK7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z87b2UGGxuR2JQMlOpPlhCQhNYyLUxgmPoRafRHynRjIM4IFxPf
	vwdJGE9sempNlk+IjPEBqk7XuB/7a6fQ01+CUfBzm+qJ90/oNdsCDeLhCPAjsZOXA0g=
X-Gm-Gg: AZFdTZdvcY1O5oScQpQZH8qkIrKsX8b8if/17HYc9fLrMMzhbU10IlwTGmnHJ/2YJ/P
	4Ur5ia8u2ExuaD2uDoj+weMJX02a0JGyuLmyYq2L7PsyJxYWktxVA3lr8jEzzp+TW8rf9HLt5zN
	A0ZB1ipvZHDSyIFhhlqyhaXIhldiF7B7tLh2cL0Pbdl0c7WUNIDeh2h0p9AMrBiF+FPPPd59CZv
	z/xnxLHG3oSSEIDii5FtdqBeABCK7ZVvMObnFf1B18E3WNU+wgtz0Z+N8qgIyJUVW0nTHGGKd8j
	MCD7PRNF59EpVeU/myETGWAacU1e0daKGVPT/YtgIEBOX6IX7S1CDmJ64UN7dFWzbg81nWiMHKG
	2Jntriy1qp/Ta7kUsQDTj0VyrHdd8Uttzm4vhaDVdjnAGB+xfBFLg/wthcGDXB62mM2d9ppyu3/
	qPv7u32dSo5vM95UuDsfDt3QOvevyVj2xfURukg2toH9E1Bi3e5Q4jWUP76YewIY1BZOHzehEES
	46PgHtGaG9GZv8RddvFWAcyWmXvmBjZak6GXkMz9oZJkv3al6TXUV2ahs3Sqt66lKa7q4IVCF7f
	2Bpd1JprdilQJgQvnJKmixS1pJVEsxI=
X-Received: by 2002:a05:6808:4705:b0:572:98b4:9c67 with SMTP id 5614622812f47-57f93f2653cmr2596222b6e.53.1796833540227;
        Wed, 09 Dec 2026 08:25:40 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609542dsm1928570b6e.12.2026.12.09.08.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:25:39 -0800 (PST)
Message-ID: <82563915-b13d-4846-85b7-34ff42833790@riscstar.com>
Date: Wed, 9 Dec 2026 10:25:38 -0600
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
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261105212412.591931-1-elder@riscstar.com>
 <axehCAXfsI3j_eNP@debian>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axehCAXfsI3j_eNP@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:18 AM, Manivannan Sadhasivam wrote:
> On Thu, Nov 05, 2026 at 03:24:10PM -0600, Alex Elder wrote:
>> This series fixes a bug in PCI devicetree handling code.
>>
>> If a PCI endpoint function is represented in devicetree, and it
>> implements a PCI endpoint bus, its ranges property must be created
>> dynamically.  This is because the PCI function's BAR addresses are
>> assigned during PCI enumeration, and a static ranges property cannot
>> assume a particular static BAR address matches what was assigned.
>>
>> The solution is to dynamically generate a ranges property for PCI
>> functions defined in devicetree that implement a PCI endpoint bus.
> 
> Irrespective of the binding comment I made, this series looks good to me.
> So FWIW,

And irrespective of Rob's comment, I will be updating the
binding to remove those double-spaces.  I'm going to send
a new version of this shortly.

If we can agree to defer updating "pci-ep-bus.yaml" (and/or
another file under Documentation maybe), I hope this series
is close to acceptable.

Thank you Mani.

					-Alex

> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> - Mani
> 

