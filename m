Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431444;
	b=xP9h12DC9Xca07XlMreysBFavNXwyALLefUAdyndvpGLwA1AYFWlDqJhoOddpxMCb8C/
	 P+BfFtYQDWJ0yzND9qayXBPjlxSqHWIH/iHYiL1ennnVU9KQF4OdlpDsYinsghX77YvxS
	 FaghuwsNNCajGvnAIqdMOZ/n5qdR3EIs5SceGAhe32zHRGZ9GU+nbhX0pwQlqC1rxV3Aj
	 WzovAoHAUkurRQqwp0/Qe65jPkT/GXmoa3vhco8Am294NX7yR0FGcxIYfrYYSgnPSejcp
	 uN5CL45iDCQ4GYAH17C2D2e1DjqZuVIC1JZdJx76thHH9q+e8PsndKAmUwU9mZKVPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
	b=kjcEDvNGHYL7Ns5NwRxFld40IttI1NX5fPzIwDscm5ZtpiLVsduq/lwKdNvIrh9FLUfI
	 tHgTTkH/LCQgCGFtIftnnNqZd2jQ75T3yr4rJfW/EyZI0m22hhYdDAs+XtiCJWYQBEfKF
	 EFUEtTTSmPxlOsQeF2jgghIToEp8eiorNuysUsqtBF/h02W7J3lkbVpRRxTPBZQhFYSkC
	 xr4p7iLVyh3UjNn90aSf1OhXoO1jeknx5KQ12uAj4ZlJPys+55OKGxarmxNhaqE81SeVk
	 Gggwa17kmG8PYPbv+2RnBFfMHskS+XLOa2j9Il+U1XZe1AuPzkjWppRObDRgAi8vmUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EAE606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EAE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a8eed31158so111522f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797431442; x=1798036242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=iscEOXvk7VBW/5iZEsaSWp84fWZAZ35b1P0RlPkZA/yg1D6SjgdX2slzwOuxQA1pSk
         aocO2AfaK/os3sOoqQPgssPrDikhYkuEtqbb5JLETjeFju3r8sY9Vb3Sk7wdggXfDxCw
         GNWvdELbq6vgUJifFn/IGwtMho3RY3NDbA5v8hQBGn0h9Vyg0HCgdiRsEKEQoSZPFJpI
         fync1PR9Bx9MAcYmUpcM1hrtLh3eZMxRVkNchrf27M53sqaXzdqu3C0Ie7saBeLm3L08
         /x19xyMkc/9MVIk/lnG6sCRvwCD/6mMIFKD4ZuCR6zwhG+IUYRwmdlvP+fxaZ5KSugE/
         8oBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431442; x=1798036242;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=bdw1yDSzKImCpfMFvDOZalnvkpor2UVeNoFFOIaT1QBo91ZHAu0G74bT5RYZgiJ12N
         WRVYEX+VN7W3Vs0U5ZLfdEuDrUYFNMoRpfEnvlRnO4eFnW2Xk704tFqUg16smq5fevi3
         v1L3KfMmh9NRMSE8CSNlbeiRXwQowHmX8WjYsOzWIj61S5cC5aOnucqLjieb0dht/pbK
         V8bHbpuPsckiy9v0RP52WCRnnQ9ujtdsmA4ntYyWYBMrYcijWyNC0GOagUlw7JPyBr7L
         ck/8ZDxpsZKj9inOresjvtChIYRSs9977OIU3jr4F2m1hmhBpVJ6Stt11jAd2KVcXkqz
         zspw==
X-Forwarded-Encrypted: i=1; AL+hErEo55+U2ogok+XKO1QIq9yUwMIy6Mp0o3QKjobPyES7t6bKfXWJCJ2LnR0WxhbxpXI0m0WRY00tR132HQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGApz3KyltiGVh0cNt3+CVbkG8ZzRdhdlg91FP1ClrppL1NHd9U
	JREwGBE0GMmTxPXoeEfrx+XhipREqqaPCCr6O/hITKZDAmkE9vfWU6Ync5LvW3SslW4=
X-Gm-Gg: AZFdTZfunIkJiejK8rvxxt4hokWoWzsoclgl6llzIyB0fP1dyTGM5nKOlDj5tbOTDP7
	wcpwXzCOZOTietf12IsaWfzzeKEZuW1lBh3KniZYnBbXqO+mV5HMTES1afgA92inveimjMqUx3X
	U7G9Fs3YFsMKwqIS975/bwyYFXw72QMy4NG2+nPzVz5XnhCVpkK/w7RcEa47Vwzsy2EextSWlNh
	BhBiduKtVLzouhOhAOIrq/oSUnGLaBKw4ExjpZk7Nkihayy7KBqH2IlPDfhrC+AUvPsaxx4GdGb
	E6iW5lkreH6v6XuLK8ZcurIsGcmierb+lS0aR6HNQchKSnWdmA9zv0D+FeLBF98pzTE44eewKfN
	X0+Vbz5P1zt96zNEjVo4ms011WJofl/uccPH5uGvEr4AWW/17B4hbAovZZRezMIKhPmBEe6FReI
	TvWmVj0sDZFEJEdEYLWmm7d8j6NulGetHNgJ1c+/ED+ssnlU7eyzsgRTaWtaC+SRzfZjMU70noo
	HW7bpuqRXfEp7fFI7qYgqch2nD7zS5slllEA0blp41sYdbg7jO1Zjq+NJ7USQ7SqSCu3OhLQYKs
	wR1O+YlyEnJ3LxX4rgtVA/lQ9qsVtMgID6PwgWL686W/Hq8tjSAfdqMmLAx8LSwrYdYjP8XRKhg
	e3b0i0NOAwkRZSYYm6fxnhzc+5XE=
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr43224485e9.0.1797431442426;
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm169213565e9.12.2026.12.16.06.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Message-ID: <a0f49fc1-8d80-41ba-a6e5-4e998bfc541b@6wind.com>
Date: Wed, 16 Dec 2026 15:30:41 +0100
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
To: Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>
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
 <ayFWqb2CbFa7azzv@krikkit> <20261215163012.1029849-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261215163012.1029849-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Le 15/12/2026 à 17:30, Ralf Lici a écrit :
> Hi Sabrina,
> 
> On Tue, 15 Dec 2026 16:03:05 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
>> 2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
>>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>>  				return pol;
>>>  			}
>>>  			__xfrm_policy_unlink(pol, dir);
>>> +			xfrm_policy_bump_rt_genid(net, pol->family);
>>
>> Depending on developers to add this every time they unlink a policy is
>> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
>> (at least not in its current form), but we at least need something to
>> prevent us from re-introducing the bug because "oops I forgot" (yeah,
>> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> Agreed, I tried to keep the patch contained initially (given this is a
> bugfix) but it grew with revisions and now the unlink+bump pattern is
> indeed a hidden contract and is also duplicated all around.
> 
>> It can be in a separate patch, but then there's a 50/50 chance that it
>> never gets done.
> 
> Sure, this also lets me address some of Sashiko's findings.
> 
> So for v5 my plan is: __xfrm_policy_unlink itself advances the
> generation when it unlinks an output policy, as only output policies
> decide which routes get cached. The IPv4 bump is a plain atomic
> increment, so it stays inline, and the IPv6 one always goes through the
> work item, which can be queued under the policy lock and from the timer.
> Insert does the same for the policy it links. The callers in process
> context then flush the work after dropping the lock, so that IPv6 routes
> are still invalidated by the time they return.
> 
> Nicolas, with that, there is nothing left for a caller to choose, so I'd
> rather not add the bool. A caller that forgets to flush the work only
> delays the invalidation until the work runs, as for the timer, instead
> of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.
That seems good to me.

Thanks,
Nicolas
