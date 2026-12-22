Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912447;
	b=2njOsBTCgU1ON8vUxAmt53XkaBG/6n0mjTfjaR3OJDa2PiAAqLazz6aIb6CeSD5lrgJx
	 IwFPCBR00FpiQCnQTmrl4Nb37BCNWrYme0Wqt9mA/mxr0diDJ8GHuVyMC8UhQwQmpg014
	 z7yI5C1sehisINLgt+ICU92NE95vKbAEsYEoKS/wpWCTRLQV5waiqksOKpqXDBzM9voUe
	 rct7lF86y35wyO9t3Yyy5tnEgN2evNLsDJzaljl+lnI+XNEBsYRV1qNlLJrTi5IEwBsAw
	 xEp/lLGjXq2jvLqK3MlbbFsPVZCKjZNCU3ybrH9rOI9r0tELYSadW97QjRzCbpoB+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
	b=QCXD4Uq83NZlrTkQnRVUByuOmUigx4YgT56KZVi69g+aHM8jfLXaVOw1tobO6YPABloj
	 z0h3UpToS/pRym9hsBKQnsG2VZLqluikYY+tzSVpqg5Z+IUpwyZzdgMPA1zOCbFbf5vUT
	 GRTNIyRmwOyiV46QTg0L6wxn5XVuNK0M0BwDMXz+MG9CKBwI+yG2/JwmEqFhwfPkK+MSA
	 dzyxkMwmCKD51hxOT+Ck6+0no+TMlgdLceOSPgKRHUAcYx98DUvEA9aNgUIXsN5751JD0
	 e6it73zwZUDmWlRp4JXofNXFlnubONlCxO9l+tejvQBSnTvw4wKY/SxUh86ibn6UlBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM6OObk+;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E92606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E92606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM6OObk+
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so432914eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912447; x=1798517247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
        b=GM6OObk+PhTCYRD7T/LUEQ+cvYqkLi/coiNTl9MzKcIiTlaYdrxQgrHQmtW8o4Eab7
         j0uvwloM9P5uUvY0FcYY9EUXtVhabsm3jcbGKeP8HCVPMKFVXDwZ4zT8EuHQuGqdEPtf
         qefaDlIw96oWY1+gUkaD4LrI3VpvfuBTB3gQsYSRaxrHGsZkvXTR9WmDedlIlOZI45J0
         D4UFgxg+11BLlX8mM3fNcj02n865uNAQ/12t0JMyigrYGZTAmDQv/1HAmZJfOe6wUZYQ
         EQnCv6pXKsrnWluNs08dDXTN5ehuf2eDDVyO3x1zKBeQ70GQ8kVHldWxeDGXiMWiFopx
         jdig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912447; x=1798517247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxbg2CHxyKrYGAfwuBfemxvHoKNcTXaRcGzZWcX3HLc=;
        b=PD2GbrZNBVUImncoEvR6ofnn+k1Gs5u6/JC9aR+CbSHWrIbag45SLkX6b6ZdkTYUCT
         YVf8s5OY57ADWFydGzypQ3TL9K4XM+CpLKTB6fT2VmB/aVu1zyGeaudgMo2Uwv5czic/
         6Vb1lKOinVYCwUStJb09kTKAHBzrJFW9RrYdb3RJ6yIThkTPRPEyvUq3Q2Qwwf06MteB
         /sIELSA6YFJQx/0hOj1JSVxuR3HB+XJT8kTeFMz0DJ0RZADOfbHdtIKDG+cuT9e8AyPZ
         J7pqBShXzyLQmfY8If020M8XnD8aRzPnwYOlUDkAlQ5kbyoUtpV/29D4qFZKJLpSctZ8
         hk8w==
X-Forwarded-Encrypted: i=1; AL+hErH6n/Dc8lgfURAKRBcqRAoPxAy58cQJZlbq9/hAy1tBYggmkPM9YVxSPvIqGcX/kiU2pepCaX6m9SkHMcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJZedxWbl5kwAYzZ9BxbuKNNfF+sgEZQYmDtKw8h1qovfST2Yf
	27ZwDqsr+rMAUly95ZKYb+JW1a/1//reCOYatbVCTocTE4vHpz2e3n3A
X-Gm-Gg: AZFdTZdY6InVtbnb2tJwtZBcuSuJxTv3Sin11QEBM417hckTjZr8RfgawCAAesarDor
	ejY/ZSb+Xj0lp0xkBXfoM/TuFtHnNkaKCOSQHJp59PZ8xiupSFK4Eia4bnY7SeV/5ENBMHmZDD+
	hD62JNSdWB6RZUnDO2vFW6zCV5G80vJWJ700EGwHLdZ64i3YW7jeIuZ5rgd2/ata6k/GzuaSVrW
	hcCDYdUEmp/4MXdusojLq1bUcRbXEFbooUvSSYN13XG8/jTpREssm2MGJcou9Thc9VbclCUAu4L
	XkokhOPXWR/jB/1X6fyzAgEhV9cq9McKhlsxgKjdSXviGuUFxmpsUMMqmS9sxB7kClv1W40svcH
	csfZhz1Z9R4nUjBK8kBtEQjJxXfvxWw32T4e5gVnlaQ45jPsuwCddbZJDEEVLUbwNCtHitS94kz
	yqZV5PZXwkT4IwQd1qFezajVaHG2jFf/jADcqwjazJ+F9xZZWV/4i5LDNu1yCgAs3GH/FDiv07C
	H0OJ5gcrw4ZJiFvRbGMIo2mykSGe7HFw/HG56fhSJVTf2/JN+epvCDHcD5bSL1/YWOfMDUnX5Zx
	P/dT5jblNWqkMYf8uN5IiQhEr4JpFQjx3/YdLZpib7KQMr57x0HbYCh+V04hOjAypJZGlVb4eUv
	7WMkqCu0E23fE5FZM+lw7079NUYjavYcTBsNNkbdcevBXYQxrg6SpZpA5kH4F8CXFX1UV99MCt8
	J87M8lyyuJMKxOozm3IYPElyC4z8ns5Je0a7De8ccPFPBwJFF5biMSnA==
X-Received: by 2002:a05:7301:2f9b:b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38b27894a29mr967452eec.16.1797912446578;
        Mon, 21 Dec 2026 20:07:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-14.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38acc1ebbedsm8163844eec.2.2026.12.21.20.07.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:07:26 -0800 (PST)
Message-ID: <0286fc71-fcb9-40df-a5e3-cd24a581b53e@gmail.com>
Date: Mon, 21 Dec 2026 20:07:25 -0800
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
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
To: Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>,
 ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
 <20261217160024.205fbc9a@kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261217160024.205fbc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 16:00, Jakub Kicinski wrote:
> FTR the bugzilla report is from 10 years ago. I assumed Ivy just
> pointed an LLM at bugzilla and doesn't actually care. Hence no stable@.

Hi, Jakub,

Good point.

I didn't notice that the error log was copied from the Bugzilla report 
and assumed it was another report of the same problem (as we get 
sometimes from people randomly deciding to see if old hardware still 
works).

Ethan
