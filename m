Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586760;
	b=DYgC1kg2IL2j0G0gQNvuDy/isetvkfjuQ79SEW7OwYHMvsi/WW9CQflfmbp5fmnxBzww
	 h5qu1IwUMehNN5yJ5LaW8XBRDNt881u/iw0C9XvF6FaPk3RIZm1G5mMI6NPprkZBMsuaJ
	 /uodWDEYVGri3enPVaocR3MOv8oKm9t5N/wS6PLmHIvzHVeGpM3BfNN3wtAKexcDUZD4i
	 YvUlAL/nC+iErsalZ3SMtr8cc/1raKkQOQB/d1uDU0FbEtNb+CpiaHiL/3aplVnFWPfx7
	 FFK/82DbWZKcV6AB+jurYr8ZE2v723VzUCG7r5E8dUY781hCNs/HK2GNY9Zrn3JRSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
	b=UKGmu3/VlSX/wHKoOsa5wEfK0zBt2DeJDn6VK6hh40X0pA2iNRw5PwpWOtzU1pPyMYp+
	 Fogl836Pk0/HJbGT5G2SVh8Ur1+yQAGZ0BCX+2j0VCV0J4qb70/rK2pN3q0yS070+rfaR
	 g8OwPz/iDuBYV3NAOTB6EGX+AGB9KrX1gTuL80D1tyobIDryr29a34vxqdJApbTs9w0XD
	 dgfQQL8HFCSGEVShiNxDTD07L9vGvTj8nBMNrGSv8JkZsCW+QbM1cK1QUqEUaQXSAeDmV
	 DbJedAqc1oRHsuv8jN84Hxiep4kkfXC/xFUxmjNfMJuvn90gZ5Ie9yWfoLvJRF9/32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=GsigQLhH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C73F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C73F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=GsigQLhH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so191571f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797586758; x=1798191558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=GsigQLhHmCGlbk9Rz8oPP+JBYKzlA6UBuscQkyueeFxmlmyGqlVhQWh5sAmjGkfewY
         Mdj+RhwKWWRqAcTOJKf7acQNGFl1iZDJ2v5ydX9wvpWua/iYMc4jRwO22MMG1zZBqcJH
         Qq1iN6FuO32xsRG0aBFVGRnXI5bTGg1r8M/QC1hlGYeG3LjNkCR2HJ2gkR+TO/gyQgMg
         zmOt94DitFQdYzRGny/2GEOi6uR3v2hhYKH5ROkkV3FVO/zKgmrnrWyxHj4tjQFo9vFt
         2za9rHv8j+B4ybqloh9lte3AGF1ZqQJMpztbq9wGIPTA1LlS3cIRz5sK9yT9FxTHUzZa
         FueQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586758; x=1798191558;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=SPk7Ybs5TTQA2vmrfj/cwzBF3XsoFj41uPGRyKtxUFm2XUbMfmVlITc7dUdmJRmU7H
         ZVVICcfDEQ9yN02AL/OLCh4N3PAhAbu/jtfAWS7VNLniwVsqWIVlxlrI5BJ4Mz3s8Ocg
         gXFTt7duJhZUN4dCPlXwluMSl0BHl5SwU/RlXXJXCWFLCmRPxuT52bpnqdL/F9Pp3AkW
         F4hNPBm4wrpaLGw0ItOBTWQxogYSscKtmpKt+QPywfl4TYlv8eRkU6Udu0A1SbKSOM4F
         3wT87rp+/uo1JbFflYlCWR/K6tzq5zoetaXbk9Cq30iM3Jglmg13qeawS7tuXtdYb/+X
         tL3A==
X-Forwarded-Encrypted: i=1; AL+hErGGDWNvZ/ToDhBXmMtGpEq52Lo8K8UNdcRcBjIlFhWD35vrR/28nd9XTexd2AXiY5plk5QcuIIDZphXH2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBSMma43DsSb+luVXLCn6cn9X+vtNZSiLZjhBAEHPLEGTvFBDL
	rbVHQqvtsMh89xD3wzdp0R6+TRQG98U6U0agKc7JRHWt0IZs8xHIk6VSTvdnYZwwre4=
X-Gm-Gg: AZFdTZf1hjpxb6tUztQpgowj6rarDP2OiAMlQ3KSg/xxT7SS53s856Yy+aiUmrO5CJq
	XbFBYagYjjmufUMwURSaGPPD+PFul+HTlgJJXPcyedvBoZ3pfm0DXWObT8tj2jT0F03yuxaxmi8
	ksRG61Dvx/C+ghUAj6ILVH4AFs8QZKrX/mx3Y/+ipxHtKKJWHD1Hv7NKzrTmgC0cg0P+7dN+N6Z
	Nt/HWI9uStgE36qgO1AdzWIQJth9qTJLcgFyRvFlCd+ngn09NXaysVcPB1sjahT95Gd/BJTze/V
	HIafGrfFrPqOuB0QNJTfBJIe1CVwayGQ37klXB7U7+DZ3VYrnDOFkawPJdf4jp7oo+MXIFSpOID
	QB4G3B/cumpKHeGdW1EH7FYNBR34U2KRpDLULs4efZnsOwHOZJu/ltVPjHputorOU9tPRFRYZPS
	70J4+stJf5bcdDruOZ49Y7I2E2fxvNRbaiRGNeAaj9kgbvv90WlOoHPOQTmymEePQuTEkOFJjAs
	MpJyYA8QXNbJzT5MeXE8eYG+nK+f6Y8o7DGvsGC6hBmOpGXSLxrEFFN/dwSihIMZZpCX2e6NHmh
	3X7+NTuypGc8LVljoygtjJinLWcJkb0VMOLsgNFJjR97ko9wu7FRDcesiXYFhovkE/Nx6uTSGgZ
	88VtZE28BRLou1YXXzWXoo2qFSxU=
X-Received: by 2002:adf:e18d:0:b0:4ed:43d3:56e2 with SMTP id ffacd0b85a97d-4ed43d358e2mr3072046f8f.5.1797586758312;
        Fri, 18 Dec 2026 01:39:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm7054853f8f.48.2026.12.18.01.39.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:39:17 -0800 (PST)
Message-ID: <87617749-314f-4d2a-842d-41dbae65a24e@6wind.com>
Date: Fri, 18 Dec 2026 10:39:17 +0100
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
Subject: Re: [PATCH ipsec v5] xfrm: advance the route generation when policies
 are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
References: <20261217094054.175616-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217094054.175616-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 10:40, Ralf Lici a écrit :> Inserting a policy advances the
route generation, but deleting, flushing
> or expiring one does not. This is problematic because routes cached by
> sockets are checked against that generation, and the following scenario
> can happen:
> - a socket caches a plain route while an allow policy matches its flow;
> - the allow policy is removed;
> - the socket keeps sending in plaintext even though a policy requiring
>   IPsec now matches.
> 
> Advance the generation in __xfrm_policy_unlink, so that no removal path
> can miss it. Only global output policies affect cached routes, so skip
> input, forward and socket policies on both insertion and removal.
> 
> For IPv4, advancing the generation is a simple atomic increment done
> inline (ordered after the policy change). For IPv6, it walks the FIB,
> which should not happen under xfrm_policy_lock, repeatedly during a
> flush, or from the policy timer in softirq context. Always defer the
> IPv6 update to a work item instead, and have sleepable callers flush it
> after dropping the lock so routes are invalidated before they return.
> The policy timer cannot sleep, so when a policy expires via its timer,
> IPv6 routes are only invalidated once the work item runs.
> 
> Also, xfrm_policy_insert previously advanced the generation before
> unlinking the policy it replaces, which could still match until then.
> Advance it after the unlink instead.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
