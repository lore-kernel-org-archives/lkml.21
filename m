Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350135;
	b=uEOGegee0GcjJsJaKAntIdCQsIli9iQ3qEbaK1RWCZEg4gGRFxnV3NuQ6szPEpCC8DaZ
	 ZIExq/kaSbUKqoAMc4wC9KC+NI0Csl4s2LEWgOrTBF2w8vLlmdANBMt65I2mmNtPAMIET
	 mY++a/Yf9ilJKXFWejalr3jiivGLD4Pd8W+XBBjGa8ZfSovR6foGpgLVHcbjo9Z/8s/tk
	 8Xj2LGO00efxkThwsDMDinzUADgUUPzDazWqagsISJXZEL7p69yPUd8u8jSil8SI2JFyp
	 Qr4ZYGOxZpyitJMbdiAd1OUGuSlMMplzojLOF0YW+ZGfrCWsDUDQWn8K23WU1hycHSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
	b=tNs6uyOHyrNHV9oP2UZOAh37EcUBd0FrYq0kjMs3E3oFFVd0tJ+isAL7gGYcNbI1c7im
	 AEwxTY10JyEaScwVG4h5QGpXZK/N9QMaEUer7qfL+L3fG5wcm0XcFCb2RmzeDh/DVkVEI
	 weThz51/s8QY37Dca63ihFL9XU6mzsi1zOkvutfL4z7UB0zXyrnFgCkZQzNrdqDY7evZ7
	 zAqK/wtOOI3ns7a6wO8mFwkrLFAGfA5ItVtnP6I16nae+LVefGvvXK83ab/8IBTyiwqP3
	 uAwxY8435nadlZVJcXCurP0pZkyIyQF63f5eWldO0Lwa5rbXPs73V+MzNBbmHCma1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=ONmHazyd;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403EB606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403EB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=ONmHazyd
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso582625e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797350131; x=1797954931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=ONmHazydUR15F9SuLuFhx1pXyV9yjmXdLaBnFQgUP+yNIcZNElbn0iMvcmwaDcTv3A
         gN+FFC/hfPYcjoxJmoUbI52AtAqY/i6XQstEF+rtEqrbMn9SeQ5ywhWbZK2E6vABpg6v
         w25Q5u0NOmOxlZ2crvGsJqdUMeuTbVrbK4UimChEOLSB0r1Bzh1VH7JCSAasdHflsxq9
         4vlAJlMVJn7g7yzQSWGC0goymMrSPbeNfLHcaYbVoJNLdbh66oK3LKZp21WeUaHaeUU7
         hGazCcYi4VhpsW+sHijuVLlnE8GHhK/YjfDJjT1E56NGPjZli2laUjdO4stZECPSr81M
         3o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350131; x=1797954931;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=KdqLjrp2T39n0b8NBskcrHbM75OL/mdH+9kWe+SO0IuIeeQV3/WtwzH1Ot/mxb3ZPQ
         qj8FMdPPd4srxcAcbupegOVbhUwuio9hGqqG7UxMHcGt1CdFdphIPXbO8ETtn5q51rZc
         vzJ7g1JSSwXk1OdKX2OCoB94ozyeh4Sz/atononoDeWyTH34zPm/4EhJX5a4bUPD40tc
         pOD5Cvbi8qm4YJReq0A23BZGvtdnyJsxAIvqOmNveHS9unPi84e3/c1XYlJNjZZyNB/t
         AwL8yAQCB/OQWVzZrzS7+575k0PS8P7txc3gWGt4yM2UnyfpQm+zfSHk/Izcxci1Vw8i
         d3zQ==
X-Forwarded-Encrypted: i=1; AL+hErFh6Woorly3IdShk5wNYTcWYN6aAUnIeWTIY5sHp/vkglIA5nrfuzCTgGi/z+UjFvhqQrMKH4/eysTZtKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGITed3DLQtt5WSEVGExm8GF+78cEGtQzt+5F3M9NTniYOW+3lg
	NoQn1BeCDsWdUYi7xGzZHnOKFwfo+MxXMyL/HT7aHMfBrIJ0DjTMHAmZ/ZqyzE8Q/8iE4dYV8de
	JasvpqJY=
X-Gm-Gg: AZFdTZfFk6qfvYSbME3IRqK47gCapW7CV0j/WK2gWh9cXAFWMAbDi6wuzAjpJq5dMPu
	lGCslayQUm2w3oo9wptCPvA5lqFII0CJdXLzajyJhkGb3ErdW36TDsaeutCSmH+6pOOozLOPcHm
	PEAti7000965yXxk6X9UKTHKZyxyYm8//+0viJ+nfBN3ZHTfYIWru0FtpQOjaEqeGjea8plC9vT
	48+F2x8JMWxzfGqZAeAPD/bVdnZZIz5S6wBd3mtqrQyCVruBkST2lkCy6BCrjVHsBRnkwgjQ+bB
	BJvkmY7BBvqZj+PVu0SNpGupWOCtuesjSVsKlnP5+2sxZj/cAZabCRXeDO4WIwc/4t7sO7gRh6s
	RJP9BWmdWmIDxdRqrd6P7SjdqLH25VAiESwTrRVZU2o19I/c1dr5/4XWvFHDBycCl3J5uHSXVLT
	4C4sWoC3agHWC/loU9OMigZcHi7XCk1b9hkbRv8q1KBQ2U8Lh6OaB4aX090lrq+rLLh9dnIZBXY
	2Xv09qT1x2Xm11nYJ1cpRI3s8c3uK9OQr5BUZzR36cwF1kGUATMFwxvNqZzjhdV76/R7/GhBsxI
	t29tnCbFTGr9uSdkMIkSF1Z6Fqu6Ru3Term2IlXb9DR9++pPKL9VCXHfpHrxUMYzl8O6xeGrYjv
	KnQIXEQ==
X-Received: by 2002:a05:600d:d:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd8d8c288dmr30190475e9.1.1797350131609;
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm83055175e9.6.2026.12.15.07.55.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Message-ID: <4ebbea89-b7ea-4555-83f5-7d060961abb9@6wind.com>
Date: Tue, 15 Dec 2026 16:55:30 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Sabrina Dubroca <sd@queasysnail.net>, Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <ayFWqb2CbFa7azzv@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 15/12/2026 à 16:03, Sabrina Dubroca a écrit :> 2026-12-09, 11:37:52 +0100,
Ralf Lici wrote:
>> Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
>> route generations. Deleting, flushing or expiring a policy does not, so
>> a route that a socket cached while an allow policy without templates
>> matched its flow keeps validating after that policy is removed, and the
>> socket keeps sending in plaintext although a policy requiring IPsec now
>> matches. xfrm_policy_insert also advances the generation before
>> unlinking the policy that the new one replaces, which can still be
>> matched until then, since the new policy can be linked behind it.
>>
>> Advance the generation once a policy is unlinked by a delete, once after
>> all policies are unlinked by a flush, and after the replaced policy is
>> unlinked by an insert. xfrm_policy_delete also runs from the policy
>> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
>> run once for each expiring policy, so leave it to a work item, which
>> coalesces the expiries into one walk in process context. Until the work
>> runs, an IPv6 socket can still send through a route cached while the
>> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
>> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
>> atomic_inc, so order the unlink before it. Socket policies
>> only apply to their own socket and are left out.
> 
> This looks correct, but some comments:
> 
> 
>> @@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
>>  
>>  	__xfrm_policy_link(policy, dir);
>>  
>> -	/* After previous checking, family can either be AF_INET or AF_INET6 */
>> -	if (policy->family == AF_INET)
>> -		rt_genid_bump_ipv4(net);
>> -	else
>> -		rt_genid_bump_ipv6(net);
>> -
>>  	if (delpol) {
>>  		xfrm_policy_requeue(delpol, policy);
>>  		__xfrm_policy_unlink(delpol, dir);
>>  	}
>> +
>> +	/* Advance the route generation only once the replaced policy is gone */
>> +	xfrm_policy_bump_rt_genid(net, policy->family);
>>  	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
>>  	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
>>  	policy->curlft.add_time = ktime_get_real_seconds();
>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>  				return pol;
>>  			}
>>  			__xfrm_policy_unlink(pol, dir);
>> +			xfrm_policy_bump_rt_genid(net, pol->family);
> 
> Depending on developers to add this every time they unlink a policy is
> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
> (at least not in its current form), but we at least need something to
> prevent us from re-introducing the bug because "oops I forgot" (yeah,
> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> It can be in a separate patch, but then there's a 50/50 chance that it
> never gets done.
I agree (I hesitated to say so).

Maybe a third arg (bool bump) to __xfrm_policy_unlink() would do the job, so at
least a new user has to ask himself which value should be put.

Regards,
Nicolas
