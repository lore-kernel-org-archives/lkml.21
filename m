Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025314;
	b=Ji3Wl3Q4uuYrL0/+RAfOLIvSov9O57QxlQnPIDqQgXTZqaN1T3eAI0A4UCkWjcOU61lJ
	 8KDz0HVzlbupkFUQPcjGhHh6vAqydeFwT3mKYxj+Yur/CPfdJGw1lmJ/ZWFOhb2Nb0vYl
	 +DxqjbZ3iQmnvkXarlho+bqkwzUfjtzHV6uADej+YzZaIsnD22tioYo3dd327JJWSa5Hp
	 eXAmPy2rfigGJEUkRksLMxRBZgap6t8w8J0gTrwGUNUDUYpv2IRfmBXVywQrR4rlWRbNp
	 WsbooQ6ymy5ZJiUEmPptHzpuxh0DtU9562PGkqkj3OnR7F6BM3KUNR0M9bEQv0lij3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
	b=iM3/GkHzWkS4Z804a4ffqgtGz0Yo8eT7yNIzhGOuuhh8IT1r7gmiEPWnpv0ECotgm2VA
	 a+yQgSgnlqp+wyxxlZrSatDneg58oVgHIbEBS04GNBZdYic/kWKvQIxS8bNHiVuTylZYe
	 izkHAGOeeBvNnbOq3vb2PWpDD7ohyIoIXOQMnADwU4LAJyvtXj4QK/6nbFiPXUivvQLsj
	 AykDkLQcWDwn55H8qQQUwp0pGlodkKRBMMhO5ycQCpE06Q1a0WnH8rFQkAAQyzRfGVv59
	 7qNxDwSCrpnEXIq6k9aMyRJ0QbnDT8F7knqqIuv87uBpudHD+0y2PG6i1CtSlTbhKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2204A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2204A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so103991275e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796025312; x=1796630112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=G0Mxn2EAKUCwMcYRXeh/eWMixdSFkFzP5fo+SMNJvf0IROgCqR9owcbU6XZdinn5uE
         DYO7lqjv6nCzZR/L5dlNFfki4ovhYb7XiU3Y3cYIDpA5PqfFHp6454QfCySrrtXS0QPX
         Up9WfWBfi0hR5RdiWmP1wq5BC0VutLWBcvEEps7sYguZyjCYsttoHuArpY1U5PMfyDtI
         yIdm3BEf1GjUZ59aTTALvXm6kGc6wTE+J9sivur6ytNDil/ib8OD9MWY811xnpAM59V3
         6D33JFZtBfALWMMo61nkYDOt1J8FjrabOgUpm2EaHkRYhNutqcGjoS3PoS4UWr4SHboe
         dS8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025312; x=1796630112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=F06MP1t7/oxSDPKR8x7K0jVjM+bB4kI26t7bj6E1vMK/edm353gM5+to2qvWEAHFVn
         15KQzsC/LOTsxQHC0wYj+w2cANCff3QcaCXc+Q72xvI5B7JuofpLQSJbbjsalx/Zm3wP
         uBwqJkTjXWcTiOFnl3iQBkdmYQXjpBD1m2ei7YAjW89ImwbBUbIJeXaUy6ZMmynUSkWR
         PwuN15EYVCaLlskiVWWFr8UY9OXsAHIbsFS9dZlv+fgeXvrJHf6pWQVWlN+oeQebEzcM
         B0blrQf/a+j6Fws83myZQAWfhCgYq+UNCvyUagaW26NVvB9JdyW3qPZaoLtgKcD/djGo
         m00w==
X-Forwarded-Encrypted: i=1; AL+hErGQf+Jc77sce1BGSrwqPp9W0+uLBN+CyvCGYuvGAYHaHy366uekE+1V/vJPvBMP7RWsdYnneV7ScV4HMBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z86oB5B33JIm4r0oJSV2EZf3Lex3+TpxksalPA5U/rr/uiKXv+9
	eQpIKlE9r3o3WUlX0Yr4Ld99vbBvEa+306JekY4Hq4gwTaXcCZ8usqgNy3W2wQ4hwjg=
X-Gm-Gg: AZFdTZcCfRDY8jqAZursZrl6+WaEte7jwPZzSPnYajXkQ4Zjx0gn+pZVVEhZm69ZaCL
	UeOv7ETDTH3zM7pDA2KvNtKvn21nafC9JfDs/aNsIEtZv+h/tCX62YTtNRi3ta4G8TqCTT1kVJB
	d8qLiInh7blpgXric9oyd96FyEuUjANWIt2P6KZ8A7fMy1jQjHDHx2e/sqVDwGm6pZGYC0UydT+
	6p/UTTpfKfRqORrtKW4ApoCR0gR2KvCaPZ1sKg1AR2EsK27cImHSI93OFu/Rwg7duvsEbBM+h7v
	1prUHkxX4qXprqHPhgQPr0zapvCSLZlkNQqrlBUpCIMBbPPHzSMnZtef411R82OoF9iHkYlQVNZ
	Pfb2JzWZXFSnEspNBzMUVMqX337Wsz43R5nPtASdSCUSbEKfXo5n6Wb5DPmk0va15Vl9uRNyasd
	NM+cmmM/vWHnWcfY6h3dPSOxImoyJVoe8SpyDndcOzjUJaArQ2FodRbjk59Hb5kRByeqskshArT
	VnIp+/6LfuCgMsA2+KOgK8piAfGR28Zy0iZIgB//TWJ1i3iWYiN1uyEX+g5stlOWX9Cma24kw3T
	r1xGFUNKM/RxJfW8tMO5Yy7bWPkmSf+UwkSim+6UmHouE6Swum0=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr691485695e9.21.1796025312485;
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Received: from [10.115.255.165] ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm58763585f8f.18.2026.11.29.23.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Message-ID: <f2916171-019f-4e9d-87d0-52c76f788fff@sigma-star.at>
Date: Mon, 30 Nov 2026 08:55:11 +0100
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
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device
 re-init
To: netdev-bot+sinfo@kernel.org
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 upstream+netdev@sigma-star.at
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
 <179602400313.3305.8034427961133358606@kernel.org>
Content-Language: en-US
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
In-Reply-To: <179602400313.3305.8034427961133358606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 8:33 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 

The issue was hit during development of a new revision of an existing,
production device, where an older SoC has been replaced.

Bridging between interfaces worked on the old revision. On the new
revision, multi-/broadcast frames are forwarded, but unicast frames
addressed to the device on the respective other side are dropped.
The silently disabled promiscuous mode was considered to be the root
cause, the issue no longer appears with this fix applied.

>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Greetings,

David

